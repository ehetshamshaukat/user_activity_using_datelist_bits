insert into user_cum
with yesterday as (
    select *
    from user_cum
    where date = '2023-01-30'

),
    today as (
        select cast(user_id as text) as user_id,
                date(event_time) as date_active
        from events
        where date(event_time) = '2023-01-31'
        AND user_id is not null
        group by user_id,date(event_time)
)

select coalesce(t.user_id,y.user_id) as user_id,
       case when y.dates_active is null then array[t.date_active]
           when t.date_active is null then y.dates_active
            else array[t.date_active] || y.dates_active
       end as dates_active,
       coalesce(t.date_active,y.date + interval '1 Day') as date_active
from today as t
    full outer join yesterday as y
on t.user_id=y.user_id


with users as (
select * from user_cum where date = '2023-01-31'
),
    series as (
     select * from generate_series(date('2023-01-01'),date('2023-01-31') , interval '1 day') as generate_date
),
   int_valu as (
      select *,
       case when dates_active @> array[date(generate_date)]
            then pow(2,32- cast((date-date(generate_date)) as bigint))
            else 0
      end as int_val
from users
cross join series
)

select user_id,
       cast(cast(sum(int_val) as bigint) as bit(32)) as bitvalue,
       bit_count(cast(cast(sum(int_val) as bigint) as bit(32))) > 0 as montly_active,
       bit_count(cast('11111110000000000000000000000000' as bit(32)) & cast(cast(sum(int_val) as bigint) as bit(32))) > 0 as weekly_active,
       bit_count(cast('10000000000000000000000000000000' as bit(32)) & cast(cast(sum(int_val) as bigint) as bit(32))) > 0 as daily_active
from int_valu
group by user_id
