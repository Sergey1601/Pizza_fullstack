--
-- PostgreSQL database dump
--

-- Dumped from database version 17.4
-- Dumped by pg_dump version 17.4

-- Started on 2026-01-22 15:14:52

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

ALTER TABLE ONLY public.warehouses DROP CONSTRAINT fk_warehouses_unit;
ALTER TABLE ONLY public.warehouses DROP CONSTRAINT fk_warehouses_supplier;
ALTER TABLE ONLY public.warehouses DROP CONSTRAINT fk_warehouses_ingredient;
ALTER TABLE ONLY public.reviews DROP CONSTRAINT fk_reviews_order;
ALTER TABLE ONLY public.reviews DROP CONSTRAINT fk_reviews_client;
ALTER TABLE ONLY public.promotion_products DROP CONSTRAINT fk_promotion_products_promotion;
ALTER TABLE ONLY public.promotion_products DROP CONSTRAINT fk_promotion_products_product;
ALTER TABLE ONLY public.products DROP CONSTRAINT fk_products_category;
ALTER TABLE ONLY public.product_ingredients DROP CONSTRAINT fk_product_ingredients_product;
ALTER TABLE ONLY public.product_ingredients DROP CONSTRAINT fk_product_ingredients_ingredient;
ALTER TABLE ONLY public.payments DROP CONSTRAINT fk_payments_method;
ALTER TABLE ONLY public.orders DROP CONSTRAINT fk_orders_status;
ALTER TABLE ONLY public.orders DROP CONSTRAINT fk_orders_payment;
ALTER TABLE ONLY public.orders DROP CONSTRAINT fk_orders_employee;
ALTER TABLE ONLY public.orders DROP CONSTRAINT fk_orders_delivery;
ALTER TABLE ONLY public.orders DROP CONSTRAINT fk_orders_client;
ALTER TABLE ONLY public.order_items DROP CONSTRAINT fk_order_items_product;
ALTER TABLE ONLY public.order_items DROP CONSTRAINT fk_order_items_order;
ALTER TABLE ONLY public.deliveries DROP CONSTRAINT fk_deliveries_status;
ALTER TABLE ONLY public.carts DROP CONSTRAINT fk_carts_client;
ALTER TABLE ONLY public.cart_products DROP CONSTRAINT fk_cart_products_product;
ALTER TABLE ONLY public.cart_products DROP CONSTRAINT fk_cart_products_cart;
ALTER TABLE ONLY public.warehouses DROP CONSTRAINT warehouses_pkey;
ALTER TABLE ONLY public.units DROP CONSTRAINT units_pkey;
ALTER TABLE ONLY public.suppliers DROP CONSTRAINT suppliers_pkey;
ALTER TABLE ONLY public.status DROP CONSTRAINT status_pkey;
ALTER TABLE ONLY public.reviews DROP CONSTRAINT reviews_pkey;
ALTER TABLE ONLY public.promotions DROP CONSTRAINT promotions_pkey;
ALTER TABLE ONLY public.promotion_products DROP CONSTRAINT promotion_products_pkey;
ALTER TABLE ONLY public.products DROP CONSTRAINT products_pkey;
ALTER TABLE ONLY public.product_ingredients DROP CONSTRAINT product_ingredients_pkey;
ALTER TABLE ONLY public.payments DROP CONSTRAINT payments_pkey;
ALTER TABLE ONLY public.payment_method DROP CONSTRAINT payment_method_pkey;
ALTER TABLE ONLY public.orders DROP CONSTRAINT orders_pkey;
ALTER TABLE ONLY public.order_items DROP CONSTRAINT order_items_pkey;
ALTER TABLE ONLY public.ingredients DROP CONSTRAINT ingredients_pkey;
ALTER TABLE ONLY public.employees DROP CONSTRAINT employees_username_key;
ALTER TABLE ONLY public.employees DROP CONSTRAINT employees_pkey;
ALTER TABLE ONLY public.deliveries DROP CONSTRAINT deliveries_pkey;
ALTER TABLE ONLY public.clients DROP CONSTRAINT clients_pkey;
ALTER TABLE ONLY public.clients DROP CONSTRAINT clients_email_key;
ALTER TABLE ONLY public.categories DROP CONSTRAINT categories_pkey;
ALTER TABLE ONLY public.carts DROP CONSTRAINT carts_pkey;
ALTER TABLE ONLY public.cart_products DROP CONSTRAINT cart_products_pkey;
ALTER TABLE public.warehouses ALTER COLUMN warehouse_id DROP DEFAULT;
ALTER TABLE public.units ALTER COLUMN unit_id DROP DEFAULT;
ALTER TABLE public.suppliers ALTER COLUMN supplier_id DROP DEFAULT;
ALTER TABLE public.status ALTER COLUMN status_id DROP DEFAULT;
ALTER TABLE public.reviews ALTER COLUMN review_id DROP DEFAULT;
ALTER TABLE public.promotions ALTER COLUMN promotion_id DROP DEFAULT;
ALTER TABLE public.promotion_products ALTER COLUMN promotion_product_id DROP DEFAULT;
ALTER TABLE public.products ALTER COLUMN product_id DROP DEFAULT;
ALTER TABLE public.product_ingredients ALTER COLUMN product_ingredient_id DROP DEFAULT;
ALTER TABLE public.payments ALTER COLUMN payment_id DROP DEFAULT;
ALTER TABLE public.payment_method ALTER COLUMN payment_method_id DROP DEFAULT;
ALTER TABLE public.orders ALTER COLUMN order_id DROP DEFAULT;
ALTER TABLE public.order_items ALTER COLUMN order_item_id DROP DEFAULT;
ALTER TABLE public.ingredients ALTER COLUMN ingredient_id DROP DEFAULT;
ALTER TABLE public.employees ALTER COLUMN employee_id DROP DEFAULT;
ALTER TABLE public.deliveries ALTER COLUMN delivery_id DROP DEFAULT;
ALTER TABLE public.clients ALTER COLUMN client_id DROP DEFAULT;
ALTER TABLE public.categories ALTER COLUMN category_id DROP DEFAULT;
ALTER TABLE public.carts ALTER COLUMN cart_id DROP DEFAULT;
ALTER TABLE public.cart_products ALTER COLUMN cart_product_id DROP DEFAULT;
DROP SEQUENCE public.warehouses_warehouse_id_seq;
DROP TABLE public.warehouses;
DROP SEQUENCE public.units_unit_id_seq;
DROP TABLE public.units;
DROP SEQUENCE public.suppliers_supplier_id_seq;
DROP TABLE public.suppliers;
DROP SEQUENCE public.status_status_id_seq;
DROP TABLE public.status;
DROP SEQUENCE public.reviews_review_id_seq;
DROP TABLE public.reviews;
DROP SEQUENCE public.promotions_promotion_id_seq;
DROP TABLE public.promotions;
DROP SEQUENCE public.promotion_products_promotion_product_id_seq;
DROP TABLE public.promotion_products;
DROP SEQUENCE public.products_product_id_seq;
DROP TABLE public.products;
DROP SEQUENCE public.product_ingredients_product_ingredient_id_seq;
DROP TABLE public.product_ingredients;
DROP SEQUENCE public.payments_payment_id_seq;
DROP TABLE public.payments;
DROP SEQUENCE public.payment_method_payment_method_id_seq;
DROP TABLE public.payment_method;
DROP SEQUENCE public.orders_order_id_seq;
DROP TABLE public.orders;
DROP SEQUENCE public.order_items_order_item_id_seq;
DROP TABLE public.order_items;
DROP SEQUENCE public.ingredients_ingredient_id_seq;
DROP TABLE public.ingredients;
DROP SEQUENCE public.employees_employee_id_seq;
DROP TABLE public.employees;
DROP SEQUENCE public.deliveries_delivery_id_seq;
DROP TABLE public.deliveries;
DROP SEQUENCE public.clients_client_id_seq;
DROP TABLE public.clients;
DROP SEQUENCE public.categories_category_id_seq;
DROP TABLE public.categories;
DROP SEQUENCE public.carts_cart_id_seq;
DROP TABLE public.carts;
DROP SEQUENCE public.cart_products_cart_product_id_seq;
DROP TABLE public.cart_products;
DROP PROCEDURE public.update_order_status(IN p_order_id integer);
DROP PROCEDURE public.remove_product_from_cart(IN p_client_id integer, IN p_product_id integer);
DROP FUNCTION public.get_order_info(p_order_id integer);
DROP FUNCTION public.get_client_orders(p_client_id integer);
DROP FUNCTION public.get_client_cart_products(p_client_id integer);
DROP PROCEDURE public.add_new_product(IN p_product_name character varying, IN p_price numeric, IN p_category_id integer);
DROP DOMAIN public.pkfield;
DROP SCHEMA public;
--
-- TOC entry 5 (class 2615 OID 17132)
-- Name: public; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA public;


ALTER SCHEMA public OWNER TO postgres;

--
-- TOC entry 891 (class 1247 OID 17136)
-- Name: pkfield; Type: DOMAIN; Schema: public; Owner: postgres
--

CREATE DOMAIN public.pkfield AS integer;


ALTER DOMAIN public.pkfield OWNER TO postgres;

--
-- TOC entry 272 (class 1255 OID 17408)
-- Name: add_new_product(character varying, numeric, integer); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.add_new_product(IN p_product_name character varying, IN p_price numeric, IN p_category_id integer)
    LANGUAGE plpgsql
    AS $$
BEGIN
    INSERT INTO products (product_name, price, category_id)
    VALUES (p_product_name, p_price, p_category_id);
END;
$$;


ALTER PROCEDURE public.add_new_product(IN p_product_name character varying, IN p_price numeric, IN p_category_id integer) OWNER TO postgres;

--
-- TOC entry 268 (class 1255 OID 17405)
-- Name: get_client_cart_products(integer); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.get_client_cart_products(p_client_id integer) RETURNS TABLE(product_name text, quantity integer, unit_price numeric, total_price numeric)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        pr.product_name::text,  -- Приведение к text
        cp.quantity,
        pr.price AS unit_price,
        pr.price * cp.quantity AS total_price
    FROM carts c
    JOIN cart_products cp ON c.cart_id = cp.cart_id
    JOIN products pr ON cp.product_id = pr.product_id
    WHERE c.client_id = p_client_id;
END;
$$;


ALTER FUNCTION public.get_client_cart_products(p_client_id integer) OWNER TO postgres;

--
-- TOC entry 271 (class 1255 OID 17404)
-- Name: get_client_orders(integer); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.get_client_orders(p_client_id integer) RETURNS TABLE(order_id integer, status_description text, creation_date date, completion_date date, total_amount numeric)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        o.order_id,
        s.description::text,  -- <== Явное приведение типа
        o.creation_date,
        o.completion_date,
        SUM(p.price * oi.quantity) AS total_amount
    FROM orders o
    JOIN status s ON o.status_id = s.status_id
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.client_id = p_client_id
    GROUP BY o.order_id, s.description, o.creation_date, o.completion_date
    ORDER BY o.creation_date DESC;
END;
$$;


ALTER FUNCTION public.get_client_orders(p_client_id integer) OWNER TO postgres;

--
-- TOC entry 269 (class 1255 OID 17406)
-- Name: get_order_info(integer); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.get_order_info(p_order_id integer) RETURNS TABLE(order_id integer, client_full_name text, status_description text, creation_date date, delivery_date date, total_amount numeric)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        o.order_id,
        c.full_name::text,
        s.description::text,
        o.creation_date,
        d.delivery_date,
        SUM(p.price * oi.quantity) AS total_amount
    FROM orders o
    JOIN clients c ON o.client_id = c.client_id
    JOIN status s ON o.status_id = s.status_id
    LEFT JOIN deliveries d ON o.delivery_id = d.delivery_id
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.order_id = p_order_id
    GROUP BY o.order_id, c.full_name, s.description, o.creation_date, d.delivery_date;
END;
$$;


ALTER FUNCTION public.get_order_info(p_order_id integer) OWNER TO postgres;

--
-- TOC entry 273 (class 1255 OID 17409)
-- Name: remove_product_from_cart(integer, integer); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.remove_product_from_cart(IN p_client_id integer, IN p_product_id integer)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_cart_id INT;
BEGIN
    -- Находим корзину клиента
    SELECT cart_id INTO v_cart_id
    FROM carts
    WHERE client_id = p_client_id
    LIMIT 1;

    IF v_cart_id IS NULL THEN
        RAISE NOTICE 'Корзина для клиента % не найдена', p_client_id;
        RETURN;
    END IF;

    -- Удаляем товар из корзины
    DELETE FROM cart_products
    WHERE cart_id = v_cart_id AND product_id = p_product_id;

    RAISE NOTICE 'Товар % удалён из корзины клиента %', p_product_id, p_client_id;
END;
$$;


ALTER PROCEDURE public.remove_product_from_cart(IN p_client_id integer, IN p_product_id integer) OWNER TO postgres;

--
-- TOC entry 270 (class 1255 OID 17407)
-- Name: update_order_status(integer); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.update_order_status(IN p_order_id integer)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_payment_executed BOOLEAN;
    v_delivery_done BOOLEAN;
BEGIN
    -- Получаем статус оплаты
    SELECT COALESCE(p.executed, FALSE) INTO v_payment_executed
    FROM orders o
    JOIN payments p ON o.payment_id = p.payment_id
    WHERE o.order_id = p_order_id;

    -- Получаем статус доставки
    SELECT COALESCE(d.delivered, FALSE) INTO v_delivery_done
    FROM orders o
    JOIN deliveries d ON o.delivery_id = d.delivery_id
    WHERE o.order_id = p_order_id;

    -- Логика обновления статуса
    IF NOT v_payment_executed THEN
        -- Если не оплачен, статус "Новый заказ" (1)
        UPDATE orders SET status_id = 1 WHERE order_id = p_order_id;
    ELSIF v_payment_executed AND NOT v_delivery_done THEN
        -- Оплачен, но не доставлен — "Оплачен" (2)
        UPDATE orders SET status_id = 2 WHERE order_id = p_order_id;
    ELSIF v_payment_executed AND v_delivery_done THEN
        -- Оплачен и доставлен — "Завершён" (4)
        UPDATE orders SET status_id = 4 WHERE order_id = p_order_id;
    END IF;
END;
$$;


ALTER PROCEDURE public.update_order_status(IN p_order_id integer) OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 244 (class 1259 OID 17244)
-- Name: cart_products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cart_products (
    cart_product_id integer NOT NULL,
    product_id integer,
    cart_id integer,
    quantity integer
);


ALTER TABLE public.cart_products OWNER TO postgres;

--
-- TOC entry 243 (class 1259 OID 17243)
-- Name: cart_products_cart_product_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cart_products_cart_product_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cart_products_cart_product_id_seq OWNER TO postgres;

--
-- TOC entry 5077 (class 0 OID 0)
-- Dependencies: 243
-- Name: cart_products_cart_product_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cart_products_cart_product_id_seq OWNED BY public.cart_products.cart_product_id;


--
-- TOC entry 246 (class 1259 OID 17251)
-- Name: carts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.carts (
    cart_id integer NOT NULL,
    client_id integer,
    creation_date date
);


ALTER TABLE public.carts OWNER TO postgres;

--
-- TOC entry 245 (class 1259 OID 17250)
-- Name: carts_cart_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.carts_cart_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.carts_cart_id_seq OWNER TO postgres;

--
-- TOC entry 5078 (class 0 OID 0)
-- Dependencies: 245
-- Name: carts_cart_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.carts_cart_id_seq OWNED BY public.carts.cart_id;


--
-- TOC entry 228 (class 1259 OID 17182)
-- Name: categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories (
    category_id integer NOT NULL,
    category_name character varying(100),
    category_description character varying(255)
);


ALTER TABLE public.categories OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 17181)
-- Name: categories_category_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categories_category_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_category_id_seq OWNER TO postgres;

--
-- TOC entry 5079 (class 0 OID 0)
-- Dependencies: 227
-- Name: categories_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categories_category_id_seq OWNED BY public.categories.category_id;


--
-- TOC entry 218 (class 1259 OID 17138)
-- Name: clients; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.clients (
    client_id integer NOT NULL,
    full_name character varying(100) NOT NULL,
    email character varying(100),
    phone_number character varying(20),
    "PasswordHash" character varying(255) DEFAULT ''::character varying NOT NULL
);


ALTER TABLE public.clients OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 17137)
-- Name: clients_client_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.clients_client_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.clients_client_id_seq OWNER TO postgres;

--
-- TOC entry 5080 (class 0 OID 0)
-- Dependencies: 217
-- Name: clients_client_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.clients_client_id_seq OWNED BY public.clients.client_id;


--
-- TOC entry 224 (class 1259 OID 17168)
-- Name: deliveries; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.deliveries (
    delivery_id integer NOT NULL,
    delivery_address character varying(255),
    status_id integer,
    delivery_date date
);


ALTER TABLE public.deliveries OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 17167)
-- Name: deliveries_delivery_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.deliveries_delivery_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.deliveries_delivery_id_seq OWNER TO postgres;

--
-- TOC entry 5081 (class 0 OID 0)
-- Dependencies: 223
-- Name: deliveries_delivery_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.deliveries_delivery_id_seq OWNED BY public.deliveries.delivery_id;


--
-- TOC entry 242 (class 1259 OID 17235)
-- Name: employees; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.employees (
    employee_id integer NOT NULL,
    full_name character varying(255),
    contact_phone character varying(20),
    email character varying(255),
    username character varying(100),
    password_hash character varying(255)
);


ALTER TABLE public.employees OWNER TO postgres;

--
-- TOC entry 241 (class 1259 OID 17234)
-- Name: employees_employee_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.employees_employee_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.employees_employee_id_seq OWNER TO postgres;

--
-- TOC entry 5082 (class 0 OID 0)
-- Dependencies: 241
-- Name: employees_employee_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.employees_employee_id_seq OWNED BY public.employees.employee_id;


--
-- TOC entry 256 (class 1259 OID 17287)
-- Name: ingredients; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ingredients (
    ingredient_id integer NOT NULL,
    ingredient_name character varying(255)
);


ALTER TABLE public.ingredients OWNER TO postgres;

--
-- TOC entry 255 (class 1259 OID 17286)
-- Name: ingredients_ingredient_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ingredients_ingredient_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ingredients_ingredient_id_seq OWNER TO postgres;

--
-- TOC entry 5083 (class 0 OID 0)
-- Dependencies: 255
-- Name: ingredients_ingredient_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ingredients_ingredient_id_seq OWNED BY public.ingredients.ingredient_id;


--
-- TOC entry 232 (class 1259 OID 17196)
-- Name: order_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_items (
    order_item_id integer NOT NULL,
    order_id integer,
    product_id integer,
    quantity integer
);


ALTER TABLE public.order_items OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 17195)
-- Name: order_items_order_item_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_items_order_item_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_items_order_item_id_seq OWNER TO postgres;

--
-- TOC entry 5084 (class 0 OID 0)
-- Dependencies: 231
-- Name: order_items_order_item_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_items_order_item_id_seq OWNED BY public.order_items.order_item_id;


--
-- TOC entry 220 (class 1259 OID 17154)
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    order_id integer NOT NULL,
    status_id integer,
    creation_date date,
    completion_date date,
    client_id integer,
    delivery_id integer,
    payment_id integer,
    employee_id integer
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 17153)
-- Name: orders_order_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orders_order_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_order_id_seq OWNER TO postgres;

--
-- TOC entry 5085 (class 0 OID 0)
-- Dependencies: 219
-- Name: orders_order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orders_order_id_seq OWNED BY public.orders.order_id;


--
-- TOC entry 248 (class 1259 OID 17258)
-- Name: payment_method; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment_method (
    payment_method_id integer NOT NULL,
    description character varying(255)
);


ALTER TABLE public.payment_method OWNER TO postgres;

--
-- TOC entry 247 (class 1259 OID 17257)
-- Name: payment_method_payment_method_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payment_method_payment_method_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_method_payment_method_id_seq OWNER TO postgres;

--
-- TOC entry 5086 (class 0 OID 0)
-- Dependencies: 247
-- Name: payment_method_payment_method_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payment_method_payment_method_id_seq OWNED BY public.payment_method.payment_method_id;


--
-- TOC entry 222 (class 1259 OID 17161)
-- Name: payments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payments (
    payment_id integer NOT NULL,
    payment_amount numeric(10,2),
    payment_date date,
    payment_method_id integer
);


ALTER TABLE public.payments OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 17160)
-- Name: payments_payment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payments_payment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payments_payment_id_seq OWNER TO postgres;

--
-- TOC entry 5087 (class 0 OID 0)
-- Dependencies: 221
-- Name: payments_payment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payments_payment_id_seq OWNED BY public.payments.payment_id;


--
-- TOC entry 254 (class 1259 OID 17280)
-- Name: product_ingredients; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product_ingredients (
    product_ingredient_id integer NOT NULL,
    ingredient_id integer,
    product_id integer
);


ALTER TABLE public.product_ingredients OWNER TO postgres;

--
-- TOC entry 253 (class 1259 OID 17279)
-- Name: product_ingredients_product_ingredient_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_ingredients_product_ingredient_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.product_ingredients_product_ingredient_id_seq OWNER TO postgres;

--
-- TOC entry 5088 (class 0 OID 0)
-- Dependencies: 253
-- Name: product_ingredients_product_ingredient_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_ingredients_product_ingredient_id_seq OWNED BY public.product_ingredients.product_ingredient_id;


--
-- TOC entry 226 (class 1259 OID 17175)
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    product_id integer NOT NULL,
    product_name character varying(100),
    price numeric(10,2),
    category_id integer
);


ALTER TABLE public.products OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 17174)
-- Name: products_product_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.products_product_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.products_product_id_seq OWNER TO postgres;

--
-- TOC entry 5089 (class 0 OID 0)
-- Dependencies: 225
-- Name: products_product_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.products_product_id_seq OWNED BY public.products.product_id;


--
-- TOC entry 240 (class 1259 OID 17228)
-- Name: promotion_products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.promotion_products (
    promotion_product_id integer NOT NULL,
    promotion_id integer,
    product_id integer
);


ALTER TABLE public.promotion_products OWNER TO postgres;

--
-- TOC entry 239 (class 1259 OID 17227)
-- Name: promotion_products_promotion_product_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.promotion_products_promotion_product_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.promotion_products_promotion_product_id_seq OWNER TO postgres;

--
-- TOC entry 5090 (class 0 OID 0)
-- Dependencies: 239
-- Name: promotion_products_promotion_product_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.promotion_products_promotion_product_id_seq OWNED BY public.promotion_products.promotion_product_id;


--
-- TOC entry 238 (class 1259 OID 17219)
-- Name: promotions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.promotions (
    promotion_id integer NOT NULL,
    promotion_name character varying(255),
    promotion_description text,
    start_date date,
    end_date date,
    discount_value numeric(10,2)
);


ALTER TABLE public.promotions OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 17218)
-- Name: promotions_promotion_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.promotions_promotion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.promotions_promotion_id_seq OWNER TO postgres;

--
-- TOC entry 5091 (class 0 OID 0)
-- Dependencies: 237
-- Name: promotions_promotion_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.promotions_promotion_id_seq OWNED BY public.promotions.promotion_id;


--
-- TOC entry 234 (class 1259 OID 17203)
-- Name: reviews; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.reviews (
    review_id integer NOT NULL,
    client_id integer,
    order_id integer,
    review_text character varying(255),
    rating integer,
    review_date date
);


ALTER TABLE public.reviews OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 17202)
-- Name: reviews_review_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.reviews_review_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.reviews_review_id_seq OWNER TO postgres;

--
-- TOC entry 5092 (class 0 OID 0)
-- Dependencies: 233
-- Name: reviews_review_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.reviews_review_id_seq OWNED BY public.reviews.review_id;


--
-- TOC entry 250 (class 1259 OID 17265)
-- Name: status; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.status (
    status_id integer NOT NULL,
    description character varying(255)
);


ALTER TABLE public.status OWNER TO postgres;

--
-- TOC entry 249 (class 1259 OID 17264)
-- Name: status_status_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.status_status_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.status_status_id_seq OWNER TO postgres;

--
-- TOC entry 5093 (class 0 OID 0)
-- Dependencies: 249
-- Name: status_status_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.status_status_id_seq OWNED BY public.status.status_id;


--
-- TOC entry 236 (class 1259 OID 17210)
-- Name: suppliers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.suppliers (
    supplier_id integer NOT NULL,
    supplier_name character varying(255),
    contact_phone character varying(20),
    address character varying(255)
);


ALTER TABLE public.suppliers OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 17209)
-- Name: suppliers_supplier_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.suppliers_supplier_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.suppliers_supplier_id_seq OWNER TO postgres;

--
-- TOC entry 5094 (class 0 OID 0)
-- Dependencies: 235
-- Name: suppliers_supplier_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.suppliers_supplier_id_seq OWNED BY public.suppliers.supplier_id;


--
-- TOC entry 252 (class 1259 OID 17273)
-- Name: units; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.units (
    unit_id integer NOT NULL,
    unit_name character varying(255)
);


ALTER TABLE public.units OWNER TO postgres;

--
-- TOC entry 251 (class 1259 OID 17272)
-- Name: units_unit_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.units_unit_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.units_unit_id_seq OWNER TO postgres;

--
-- TOC entry 5095 (class 0 OID 0)
-- Dependencies: 251
-- Name: units_unit_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.units_unit_id_seq OWNED BY public.units.unit_id;


--
-- TOC entry 230 (class 1259 OID 17189)
-- Name: warehouses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.warehouses (
    warehouse_id integer NOT NULL,
    ingredient_id integer,
    supplier_id integer,
    quantity integer,
    unit_id integer
);


ALTER TABLE public.warehouses OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 17188)
-- Name: warehouses_warehouse_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.warehouses_warehouse_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.warehouses_warehouse_id_seq OWNER TO postgres;

--
-- TOC entry 5096 (class 0 OID 0)
-- Dependencies: 229
-- Name: warehouses_warehouse_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.warehouses_warehouse_id_seq OWNED BY public.warehouses.warehouse_id;


--
-- TOC entry 4813 (class 2604 OID 17247)
-- Name: cart_products cart_product_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart_products ALTER COLUMN cart_product_id SET DEFAULT nextval('public.cart_products_cart_product_id_seq'::regclass);


--
-- TOC entry 4814 (class 2604 OID 17254)
-- Name: carts cart_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carts ALTER COLUMN cart_id SET DEFAULT nextval('public.carts_cart_id_seq'::regclass);


--
-- TOC entry 4805 (class 2604 OID 17185)
-- Name: categories category_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories ALTER COLUMN category_id SET DEFAULT nextval('public.categories_category_id_seq'::regclass);


--
-- TOC entry 4799 (class 2604 OID 17141)
-- Name: clients client_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clients ALTER COLUMN client_id SET DEFAULT nextval('public.clients_client_id_seq'::regclass);


--
-- TOC entry 4803 (class 2604 OID 17171)
-- Name: deliveries delivery_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deliveries ALTER COLUMN delivery_id SET DEFAULT nextval('public.deliveries_delivery_id_seq'::regclass);


--
-- TOC entry 4812 (class 2604 OID 17238)
-- Name: employees employee_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees ALTER COLUMN employee_id SET DEFAULT nextval('public.employees_employee_id_seq'::regclass);


--
-- TOC entry 4819 (class 2604 OID 17290)
-- Name: ingredients ingredient_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ingredients ALTER COLUMN ingredient_id SET DEFAULT nextval('public.ingredients_ingredient_id_seq'::regclass);


--
-- TOC entry 4807 (class 2604 OID 17199)
-- Name: order_items order_item_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items ALTER COLUMN order_item_id SET DEFAULT nextval('public.order_items_order_item_id_seq'::regclass);


--
-- TOC entry 4801 (class 2604 OID 17157)
-- Name: orders order_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders ALTER COLUMN order_id SET DEFAULT nextval('public.orders_order_id_seq'::regclass);


--
-- TOC entry 4815 (class 2604 OID 17261)
-- Name: payment_method payment_method_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_method ALTER COLUMN payment_method_id SET DEFAULT nextval('public.payment_method_payment_method_id_seq'::regclass);


--
-- TOC entry 4802 (class 2604 OID 17164)
-- Name: payments payment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments ALTER COLUMN payment_id SET DEFAULT nextval('public.payments_payment_id_seq'::regclass);


--
-- TOC entry 4818 (class 2604 OID 17283)
-- Name: product_ingredients product_ingredient_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_ingredients ALTER COLUMN product_ingredient_id SET DEFAULT nextval('public.product_ingredients_product_ingredient_id_seq'::regclass);


--
-- TOC entry 4804 (class 2604 OID 17178)
-- Name: products product_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products ALTER COLUMN product_id SET DEFAULT nextval('public.products_product_id_seq'::regclass);


--
-- TOC entry 4811 (class 2604 OID 17231)
-- Name: promotion_products promotion_product_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.promotion_products ALTER COLUMN promotion_product_id SET DEFAULT nextval('public.promotion_products_promotion_product_id_seq'::regclass);


--
-- TOC entry 4810 (class 2604 OID 17222)
-- Name: promotions promotion_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.promotions ALTER COLUMN promotion_id SET DEFAULT nextval('public.promotions_promotion_id_seq'::regclass);


--
-- TOC entry 4808 (class 2604 OID 17206)
-- Name: reviews review_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews ALTER COLUMN review_id SET DEFAULT nextval('public.reviews_review_id_seq'::regclass);


--
-- TOC entry 4816 (class 2604 OID 17268)
-- Name: status status_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.status ALTER COLUMN status_id SET DEFAULT nextval('public.status_status_id_seq'::regclass);


--
-- TOC entry 4809 (class 2604 OID 17213)
-- Name: suppliers supplier_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers ALTER COLUMN supplier_id SET DEFAULT nextval('public.suppliers_supplier_id_seq'::regclass);


--
-- TOC entry 4817 (class 2604 OID 17276)
-- Name: units unit_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.units ALTER COLUMN unit_id SET DEFAULT nextval('public.units_unit_id_seq'::regclass);


--
-- TOC entry 4806 (class 2604 OID 17192)
-- Name: warehouses warehouse_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.warehouses ALTER COLUMN warehouse_id SET DEFAULT nextval('public.warehouses_warehouse_id_seq'::regclass);


--
-- TOC entry 5058 (class 0 OID 17244)
-- Dependencies: 244
-- Data for Name: cart_products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cart_products (cart_product_id, product_id, cart_id, quantity) FROM stdin;
1	1	1	2
2	2	2	1
3	1	1	2
4	3	1	1
5	2	2	1
6	5	2	2
7	4	3	1
8	6	4	3
9	1	5	1
10	7	6	1
\.


--
-- TOC entry 5060 (class 0 OID 17251)
-- Dependencies: 246
-- Data for Name: carts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carts (cart_id, client_id, creation_date) FROM stdin;
1	1	2024-04-28
2	2	2024-04-29
3	1	2025-06-01
4	2	2025-06-01
5	3	2025-06-02
6	4	2025-06-02
7	5	2025-06-03
8	6	2025-06-03
9	7	2025-06-04
10	8	2025-06-04
11	9	2025-06-05
12	10	2025-06-05
13	3	2025-06-01
\.


--
-- TOC entry 5042 (class 0 OID 17182)
-- Dependencies: 228
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categories (category_id, category_name, category_description) FROM stdin;
1	Пиццы	Разнообразные пиццы
2	Напитки	Газированные и негазированные напитки
3	Десерты	Сладкие блюда: торты, мороженое, пирожные
4	Салаты	Свежие овощные и мясные салаты
5	Закуски	Лёгкие блюда перед основным приёмом пищи
6	Соусы	Различные виды соусов к пицце и другим блюдам
\.


--
-- TOC entry 5032 (class 0 OID 17138)
-- Dependencies: 218
-- Data for Name: clients; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.clients (client_id, full_name, email, phone_number, "PasswordHash") FROM stdin;
1	Иванов Иван Иванович	ivanov@example.com	79204475289	
2	Петров Петр Петрович	petrov@example.com	79201235498	
3	Сидоров Сидор Сидорович	sidorov@example.com	79530103284	
4	Михайлов Михаил Михайлович	mikhailov@example.com	79109554722	
5	Сидорова Анна Сергеевна	sidorova@example.com	79301234567	
6	Кузнецова Елена Викторовна	\N	79401234567	
7	Алексеев Алексей Алексеевич	alekseev@example.com	\N	
8	Смирнова Ольга Петровна	smirnova@example.com	79551234567	
9	Морозов Дмитрий Игоревич	\N	\N	
10	Тихонов Артем Валерьевич	tikhonov@example.com	79661234567	
11	Федорова Мария Владимировна	fedorova@example.com	79771234567	
12	Васильев Николай Павлович	\N	79881234567	
17	Тест	TEST12@mail.ru	79531112233	$2a$11$Qr6seYp99axo/4.U0lF6O.9zuLuIJd7G3dejRZgBm1PkTB7onX9R.
19	Тест	TEST112@mail.ru	79531112232	$2a$11$Q5DOKFmKGaTVUewXND6U7evkMItWuCkWMIL4s//iVf1Uw1820vXvy
20	Тест	TEST2112@mail.ru	79531112234	$2a$11$E9GRoQt05jXbFM17iHXOiOSiw.Si/7NVzpa3qnbkGt7LJb1nNwSgu
21	Тест1	TEST122@mail.ru	3122312	$2a$11$z1ZZODBDxEpSHMBAkPfeRe8weo.NSdM5Zer8vetQezKnJvCGoeaHi
22	Сергей	Sergey@mail.ru	795212354687	$2a$11$/G2X5iHUiffzMiMSwBa9gOvOUjFxtx3PNLIJRtO0Tmj4EWnxmxTjO
\.


--
-- TOC entry 5038 (class 0 OID 17168)
-- Dependencies: 224
-- Data for Name: deliveries; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.deliveries (delivery_id, delivery_address, status_id, delivery_date) FROM stdin;
1	ул. Ленина, д. 10	3	2024-05-02
2	пр. Первомайский, д. 5	3	2024-05-03
3	ул. Ленина, д. 10	1	2025-06-01
4	пр. Победы, д. 25, кв. 18	2	2025-06-02
5	ул. Гагарина, д. 5	3	2025-06-03
6	ул. Советская, д. 40	1	2025-06-01
7	ул. Молодежная, д. 12, кв. 5	2	2025-06-04
8	пр. Мира, д. 88	3	2025-06-02
9	ул. Центральная, д. 3	1	2025-06-05
10	ул. Южная, д. 17	2	2025-06-01
11	ул. Школьная, д. 29	3	2025-06-03
12	пер. Озерный, д. 6, кв. 2	1	2025-06-06
\.


--
-- TOC entry 5056 (class 0 OID 17235)
-- Dependencies: 242
-- Data for Name: employees; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.employees (employee_id, full_name, contact_phone, email, username, password_hash) FROM stdin;
1	Алексеева Марина Петровна	79851234567	alekseeva@company.com	\N	\N
2	Смирнов Алексей Сергеевич	79991234567	smirnov@company.com	\N	\N
3	Иванова Светлана Петровна	79031234567	ivanova.s@example.com	\N	\N
4	Кузьмин Алексей Николаевич	79161237890	kuzmin.a@example.com	\N	\N
5	Сорокина Ольга Владимировна	79201112233	sorokina.o@example.com	\N	\N
6	Макаров Игорь Сергеевич	79304567891	makarov.i@example.com	\N	\N
7	Павлова Мария Дмитриевна	\N	pavlova.m@example.com	\N	\N
8	Григорьев Артем Александрович	79557894561	\N	\N	\N
9	Данилова Татьяна Ивановна	79662345987	danilova.t@example.com	\N	\N
10	Воробьев Николай Васильевич	\N	\N	\N	\N
11	Белова Инна Олеговна	79876543210	belova.i@example.com	\N	\N
12	Жуков Андрей Романович	79993456789	zhukov.a@example.com	\N	\N
13	Алексеева Марина Петровна	79851234567	alekseeva@company.com	Test123	\N
14	Кузьмин Алексей Николаевич	79161237891	kuzmin.a123@example.com	kuzmin	$2a$11$6bzRjCHtSFM46LNeuTU1fuWlyjh0iS0ceyI53f6PEN.9.sSWT0T8.
\.


--
-- TOC entry 5070 (class 0 OID 17287)
-- Dependencies: 256
-- Data for Name: ingredients; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ingredients (ingredient_id, ingredient_name) FROM stdin;
1	Моцарелла
2	Томатный соус
3	Пепперони
4	Грибы
5	Курица
6	Сыр пармезан
7	Тесто
8	Оливковое масло
9	Помидоры
10	Базилик
\.


--
-- TOC entry 5046 (class 0 OID 17196)
-- Dependencies: 232
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_items (order_item_id, order_id, product_id, quantity) FROM stdin;
1	1	1	2
2	2	2	1
3	1	1	2
4	1	3	1
5	2	2	1
6	2	5	2
7	3	4	1
8	4	6	3
9	5	1	1
10	6	7	1
\.


--
-- TOC entry 5034 (class 0 OID 17154)
-- Dependencies: 220
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (order_id, status_id, creation_date, completion_date, client_id, delivery_id, payment_id, employee_id) FROM stdin;
1	1	2024-05-01	\N	1	1	1	1
2	2	2024-05-02	2024-05-03	2	2	2	2
3	1	2025-06-01	\N	1	1	1	1
4	2	2025-06-01	2025-06-02	2	2	2	2
5	3	2025-06-02	2025-06-03	3	3	3	3
6	1	2025-06-02	\N	4	4	4	4
7	2	2025-06-03	2025-06-04	5	5	5	5
8	3	2025-06-03	2025-06-04	6	6	6	6
9	1	2025-06-04	\N	7	7	7	7
10	2	2025-06-04	2025-06-05	8	8	8	8
11	3	2025-06-05	2025-06-06	9	9	9	9
12	1	2025-06-05	\N	10	10	10	10
31	\N	\N	\N	\N	\N	\N	\N
32	\N	\N	\N	\N	\N	\N	\N
33	2	2025-06-05	\N	1	\N	\N	14
34	\N	\N	\N	\N	\N	\N	\N
\.


--
-- TOC entry 5062 (class 0 OID 17258)
-- Dependencies: 248
-- Data for Name: payment_method; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment_method (payment_method_id, description) FROM stdin;
1	Наличные
2	Карта
3	Онлайн
\.


--
-- TOC entry 5036 (class 0 OID 17161)
-- Dependencies: 222
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payments (payment_id, payment_amount, payment_date, payment_method_id) FROM stdin;
1	500.00	2024-05-01	1
2	750.00	2024-05-02	2
3	1200.50	2025-06-01	1
4	875.00	2025-06-01	2
5	450.75	2025-06-02	3
6	980.00	2025-06-02	1
7	1345.20	2025-06-03	2
8	765.00	2025-06-03	1
9	1580.00	2025-06-04	3
10	320.40	2025-06-04	1
11	1090.00	2025-06-05	2
12	610.90	2025-06-05	3
\.


--
-- TOC entry 5068 (class 0 OID 17280)
-- Dependencies: 254
-- Data for Name: product_ingredients; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product_ingredients (product_ingredient_id, ingredient_id, product_id) FROM stdin;
1	1	1
2	2	1
3	3	2
4	10	1
5	1	2
7	3	2
8	5	5
6	2	2
9	6	5
10	9	5
11	4	4
\.


--
-- TOC entry 5040 (class 0 OID 17175)
-- Dependencies: 226
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (product_id, product_name, price, category_id) FROM stdin;
1	Пицца Маргарита	350.00	1
2	Пицца Пепперони	450.00	1
3	Кола 0.5л	90.00	2
4	Тирамису	180.00	3
5	Цезарь с курицей	290.00	4
6	Картофель фри	130.00	5
7	Соус барбекю	40.00	6
8	Овощной салат	250.00	4
9	Банановый чизкейк	190.00	3
15	Паста Карбонара	250.00	\N
\.


--
-- TOC entry 5054 (class 0 OID 17228)
-- Dependencies: 240
-- Data for Name: promotion_products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.promotion_products (promotion_product_id, promotion_id, product_id) FROM stdin;
1	1	1
2	1	2
3	1	1
4	1	2
5	2	1
6	4	3
7	5	1
8	6	2
9	7	4
10	8	5
\.


--
-- TOC entry 5052 (class 0 OID 17219)
-- Dependencies: 238
-- Data for Name: promotions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.promotions (promotion_id, promotion_name, promotion_description, start_date, end_date, discount_value) FROM stdin;
1	Весенняя акция	Скидка 10% на все пиццы	2024-04-01	2024-05-31	10.00
2	Счастливые часы	Скидка 20% на все заказы с 14:00 до 16:00	2025-06-01	2025-06-30	20.00
3	Пицца в подарок	При заказе от 1500₽ — пицца Маргарита бесплатно	2025-06-05	2025-06-20	100.00
4	Комбо неделя	Скидка 15% на все комбо-наборы	2025-06-10	2025-06-17	15.00
5	Напиток за рубль	Любой напиток за 1₽ при заказе пиццы	2025-06-01	2025-06-30	90.00
6	Только в выходные	Скидка 10% в субботу и воскресенье	2025-06-01	2025-06-29	10.00
7	Приведи друга	Скидка 25% на заказ при регистрации друга	2025-06-01	2025-06-30	25.00
8	Сладкий бонус	Десерт в подарок при заказе от 1000₽	2025-06-07	2025-06-21	100.00
9	Будь первым	Скидка 30% на первый заказ	2025-06-01	2025-06-30	30.00
10	Летняя акция	Скидка 20% на все салаты и напитки	2025-06-01	2025-06-30	20.00
11	День рождения	Скидка 50% в день рождения клиента	2025-06-01	2025-12-31	50.00
\.


--
-- TOC entry 5048 (class 0 OID 17203)
-- Dependencies: 234
-- Data for Name: reviews; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.reviews (review_id, client_id, order_id, review_text, rating, review_date) FROM stdin;
1	1	1	Очень вкусно!	5	2024-05-03
2	2	2	Быстрая доставка, рекомендую.	4	2024-05-04
3	3	3	Быстрая доставка и вежливый курьер.	5	2025-06-04
4	4	4	Долго ждали заказ, но еда вкусная.	3	2025-06-04
5	5	5	Отличный сервис, всё горячее и свежее.	5	2025-06-05
6	6	6	Пицца была холодной, не понравилось.	2	2025-06-05
7	7	7	Нормально, но хотелось бы побольше соуса.	4	2025-06-06
8	8	8	Всё понравилось, буду заказывать ещё.	5	2025-06-06
9	9	9	Десерт вкусный, но напиток тёплый.	4	2025-06-07
10	10	10	Превосходно! Заказ пришёл за 25 минут.	5	2025-06-07
\.


--
-- TOC entry 5064 (class 0 OID 17265)
-- Dependencies: 250
-- Data for Name: status; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.status (status_id, description) FROM stdin;
1	Создан
2	В процессе
3	Завершен
4	Отменен
\.


--
-- TOC entry 5050 (class 0 OID 17210)
-- Dependencies: 236
-- Data for Name: suppliers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.suppliers (supplier_id, supplier_name, contact_phone, address) FROM stdin;
1	ООО Молочные продукты	79005556677	ул. Заводская, д. 12
2	ИП Фермер	79115554433	с. Верхнее, ул. Полевая, д. 3
3	ООО "ПродуктыПлюс"	79031234567	г. Москва, ул. Ленина, д. 5
4	ИП Смирнов А.А.	79161234567	г. Санкт-Петербург, пр. Мира, д. 12
5	ООО "Фермерские продукты"	79201234567	г. Казань, ул. Советская, д. 7
6	ИП Кузнецова Е.В.	\N	г. Екатеринбург, ул. Гагарина, д. 3
7	ООО "Сыры России"	79304567890	г. Новосибирск, ул. Ломоносова, д. 8
8	ИП Тихонов Н.К.	79405678901	\N
9	ООО "Молоко и Мёд"	79501234567	г. Самара, ул. Победы, д. 2
10	ИП Фролова И.И.	\N	\N
11	ООО "Овощной Рай"	79607894561	г. Краснодар, ул. Школьная, д. 10
12	ИП Белов С.С.	79709876543	г. Воронеж, ул. Центральная, д. 1
\.


--
-- TOC entry 5066 (class 0 OID 17273)
-- Dependencies: 252
-- Data for Name: units; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.units (unit_id, unit_name) FROM stdin;
3	Литр
1	Килограмм
2	Штука
\.


--
-- TOC entry 5044 (class 0 OID 17189)
-- Dependencies: 230
-- Data for Name: warehouses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.warehouses (warehouse_id, ingredient_id, supplier_id, quantity, unit_id) FROM stdin;
1	1	1	100	1
2	2	2	200	1
3	1	1	25	1
4	2	2	40	2
5	3	3	15	3
6	4	4	19	1
7	5	5	22	1
8	6	6	10	1
9	7	7	100	3
10	8	8	30	2
11	9	9	50	1
12	10	10	12	1
\.


--
-- TOC entry 5097 (class 0 OID 0)
-- Dependencies: 243
-- Name: cart_products_cart_product_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cart_products_cart_product_id_seq', 22, true);


--
-- TOC entry 5098 (class 0 OID 0)
-- Dependencies: 245
-- Name: carts_cart_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.carts_cart_id_seq', 12, true);


--
-- TOC entry 5099 (class 0 OID 0)
-- Dependencies: 227
-- Name: categories_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_category_id_seq', 8, true);


--
-- TOC entry 5100 (class 0 OID 0)
-- Dependencies: 217
-- Name: clients_client_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.clients_client_id_seq', 22, true);


--
-- TOC entry 5101 (class 0 OID 0)
-- Dependencies: 223
-- Name: deliveries_delivery_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.deliveries_delivery_id_seq', 12, true);


--
-- TOC entry 5102 (class 0 OID 0)
-- Dependencies: 241
-- Name: employees_employee_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employees_employee_id_seq', 12, true);


--
-- TOC entry 5103 (class 0 OID 0)
-- Dependencies: 255
-- Name: ingredients_ingredient_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ingredients_ingredient_id_seq', 13, true);


--
-- TOC entry 5104 (class 0 OID 0)
-- Dependencies: 231
-- Name: order_items_order_item_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_items_order_item_id_seq', 30, true);


--
-- TOC entry 5105 (class 0 OID 0)
-- Dependencies: 219
-- Name: orders_order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orders_order_id_seq', 34, true);


--
-- TOC entry 5106 (class 0 OID 0)
-- Dependencies: 247
-- Name: payment_method_payment_method_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_method_payment_method_id_seq', 3, true);


--
-- TOC entry 5107 (class 0 OID 0)
-- Dependencies: 221
-- Name: payments_payment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payments_payment_id_seq', 12, true);


--
-- TOC entry 5108 (class 0 OID 0)
-- Dependencies: 253
-- Name: product_ingredients_product_ingredient_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_ingredients_product_ingredient_id_seq', 14, true);


--
-- TOC entry 5109 (class 0 OID 0)
-- Dependencies: 225
-- Name: products_product_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.products_product_id_seq', 15, true);


--
-- TOC entry 5110 (class 0 OID 0)
-- Dependencies: 239
-- Name: promotion_products_promotion_product_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.promotion_products_promotion_product_id_seq', 31, true);


--
-- TOC entry 5111 (class 0 OID 0)
-- Dependencies: 237
-- Name: promotions_promotion_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.promotions_promotion_id_seq', 11, true);


--
-- TOC entry 5112 (class 0 OID 0)
-- Dependencies: 233
-- Name: reviews_review_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.reviews_review_id_seq', 12, true);


--
-- TOC entry 5113 (class 0 OID 0)
-- Dependencies: 249
-- Name: status_status_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.status_status_id_seq', 4, true);


--
-- TOC entry 5114 (class 0 OID 0)
-- Dependencies: 235
-- Name: suppliers_supplier_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.suppliers_supplier_id_seq', 12, true);


--
-- TOC entry 5115 (class 0 OID 0)
-- Dependencies: 251
-- Name: units_unit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.units_unit_id_seq', 2, true);


--
-- TOC entry 5116 (class 0 OID 0)
-- Dependencies: 229
-- Name: warehouses_warehouse_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.warehouses_warehouse_id_seq', 16, true);


--
-- TOC entry 4851 (class 2606 OID 17249)
-- Name: cart_products cart_products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart_products
    ADD CONSTRAINT cart_products_pkey PRIMARY KEY (cart_product_id);


--
-- TOC entry 4853 (class 2606 OID 17256)
-- Name: carts carts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carts
    ADD CONSTRAINT carts_pkey PRIMARY KEY (cart_id);


--
-- TOC entry 4833 (class 2606 OID 17187)
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (category_id);


--
-- TOC entry 4821 (class 2606 OID 17145)
-- Name: clients clients_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clients
    ADD CONSTRAINT clients_email_key UNIQUE (email);


--
-- TOC entry 4823 (class 2606 OID 17143)
-- Name: clients clients_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clients
    ADD CONSTRAINT clients_pkey PRIMARY KEY (client_id);


--
-- TOC entry 4829 (class 2606 OID 17173)
-- Name: deliveries deliveries_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deliveries
    ADD CONSTRAINT deliveries_pkey PRIMARY KEY (delivery_id);


--
-- TOC entry 4847 (class 2606 OID 17242)
-- Name: employees employees_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_pkey PRIMARY KEY (employee_id);


--
-- TOC entry 4849 (class 2606 OID 17412)
-- Name: employees employees_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_username_key UNIQUE (username);


--
-- TOC entry 4863 (class 2606 OID 17292)
-- Name: ingredients ingredients_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ingredients
    ADD CONSTRAINT ingredients_pkey PRIMARY KEY (ingredient_id);


--
-- TOC entry 4837 (class 2606 OID 17201)
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (order_item_id);


--
-- TOC entry 4825 (class 2606 OID 17159)
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (order_id);


--
-- TOC entry 4855 (class 2606 OID 17263)
-- Name: payment_method payment_method_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_method
    ADD CONSTRAINT payment_method_pkey PRIMARY KEY (payment_method_id);


--
-- TOC entry 4827 (class 2606 OID 17166)
-- Name: payments payments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_pkey PRIMARY KEY (payment_id);


--
-- TOC entry 4861 (class 2606 OID 17285)
-- Name: product_ingredients product_ingredients_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_ingredients
    ADD CONSTRAINT product_ingredients_pkey PRIMARY KEY (product_ingredient_id);


--
-- TOC entry 4831 (class 2606 OID 17180)
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (product_id);


--
-- TOC entry 4845 (class 2606 OID 17233)
-- Name: promotion_products promotion_products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.promotion_products
    ADD CONSTRAINT promotion_products_pkey PRIMARY KEY (promotion_product_id);


--
-- TOC entry 4843 (class 2606 OID 17226)
-- Name: promotions promotions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.promotions
    ADD CONSTRAINT promotions_pkey PRIMARY KEY (promotion_id);


--
-- TOC entry 4839 (class 2606 OID 17208)
-- Name: reviews reviews_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_pkey PRIMARY KEY (review_id);


--
-- TOC entry 4857 (class 2606 OID 17270)
-- Name: status status_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.status
    ADD CONSTRAINT status_pkey PRIMARY KEY (status_id);


--
-- TOC entry 4841 (class 2606 OID 17217)
-- Name: suppliers suppliers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_pkey PRIMARY KEY (supplier_id);


--
-- TOC entry 4859 (class 2606 OID 17278)
-- Name: units units_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.units
    ADD CONSTRAINT units_pkey PRIMARY KEY (unit_id);


--
-- TOC entry 4835 (class 2606 OID 17194)
-- Name: warehouses warehouses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.warehouses
    ADD CONSTRAINT warehouses_pkey PRIMARY KEY (warehouse_id);


--
-- TOC entry 4881 (class 2606 OID 17378)
-- Name: cart_products fk_cart_products_cart; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart_products
    ADD CONSTRAINT fk_cart_products_cart FOREIGN KEY (cart_id) REFERENCES public.carts(cart_id);


--
-- TOC entry 4882 (class 2606 OID 17383)
-- Name: cart_products fk_cart_products_product; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart_products
    ADD CONSTRAINT fk_cart_products_product FOREIGN KEY (product_id) REFERENCES public.products(product_id);


--
-- TOC entry 4883 (class 2606 OID 17388)
-- Name: carts fk_carts_client; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carts
    ADD CONSTRAINT fk_carts_client FOREIGN KEY (client_id) REFERENCES public.clients(client_id);


--
-- TOC entry 4870 (class 2606 OID 17323)
-- Name: deliveries fk_deliveries_status; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deliveries
    ADD CONSTRAINT fk_deliveries_status FOREIGN KEY (status_id) REFERENCES public.status(status_id);


--
-- TOC entry 4875 (class 2606 OID 17348)
-- Name: order_items fk_order_items_order; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES public.orders(order_id);


--
-- TOC entry 4876 (class 2606 OID 17353)
-- Name: order_items fk_order_items_product; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES public.products(product_id);


--
-- TOC entry 4864 (class 2606 OID 17298)
-- Name: orders fk_orders_client; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT fk_orders_client FOREIGN KEY (client_id) REFERENCES public.clients(client_id);


--
-- TOC entry 4865 (class 2606 OID 17303)
-- Name: orders fk_orders_delivery; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT fk_orders_delivery FOREIGN KEY (delivery_id) REFERENCES public.deliveries(delivery_id);


--
-- TOC entry 4866 (class 2606 OID 17313)
-- Name: orders fk_orders_employee; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT fk_orders_employee FOREIGN KEY (employee_id) REFERENCES public.employees(employee_id);


--
-- TOC entry 4867 (class 2606 OID 17308)
-- Name: orders fk_orders_payment; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT fk_orders_payment FOREIGN KEY (payment_id) REFERENCES public.payments(payment_id);


--
-- TOC entry 4868 (class 2606 OID 17293)
-- Name: orders fk_orders_status; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT fk_orders_status FOREIGN KEY (status_id) REFERENCES public.status(status_id);


--
-- TOC entry 4869 (class 2606 OID 17318)
-- Name: payments fk_payments_method; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT fk_payments_method FOREIGN KEY (payment_method_id) REFERENCES public.payment_method(payment_method_id);


--
-- TOC entry 4884 (class 2606 OID 17393)
-- Name: product_ingredients fk_product_ingredients_ingredient; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_ingredients
    ADD CONSTRAINT fk_product_ingredients_ingredient FOREIGN KEY (ingredient_id) REFERENCES public.ingredients(ingredient_id);


--
-- TOC entry 4885 (class 2606 OID 17398)
-- Name: product_ingredients fk_product_ingredients_product; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_ingredients
    ADD CONSTRAINT fk_product_ingredients_product FOREIGN KEY (product_id) REFERENCES public.products(product_id);


--
-- TOC entry 4871 (class 2606 OID 17328)
-- Name: products fk_products_category; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES public.categories(category_id);


--
-- TOC entry 4879 (class 2606 OID 17373)
-- Name: promotion_products fk_promotion_products_product; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.promotion_products
    ADD CONSTRAINT fk_promotion_products_product FOREIGN KEY (product_id) REFERENCES public.products(product_id);


--
-- TOC entry 4880 (class 2606 OID 17368)
-- Name: promotion_products fk_promotion_products_promotion; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.promotion_products
    ADD CONSTRAINT fk_promotion_products_promotion FOREIGN KEY (promotion_id) REFERENCES public.promotions(promotion_id);


--
-- TOC entry 4877 (class 2606 OID 17358)
-- Name: reviews fk_reviews_client; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT fk_reviews_client FOREIGN KEY (client_id) REFERENCES public.clients(client_id);


--
-- TOC entry 4878 (class 2606 OID 17363)
-- Name: reviews fk_reviews_order; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT fk_reviews_order FOREIGN KEY (order_id) REFERENCES public.orders(order_id);


--
-- TOC entry 4872 (class 2606 OID 17333)
-- Name: warehouses fk_warehouses_ingredient; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.warehouses
    ADD CONSTRAINT fk_warehouses_ingredient FOREIGN KEY (ingredient_id) REFERENCES public.ingredients(ingredient_id);


--
-- TOC entry 4873 (class 2606 OID 17338)
-- Name: warehouses fk_warehouses_supplier; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.warehouses
    ADD CONSTRAINT fk_warehouses_supplier FOREIGN KEY (supplier_id) REFERENCES public.suppliers(supplier_id);


--
-- TOC entry 4874 (class 2606 OID 17343)
-- Name: warehouses fk_warehouses_unit; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.warehouses
    ADD CONSTRAINT fk_warehouses_unit FOREIGN KEY (unit_id) REFERENCES public.units(unit_id);


--
-- TOC entry 5076 (class 0 OID 0)
-- Dependencies: 5
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: postgres
--

REVOKE USAGE ON SCHEMA public FROM PUBLIC;


-- Completed on 2026-01-22 15:14:53

--
-- PostgreSQL database dump complete
--

