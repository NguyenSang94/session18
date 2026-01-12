CREATE DATABASE ProductManagement;

CREATE TABLE Product
(
    Product_Id      SERIAL PRIMARY KEY,
    Product_Name    VARCHAR(100) NOT NULL UNIQUE,
    Product_Price   FLOAT        NOT NULL CHECK (Product_Price > 0),
    Product_Title   VARCHAR(200) NOT NULL,
    Product_created DATE         NOT NULL,
    Product_catalog VARCHAR(100) NOT NULL,
    Product_Status  BOOLEAN DEFAULT TRUE
);

CREATE OR REPLACE FUNCTION sp_get_all_products()
    RETURNS TABLE
            (
                id      INT,
                name    VARCHAR,
                price   FLOAT,
                title   VARCHAR,
                created DATE,
                catalog VARCHAR,
                status  BOOLEAN
            )
AS
$$
BEGIN
    RETURN QUERY
        SELECT * FROM Product;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION sp_check_catalog(p_catalog VARCHAR)
    RETURNS BOOLEAN
AS
$$
DECLARE
    cnt INT;
BEGIN
    SELECT COUNT(*) INTO cnt FROM Product WHERE Product_catalog = p_catalog;
    RETURN cnt > 0;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE PROCEDURE sp_add_product(
    p_name VARCHAR,
    p_price FLOAT,
    p_title VARCHAR,
    p_created DATE,
    p_catalog VARCHAR
)
    LANGUAGE plpgsql
AS
$$
BEGIN
    INSERT INTO Product(Product_Name, Product_Price, Product_Title, Product_created, Product_catalog)
    VALUES (p_name, p_price, p_title, p_created, p_catalog);
END;
$$;

CREATE OR REPLACE PROCEDURE sp_update_product(
    p_id INT,
    p_price FLOAT,
    p_title VARCHAR,
    p_catalog VARCHAR,
    p_status BOOLEAN
)
    LANGUAGE plpgsql
AS
$$
BEGIN
    UPDATE Product
    SET Product_Price   = p_price,
        Product_Title   = p_title,
        Product_catalog = p_catalog,
        Product_Status  = p_status
    WHERE Product_Id = p_id;
END;
$$;

CREATE OR REPLACE PROCEDURE sp_delete_product(p_id INT)
    LANGUAGE plpgsql
AS
$$
BEGIN
    DELETE FROM Product WHERE Product_Id = p_id;
END;
$$;

CREATE OR REPLACE FUNCTION sp_get_product_by_id(p_id INT)
    RETURNS TABLE
            (
                id      INT,
                name    VARCHAR,
                price   FLOAT,
                title   VARCHAR,
                created DATE,
                catalog VARCHAR,
                status  BOOLEAN
            )
AS
$$
BEGIN
    RETURN QUERY
        SELECT * FROM Product WHERE Product_Id = p_id;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION sp_search_product(p_name VARCHAR)
    RETURNS SETOF Product
AS
$$
BEGIN
    RETURN QUERY
        SELECT * FROM Product WHERE Product_Name ILIKE '%' || p_name || '%';
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION sp_statistic_by_catalog()
    RETURNS TABLE
            (
                catalog VARCHAR,
                total   INT
            )
AS
$$
BEGIN
    RETURN QUERY
        SELECT Product_catalog, COUNT(*)
        FROM Product
        GROUP BY Product_catalog;
END;
$$ LANGUAGE plpgsql;
