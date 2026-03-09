-- DROP SCHEMA _project_n;

CREATE SCHEMA _project_n AUTHORIZATION postgres;

-- DROP SEQUENCE _project_n.dict_department_id_seq;

CREATE SEQUENCE _project_n.dict_department_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 9223372036854775807
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE _project_n.dict_employee_id_seq;

CREATE SEQUENCE _project_n.dict_employee_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 9223372036854775807
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE _project_n.dict_positions_id_seq;

CREATE SEQUENCE _project_n.dict_positions_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 9223372036854775807
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE _project_n.dict_pro_part_id_seq;

CREATE SEQUENCE _project_n.dict_pro_part_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 9223372036854775807
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE _project_n.dict_pro_status_id_seq;

CREATE SEQUENCE _project_n.dict_pro_status_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 9223372036854775807
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE _project_n.dict_projects_id_seq;

CREATE SEQUENCE _project_n.dict_projects_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 9223372036854775807
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE _project_n.dwh_poject_id_seq;

CREATE SEQUENCE _project_n.dwh_poject_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 9223372036854775807
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE _project_n.hist_dwh_poject_id_seq;

CREATE SEQUENCE _project_n.hist_dwh_poject_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 9223372036854775807
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE _project_n.map_employee_id_seq;

CREATE SEQUENCE _project_n.map_employee_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 9223372036854775807
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE _project_n.map_poject_id_seq;

CREATE SEQUENCE _project_n.map_poject_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 9223372036854775807
	START 1
	CACHE 1
	NO CYCLE;-- _project_n.dict_department определение

-- Drop table

-- DROP TABLE _project_n.dict_department;

CREATE TABLE _project_n.dict_department (
	id bigserial NOT NULL,
	departament_name varchar NULL,
	created_at timestamp NOT NULL,
	creatad_by varchar NOT NULL,
	update_at timestamp DEFAULT now() NULL,
	update_by varchar NOT NULL,
	CONSTRAINT dict_department_pkey PRIMARY KEY (id)
);


-- _project_n.dict_employee определение

-- Drop table

-- DROP TABLE _project_n.dict_employee;

CREATE TABLE _project_n.dict_employee (
	id bigserial NOT NULL,
	first_name varchar NOT NULL,
	second_name varchar NOT NULL,
	third_name varchar NULL,
	bithdate date NOT NULL,
	passport_num int8 NOT NULL,
	start_date date NOT NULL,
	end_date date NULL,
	created_at timestamp NOT NULL,
	creatad_by varchar NOT NULL,
	update_at timestamp DEFAULT now() NULL,
	update_by varchar NOT NULL,
	CONSTRAINT dict_employee_pkey PRIMARY KEY (id)
);


-- _project_n.dict_positions определение

-- Drop table

-- DROP TABLE _project_n.dict_positions;

CREATE TABLE _project_n.dict_positions (
	id bigserial NOT NULL,
	position_name varchar NULL,
	responsability varchar NULL,
	created_at timestamp NOT NULL,
	creatad_by varchar NOT NULL,
	update_at timestamp DEFAULT now() NULL,
	update_by varchar NOT NULL,
	CONSTRAINT dict_positions_pkey PRIMARY KEY (id)
);


-- _project_n.dict_pro_part определение

-- Drop table

-- DROP TABLE _project_n.dict_pro_part;

CREATE TABLE _project_n.dict_pro_part (
	id bigserial NOT NULL,
	pro_part varchar NULL,
	created_at timestamp NOT NULL,
	creatad_by varchar NOT NULL,
	updated_at timestamp DEFAULT now() NULL,
	updated_by varchar NOT NULL,
	CONSTRAINT dict_pro_part_pkey PRIMARY KEY (id)
);


-- _project_n.dict_pro_status определение

-- Drop table

-- DROP TABLE _project_n.dict_pro_status;

CREATE TABLE _project_n.dict_pro_status (
	id bigserial NOT NULL,
	pro_status varchar NULL,
	created_at timestamp NOT NULL,
	creatad_by varchar NOT NULL,
	updated_at timestamp DEFAULT now() NULL,
	updated_by varchar NOT NULL,
	CONSTRAINT dict_pro_status_pkey PRIMARY KEY (id)
);


-- _project_n.dict_projects определение

-- Drop table

-- DROP TABLE _project_n.dict_projects;

CREATE TABLE _project_n.dict_projects (
	id bigserial NOT NULL,
	project_name varchar NULL,
	"position" varchar NULL,
	tech_spec int8 NULL,
	created_at timestamp NOT NULL,
	creatad_by varchar NOT NULL,
	updated_at timestamp DEFAULT now() NULL,
	updated_by varchar NOT NULL,
	CONSTRAINT dict_projects_pkey PRIMARY KEY (id)
);


-- _project_n.hist_dwh_poject определение

-- Drop table

-- DROP TABLE _project_n.hist_dwh_poject;

CREATE TABLE _project_n.hist_dwh_poject (
	id bigserial NOT NULL,
	project_id int4 NULL,
	status_id int4 NULL,
	part_id int4 NULL,
	question int4 NULL,
	answer int4 NULL,
	q_status bool NULL,
	respon_emp_id int4 NULL,
	is_active bool NULL,
	inserted_at timestamp DEFAULT now() NOT NULL,
	creatad_by varchar NOT NULL,
	CONSTRAINT hist_dwh_poject_pkey PRIMARY KEY (id)
);


-- _project_n.map_employee определение

-- Drop table

-- DROP TABLE _project_n.map_employee;

CREATE TABLE _project_n.map_employee (
	id bigserial NOT NULL,
	employee_id int4 NULL,
	departament_id int4 NULL,
	position_id int4 NULL,
	is_active bool NULL,
	created_at timestamp NOT NULL,
	creatad_by varchar NOT NULL,
	update_at timestamp DEFAULT now() NULL,
	update_by varchar NOT NULL,
	CONSTRAINT map_employee_pkey PRIMARY KEY (id),
	CONSTRAINT n_departament FOREIGN KEY (departament_id) REFERENCES _project_n.dict_department(id),
	CONSTRAINT n_employee FOREIGN KEY (employee_id) REFERENCES _project_n.dict_employee(id),
	CONSTRAINT n_positions FOREIGN KEY (position_id) REFERENCES _project_n.dict_positions(id)
);


-- _project_n.map_poject определение

-- Drop table

-- DROP TABLE _project_n.map_poject;

CREATE TABLE _project_n.map_poject (
	id bigserial NOT NULL,
	project_id int4 NULL,
	status_id int4 NULL,
	part_id int4 NULL,
	respon_emp_id int4 NULL,
	is_active bool NULL,
	created_at timestamp NOT NULL,
	creatad_by varchar NOT NULL,
	update_at timestamp DEFAULT now() NULL,
	update_by varchar NOT NULL,
	CONSTRAINT map_poject_pkey PRIMARY KEY (id),
	CONSTRAINT n_departament FOREIGN KEY (status_id) REFERENCES _project_n.dict_pro_status(id),
	CONSTRAINT n_employee FOREIGN KEY (project_id) REFERENCES _project_n.dict_projects(id),
	CONSTRAINT n_positions FOREIGN KEY (part_id) REFERENCES _project_n.dict_pro_part(id),
	CONSTRAINT n_respon_emp_id FOREIGN KEY (respon_emp_id) REFERENCES _project_n.map_employee(id)
);


-- _project_n.dwh_poject определение

-- Drop table

-- DROP TABLE _project_n.dwh_poject;

CREATE TABLE _project_n.dwh_poject (
	id bigserial NOT NULL,
	project_id int4 NULL,
	status_id int4 NULL,
	part_id int4 NULL,
	question int4 NULL,
	answer int4 NULL,
	q_status bool NULL,
	respon_emp_id int4 NULL,
	is_active bool NULL,
	created_at timestamp NOT NULL,
	creatad_by varchar NOT NULL,
	update_at timestamp DEFAULT now() NULL,
	update_by varchar NOT NULL,
	CONSTRAINT dwh_poject_pkey PRIMARY KEY (id),
	CONSTRAINT n_departament FOREIGN KEY (status_id) REFERENCES _project_n.dict_pro_status(id),
	CONSTRAINT n_employee FOREIGN KEY (project_id) REFERENCES _project_n.dict_projects(id),
	CONSTRAINT n_positions FOREIGN KEY (part_id) REFERENCES _project_n.dict_pro_part(id),
	CONSTRAINT n_respon_emp_id FOREIGN KEY (respon_emp_id) REFERENCES _project_n.map_employee(id)
);


-- _project_n.mv_active_employees исходный текст

CREATE MATERIALIZED VIEW _project_n.mv_active_employees
TABLESPACE pg_default
AS SELECT e.id AS employee_id,
    e.first_name,
    e.second_name,
    e.third_name,
    e.bithdate,
    e.passport_num,
    e.start_date,
    e.end_date,
    d.id AS department_id,
    d.departament_name AS department_name,
    p.id AS position_id,
    p.position_name,
    p.responsability,
    me.is_active,
    me.created_at AS assignment_start,
    me.update_at AS last_update
   FROM _project_n.dict_employee e
     JOIN _project_n.map_employee me ON e.id = me.employee_id
     JOIN _project_n.dict_department d ON me.departament_id = d.id
     JOIN _project_n.dict_positions p ON me.position_id = p.id
  WHERE me.is_active = true AND (e.end_date IS NULL OR e.end_date >= CURRENT_DATE)
WITH DATA;


-- _project_n.mv_project_responsibilities исходный текст

CREATE MATERIALIZED VIEW _project_n.mv_project_responsibilities
TABLESPACE pg_default
AS SELECT p.id AS project_id,
    p.project_name,
    pt.id AS part_id,
    pt.pro_part AS part_name,
    e.id AS respon_employee_id,
    e.first_name,
    e.second_name,
    d.departament_name AS department,
    pos.position_name,
    mp.is_active,
    mp.created_at AS responsibility_start
   FROM _project_n.map_poject mp
     JOIN _project_n.dict_projects p ON mp.project_id = p.id
     JOIN _project_n.dict_pro_part pt ON mp.part_id = pt.id
     JOIN _project_n.map_employee me ON mp.respon_emp_id = me.id
     JOIN _project_n.dict_employee e ON me.employee_id = e.id
     JOIN _project_n.dict_department d ON me.departament_id = d.id
     JOIN _project_n.dict_positions pos ON me.position_id = pos.id
  WHERE mp.is_active = true
WITH DATA;


-- _project_n.mv_project_summary исходный текст

CREATE MATERIALIZED VIEW _project_n.mv_project_summary
TABLESPACE pg_default
AS SELECT p.id AS project_id,
    p.project_name,
    p."position" AS geo_position,
    p.tech_spec,
    s.pro_status AS current_status,
    count(mp.part_id) AS total_active_parts,
    string_agg(DISTINCT pt.pro_part::text, ', '::text) AS involved_parts,
    max(mp.update_at) AS last_status_update
   FROM _project_n.dict_projects p
     JOIN _project_n.map_poject mp ON p.id = mp.project_id
     JOIN _project_n.dict_pro_status s ON mp.status_id = s.id
     JOIN _project_n.dict_pro_part pt ON mp.part_id = pt.id
  WHERE mp.is_active = true
  GROUP BY p.id, p.project_name, p."position", p.tech_spec, s.pro_status
WITH DATA;



-- DROP FUNCTION _project_n.add_employee(varchar, varchar, varchar, date, int8, date, varchar);

CREATE OR REPLACE FUNCTION _project_n.add_employee(first_name character varying, second_name character varying, third_name character varying, bithdate date, passport_num bigint, start_date date, created_by character varying)
 RETURNS bigint
 LANGUAGE plpgsql
AS $function$
declare
    new_id int8;
begin
    insert into _project_n.dict_employee (
		first_name,
		second_name,
		third_name,
		bithdate,
		passport_num,
		start_date,
		created_at,
		creatad_by,
		update_at,
		update_by) 
			values (
first_name,
second_name,
third_name,
bithdate,
passport_num,
start_date,
now(),
сreated_by,now(), created_by
    )
    returning id into new_id;

    return new_id;
end;
$function$
;

-- DROP FUNCTION _project_n.create_project(varchar, varchar, int8, varchar);

CREATE OR REPLACE FUNCTION _project_n.create_project(p_project_name character varying, p_position character varying, p_tech_spec bigint, p_created_by character varying)
 RETURNS bigint
 LANGUAGE plpgsql
AS $function$
declare
    project_id bigint;
begin
    insert into _project_n.dict_projects (
		project_name,
		position,
		tech_spec,
		created_at,
		creatad_by,
		updated_at,
		updated_by
			) values (
		p_project_name,
		p_position,
		p_tech_spec,
		now(),
		p_created_by,
		now(),
		p_created_by
    )
    returning id into project_id;

    return project_id;
end;
$function$
;

-- DROP FUNCTION _project_n.update_employee(int8, varchar, varchar, varchar, varchar, date, int8, date);

CREATE OR REPLACE FUNCTION _project_n.update_employee(p_emp_id bigint, p_updated_by character varying, p_first_name character varying DEFAULT NULL::character varying, p_second_name character varying DEFAULT NULL::character varying, p_third_name character varying DEFAULT NULL::character varying, p_bithdate date DEFAULT NULL::date, p_passport_num bigint DEFAULT NULL::bigint, p_end_date date DEFAULT NULL::date)
 RETURNS void
 LANGUAGE plpgsql
AS $function$
begin
    update _project_n.dict_employee
    set
        first_name = coalesce(p_first_name, first_name),
        second_name = coalesce(p_second_name, second_name),
        third_name = coalesce(p_third_name, third_name),
        bithdate = coalesce(p_bithdate, bithdate),
        passport_num = coalesce(p_passport_num, passport_num),
        end_date = coalesce(p_end_date, end_date),
		update_at = now(),
        update_by = p_updated_by
    where id = p_emp_id;
end;
$function$
;