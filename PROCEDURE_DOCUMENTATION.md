# Procedure Documentation: get_product_unit_price

## Overview
The `get_product_unit_price` procedure retrieves the unit price of a product from the PRODUCTS table based on the provided product ID.

## Procedure Details

### Name
`get_product_unit_price`

### Purpose
Fetch the unit price for a specific product identified by its product_id.

### Parameters

| Parameter | Type | Direction | Description |
|-----------|------|-----------|-------------|
| `p_product_id` | PRODUCTS.product_id%TYPE | IN | The product ID to search for |
| `p_unit_price` | PRODUCTS.unit_price%TYPE | OUT | The unit price of the product |

### Functionality
1. Accepts a product ID as input parameter
2. Searches the PRODUCTS table for the matching product_id
3. Retrieves the corresponding unit_price
4. Returns the unit_price as an output parameter

### Exception Handling

| Exception | Handling |
|-----------|----------|
| NO_DATA_FOUND | Sets p_unit_price to NULL if the product_id does not exist in the table |
| OTHERS | Re-raises any other unexpected exceptions for caller to handle |

## Usage Example

```sql
DECLARE
    v_product_id PRODUCTS.product_id%TYPE := 1;
    v_unit_price PRODUCTS.unit_price%TYPE;
BEGIN
    get_product_unit_price(v_product_id, v_unit_price);
    IF v_unit_price IS NOT NULL THEN
        DBMS_OUTPUT.PUT_LINE('Unit Price: ' || v_unit_price);
    ELSE
        DBMS_OUTPUT.PUT_LINE('Product not found');
    END IF;
END;
/
```

## Error Handling
- If a product_id does not exist in the PRODUCTS table, the procedure returns NULL instead of raising an exception
- Any other unexpected errors are re-raised to the calling block for proper error handling

## Deployment
The procedure has been compiled and deployed to the claude_co database.

---
**Created:** May 14, 2026
**Database Version:** Oracle 23.26.1.0.0
