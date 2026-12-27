

select * from ipo_clean limit 5;

select * from prices_clean limit 5;

select * from nifty_clean limit 5;


-- =========================================================================================================
-- Q1. How often, and by how much, do IPOs beat Nifty50?
-- =========================================================================================================

-- --------------------------------------------
-- Q1 - Data Creation
-- --------------------------------------------

create or replace view ipo_vs_nifty as(
    with first_dates as (
    select company, `date` as first_date
    from ipo_clean
    ),
    both_dates as (
        select f.company, f.first_date, min(p.`date`) as end_date
        from first_dates f
        join prices_clean p
        on p.company = f.company
        and p.`date` >= date_add(f.first_date, interval 1 year)
        group by f.company, f.first_date
    ),
    closes as (
        select
            b.company,
            b.first_date,
            pc1.close as ipo_start,
            pc2.close as ipo_end,
            nc1.close as nifty_start,
            nc2.close as nifty_end
        from both_dates b
        join prices_clean pc1
        on pc1.company = b.company and pc1.`date` = b.first_date
        join prices_clean pc2
        on pc2.company = b.company and pc2.`date` = b.end_date
        join nifty_clean nc1
        on nc1.`date` = b.first_date
        join nifty_clean nc2
        on nc2.`date` = b.end_date
    ),
    changes as (
        select
            *,
            round((ipo_end - ipo_start) / ipo_start * 100, 2) as ipo_change,
            round((nifty_end - nifty_start) / nifty_start * 100, 2) as nifty_change
        from closes
    ),
    results as (
        select
            *,
            round(ipo_change - nifty_change, 2) as excess_return
        from changes
    )
    select
        *,
        case when excess_return > 0 then 1 else 0 end as ipo_won
    from results
);


select * from ipo_vs_nifty limit 5;


------------------------------------------------
-- Created The Data to solve the first question
------------------------------------------------

-- =========================================================================================================
-- Q2. How often do IPOs lose money over that year, and how big are the losses compared with Nifty50?
-- =========================================================================================================

-- --------------------------------------------
-- Q2 - Data Creation
-- --------------------------------------------

create or replace view ipo_downside_risk as
select
    company,
    first_date,
    ipo_change,
    nifty_change,
    case when ipo_change < 0 then 1 else 0 end as ipo_lost_money,
    case when nifty_change < 0 then 1 else 0 end as nifty_lost_money
from ipo_vs_nifty;

------------------------------------------------
-- Created The Data to solve the second question
------------------------------------------------