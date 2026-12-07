do $$
begin

	begin
		drop table if exists fact_sales, fact_personnel, dim_organization, dim_positions cascade;
		drop sequence if exists seq_fact_sales, seq_fact_personnel, seq_dim_organization, seq_dim_positions cascade;
	end;

	-- организации
	begin
		create sequence seq_dim_organization;

		create table dim_organization (
			id bigint primary key default nextval('public.seq_dim_organization'),
			external_id bigint unique,
			name text,
			short_name text,
			date_add timestamp default now()
		);

		comment on table dim_organization is 'Организации';
		comment on column dim_organization.id is 'Уникальный код';
		comment on column dim_organization.external_id is 'Код из исходной БД';
		comment on column dim_organization.name is 'Название';
		comment on column dim_organization.short_name is 'Короткое название';
		comment on column dim_organization.date_add is 'Дата добавления';
	end;


	-- должности
	begin
		create sequence seq_dim_positions;

		create table dim_positions (
			id bigint primary key default nextval('public.seq_dim_positions'),
			external_id bigint unique,
			name text,
			date_add timestamp default now()
		);

		comment on table dim_positions is 'Должности';
		comment on column dim_positions.id is 'Уникальный код';
		comment on column dim_positions.external_id is 'Код из исходной БД';
		comment on column dim_positions.name is 'Название должности';
		comment on column dim_positions.date_add is 'Дата добавления';
	end;

	-- факты продаж
	begin
		create sequence seq_fact_sales;

		create table fact_sales (
			id bigint primary key default nextval('public.seq_fact_sales'),
			time_id bigint references dim_time(id),
			organization_id bigint references dim_organization(id),
			payment_type_id bigint references dim_payment_types(id),
			sale_amount numeric(12,2),
			return_amount numeric(12,2)
		);

		comment on table fact_sales is 'Факты по продажам';
		comment on column fact_sales.id is 'Уникальный код';
		comment on column fact_sales.time_id is 'Код месяца';
		comment on column fact_sales.organization_id is 'Код организации';
		comment on column fact_sales.payment_type_id is 'Код вида оплаты';
		comment on column fact_sales.sale_amount is 'Сумма продаж';
		comment on column fact_sales.return_amount is 'Сумма возвратов';
	end;


	-- факты персонала
	begin
		create sequence seq_fact_personnel;

		create table fact_personnel (
			id bigint primary key default nextval('public.seq_fact_personnel'),
			time_id bigint references dim_time(id),
			employee_id bigint references dim_employees(id),
			position_id bigint references dim_positions(id),
			hours numeric(12,2),
			hourly_rate numeric(12,2),
			salary_amount numeric(12,2)
		);

		comment on table fact_personnel is 'Факты по персоналу';
		comment on column fact_personnel.id is 'Уникальный код';
		comment on column fact_personnel.time_id is 'Код месяца';
		comment on column fact_personnel.employee_id is 'Код сотрудника';
		comment on column fact_personnel.position_id is 'Код должности';
		comment on column fact_personnel.hours is 'Отработано часов за месяц';
		comment on column fact_personnel.hourly_rate is 'Ставка за час';
		comment on column fact_personnel.salary_amount is 'Зарплата (часы на ставку)';
	end;

end $$;
