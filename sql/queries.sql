-- Q1: Insert some data into a table
INSERT INTO cd.facilities (
    facid, name, membercost, guestcost, initialoutlay, monthlymaintenance
)
VALUES
    (9, 'Spa', 20, 30, 100000, 800);


-- Q2: Insert calculated data into a table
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



-- Q3: Update some existing data
UPDATE
    cd.facilities
SET
    initialoutlay = 10000
WHERE
    name = 'Tennis Court 2';


-- Q4: Update a row based on the contents of another row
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


-- Q5: Delete all bookings
DELETE FROM
    cd.bookings;


-- Q6:  Delete a member from the cd.members table
DELETE FROM
    cd.members
WHERE
    memid = 37;


-- Q7: Control which rows are retrieved - part 2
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


-- Q8: Basic string searches
SELECT
    *
FROM
    cd.facilities
WHERE
    name LIKE '%Tennis%';


-- Q9: Matching against multiple possible values
SELECT
    *
FROM
    cd.facilities
WHERE
    facid IN (1, 5);


-- Q10: Working with dates
SELECT
    memid,
    surname,
    firstname,
    joindate
FROM
    cd.members
WHERE
    joindate > '2012-09-01 00:00:00';


-- Q11: Combining results from multiple queries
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


-- Q12: Retrieve the start times of members' bookings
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

-- Q13:  Work out the start times of bookings for tennis courts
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


-- Q14:  Produce a list of all members, along with their recommender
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


-- Q15:  Produce a list of all members who have recommended another member
SELECT
    DISTINCT recommender.firstname,
             recommender.surname
FROM
    cd.members as recommendee
        INNER JOIN cd.members as recommender ON recommendee.recommendedby = recommender.memid
ORDER BY
    recommender.surname,
    recommender.firstname;


-- Q16: Produce a list of all members, along with their recommender, using no joins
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



-- Q17:  Count the number of recommendations each member makes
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


-- Q18:  List the total slots booked per facility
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


-- Q19:  List the total slots booked per facility in a given month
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


-- Q20:  List the total slots booked per facility per month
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


-- Q21:  Find the count of members who have made at least one booking
SELECT
    COUNT(DISTINCT b.memid)
FROM
    cd.bookings AS b;


-- Q22:  List each member's first booking after September 1st 2012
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


-- Q23:  Produce a list of member names, with each row containing the total member count
SELECT
    COUNT(m.memid) OVER (),
    m.firstname,
    m.surname
FROM
    cd.members AS m;


-- Q24:  Produce a numbered list of members
SELECT
    ROW_NUMBER() OVER (
    ORDER BY
      m.joindate ASC
  ) AS row_number,
    m.firstname,
    m.surname
FROM
    cd.members AS m;


-- Q25:  Output the facility id that has the highest number of slots booked, again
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


-- Q26:  Format the names of members
SELECT
    surname || ', ' || firstname AS name
FROM
    cd.members;


-- Q27:  Find telephone numbers with parentheses
SELECT
    memid,
    telephone
FROM
    cd.members
WHERE
    telephone LIKE '%(___)%'
ORDER BY
    memid ASC;


-- Q28: Count the number of members whose surname starts with each letter of the alphabet
SELECT
    substr (surname, 1, 1) AS letter,
    COUNT(*)
FROM
    cd.members
GROUP BY
    letter
ORDER BY
    letter;


