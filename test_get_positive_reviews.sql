-- Test snippet: calls get_positive_reviews and prints results via DBMS_OUTPUT
DECLARE
    v_results review_tab;
BEGIN
    get_positive_reviews(p_results => v_results);

    IF v_results IS EMPTY THEN
        DBMS_OUTPUT.PUT_LINE('No positive reviews found.');
    ELSE
        FOR i IN 1 .. v_results.COUNT LOOP
            DBMS_OUTPUT.PUT_LINE(
                'Product : '      || v_results(i).product_name  ||
                ' | Rating: '     || v_results(i).rating   ||
                ' | Review: '     || v_results(i).review
            );
        END LOOP;
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
