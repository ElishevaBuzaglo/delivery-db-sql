# Delivery DB — SQL Server

A SQL Server database for a package-delivery company: branches, couriers, packages, package pickup at the branch, and appointment scheduling per branch and service.

Built as a first-year SQL course project (T-SQL).

## Files

| File | What it contains |
|---|---|
| [ScriptDataBaseDelivery.sql](ScriptDataBaseDelivery.sql) | Schema (7 tables, primary/foreign keys, defaults) and sample data |
| [project.sql](project.sql) | Business logic: stored procedures, triggers, a view, functions and cursors |
| [examples.sql](examples.sql) | Example calls for the objects in `project.sql` |

## Schema

| Table | Purpose |
|---|---|
| `Branches` | Branch name, address and opening hours |
| `ServicesType` | Service types and how long each appointment takes |
| `ServicesBanch` | Which services each branch offers |
| `appointments` | Appointment slots per branch, service, date and time |
| `delivers` | Couriers |
| `DeliveringPackage` | Packages: weight, destination, recipient, price and discount |
| `RecivesPackage` | Package arrival at the branch and pickup by the recipient |

## What `project.sql` demonstrates

- **Stored procedures** — price by weight (`priceByweightP`), filling a branch's daily appointment slots from its opening hours (`fillTime`), a 5% discount on this month's packages for the courier with the most deliveries this month (`discountPrice`), and a reminder email through Database Mail for packages not yet collected (`sendingEmail`).
- **Triggers** — automatic pricing on insert (`tPrice`), blocking an already-booked slot (`checkTimeAvailable`), and stamping arrival and pickup dates (`recivedDate`, `collectedDate`).
- **Cursors** — generating slots for every branch and service (`runingAcursorHours`) and clearing yesterday's appointments (`runingAcursor`).
- **View** — packages not yet collected within 7 days of arrival (`notCollectedYet`).
- **Functions** — a table-valued daily schedule (`schedulesDay`), a scalar slot-availability check (`isTimeUnAvai`), and an inline function that combines courier and recipient emails with `UNION` (`allEmails`).
- **Window functions** — `ROW_NUMBER() OVER (PARTITION BY ...)` inside a CTE.

## Running it

1. Create the database. Hebrew text is stored in `varchar` columns, so use a Hebrew collation:
   ```sql
   CREATE DATABASE delivery COLLATE Hebrew_CI_AS;
   ```
2. Run `ScriptDataBaseDelivery.sql` in SSMS. It creates the tables and loads the sample data.
3. Run `project.sql`. It creates all the objects with `CREATE OR ALTER`, so it can be run again safely. This needs SQL Server 2016 SP1 or later.
4. Try the objects with `examples.sql`.
5. `sendingEmail` needs Database Mail configured with a profile named `Do_not_reply`.

All contact details in the sample data are placeholders.
