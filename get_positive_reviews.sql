-- Object type: single row returned from PRODUCT_REVIEWS view
CREATE OR REPLACE TYPE review_obj AS OBJECT (
    product_name  VARCHAR2(255),
    rating        INTEGER,
    review        VARCHAR2(4000)
);
/

-- Collection type: table of review_obj used as OUT parameter
CREATE OR REPLACE TYPE review_tab AS TABLE OF review_obj;
/

-- Procedure: returns positive reviews (rating >= 7) via object collection
CREATE OR REPLACE PROCEDURE get_positive_reviews (
    p_results OUT review_tab
) AS
BEGIN
    SELECT review_obj(product_name, rating, review)
    BULK COLLECT INTO p_results
    FROM   product_reviews
    WHERE  rating >= 7;

    IF p_results IS NULL THEN
        p_results := review_tab();
    END IF;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        p_results := review_tab();
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'get_positive_reviews failed: ' || SQLERRM
        );
END get_positive_reviews;
/
