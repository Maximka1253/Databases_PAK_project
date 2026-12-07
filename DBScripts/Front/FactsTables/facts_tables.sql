do $$
begin
	begin
		drop table if exists dim_sales_facts cascade;
		drop table if exists dim_employees_facts cascade;
		drop table if exists dim_companies cascade;
		drop table if exists dim_jobs cascade;
		drop sequence if exists seq_dim_sales_facts;
		drop sequence if exists seq_dim_employees_facts;
		drop sequence if exists seq_dim_companies;
		drop sequence if exists seq_dim_jobs;
	end;

	-- Недостающая таблица компаний
	begin
		create sequence seq_dim_companies;
		create table dim_companies
		(
			id bigint not null primary key default nextval('seq_dim_companies'),
			name text not null,
			short_name text,
			date_add timestamp default now()
		);
		
		insert into dim_companies (id, name, short_name) values (6, 'ИП Лукьянова Анастасия Игоревна', 'Пиzzбург');
	end;

	-- Таблица фактов продаж
	begin
	
		create sequence seq_dim_sales_facts;
		create table dim_sales_facts
		(
			id bigint not null primary key default nextval('seq_dim_sales_facts'),
			company_id bigint not null,
			payment_type_id bigint not null,
			operation text not null,
			amount numeric not null,
			time_id int not null
		);
	
		comment on table dim_sales_facts is 'Факты продаж';
		comment on column dim_sales_facts.id is 'Уникальный код';
		comment on column dim_sales_facts.company_id is 'Код компании';
		comment on column dim_sales_facts.payment_type_id is 'Код типа операции';
		comment on column dim_sales_facts.operation is 'Название операции (Наличные, безнал, возврат и т.д.)';
		comment on column dim_sales_facts.amount is 'Размер операции';
		comment on column dim_sales_facts.time_id is 'Код временного отрезка';
		
		alter table dim_sales_facts add foreign key (company_id) references dim_companies (id);
		alter table dim_sales_facts add foreign key (payment_type_id) references dim_payment_types (id);
		alter table dim_sales_facts add foreign key (time_id) references dim_time (id);
	end;

	-- Создание и перенос таблицы профессий
	begin
		create sequence seq_dim_jobs;
		create table dim_jobs
		(
			id bigint not null primary key default nextval('seq_dim_jobs'),
			job_title text not null
		);

		insert into dim_jobs (id, job_title) values
		(0, 'Не указана'),
		(7191957, 'Повар'),
		(780008, 'Оператор, бармен'),
		(9143804, 'Технический работник'),
		(8166862, 'Администратор');
	end;

	-- Факты продаж
	begin
		create sequence seq_dim_employees_facts;
		create table dim_employees_facts
		(
			id bigint not null primary key default nextval('seq_dim_employees_facts'),
			employee_id bigint not null,
			job_id bigint not null,
			hours numeric(10, 2) not null,
			salary numeric(10, 2) not null,
			time_id int not null
		);

		comment on table dim_employees_facts is 'Факты сотрудников';
		comment on column dim_employees_facts.id is 'Уникальный код';
		comment on column dim_employees_facts.employee_id is 'Код сотрудника';
		comment on column dim_employees_facts.job_id is 'Код должности';
		comment on column dim_employees_facts.hours is 'Количество часов работы';
		comment on column dim_employees_facts.salary is 'Зарплата';
		comment on column dim_employees_facts.time_id is 'Код временного отрезка';

		alter table dim_employees_facts add foreign key (employee_id) references dim_employees (id);
		alter table dim_employees_facts add foreign key (job_id) references dim_jobs (id);
		alter table dim_employees_facts add foreign key (time_id) references dim_time (id);
	end;
	
	commit;
end $$;