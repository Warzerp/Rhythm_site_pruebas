CREATE OR REPLACE PROCEDURE sp_comprar_tickets(
    p_usuario  INT,
    p_ticket   INT,
    p_cantidad INT
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_stock INT;
BEGIN
    IF p_cantidad <= 0 THEN
        RAISE EXCEPTION 'La cantidad debe ser mayor a cero';
    END IF;

    SELECT cantidad_total
    INTO v_stock
    FROM ticket
    WHERE id = p_ticket
    FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'El ticket con id % no existe', p_ticket;
    END IF;

    IF EXISTS (
        SELECT 1 FROM ordenes
        WHERE usuario_id = p_usuario
        AND ticket_id = p_ticket
    ) THEN
        RAISE EXCEPTION 'El usuario % ya compró el ticket %', p_usuario, p_ticket;
    END IF;

    IF p_cantidad > v_stock THEN
        RAISE EXCEPTION 'Stock insuficiente. Disponible: %, solicitado: %', v_stock, p_cantidad;
    END IF;

    PERFORM fn_insertar_orden(p_usuario, p_ticket, p_cantidad, CURRENT_DATE, 'Pendiente');

    UPDATE ticket
    SET cantidad_total = cantidad_total - p_cantidad
    WHERE id = p_ticket;
END;
$$;
---usar este

CREATE FUNCTION fn_crear_ticket(
    p_precio       DECIMAL(10,2),
    p_asiento_id   INT,
    p_tipo_ticket  INT,
    p_cantidad     INT,
    p_evento       INT

)RETURNS void
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO ticket (precio, asiento_id, tipo_ticket_id, cantidad_total, evento_id)
    VALUES (p_precio, p_asiento_id, p_tipo_ticket, p_cantidad, p_evento);
  
END;
$$;

---hago lo mismo que el otro ?
--
-- eliminar atributo asiento y tabla asiento corregir el proceso y funcion

CREATE OR REPLACE PROCEDURE sp_crear_ticket(
    p_precio       DECIMAL(10,2),
    p_asiento_id   INT,
    p_tipo_ticket  INT,
    p_cantidad     INT,
    p_evento       INT
)
LANGUAGE plpgsql
AS $$
BEGIN
    -- 1. Existencia de referencias duplicidad
    --validar por id
    IF NOT EXISTS (SELECT 1 FROM tipos_ticket WHERE id = p_tipo_ticket) THEN
    RAISE EXCEPTION 'El tipo de ticket con id % no existe', p_tipo_ticket;
    END IF;
    --validar fk asiento_id
     IF NOT EXISTS (SELECT 1 FROM asientos WHERE id = p_asiento_id) THEN
        RAISE EXCEPTION 'El asiento con id % no existe', p_asiento_id;
    END IF;
    

    IF NOT EXISTS (SELECT 1 FROM eventos WHERE id = p_evento) THEN
        RAISE EXCEPTION 'El evento con id % no existe', p_evento;
    END IF;
    -- 2. Validaciones de negocio
    IF p_precio < 0 THEN
        RAISE EXCEPTION 'El precio no puede ser negativo';
    END IF;

    IF p_cantidad <= 0 THEN
        RAISE EXCEPTION 'La cantidad debe ser mayor a cero';
    END IF;

    -- 3. Duplicidad
    IF EXISTS (
        SELECT 1 FROM ticket
        WHERE asiento_id = p_asiento_id
        AND evento_id = p_evento
    ) THEN
        RAISE EXCEPTION 'Ya existe un ticket para el asiento % en el evento %', p_asiento_id, p_evento;
    END IF;

    PERFORM fn_crear_ticket(precio, asiento_id, tipo_ticket_id, cantidad_total, evento_id)
    
END;
$$;
--funcion contiene eliminar
-- proceso eliminar la llama pero antes valida con las excepciones
--asi?
CREATE FUNCTION fn_eliminar_ticket(
p_ticket INT
)
RETURNS void
LANGUAGE plpgsql
AS $$
BEGIN

  DELETE FROM ticket WHERE id = p_ticket;
END;
$$;

CREATE OR REPLACE PROCEDURE sp_eliminar_ticket(
    p_ticket INT
)
LANGUAGE plpgsql
AS $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM ticket WHERE id = p_ticket) THEN
        RAISE EXCEPTION 'El ticket con id % no existe', p_ticket;
    END IF;

    IF EXISTS (SELECT 1 FROM ordenes WHERE ticket_id = p_ticket) THEN
        RAISE EXCEPTION 'No se puede eliminar: el ticket % ya tiene ordenes registradas', p_ticket;
    END IF;
    
    PERFORM fn_eliminar:ticket(p_ticket); 
END;
$$;

