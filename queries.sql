-- Query 1 
select b.id as booking_id, u.name as attendee_name, e.id as event_id, e.title as event_title, b.tickets_booked as tickets_booked, b.total_price as total_price, b.status as status  from bookings as b
  inner join users as u on b.attendee_id=u.id 
  inner join events as e on b.event_id=e.id 
  order by b.id asc;

-- Query 2 
select events.id as event_id, events.title as title, events.category as category from events 
where not exists (
    select * from bookings
    where bookings.event_id = events.id )
order by events.id asc;

-- Query 3 
select id as event_id, title, available_seats, price from events 
  where category ='tech' and available_seats>=1 and date>= TIMESTAMPTZ '2027-02-01 09:00:00+06' 
  order by date asc, id asc ;

-- Query 4 
select events.id as event_id, title, count(b.id) as confirmed_bookings, sum(b.tickets_booked) as tickets_sold, sum(b.total_price) as revenue from events 
inner join bookings as b on events.id = b.event_id 
  where b.status = 'confirmed'
  group by events.id, events.title
  having count (b.id) > 2
  order by revenue desc, event_id asc ;