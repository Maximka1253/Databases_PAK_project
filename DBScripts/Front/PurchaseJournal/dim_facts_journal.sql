do $$
begin
	begin
	
		create sequence seq_dim_facts_journal;
		create table dim_facts_journal
		(
			id bigint not null primary key,
			product_id bigint not null,
			range_id bigint not null,
			category_id bigint not null,
			vendor_id bigint not null,
			quantity int not null,
			amount numeric not null,
			date_add timestamp not null default now(),
			time_id int not null
		);
	
		comment on table dim_facts_journal is 'Факты закупки';
		comment on column dim_facts_journal.id is 'Уникальный код закупки';
		comment on column dim_facts_journal.product_id is 'Код номенклатуры';
		comment on column dim_facts_journal.range_id is 'Код единицы измерения';
		comment on column dim_facts_journal.category_id is 'Код группы номенклатуры';
		comment on column dim_facts_journal.vendor_id is 'Код поставщика';
		comment on column dim_facts_journal.quantity is 'Количество';
		comment on column dim_facts_journal.amount is 'Сумма';
		comment on column dim_facts_journal.date_add is 'Дата вставки';
		comment on column dim_facts_journal.time_id is 'Код временного отрезка';
		
	end;
	
	begin
		alter table dim_facts_journal add foreign key (product_id) references dim_products (id);
		alter table dim_facts_journal add foreign key (range_id) references dim_ranges (id);
		alter table dim_facts_journal add foreign key (category_id) references dim_categories (id);
		alter table dim_facts_journal add foreign key (vendor_id) references dim_vendors (id);
		alter table dim_facts_journal add foreign key (time_id) references dim_time (id);
	end;
	
	commit;
end $$;