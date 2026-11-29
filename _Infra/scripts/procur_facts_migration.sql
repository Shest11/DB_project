do $$
begin
	begin
		create sequence seq_procurement_facts;

		create table procurement_facts (
			id int primary key default nextval('seq_procurement_facts'),
			product_id bigint references dim_products(id),
			ranges_id bigint references dim_ranges(id),
			category_id bigint references dim_category(id),
			vendors_id bigint references dim_vendors(id),
			amount numeric(12, 2),
			total numeric(12, 2),
			date_add timestamp default now(),
			time_id bigint references dim_time(id)
		);

		comment on table procurement_facts is 'Факты о закупках';
		comment on column procurement_facts.id is 'Уникальный код';
		comment on column procurement_facts.product_id is 'Код продукта';
		comment on column procurement_facts.ranges_id is 'Код ед. измерения';
		comment on column procurement_facts.category_id is 'Код категории';
		comment on column procurement_facts.vendors_id is 'Код поставщика';
		comment on column procurement_facts.amount is 'Количество';
		comment on column procurement_facts.total is 'Сумма';
		comment on column procurement_facts.date_add is 'Дата добавления';
		comment on column procurement_facts.time_id is 'Код временного отрезка';

	end;


end $$;