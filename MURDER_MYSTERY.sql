-- ​murder​ that occurred sometime on ​Jan.15, 2018​ 
-- it took place in ​SQL City​. 

SELECT *
FROM crime_scene_report
WHERE city == "SQL City" AND  type == 'murder' AND date == 20180115

-- The first witness lives at the last house on "Northwestern Dr".
-- The second witness, named Annabel, lives somewhere on "Franklin Ave".

--witness 2

SELECT *
FROM person
WHERE address_street_name =="Franklin Ave" AND name ="Annabel Miller"
--id = 16371


SELECT *
FROM interview
WHERE person_id = 16371

--I saw the murder happen, and I recognized the killer from my gym when I was working out last week on January the 9th.


SELECT *
FROM get_fit_now_member
WHERE person_id = 16371

--id 90081

SELECT *
FROM get_fit_now_check_in
WHERE membership_id == 90081

--check_in_time==1600 AND check_out_time==1700

SELECT *
	--membership_id
FROM get_fit_now_check_in
WHERE check_in_date == 20180109 

-- SUSPECTS 
--membership_id	==48Z7A ,48Z55

SELECT *
FROM get_fit_now_member
WHERE id = "48Z7A" OR id = "48Z55"

-- M_ID = 48Z7A  == person_id = 28819
-- M_ID = 48Z55  == person_id = 67318

SELECT *
FROM person
where id == 28819 Or id == 67318

-- M_ID = 48Z7A  == person_id = 28819, license_id	== 173289 ,ssn =138909730
-- M_ID = 48Z55  == person_id = 67318, license_id	==423327.ssn= 871539279

--witness 1

SELECT *
FROM person
WHERE address_street_name = 'Northwestern Dr'
AND address_number = (
    SELECT MAX(address_number)
    FROM person
    WHERE address_street_name = 'Northwestern Dr'
);


-- id = 14887

SELECT*
FROM interview
WHERE person_id = 14887

--I heard a gunshot and then saw a man run out. He had a "Get Fit Now Gym" bag. The membership number on the bag started with "48Z". Only gold members have those bags. The man got into a car with a plate that included "H42W".
--The membership number on the bag started with "48Z". 
--. The man got into a car with a plate that included "H42W".

-- M_ID = 48Z55  == person_id = 67318, license_id	==423327.ssn= 871539279

SELECT*
FROM drivers_license
WHERE id = 423327

--plate_number == 0H42W2 ,car_model ==Spark LS

SELECT *
FROM person
WHERE id = 67318

SELECT *
FROM interview
WHERE person_id = 67318

--MURDERED FOUND -> HE TOLD WHO HIRED HIM
/*I was hired by a woman with a lot of money. I don't know her name but I know 
she's around 5'5" (65") or 5'7" (67").She has red hair and she drives a Tesla Model S.
I know that she attended the SQL Symphony Concert 3 times in December 2017.*/

SELECT*
FROM drivers_license
WHERE gender == "female" AND hair_color == "red" AND car_make == "Tesla"

--3suspects
-- 1> lis_id =202298
-- 2> lis_id = 291182
-- 3> lis_id = 918773

SELECT *
FROM person
WHERE license_id == 202298 OR license_id ==291182 OR license_id == 918773

--id1 = 78881 , id2  = 90700 , id = 99716

SELECT *
FROM facebook_event_checkin
WHERE person_id	== 78881 OR person_id	== 90700 OR person_id	== 99716
--GROUP BY person_id	==99716

SELECT *
FROM person
WHERE id = 99716


--  FINAL SOLUTION THE MAIN MASTER MIND

INSERT INTO solution VALUES (1, 'Miranda Priestly');
        
        SELECT value FROM solution;