# Wedding Event Management Database

## About the Project
A database project designed to manage wedding events and organize the main operations involved in event planning.

The system stores and manages information about clients, events, venues, vendors, services, planners, and payments.

## Database Tables

The database consists of the following tables:

- **Client:** Stores client information, including names, phone numbers, and emails.
- **Event:** Stores event details such as date, type, guest count, budget, and status.
- **Venue:** Contains venue information, including location, capacity, and rental price.
- **Vendor:** Stores vendor details and contact information.
- **Service:** Contains available services, descriptions, and base prices.
- **Payment:** Records payment details, amounts, dates, methods, and statuses.
- **Planner:** Stores event planner information.
- **Event_Service:** A junction table connecting events with their selected services.
- **Event_Planner:** A junction table connecting events with their assigned planners.

## Database Relationships

- Each client can have multiple events.
- Each event is associated with one venue.
- Each event can have multiple payments.
- Each vendor can provide multiple services.
- Events and services have a many-to-many relationship.
- Events and planners have a many-to-many relationship.

## Main Features

- Client and event management.
- Venue management and booking information.
- Vendor and service management.
- Event planner assignment.
- Payment tracking.
- Relational data organization using Primary Keys and Foreign Keys.
- Data integrity through UNIQUE constraints.

## Project Purpose
The main goal of this project is to apply database concepts and SQL skills to build a structured database for managing wedding events efficiently.

---

**Academic Database Project**
