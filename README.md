# EventHive – Event & Ticket Booking Platform

## Overview

EventHive is a relational database design for an event booking system. It manages users, events, and ticket bookings while maintaining booking history, seat availability, and event revenue.

The database supports two types of users: `attendee` and `organizer`. Both roles can book tickets, while organizers can create and manage their own events and book events organized by others.

## Important Links

| Resource | Link |
|---|---|
|  ERD Diagram | [database ERD](https://lucid.app/lucidchart/4dc896e0-74fa-454b-9597-e6a63233e597/edit?viewport_loc=-1060%2C49%2C3516%2C1488%2C0_0&invitationId=inv_34e3e3ed-3d6e-4e79-91ef-ecd69b4e0f95) |
|  GitHub Repository | [Apollo-Level2-B8A3](https://github.com/marufislamnadim/B8A3-EventHive) |
|  Viva Video 1 | [Video URL 1](video-url-1) |
|  Viva Video 2 | [Video URL 2](video-url-2) |
|  Viva Video 3 | [Video URL 2](video-url-2) |
|  Viva Video 4 | [Video URL 2](video-url-2) |

---


## Database Structure

The database consists of three tables:
([Click here to view the database ERD](https://lucid.app/lucidchart/4dc896e0-74fa-454b-9597-e6a63233e597/edit?viewport_loc=-1060%2C49%2C3516%2C1488%2C0_0&invitationId=inv_34e3e3ed-3d6e-4e79-91ef-ecd69b4e0f95))

### 1. Users

Stores account information for attendees and organizers.

| Column | Description |
|---|---|
| `id` | Primary key |
| `name` | User's full name | 
| `email` | Unique email address |
| `password` | Hashed password |
| `role` | User role (`attendee` or `organizer`), default is `attendee` |
| `created_at` | Account creation timestamp |
| `updated_at` | Last update timestamp |

### 2. Events

Stores information about events organized by users.

| Column | Description |
|---|---|
| `id` | Primary key |
| `title` | Event title |
| `description` | Event description |
| `category` | Event category |
| `date` | Event date and time |
| `location` | Event location |
| `total_seats` | Total event capacity |
| `available_seats` | Currently available seats |
| `price` | Price per ticket |
| `organizer_id` | Foreign key referencing `users(id)` |
| `created_at` | Event creation timestamp |
| `updated_at` | Last update timestamp |

### 3. Bookings

Stores ticket booking records and their statuses.

| Column | Description |
|---|---|
| `id` | Primary key |
| `event_id` | Foreign key referencing `events(id)` |
| `attendee_id` | Foreign key referencing `users(id)` |
| `tickets_booked` | Number of tickets booked |
| `total_price` | Total booking amount at the time of booking |
| `status` | Booking status (`confirmed` or `cancelled`), default is `confirmed` |
| `created_at` | Booking creation timestamp |
| `updated_at` | Last update timestamp |


## Entity Relationships

The database uses three one-to-many (1:N) relationships:

1. **Users → Events (1:N):** One organizer can organize multiple events, while each event belongs to exactly one organizer. The relationship is maintained through `events.organizer_id`.

2. **Users → Bookings (1:N):** One user can make multiple bookings, while each booking belongs to one user. The relationship is maintained through `bookings.attendee_id`.

3. **Events → Bookings (1:N):** One event can receive multiple bookings, while each booking is associated with one event. The relationship is maintained through `bookings.event_id`.

The many-to-many (M:N) relationship between users and events for attendance is represented through the `bookings` table.

## Database Constraints and Rules

- Each table has an auto-generated primary key(SERIAL) named `id`.
- User email addresses must be unique.
- All required fields are defined as `NOT NULL`.
- User roles are restricted to `attendee` and `organizer`, with `attendee` as the default.
- Booking statuses are restricted to `confirmed` and `cancelled`, with `confirmed` as the default.
- Event capacity must be greater than zero.
- Available seats must remain between zero and total capacity.
- Event ticket prices cannot be negative and support two decimal places.
- Each booking must reserve at least one ticket.
- Events initially have all their seats available.
- Confirmed bookings reduce available seats, while cancellations restore the reserved seats.
- Booking history is retained, including cancelled bookings.
- Booking totals preserve the ticket price at the time of booking.
- `created_at` and `updated_at` timestamps are automatically populated. The `updated_at` field is refreshed whenever a record is updated.

## SQL Queries

The `queries.sql` file contains four PostgreSQL queries designed to retrieve event and booking information.

| Query | Description | SQL Concepts |
|---|---|---|
| Query 1 | Booking history | `INNER JOIN`, `ORDER BY` |
| Query 2 | Events with no booking history | `NOT EXISTS`, `ORDER BY` |
| Query 3 | Available tech events | `WHERE`, `AND`, `ORDER BY` |
| Query 4 | Ticket sales and revenue | `WHERE`, `GROUP BY`, `HAVING`, `COUNT`, `SUM` |

### Query Details

**Query 1 – Booking History**

Retrieves every booking with the attendee's name, event information, ticket quantity, original booking total, and booking status. Cancelled bookings are included.

**Query 2 – Events with No Booking History**

Identifies events that have never received a booking, including events with no booking records at all.

**Query 3 – Available Tech Events**

Retrieves tech-category events with available seats that start on or after 1 February 2027 at 09:00 Dhaka time.

**Query 4 – Ticket Sales and Revenue**

Calculates confirmed booking counts, total tickets sold, and revenue for events with more than two confirmed bookings. Cancelled bookings are excluded from the calculations.

## Technologies Used

- **PostgreSQL** – Relational database management system
- **Lucidchart** – Entity Relationship Diagram (ERD) design

## Project Files

```text
EventHive/
│
├── README.md
└── queries.sql
```

## Conclusion

This assignment demonstrates relational database design using PostgreSQL, including primary and foreign keys, constraints, one-to-many and many-to-one relationships, and Query writing techniques and logic building. The design maintains booking history and supports accurate seat availability and revenue calculations.

##  Author

**Md Maruf Islam**
GitHub: [marufislamnadim](https://github.com/marufislamnadim)