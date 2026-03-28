
create table order_detail (
    id serial primary key,
    order_id int,
    product_name varchar(100),
    quantity int,
    unit_price numeric
);

create or replace procedure calculate_order_total(
    in order_id_input int,
    out total numeric
)
language plpgsql
as $$
begin
    select sum(quantity * unit_price)
    into total
    from order_detail
    where order_id = order_id_input;

    if total is null then
        total := 0;
    end if;
end;
$$;

call calculate_order_total(3, null);