-- СХЕМЫ
CREATE SCHEMA IF NOT EXISTS postgresql.stg;
CREATE SCHEMA IF NOT EXISTS postgresql.dds;

-- ПЕРЕГРУЗКА ДАННЫХ tpch.tiny - PostgreSQL (схема stg)
DROP TABLE IF EXISTS postgresql.stg.region;
DROP TABLE IF EXISTS postgresql.stg.nation;
DROP TABLE IF EXISTS postgresql.stg.customer;
DROP TABLE IF EXISTS postgresql.stg.supplier;
DROP TABLE IF EXISTS postgresql.stg.part;
DROP TABLE IF EXISTS postgresql.stg.partsupp;
DROP TABLE IF EXISTS postgresql.stg.orders;
DROP TABLE IF EXISTS postgresql.stg.lineitem;

CREATE TABLE postgresql.stg.region   AS SELECT * FROM tpch.tiny.region;
CREATE TABLE postgresql.stg.nation   AS SELECT * FROM tpch.tiny.nation;
CREATE TABLE postgresql.stg.customer AS SELECT * FROM tpch.tiny.customer;
CREATE TABLE postgresql.stg.supplier AS SELECT * FROM tpch.tiny.supplier;
CREATE TABLE postgresql.stg.part     AS SELECT * FROM tpch.tiny.part;
CREATE TABLE postgresql.stg.partsupp AS SELECT * FROM tpch.tiny.partsupp;
CREATE TABLE postgresql.stg.orders   AS SELECT * FROM tpch.tiny.orders;
CREATE TABLE postgresql.stg.lineitem AS SELECT * FROM tpch.tiny.lineitem;

-- ХАБЫ
CREATE TABLE IF NOT EXISTS postgresql.dds.hub_region (
    hk_region      varchar(32)  NOT NULL,
    region_key     bigint       NOT NULL,
    load_dts       timestamp(3) NOT NULL,
    record_source  varchar      NOT NULL
);

CREATE TABLE IF NOT EXISTS postgresql.dds.hub_nation (
    hk_nation      varchar(32)  NOT NULL,
    nation_key     bigint       NOT NULL,
    load_dts       timestamp(3) NOT NULL,
    record_source  varchar      NOT NULL
);

CREATE TABLE IF NOT EXISTS postgresql.dds.hub_customer (
    hk_customer    varchar(32)  NOT NULL,
    customer_key   bigint       NOT NULL,
    load_dts       timestamp(3) NOT NULL,
    record_source  varchar      NOT NULL
);

CREATE TABLE IF NOT EXISTS postgresql.dds.hub_supplier (
    hk_supplier    varchar(32)  NOT NULL,
    supplier_key   bigint       NOT NULL,
    load_dts       timestamp(3) NOT NULL,
    record_source  varchar      NOT NULL
);

CREATE TABLE IF NOT EXISTS postgresql.dds.hub_part (
    hk_part        varchar(32)  NOT NULL,
    part_key       bigint       NOT NULL,
    load_dts       timestamp(3) NOT NULL,
    record_source  varchar      NOT NULL
);

CREATE TABLE IF NOT EXISTS postgresql.dds.hub_order (
    hk_order       varchar(32)  NOT NULL,
    order_key      bigint       NOT NULL,
    load_dts       timestamp(3) NOT NULL,
    record_source  varchar      NOT NULL
);

-- ЛИНКИ
CREATE TABLE IF NOT EXISTS postgresql.dds.lnk_nation_region (
    hk_nation_region varchar(32)  NOT NULL,
    hk_nation        varchar(32)  NOT NULL,
    hk_region        varchar(32)  NOT NULL,
    load_dts         timestamp(3) NOT NULL,
    record_source    varchar      NOT NULL
);

CREATE TABLE IF NOT EXISTS postgresql.dds.lnk_customer_nation (
    hk_customer_nation varchar(32)  NOT NULL,
    hk_customer        varchar(32)  NOT NULL,
    hk_nation          varchar(32)  NOT NULL,
    load_dts           timestamp(3) NOT NULL,
    record_source      varchar      NOT NULL
);

CREATE TABLE IF NOT EXISTS postgresql.dds.lnk_supplier_nation (
    hk_supplier_nation varchar(32)  NOT NULL,
    hk_supplier        varchar(32)  NOT NULL,
    hk_nation          varchar(32)  NOT NULL,
    load_dts           timestamp(3) NOT NULL,
    record_source      varchar      NOT NULL
);

CREATE TABLE IF NOT EXISTS postgresql.dds.lnk_order_customer (
    hk_order_customer varchar(32)  NOT NULL,
    hk_order          varchar(32)  NOT NULL,
    hk_customer       varchar(32)  NOT NULL,
    load_dts          timestamp(3) NOT NULL,
    record_source     varchar      NOT NULL
);

CREATE TABLE IF NOT EXISTS postgresql.dds.lnk_partsupp (
    hk_partsupp    varchar(32)  NOT NULL,
    hk_part        varchar(32)  NOT NULL,
    hk_supplier    varchar(32)  NOT NULL,
    load_dts       timestamp(3) NOT NULL,
    record_source  varchar      NOT NULL
);

CREATE TABLE IF NOT EXISTS postgresql.dds.lnk_lineitem (
    hk_lineitem    varchar(32)  NOT NULL,
    hk_order       varchar(32)  NOT NULL,
    hk_part        varchar(32)  NOT NULL,
    hk_supplier    varchar(32)  NOT NULL,
    line_number    integer      NOT NULL,
    load_dts       timestamp(3) NOT NULL,
    record_source  varchar      NOT NULL
);

-- САТЕЛЛИТЫ
CREATE TABLE IF NOT EXISTS postgresql.dds.sat_region (
    hk_region      varchar(32)  NOT NULL,
    load_dts       timestamp(3) NOT NULL,
    hashdiff       varchar(32)  NOT NULL,
    name           varchar,
    comment        varchar,
    record_source  varchar      NOT NULL
);

CREATE TABLE IF NOT EXISTS postgresql.dds.sat_nation (
    hk_nation      varchar(32)  NOT NULL,
    load_dts       timestamp(3) NOT NULL,
    hashdiff       varchar(32)  NOT NULL,
    name           varchar,
    comment        varchar,
    record_source  varchar      NOT NULL
);

CREATE TABLE IF NOT EXISTS postgresql.dds.sat_customer (
    hk_customer    varchar(32)  NOT NULL,
    load_dts       timestamp(3) NOT NULL,
    hashdiff       varchar(32)  NOT NULL,
    name           varchar,
    address        varchar,
    phone          varchar,
    acctbal        decimal(15,2),
    mktsegment     varchar,
    comment        varchar,
    record_source  varchar      NOT NULL
);

CREATE TABLE IF NOT EXISTS postgresql.dds.sat_supplier (
    hk_supplier    varchar(32)  NOT NULL,
    load_dts       timestamp(3) NOT NULL,
    hashdiff       varchar(32)  NOT NULL,
    name           varchar,
    address        varchar,
    phone          varchar,
    acctbal        decimal(15,2),
    comment        varchar,
    record_source  varchar      NOT NULL
);

CREATE TABLE IF NOT EXISTS postgresql.dds.sat_part (
    hk_part        varchar(32)  NOT NULL,
    load_dts       timestamp(3) NOT NULL,
    hashdiff       varchar(32)  NOT NULL,
    name           varchar,
    mfgr           varchar,
    brand          varchar,
    type           varchar,
    size           integer,
    container      varchar,
    retailprice    decimal(15,2),
    comment        varchar,
    record_source  varchar      NOT NULL
);

CREATE TABLE IF NOT EXISTS postgresql.dds.sat_order (
    hk_order       varchar(32)  NOT NULL,
    load_dts       timestamp(3) NOT NULL,
    hashdiff       varchar(32)  NOT NULL,
    orderstatus    varchar,
    totalprice     decimal(15,2),
    orderdate      date,
    orderpriority  varchar,
    clerk          varchar,
    shippriority   integer,
    comment        varchar,
    record_source  varchar      NOT NULL
);

CREATE TABLE IF NOT EXISTS postgresql.dds.sat_partsupp (
    hk_partsupp    varchar(32)  NOT NULL,
    load_dts       timestamp(3) NOT NULL,
    hashdiff       varchar(32)  NOT NULL,
    availqty       integer,
    supplycost     decimal(15,2),
    comment        varchar,
    record_source  varchar      NOT NULL
);

CREATE TABLE IF NOT EXISTS postgresql.dds.sat_lineitem (
    hk_lineitem    varchar(32)  NOT NULL,
    load_dts       timestamp(3) NOT NULL,
    hashdiff       varchar(32)  NOT NULL,
    quantity       decimal(15,2),
    extendedprice  decimal(15,2),
    discount       decimal(15,2),
    tax            decimal(15,2),
    returnflag     varchar,
    linestatus     varchar,
    shipdate       date,
    commitdate     date,
    receiptdate    date,
    shipinstruct   varchar,
    shipmode       varchar,
    comment        varchar,
    record_source  varchar      NOT NULL
);
-- ---------- ХАБЫ ----------
INSERT INTO postgresql.dds.hub_region (hk_region, region_key, load_dts, record_source)
SELECT DISTINCT
    to_hex(md5(to_utf8(CAST(r.regionkey AS varchar)))),
    r.regionkey,
    CAST(current_timestamp AS timestamp(3)),
    'tpch.tiny.region'
FROM postgresql.stg.region r
LEFT JOIN postgresql.dds.hub_region h ON h.region_key = r.regionkey
WHERE h.hk_region IS NULL;

INSERT INTO postgresql.dds.hub_nation (hk_nation, nation_key, load_dts, record_source)
SELECT DISTINCT
    to_hex(md5(to_utf8(CAST(n.nationkey AS varchar)))),
    n.nationkey,
    CAST(current_timestamp AS timestamp(3)),
    'tpch.tiny.nation'
FROM postgresql.stg.nation n
LEFT JOIN postgresql.dds.hub_nation h ON h.nation_key = n.nationkey
WHERE h.hk_nation IS NULL;

INSERT INTO postgresql.dds.hub_supplier (hk_supplier, supplier_key, load_dts, record_source)
SELECT DISTINCT
    to_hex(md5(to_utf8(CAST(s.suppkey AS varchar)))),
    s.suppkey,
    CAST(current_timestamp AS timestamp(3)),
    'tpch.tiny.supplier'
FROM postgresql.stg.supplier s
LEFT JOIN postgresql.dds.hub_supplier h ON h.supplier_key = s.suppkey
WHERE h.hk_supplier IS NULL;

INSERT INTO postgresql.dds.hub_part (hk_part, part_key, load_dts, record_source)
SELECT DISTINCT
    to_hex(md5(to_utf8(CAST(p.partkey AS varchar)))),
    p.partkey,
    CAST(current_timestamp AS timestamp(3)),
    'tpch.tiny.part'
FROM postgresql.stg.part p
LEFT JOIN postgresql.dds.hub_part h ON h.part_key = p.partkey
WHERE h.hk_part IS NULL;

INSERT INTO postgresql.dds.hub_customer (hk_customer, customer_key, load_dts, record_source)
SELECT DISTINCT
    to_hex(md5(to_utf8(CAST(c.custkey AS varchar)))),
    c.custkey,
    CAST(current_timestamp AS timestamp(3)),
    'tpch.tiny.customer'
FROM postgresql.stg.customer c
LEFT JOIN postgresql.dds.hub_customer h ON h.customer_key = c.custkey
WHERE h.hk_customer IS NULL;

INSERT INTO postgresql.dds.hub_order (hk_order, order_key, load_dts, record_source)
SELECT DISTINCT
    to_hex(md5(to_utf8(CAST(o.orderkey AS varchar)))),
    o.orderkey,
    CAST(current_timestamp AS timestamp(3)),
    'tpch.tiny.orders'
FROM postgresql.stg.orders o
LEFT JOIN postgresql.dds.hub_order h ON h.order_key = o.orderkey
WHERE h.hk_order IS NULL;

-- ---------- ЛИНКИ ----------
INSERT INTO postgresql.dds.lnk_nation_region (hk_nation_region, hk_nation, hk_region, load_dts, record_source)
SELECT src.hk_nation_region, src.hk_nation, src.hk_region,
       CAST(current_timestamp AS timestamp(3)), 'tpch.tiny.nation'
FROM (
    SELECT DISTINCT
        to_hex(md5(to_utf8(CAST(n.nationkey AS varchar) || '|' || CAST(n.regionkey AS varchar)))) AS hk_nation_region,
        to_hex(md5(to_utf8(CAST(n.nationkey AS varchar)))) AS hk_nation,
        to_hex(md5(to_utf8(CAST(n.regionkey AS varchar)))) AS hk_region
    FROM postgresql.stg.nation n
) src
LEFT JOIN postgresql.dds.lnk_nation_region l ON l.hk_nation_region = src.hk_nation_region
WHERE l.hk_nation_region IS NULL;

INSERT INTO postgresql.dds.lnk_supplier_nation (hk_supplier_nation, hk_supplier, hk_nation, load_dts, record_source)
SELECT src.hk_supplier_nation, src.hk_supplier, src.hk_nation,
       CAST(current_timestamp AS timestamp(3)), 'tpch.tiny.supplier'
FROM (
    SELECT DISTINCT
        to_hex(md5(to_utf8(CAST(s.suppkey AS varchar) || '|' || CAST(s.nationkey AS varchar)))) AS hk_supplier_nation,
        to_hex(md5(to_utf8(CAST(s.suppkey AS varchar)))) AS hk_supplier,
        to_hex(md5(to_utf8(CAST(s.nationkey AS varchar)))) AS hk_nation
    FROM postgresql.stg.supplier s
) src
LEFT JOIN postgresql.dds.lnk_supplier_nation l ON l.hk_supplier_nation = src.hk_supplier_nation
WHERE l.hk_supplier_nation IS NULL;

INSERT INTO postgresql.dds.lnk_customer_nation (hk_customer_nation, hk_customer, hk_nation, load_dts, record_source)
SELECT src.hk_customer_nation, src.hk_customer, src.hk_nation,
       CAST(current_timestamp AS timestamp(3)), 'tpch.tiny.customer'
FROM (
    SELECT DISTINCT
        to_hex(md5(to_utf8(CAST(c.custkey AS varchar) || '|' || CAST(c.nationkey AS varchar)))) AS hk_customer_nation,
        to_hex(md5(to_utf8(CAST(c.custkey AS varchar)))) AS hk_customer,
        to_hex(md5(to_utf8(CAST(c.nationkey AS varchar)))) AS hk_nation
    FROM postgresql.stg.customer c
) src
LEFT JOIN postgresql.dds.lnk_customer_nation l ON l.hk_customer_nation = src.hk_customer_nation
WHERE l.hk_customer_nation IS NULL;

INSERT INTO postgresql.dds.lnk_order_customer (hk_order_customer, hk_order, hk_customer, load_dts, record_source)
SELECT src.hk_order_customer, src.hk_order, src.hk_customer,
       CAST(current_timestamp AS timestamp(3)), 'tpch.tiny.orders'
FROM (
    SELECT DISTINCT
        to_hex(md5(to_utf8(CAST(o.orderkey AS varchar) || '|' || CAST(o.custkey AS varchar)))) AS hk_order_customer,
        to_hex(md5(to_utf8(CAST(o.orderkey AS varchar)))) AS hk_order,
        to_hex(md5(to_utf8(CAST(o.custkey AS varchar)))) AS hk_customer
    FROM postgresql.stg.orders o
) src
LEFT JOIN postgresql.dds.lnk_order_customer l ON l.hk_order_customer = src.hk_order_customer
WHERE l.hk_order_customer IS NULL;

INSERT INTO postgresql.dds.lnk_partsupp (hk_partsupp, hk_part, hk_supplier, load_dts, record_source)
SELECT src.hk_partsupp, src.hk_part, src.hk_supplier,
       CAST(current_timestamp AS timestamp(3)), 'tpch.tiny.partsupp'
FROM (
    SELECT DISTINCT
        to_hex(md5(to_utf8(CAST(ps.partkey AS varchar) || '|' || CAST(ps.suppkey AS varchar)))) AS hk_partsupp,
        to_hex(md5(to_utf8(CAST(ps.partkey AS varchar)))) AS hk_part,
        to_hex(md5(to_utf8(CAST(ps.suppkey AS varchar)))) AS hk_supplier
    FROM postgresql.stg.partsupp ps
) src
LEFT JOIN postgresql.dds.lnk_partsupp l ON l.hk_partsupp = src.hk_partsupp
WHERE l.hk_partsupp IS NULL;

INSERT INTO postgresql.dds.lnk_lineitem (hk_lineitem, hk_order, hk_part, hk_supplier, line_number, load_dts, record_source)
SELECT src.hk_lineitem, src.hk_order, src.hk_part, src.hk_supplier, src.line_number,
       CAST(current_timestamp AS timestamp(3)), 'tpch.tiny.lineitem'
FROM (
    SELECT DISTINCT
        to_hex(md5(to_utf8(
            CAST(li.orderkey AS varchar) || '|' || CAST(li.partkey AS varchar) || '|' ||
            CAST(li.suppkey AS varchar) || '|' || CAST(li.linenumber AS varchar)
        ))) AS hk_lineitem,
        to_hex(md5(to_utf8(CAST(li.orderkey AS varchar)))) AS hk_order,
        to_hex(md5(to_utf8(CAST(li.partkey AS varchar)))) AS hk_part,
        to_hex(md5(to_utf8(CAST(li.suppkey AS varchar)))) AS hk_supplier,
        CAST(li.linenumber AS integer) AS line_number
    FROM postgresql.stg.lineitem li
) src
LEFT JOIN postgresql.dds.lnk_lineitem l ON l.hk_lineitem = src.hk_lineitem
WHERE l.hk_lineitem IS NULL;

-- ---------- САТЕЛЛИТЫ ----------
INSERT INTO postgresql.dds.sat_region (hk_region, load_dts, hashdiff, name, comment, record_source)
WITH src AS (
    SELECT
        to_hex(md5(to_utf8(CAST(r.regionkey AS varchar)))) AS hk_region,
        r.name,
        r.comment
    FROM postgresql.stg.region r
),
src_hd AS (
    SELECT src.*,
           to_hex(md5(to_utf8(coalesce(name, '') || '|' || coalesce(comment, '')))) AS hashdiff
    FROM src
),
last_sat AS (
    SELECT hk_region, hashdiff
    FROM (
        SELECT hk_region, hashdiff,
               row_number() OVER (PARTITION BY hk_region ORDER BY load_dts DESC) AS rn
        FROM postgresql.dds.sat_region
    ) t
    WHERE rn = 1
)
SELECT s.hk_region, CAST(current_timestamp AS timestamp(3)), s.hashdiff,
       s.name, s.comment, 'tpch.tiny.region'
FROM src_hd s
LEFT JOIN last_sat l ON l.hk_region = s.hk_region
WHERE l.hk_region IS NULL OR l.hashdiff <> s.hashdiff;

INSERT INTO postgresql.dds.sat_nation (hk_nation, load_dts, hashdiff, name, comment, record_source)
WITH src AS (
    SELECT
        to_hex(md5(to_utf8(CAST(n.nationkey AS varchar)))) AS hk_nation,
        n.name,
        n.comment
    FROM postgresql.stg.nation n
),
src_hd AS (
    SELECT src.*,
           to_hex(md5(to_utf8(coalesce(name, '') || '|' || coalesce(comment, '')))) AS hashdiff
    FROM src
),
last_sat AS (
    SELECT hk_nation, hashdiff
    FROM (
        SELECT hk_nation, hashdiff,
               row_number() OVER (PARTITION BY hk_nation ORDER BY load_dts DESC) AS rn
        FROM postgresql.dds.sat_nation
    ) t
    WHERE rn = 1
)
SELECT s.hk_nation, CAST(current_timestamp AS timestamp(3)), s.hashdiff,
       s.name, s.comment, 'tpch.tiny.nation'
FROM src_hd s
LEFT JOIN last_sat l ON l.hk_nation = s.hk_nation
WHERE l.hk_nation IS NULL OR l.hashdiff <> s.hashdiff;

INSERT INTO postgresql.dds.sat_supplier (hk_supplier, load_dts, hashdiff, name, address, phone, acctbal, comment, record_source)
WITH src AS (
    SELECT
        to_hex(md5(to_utf8(CAST(s.suppkey AS varchar)))) AS hk_supplier,
        s.name,
        s.address,
        s.phone,
        CAST(s.acctbal AS decimal(15,2)) AS acctbal,
        s.comment
    FROM postgresql.stg.supplier s
),
src_hd AS (
    SELECT src.*,
           to_hex(md5(to_utf8(
               coalesce(name, '') || '|' || coalesce(address, '') || '|' || coalesce(phone, '') || '|' ||
               coalesce(CAST(acctbal AS varchar), '') || '|' || coalesce(comment, '')
           ))) AS hashdiff
    FROM src
),
last_sat AS (
    SELECT hk_supplier, hashdiff
    FROM (
        SELECT hk_supplier, hashdiff,
               row_number() OVER (PARTITION BY hk_supplier ORDER BY load_dts DESC) AS rn
        FROM postgresql.dds.sat_supplier
    ) t
    WHERE rn = 1
)
SELECT s.hk_supplier, CAST(current_timestamp AS timestamp(3)), s.hashdiff,
       s.name, s.address, s.phone, s.acctbal, s.comment, 'tpch.tiny.supplier'
FROM src_hd s
LEFT JOIN last_sat l ON l.hk_supplier = s.hk_supplier
WHERE l.hk_supplier IS NULL OR l.hashdiff <> s.hashdiff;

INSERT INTO postgresql.dds.sat_part (hk_part, load_dts, hashdiff, name, mfgr, brand, type, size, container, retailprice, comment, record_source)
WITH src AS (
    SELECT
        to_hex(md5(to_utf8(CAST(p.partkey AS varchar)))) AS hk_part,
        p.name,
        p.mfgr,
        p.brand,
        p.type,
        CAST(p.size AS integer) AS size,
        p.container,
        CAST(p.retailprice AS decimal(15,2)) AS retailprice,
        p.comment
    FROM postgresql.stg.part p
),
src_hd AS (
    SELECT src.*,
           to_hex(md5(to_utf8(
               coalesce(name, '') || '|' || coalesce(mfgr, '') || '|' || coalesce(brand, '') || '|' ||
               coalesce(type, '') || '|' || coalesce(CAST(size AS varchar), '') || '|' ||
               coalesce(container, '') || '|' || coalesce(CAST(retailprice AS varchar), '') || '|' ||
               coalesce(comment, '')
           ))) AS hashdiff
    FROM src
),
last_sat AS (
    SELECT hk_part, hashdiff
    FROM (
        SELECT hk_part, hashdiff,
               row_number() OVER (PARTITION BY hk_part ORDER BY load_dts DESC) AS rn
        FROM postgresql.dds.sat_part
    ) t
    WHERE rn = 1
)
SELECT s.hk_part, CAST(current_timestamp AS timestamp(3)), s.hashdiff,
       s.name, s.mfgr, s.brand, s.type, s.size, s.container, s.retailprice, s.comment, 'tpch.tiny.part'
FROM src_hd s
LEFT JOIN last_sat l ON l.hk_part = s.hk_part
WHERE l.hk_part IS NULL OR l.hashdiff <> s.hashdiff;

INSERT INTO postgresql.dds.sat_partsupp (hk_partsupp, load_dts, hashdiff, availqty, supplycost, comment, record_source)
WITH src AS (
    SELECT
        to_hex(md5(to_utf8(CAST(ps.partkey AS varchar) || '|' || CAST(ps.suppkey AS varchar)))) AS hk_partsupp,
        CAST(ps.availqty AS integer) AS availqty,
        CAST(ps.supplycost AS decimal(15,2)) AS supplycost,
        ps.comment
    FROM postgresql.stg.partsupp ps
),
src_hd AS (
    SELECT src.*,
           to_hex(md5(to_utf8(
               coalesce(CAST(availqty AS varchar), '') || '|' ||
               coalesce(CAST(supplycost AS varchar), '') || '|' || coalesce(comment, '')
           ))) AS hashdiff
    FROM src
),
last_sat AS (
    SELECT hk_partsupp, hashdiff
    FROM (
        SELECT hk_partsupp, hashdiff,
               row_number() OVER (PARTITION BY hk_partsupp ORDER BY load_dts DESC) AS rn
        FROM postgresql.dds.sat_partsupp
    ) t
    WHERE rn = 1
)
SELECT s.hk_partsupp, CAST(current_timestamp AS timestamp(3)), s.hashdiff,
       s.availqty, s.supplycost, s.comment, 'tpch.tiny.partsupp'
FROM src_hd s
LEFT JOIN last_sat l ON l.hk_partsupp = s.hk_partsupp
WHERE l.hk_partsupp IS NULL OR l.hashdiff <> s.hashdiff;

INSERT INTO postgresql.dds.sat_customer (hk_customer, load_dts, hashdiff, name, address, phone, acctbal, mktsegment, comment, record_source)
WITH src AS (
    SELECT
        to_hex(md5(to_utf8(CAST(c.custkey AS varchar)))) AS hk_customer,
        c.name,
        c.address,
        c.phone,
        CAST(c.acctbal AS decimal(15,2)) AS acctbal,
        c.mktsegment,
        c.comment
    FROM postgresql.stg.customer c
),
src_hd AS (
    SELECT src.*,
           to_hex(md5(to_utf8(
               coalesce(name, '') || '|' || coalesce(address, '') || '|' || coalesce(phone, '') || '|' ||
               coalesce(CAST(acctbal AS varchar), '') || '|' || coalesce(mktsegment, '') || '|' ||
               coalesce(comment, '')
           ))) AS hashdiff
    FROM src
),
last_sat AS (
    SELECT hk_customer, hashdiff
    FROM (
        SELECT hk_customer, hashdiff,
               row_number() OVER (PARTITION BY hk_customer ORDER BY load_dts DESC) AS rn
        FROM postgresql.dds.sat_customer
    ) t
    WHERE rn = 1
)
SELECT s.hk_customer, CAST(current_timestamp AS timestamp(3)), s.hashdiff,
       s.name, s.address, s.phone, s.acctbal, s.mktsegment, s.comment, 'tpch.tiny.customer'
FROM src_hd s
LEFT JOIN last_sat l ON l.hk_customer = s.hk_customer
WHERE l.hk_customer IS NULL OR l.hashdiff <> s.hashdiff;

INSERT INTO postgresql.dds.sat_order (hk_order, load_dts, hashdiff, orderstatus, totalprice, orderdate, orderpriority, clerk, shippriority, comment, record_source)
WITH src AS (
    SELECT
        to_hex(md5(to_utf8(CAST(o.orderkey AS varchar)))) AS hk_order,
        o.orderstatus,
        CAST(o.totalprice AS decimal(15,2)) AS totalprice,
        o.orderdate,
        o.orderpriority,
        o.clerk,
        CAST(o.shippriority AS integer) AS shippriority,
        o.comment
    FROM postgresql.stg.orders o
),
src_hd AS (
    SELECT src.*,
           to_hex(md5(to_utf8(
               coalesce(orderstatus, '') || '|' || coalesce(CAST(totalprice AS varchar), '') || '|' ||
               coalesce(CAST(orderdate AS varchar), '') || '|' || coalesce(orderpriority, '') || '|' ||
               coalesce(clerk, '') || '|' || coalesce(CAST(shippriority AS varchar), '') || '|' ||
               coalesce(comment, '')
           ))) AS hashdiff
    FROM src
),
last_sat AS (
    SELECT hk_order, hashdiff
    FROM (
        SELECT hk_order, hashdiff,
               row_number() OVER (PARTITION BY hk_order ORDER BY load_dts DESC) AS rn
        FROM postgresql.dds.sat_order
    ) t
    WHERE rn = 1
)
SELECT s.hk_order, CAST(current_timestamp AS timestamp(3)), s.hashdiff,
       s.orderstatus, s.totalprice, s.orderdate, s.orderpriority, s.clerk, s.shippriority, s.comment,
       'tpch.tiny.orders'
FROM src_hd s
LEFT JOIN last_sat l ON l.hk_order = s.hk_order
WHERE l.hk_order IS NULL OR l.hashdiff <> s.hashdiff;

INSERT INTO postgresql.dds.sat_lineitem (hk_lineitem, load_dts, hashdiff, quantity, extendedprice, discount, tax, returnflag, linestatus, shipdate, commitdate, receiptdate, shipinstruct, shipmode, comment, record_source)
WITH src AS (
    SELECT
        to_hex(md5(to_utf8(
            CAST(li.orderkey AS varchar) || '|' || CAST(li.partkey AS varchar) || '|' ||
            CAST(li.suppkey AS varchar) || '|' || CAST(li.linenumber AS varchar)
        ))) AS hk_lineitem,
        CAST(li.quantity AS decimal(15,2)) AS quantity,
        CAST(li.extendedprice AS decimal(15,2)) AS extendedprice,
        CAST(li.discount AS decimal(15,2)) AS discount,
        CAST(li.tax AS decimal(15,2)) AS tax,
        li.returnflag,
        li.linestatus,
        li.shipdate,
        li.commitdate,
        li.receiptdate,
        li.shipinstruct,
        li.shipmode,
        li.comment
    FROM postgresql.stg.lineitem li
),
src_hd AS (
    SELECT src.*,
           to_hex(md5(to_utf8(
               coalesce(CAST(quantity AS varchar), '') || '|' || coalesce(CAST(extendedprice AS varchar), '') || '|' ||
               coalesce(CAST(discount AS varchar), '') || '|' || coalesce(CAST(tax AS varchar), '') || '|' ||
               coalesce(returnflag, '') || '|' || coalesce(linestatus, '') || '|' ||
               coalesce(CAST(shipdate AS varchar), '') || '|' || coalesce(CAST(commitdate AS varchar), '') || '|' ||
               coalesce(CAST(receiptdate AS varchar), '') || '|' || coalesce(shipinstruct, '') || '|' ||
               coalesce(shipmode, '') || '|' || coalesce(comment, '')
           ))) AS hashdiff
    FROM src
),
last_sat AS (
    SELECT hk_lineitem, hashdiff
    FROM (
        SELECT hk_lineitem, hashdiff,
               row_number() OVER (PARTITION BY hk_lineitem ORDER BY load_dts DESC) AS rn
        FROM postgresql.dds.sat_lineitem
    ) t
    WHERE rn = 1
)
SELECT s.hk_lineitem, CAST(current_timestamp AS timestamp(3)), s.hashdiff,
       s.quantity, s.extendedprice, s.discount, s.tax, s.returnflag, s.linestatus,
       s.shipdate, s.commitdate, s.receiptdate, s.shipinstruct, s.shipmode, s.comment,
       'tpch.tiny.lineitem'
FROM src_hd s
LEFT JOIN last_sat l ON l.hk_lineitem = s.hk_lineitem
WHERE l.hk_lineitem IS NULL OR l.hashdiff <> s.hashdiff;
-- ---------- ХАБЫ ----------
INSERT INTO postgresql.dds.hub_customer (hk_customer, customer_key, load_dts, record_source)
SELECT DISTINCT
    to_hex(md5(to_utf8(CAST(c.custkey AS varchar)))),
    c.custkey,
    CAST(current_timestamp AS timestamp(3)),
    'tpch.tiny.customer'
FROM postgresql.stg.customer c
JOIN postgresql.stg.orders o ON o.custkey = c.custkey AND o.orderdate = DATE 'LOAD_DATE'
LEFT JOIN postgresql.dds.hub_customer h ON h.customer_key = c.custkey
WHERE h.hk_customer IS NULL;

INSERT INTO postgresql.dds.hub_order (hk_order, order_key, load_dts, record_source)
SELECT DISTINCT
    to_hex(md5(to_utf8(CAST(o.orderkey AS varchar)))),
    o.orderkey,
    CAST(current_timestamp AS timestamp(3)),
    'tpch.tiny.orders'
FROM postgresql.stg.orders o
LEFT JOIN postgresql.dds.hub_order h ON h.order_key = o.orderkey
WHERE o.orderdate = DATE 'LOAD_DATE'
  AND h.hk_order IS NULL;

-- ---------- ЛИНКИ ----------
INSERT INTO postgresql.dds.lnk_customer_nation (hk_customer_nation, hk_customer, hk_nation, load_dts, record_source)
SELECT src.hk_customer_nation, src.hk_customer, src.hk_nation,
       CAST(current_timestamp AS timestamp(3)), 'tpch.tiny.customer'
FROM (
    SELECT DISTINCT
        to_hex(md5(to_utf8(CAST(c.custkey AS varchar) || '|' || CAST(c.nationkey AS varchar)))) AS hk_customer_nation,
        to_hex(md5(to_utf8(CAST(c.custkey AS varchar)))) AS hk_customer,
        to_hex(md5(to_utf8(CAST(c.nationkey AS varchar)))) AS hk_nation
    FROM postgresql.stg.customer c
    JOIN postgresql.stg.orders o ON o.custkey = c.custkey AND o.orderdate = DATE 'LOAD_DATE'
) src
LEFT JOIN postgresql.dds.lnk_customer_nation l ON l.hk_customer_nation = src.hk_customer_nation
WHERE l.hk_customer_nation IS NULL;

INSERT INTO postgresql.dds.lnk_order_customer (hk_order_customer, hk_order, hk_customer, load_dts, record_source)
SELECT src.hk_order_customer, src.hk_order, src.hk_customer,
       CAST(current_timestamp AS timestamp(3)), 'tpch.tiny.orders'
FROM (
    SELECT DISTINCT
        to_hex(md5(to_utf8(CAST(o.orderkey AS varchar) || '|' || CAST(o.custkey AS varchar)))) AS hk_order_customer,
        to_hex(md5(to_utf8(CAST(o.orderkey AS varchar)))) AS hk_order,
        to_hex(md5(to_utf8(CAST(o.custkey AS varchar)))) AS hk_customer
    FROM postgresql.stg.orders o
    WHERE o.orderdate = DATE 'LOAD_DATE'
) src
LEFT JOIN postgresql.dds.lnk_order_customer l ON l.hk_order_customer = src.hk_order_customer
WHERE l.hk_order_customer IS NULL;

INSERT INTO postgresql.dds.lnk_lineitem (hk_lineitem, hk_order, hk_part, hk_supplier, line_number, load_dts, record_source)
SELECT src.hk_lineitem, src.hk_order, src.hk_part, src.hk_supplier, src.line_number,
       CAST(current_timestamp AS timestamp(3)), 'tpch.tiny.lineitem'
FROM (
    SELECT DISTINCT
        to_hex(md5(to_utf8(
            CAST(li.orderkey AS varchar) || '|' || CAST(li.partkey AS varchar) || '|' ||
            CAST(li.suppkey AS varchar) || '|' || CAST(li.linenumber AS varchar)
        ))) AS hk_lineitem,
        to_hex(md5(to_utf8(CAST(li.orderkey AS varchar)))) AS hk_order,
        to_hex(md5(to_utf8(CAST(li.partkey AS varchar)))) AS hk_part,
        to_hex(md5(to_utf8(CAST(li.suppkey AS varchar)))) AS hk_supplier,
        CAST(li.linenumber AS integer) AS line_number
    FROM postgresql.stg.lineitem li
    JOIN postgresql.stg.orders o ON o.orderkey = li.orderkey AND o.orderdate = DATE 'LOAD_DATE'
) src
LEFT JOIN postgresql.dds.lnk_lineitem l ON l.hk_lineitem = src.hk_lineitem
WHERE l.hk_lineitem IS NULL;

-- ---------- САТЕЛЛИТЫ ----------
INSERT INTO postgresql.dds.sat_customer (hk_customer, load_dts, hashdiff, name, address, phone, acctbal, mktsegment, comment, record_source)
WITH src AS (
    SELECT DISTINCT
        to_hex(md5(to_utf8(CAST(c.custkey AS varchar)))) AS hk_customer,
        c.name,
        c.address,
        c.phone,
        CAST(c.acctbal AS decimal(15,2)) AS acctbal,
        c.mktsegment,
        c.comment
    FROM postgresql.stg.customer c
    JOIN postgresql.stg.orders o ON o.custkey = c.custkey AND o.orderdate = DATE 'LOAD_DATE'
),
src_hd AS (
    SELECT src.*,
           to_hex(md5(to_utf8(
               coalesce(name, '') || '|' || coalesce(address, '') || '|' || coalesce(phone, '') || '|' ||
               coalesce(CAST(acctbal AS varchar), '') || '|' || coalesce(mktsegment, '') || '|' ||
               coalesce(comment, '')
           ))) AS hashdiff
    FROM src
),
last_sat AS (
    SELECT hk_customer, hashdiff
    FROM (
        SELECT hk_customer, hashdiff,
               row_number() OVER (PARTITION BY hk_customer ORDER BY load_dts DESC) AS rn
        FROM postgresql.dds.sat_customer
    ) t
    WHERE rn = 1
)
SELECT s.hk_customer, CAST(current_timestamp AS timestamp(3)), s.hashdiff,
       s.name, s.address, s.phone, s.acctbal, s.mktsegment, s.comment, 'tpch.tiny.customer'
FROM src_hd s
LEFT JOIN last_sat l ON l.hk_customer = s.hk_customer
WHERE l.hk_customer IS NULL OR l.hashdiff <> s.hashdiff;

INSERT INTO postgresql.dds.sat_order (hk_order, load_dts, hashdiff, orderstatus, totalprice, orderdate, orderpriority, clerk, shippriority, comment, record_source)
WITH src AS (
    SELECT
        to_hex(md5(to_utf8(CAST(o.orderkey AS varchar)))) AS hk_order,
        o.orderstatus,
        CAST(o.totalprice AS decimal(15,2)) AS totalprice,
        o.orderdate,
        o.orderpriority,
        o.clerk,
        CAST(o.shippriority AS integer) AS shippriority,
        o.comment
    FROM postgresql.stg.orders o
    WHERE o.orderdate = DATE 'LOAD_DATE'
),
src_hd AS (
    SELECT src.*,
           to_hex(md5(to_utf8(
               coalesce(orderstatus, '') || '|' || coalesce(CAST(totalprice AS varchar), '') || '|' ||
               coalesce(CAST(orderdate AS varchar), '') || '|' || coalesce(orderpriority, '') || '|' ||
               coalesce(clerk, '') || '|' || coalesce(CAST(shippriority AS varchar), '') || '|' ||
               coalesce(comment, '')
           ))) AS hashdiff
    FROM src
),
last_sat AS (
    SELECT hk_order, hashdiff
    FROM (
        SELECT hk_order, hashdiff,
               row_number() OVER (PARTITION BY hk_order ORDER BY load_dts DESC) AS rn
        FROM postgresql.dds.sat_order
    ) t
    WHERE rn = 1
)
SELECT s.hk_order, CAST(current_timestamp AS timestamp(3)), s.hashdiff,
       s.orderstatus, s.totalprice, s.orderdate, s.orderpriority, s.clerk, s.shippriority, s.comment,
       'tpch.tiny.orders'
FROM src_hd s
LEFT JOIN last_sat l ON l.hk_order = s.hk_order
WHERE l.hk_order IS NULL OR l.hashdiff <> s.hashdiff;

INSERT INTO postgresql.dds.sat_lineitem (hk_lineitem, load_dts, hashdiff, quantity, extendedprice, discount, tax, returnflag, linestatus, shipdate, commitdate, receiptdate, shipinstruct, shipmode, comment, record_source)
WITH src AS (
    SELECT
        to_hex(md5(to_utf8(
            CAST(li.orderkey AS varchar) || '|' || CAST(li.partkey AS varchar) || '|' ||
            CAST(li.suppkey AS varchar) || '|' || CAST(li.linenumber AS varchar)
        ))) AS hk_lineitem,
        CAST(li.quantity AS decimal(15,2)) AS quantity,
        CAST(li.extendedprice AS decimal(15,2)) AS extendedprice,
        CAST(li.discount AS decimal(15,2)) AS discount,
        CAST(li.tax AS decimal(15,2)) AS tax,
        li.returnflag,
        li.linestatus,
        li.shipdate,
        li.commitdate,
        li.receiptdate,
        li.shipinstruct,
        li.shipmode,
        li.comment
    FROM postgresql.stg.lineitem li
    JOIN postgresql.stg.orders o ON o.orderkey = li.orderkey AND o.orderdate = DATE 'LOAD_DATE'
),
src_hd AS (
    SELECT src.*,
           to_hex(md5(to_utf8(
               coalesce(CAST(quantity AS varchar), '') || '|' || coalesce(CAST(extendedprice AS varchar), '') || '|' ||
               coalesce(CAST(discount AS varchar), '') || '|' || coalesce(CAST(tax AS varchar), '') || '|' ||
               coalesce(returnflag, '') || '|' || coalesce(linestatus, '') || '|' ||
               coalesce(CAST(shipdate AS varchar), '') || '|' || coalesce(CAST(commitdate AS varchar), '') || '|' ||
               coalesce(CAST(receiptdate AS varchar), '') || '|' || coalesce(shipinstruct, '') || '|' ||
               coalesce(shipmode, '') || '|' || coalesce(comment, '')
           ))) AS hashdiff
    FROM src
),
last_sat AS (
    SELECT hk_lineitem, hashdiff
    FROM (
        SELECT hk_lineitem, hashdiff,
               row_number() OVER (PARTITION BY hk_lineitem ORDER BY load_dts DESC) AS rn
        FROM postgresql.dds.sat_lineitem
    ) t
    WHERE rn = 1
)
SELECT s.hk_lineitem, CAST(current_timestamp AS timestamp(3)), s.hashdiff,
       s.quantity, s.extendedprice, s.discount, s.tax, s.returnflag, s.linestatus,
       s.shipdate, s.commitdate, s.receiptdate, s.shipinstruct, s.shipmode, s.comment,
       'tpch.tiny.lineitem'
FROM src_hd s
LEFT JOIN last_sat l ON l.hk_lineitem = s.hk_lineitem
WHERE l.hk_lineitem IS NULL OR l.hashdiff <> s.hashdiff;


