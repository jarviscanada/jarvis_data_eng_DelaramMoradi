# RDMBS and SQL

## Introduction

## SQL Queries

### Table Setup (DDL)
- cd.members
```
    CREATE TABLE if not exists cd.members
    (
       memid integer NOT null primary KEY, 
       surname varchar(200) NOT NULL, 
       firstname varchar(200) NOT NULL, 
       address varchar(300) NOT NULL, 
       zipcode integer NOT NULL, 
       telephone varchar(20) NOT NULL, 
       recommendedby integer not NULL REFERENCES cd.members(memid) ON DELETE SET null,
       joindate timestamp NOT NULL
    );
```
- cd.facilities
```
    CREATE TABLE if not exists cd.facilities
    (
       facid integer NOT null primary KEY, 
       name varchar(100) NOT NULL, 
       membercost numeric NOT NULL, 
       guestcost numeric NOT NULL, 
       initialoutlay numeric NOT NULL, 
       monthlymaintenance numeric NOT NULL
    );
```
- cd.bookings
```
      CREATE TABLE if not exists cd.bookings
    (
       bookid integer NOT null primary KEY, 
       facid integer NOT null REFERENCES cd.facilities(facid) ON DELETE SET null, 
       memid integer NOT null REFERENCES cd.members(memid) ON DELETE SET null, 
       starttime timestamp NOT NULL,
       slots integer NOT NULL
    );
```

### Question 1: Show all members

```sql
SELECT *
FROM cd.members
```

### Question 2: Lorem ipsum...

```sql
SELECT blah blah 
```


## Attributions
https://pgexercises.com/gettingstarted.html