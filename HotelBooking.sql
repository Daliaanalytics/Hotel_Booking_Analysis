use HotelBooking;
select top 5 * from hotel_bookings;

select COUNT(*) from hotel_bookings;

select COUNT(*) as total_rows
from hotel_bookings;

select is_canceled, count(*) as total_booking
from hotel_bookings
group by is_canceled;

select * from hotel_bookings;

select hotel, count(*) as total_bookings
from hotel_bookings
group by hotel;

select top 10 country, COUNT(*) as total_bookings
from hotel_bookings
group by country
order by total_bookings desc;

select arrival_date_month, count(*) as total_bookings
from hotel_bookings
group by arrival_date_month
order by total_bookings desc;

select is_canceled, avg(cast(adr as float)) as avg_price
from hotel_bookings
group by is_canceled;

select * from hotel_bookings;

select avg(stays_in_weekend_nights) as avg_weekends,
       avg(stays_in_week_nights) as avg_weeks
from hotel_bookings;

select avg(adults) as avg_adults,
       avg(cast(nullif(children, 'NA') as float)) as avg_children,
	   avg(babies) as avg_babies
from hotel_bookings;

select distinct children 
from hotel_bookings
order by children;

select hotel, avg(cast(adr as float)) as room_price
from hotel_bookings
group by hotel;

select is_repeated_guest, 
       count(*) as total,
	   cast(count(*) *100/ sum(count(*)) over() as decimal(5,2)) as percentage
from hotel_bookings
group by is_repeated_guest;

select * from hotel_bookings;

select hotel, avg(lead_time) as avg_lead_time
from hotel_bookings
group by hotel;