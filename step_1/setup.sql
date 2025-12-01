use role accountadmin;

-- create or replace role snowflake_intelligence_admin;
-- grant create warehouse on account to role snowflake_intelligence_admin;
-- grant create database on account to role snowflake_intelligence_admin;
-- grant create integration on account to role snowflake_intelligence_admin;

-- set current_user = (select current_user());   
-- grant role snowflake_intelligence_admin to user identifier($current_user);
-- alter user set default_role = snowflake_intelligence_admin;
-- alter user set default_warehouse = dash_wh_si;

-- use role snowflake_intelligence_admin;
-- create or replace database dash_db_si;
-- create or replace schema retail;
-- create or replace warehouse dash_wh_si with warehouse_size='large';

-- create database if not exists snowflake_intelligence;
-- create schema if not exists snowflake_intelligence.agents;

-- grant create agent on schema snowflake_intelligence.agents to role snowflake_intelligence_admin;

ALTER ACCOUNT SET CORTEX_ENABLED_CROSS_REGION = 'ANY_REGION';

select 'Congratulations! Snowflake Intelligence setup has completed successfully!' as status;