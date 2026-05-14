CREATE OR REPLACE PROCEDURE get_product_unit_price (
    p_product_id IN PRODUCTS.product_id%TYPE,
    p_product_id_out OUT PRODUCTS.product_id%TYPE,
    p_unit_price OUT PRODUCTS.unit_price%TYPE
) AS
BEGIN
    BEGIN
        SELECT product_id, unit_price
        INTO p_product_id_out, p_unit_price
        FROM PRODUCTS
        WHERE product_id = p_product_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            p_product_id_out := NULL;
            p_unit_price := NULL;
        WHEN OTHERS THEN
            RAISE;
    END;
END;
/