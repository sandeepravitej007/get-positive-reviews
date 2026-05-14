# GET_POSITIVE_REVIEWS — PL/SQL Procedure

## Overview

`GET_POSITIVE_REVIEWS` is a PL/SQL stored procedure that retrieves customer reviews with a rating of **7 or above** from the `PRODUCT_REVIEWS` view. Results are returned through an object collection output parameter instead of a cursor.

---

## Database Objects

### 1. `REVIEW_OBJ` (Object Type)

Represents a single review record.

| Attribute | Data Type | Description |
|-----------|-----------|-------------|
| `product_name` | `VARCHAR2(255)` | Name of the product |
| `rating` | `INTEGER` | Individual review rating |
| `avg_rating` | `NUMBER` | Average rating across all reviews for the product |
| `review` | `VARCHAR2(4000)` | Review text content |

### 2. `REVIEW_TAB` (Collection Type)

A nested table of `REVIEW_OBJ` objects used as the output parameter of the procedure.

```sql
TYPE review_tab AS TABLE OF review_obj;
```

### 3. `GET_POSITIVE_REVIEWS` (Procedure)

| Parameter | Direction | Type | Description |
|-----------|-----------|------|-------------|
| `p_results` | `OUT` | `REVIEW_TAB` | Collection of positive review records |

---

## Source

The procedure queries the `PRODUCT_REVIEWS` view, which joins the `PRODUCTS` table with review data stored as JSON inside the `PRODUCT_DETAILS` column. Only rows where `rating >= 7` are included.

---

## Exception Handling

| Exception | Behaviour |
|-----------|-----------|
| `NO_DATA_FOUND` | Returns an empty `REVIEW_TAB()` collection — no error raised |
| `OTHERS` | Raises application error `-20001` with the original `SQLERRM` message |

---

## Usage Example

Enable server output, then run the anonymous block in `test_get_positive_reviews.sql`:

```sql
SET SERVEROUTPUT ON;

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
                ' | Rating: '     || v_results(i).rating        ||
                ' | Avg Rating: ' || v_results(i).avg_rating    ||
                ' | Review: '     || v_results(i).review
            );
        END LOOP;
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
```

---

## Files

| File | Description |
|------|-------------|
| `get_positive_reviews.sql` | DDL for `REVIEW_OBJ`, `REVIEW_TAB`, and the procedure |
| `test_get_positive_reviews.sql` | Anonymous PL/SQL block to test and run the procedure |
| `README.md` | This documentation file |

---

## Requirements

- Oracle Database 12c or later
- User must have `EXECUTE` privilege on `GET_POSITIVE_REVIEWS`
- `PRODUCT_REVIEWS` view must be accessible to the connected schema


****Added new line ****