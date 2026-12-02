# RDBMS and SQL

## Introduction
The goal of this project is to create a database for a country club's data and
write queries to answer questions regarding the data. The database is a PostgreSQL database in Docker,
the tables are created using DDL (Data Definition Language) in [DBeaver](https://dbeaver.io/) (a database management tool),
and the questions are responded to using DQL (Data Query Language). The queries cover a wide variety of SQL concepts, including
aggregate functions, subqueries, and window functions.

## SQL Queries

### Table Setup (DDL)
- cd.members
```sql
CREATE TABLE if not exists cd.members (
                                          memid integer NOT null primary KEY,
                                          surname varchar(200) NOT NULL,
    firstname varchar(200) NOT NULL,
    address varchar(300) NOT NULL,
    zipcode integer NOT NULL,
    telephone varchar(20) NOT NULL,
    recommendedby integer not NULL REFERENCES cd.members(memid) ON DELETE
    SET
    null,
    joindate timestamp NOT NULL
    );

```
- cd.facilities
```sql
CREATE TABLE if not exists cd.facilities (
                                             facid integer NOT null primary KEY,
                                             name varchar(100) NOT NULL,
    membercost numeric NOT NULL,
    guestcost numeric NOT NULL,
    initialoutlay numeric NOT NULL,
    monthlymaintenance numeric NOT NULL
    );

```
- cd.bookings
```sql
      CREATE TABLE if not exists cd.bookings
    (
       bookid integer NOT null primary KEY, 
       facid integer NOT null REFERENCES cd.facilities(facid) ON DELETE SET null, 
       memid integer NOT null REFERENCES cd.members(memid) ON DELETE SET null, 
       starttime timestamp NOT NULL,
       slots integer NOT NULL
    );
```

### Question 1: Insert some data into a table

```sql
INSERT INTO cd.facilities (
    facid, name, membercost, guestcost, initialoutlay, monthlymaintenance
)
VALUES
    (9, 'Spa', 20, 30, 100000, 800);
```

### Question 2: Insert calculated data into a table

```sql
INSERT INTO cd.facilities (
    facid, name, membercost, guestcost,
    initialoutlay, monthlymaintenance
)
VALUES
    (
        (
            SELECT
                MAX(facid)
            FROM
                cd.facilities
        )+ 1,
        'Spa',
        20,
        30,
        100000,
        800
    );

```

### Question 3:  Update some existing data
```sql
UPDATE 
  cd.facilities 
SET 
  initialoutlay = 10000 
WHERE 
  name = 'Tennis Court 2';
```


### Question 4:  Update a row based on the contents of another row
```sql
UPDATE 
  cd.facilities 
SET 
  membercost = 1.1 *(
    SELECT 
      membercost 
    FROM 
      cd.facilities 
    WHERE 
      name = 'Tennis Court 1'
  ), 
  guestcost = 1.1 *(
    SELECT 
      guestcost 
    FROM 
      cd.facilities 
    WHERE 
      name = 'Tennis Court 1'
  ) 
WHERE 
  name = 'Tennis Court 2';
```


### Question 5: Delete all bookings
```sql
DELETE FROM
    cd.bookings;
```


### Question 6:  Delete a member from the cd.members table
```sql
DELETE FROM 
  cd.members 
WHERE 
  memid = 37;
```


### Question 7: Control which rows are retrieved - part 2
```sql
SELECT 
  facid, 
  name, 
  membercost, 
  monthlymaintenance 
FROM 
  cd.facilities 
WHERE 
  membercost != 0 
  AND membercost < 0.02 * monthlymaintenance;
```


### Question 8: Basic string searches
```sql
SELECT 
  * 
FROM 
  cd.facilities 
WHERE 
  name LIKE '%Tennis%';
```


### Question 9: Matching against multiple possible values
```sql
SELECT 
  * 
FROM 
  cd.facilities 
WHERE 
  facid IN (1, 5);
```


### Question 10: Working with dates
```sql
SELECT 
  memid, 
  surname, 
  firstname, 
  joindate 
FROM 
  cd.members 
WHERE 
  joindate > '2012-09-01 00:00:00';
```


### Question 11: Combining results from multiple queries
```sql
(
  SELECT 
    surname 
  FROM 
    cd.members
) 
UNION 
  (
    SELECT 
      name 
    FROM 
      cd.facilities
  );
```


### Question 12: Retrieve the start times of members' bookings
```sql
SELECT 
  cd.bookings.starttime 
FROM 
  cd.bookings 
WHERE 
  memid = (
    SELECT 
      memid 
    FROM 
      cd.members 
    WHERE 
      firstname = 'David' 
      AND surname = 'Farrell'
  );
```


### Question 13:  Work out the start times of bookings for tennis courts
```sql
SELECT 
  cd.bookings.starttime, 
  cd.facilities.name 
FROM 
  cd.bookings 
  LEFT JOIN cd.facilities ON cd.bookings.facid = cd.facilities.facid 
WHERE 
  (
    cd.facilities.name LIKE 'Tennis Court%'
  ) 
  AND (
    cd.bookings.starttime BETWEEN '2012-09-21' 
    AND '2012-09-22'
  ) 
ORDER BY 
  cd.bookings.starttime;
```


### Question 14:  Produce a list of all members, along with their recommender
```sql
SELECT 
  recommendee.firstname, 
  recommendee.surname, 
  recommender.firstname, 
  recommender.surname 
FROM 
  cd.members as recommendee 
  LEFT JOIN cd.members as recommender ON recommendee.recommendedby = recommender.memid 
ORDER BY 
  recommendee.surname, 
  recommendee.firstname;
```


### Question 15:  Produce a list of all members who have recommended another member
```sql
SELECT 
  DISTINCT recommender.firstname, 
  recommender.surname 
FROM 
  cd.members as recommendee 
  INNER JOIN cd.members as recommender ON recommendee.recommendedby = recommender.memid 
ORDER BY 
  recommender.surname, 
  recommender.firstname;
```


### Question 16: Produce a list of all members, along with their recommender, using no joins
```sql
SELECT 
  DISTINCT recommendee.firstname || ' ' || recommendee.surname AS member, 
  (
    SELECT 
      recommender.firstname || ' ' || recommender.surname AS recommender 
    FROM 
      cd.members recommender 
    WHERE 
      recommender.memid = recommendee.recommendedby
  ) 
FROM 
  cd.members AS recommendee 
ORDER BY 
  member;
```


### Question 17:  Count the number of recommendations each member makes
```sql
SELECT 
  recommendedby, 
  COUNT(recommendedby) 
FROM 
  cd.members 
WHERE 
  recommendedby IS NOT NULL 
GROUP BY 
  recommendedby 
ORDER BY 
  recommendedby ASC;
```


### Question 18:  List the total slots booked per facility
```sql
SELECT 
  f.facid, 
  SUM(b.slots) 
FROM 
  cd.facilities AS f 
  LEFT JOIN cd.bookings AS b ON f.facid = b.facid 
GROUP BY 
  f.facid 
ORDER BY 
  f.facid;
```


### Question 19:  List the total slots booked per facility in a given month
```sql
SELECT 
  f.facid, 
  SUM(b.slots) AS "Total Slots" 
FROM 
  cd.facilities AS f 
  LEFT JOIN cd.bookings AS b ON f.facid = b.facid 
WHERE 
  b.starttime BETWEEN '2012-09-01 00:00:00' 
  AND '2012-09-30 23:59:59' 
GROUP BY 
  f.facid 
ORDER BY 
  "Total Slots";
```


### Question 20:  List the total slots booked per facility per month
```sql
SELECT 
  facid, 
  EXTRACT(
    month 
    FROM 
      starttime
  ) AS month, 
  SUM(slots) AS "Total Slots" 
FROM 
  cd.bookings 
WHERE 
  EXTRACT(
    year 
    FROM 
      starttime
  ) = 2012 
GROUP BY 
  facid, 
  month 
ORDER BY 
  facid, 
  month;
```


### Question 21:  Find the count of members who have made at least one booking
```sql
SELECT
    COUNT(DISTINCT b.memid)
FROM
    cd.bookings AS b;
```


### Question 22:  List each member's first booking after September 1st 2012
```sql
SELECT 
  m.surname, 
  m.firstname, 
  m.memid, 
  MIN(b.starttime) 
FROM 
  cd.members AS m 
  LEFT JOIN cd.bookings AS b ON m.memid = b.memid 
WHERE 
  b.starttime >= '2012-09-01 00:00:00' 
GROUP BY 
  m.memid 
ORDER BY 
  m.memid;
```


### Question 23:  Produce a list of member names, with each row containing the total member count

```sql
SELECT 
  COUNT(m.memid) OVER (), 
  m.firstname, 
  m.surname 
FROM 
  cd.members AS m;
```


### Question 24:  Produce a numbered list of members
```sql
SELECT
    ROW_NUMBER() OVER (
    ORDER BY 
      m.joindate ASC
  ) AS row_number,
    m.firstname,
    m.surname
FROM
    cd.members AS m;
```


### Question 25:  Output the facility id that has the highest number of slots booked, again
```sql
SELECT 
  facid, 
  total 
FROM 
  (
    SELECT 
      facid, 
      SUM(slots) AS total, 
      RANK() OVER (
        ORDER BY 
          SUM(slots) DESC
      ) AS rank 
    FROM 
      cd.bookings 
    GROUP BY 
      facid
  ) 
WHERE 
  rank = 1;
```


### Question 26:  Format the names of members
```sql
SELECT 
  surname || ', ' || firstname AS name 
FROM 
  cd.members;
```


### Question 27:  Find telephone numbers with parentheses
```sql
SELECT 
  memid, 
  telephone 
FROM 
  cd.members 
WHERE 
  telephone LIKE '%(___)%' 
ORDER BY 
  memid ASC;
```


### Question 28: Count the number of members whose surname starts with each letter of the alphabet
```sql
SELECT 
  substr (surname, 1, 1) AS letter, 
  COUNT(*) 
FROM 
  cd.members 
GROUP BY 
  letter 
ORDER BY 
  letter;
```



## Attributions

Exercises are from 
<a href="https://pgexercises.com/">PostgreSQL Exercises</a>
by <a href="http://www.zaltys.net/">Alisdair Owens</a>
licensed under <a href="https://creativecommons.org/licenses/by-sa/3.0/">CC BY-SA 3.0</a>.