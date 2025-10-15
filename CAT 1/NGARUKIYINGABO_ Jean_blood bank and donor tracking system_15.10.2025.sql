NGARUKIYINGABO Jean
reg:224019773
CAT 1: ADVANCED DATABASE TECHNOLOGY

### creating table with name: donor.

CREATE TABLE donor(
donor_id INT PRIMARY KEY,
full_name VARCHAR(200) NOT NULL,
gender VARCHAR(10) NOT NULL,
blood_group VARCHAR (5) NOT NULL,
contact VARCHAR(30) NOT NULL,
city VARCHAR(10) NOT NULL
); 

### creating table with name donation

CREATE TABLE donation(
donation_id INT PRIMARY KEY,
date_donated DATE NOT NULL DEFAULT CURRENT_DATE,
volume_ML INT NOT NULL CHECK (volume_ml BETWEEN 200 AND 450),
tested VARCHAR (10) NOT NULL,
status VARCHAR (20) NOT NULL
);

### creating table with name blood_unit with Enforcing CASCADE DELETE between Donation → BloodUnit..

CREATE TABLE blood_unit(
unit_id BIGINT PRIMARY KEY,
unit_type VARCHAR(20)NOT NULL,
donor_blood_group VARCHAR(3) NOT NULL,
collection_date DATE NOT NULL,
expiry_date DATE NOT NULL,
availability BOOLEAN NOT NULL,
donation_id INT REFERENCES donation(donation_id) ON DELETE CASCADE
);

###creating table with name recipient.

CREATE TABLE recipient(
recipient_id INT PRIMARY KEY,
full_name VARCHAR(20) NOT NULL,
blood_group VARCHAR(5) NOT NULL,
hospital VARCHAR(20) NOT NULL,
contact VARCHAR(20) NOT NULL
);

###creating table with name staff.

CREATE TABLE staff(
staff_id INT PRIMARY KEY,
staff_full_name VARCHAR(50) NOT NULL,
staff_role VARCHAR(20) NOT NULL,
depertement VARCHAR (20) NOT NULL,
contact VARCHAR(20) NOT NULL
);

### creating table with name transfusion.

CREATE TABLE transfusion(
transfusion_id INT PRIMARY KEY,
recipient_id INT REFERENCES  recipient(recipient_id), 
date_transfused DATE NOT NULL DEFAULT CURRENT_DATE,
staff_id INT REFERENCES staff(staff_id),
unit_id INT  REFERENCES blood_unit(unit_id )
);

###Inserting data for at least 10 donors and 10 blood units.

INSERT INTO donor(donor_id,full_name,gender,blood_group,contact,city)
VALUES
(1,'KARANGWA','FEMALE','A','0781111111','NORTH'),
(2,'KWIBUKA','MALE','AB','0782222222','SOUTH'),
(3,'MAHORO','FEMALE','B','0783333333','EAST'),
(4,'MPUNGA','MALE','O','07833333331','WEST'),
(5,'MUKANDAYISENGA','FEMALE','B','0784444444','NORTH'),
(6,'MUKASHYAKA','FEMALE','A','0785555555','SOUTH'),
(7,'MUSONERA','MALE','O','0786666666','EAST'),
(8,'NDANYUZWE','MALE','AB','0787777777','WEST'),
(9,'NGIZWENAYO','MALE','AB','0788888888','NORTH'),
(10,'UWASE','FEMALE','O','0789999999','SOUTH');

INSERT INTO blood_unit(unit_id, donation_id, donor_blood_group, unit_type, collection_date, expiry_date, availability)
VALUES
(001, NULL, 'A+', 'Plasma',    '2025-09-01', '2025-09-21', 'yes'),
(002, NULL, 'B+', 'Platelets', '2025-09-02', '2025-09-22', 'no'),
(003, NULL, 'O+', 'Whole',     '2025-09-03', '2025-09-23', 'yes'),
(004, NULL, 'AB+', 'RBC',      '2025-09-04', '2025-09-24', 'no'),
(005, NULL, 'A−', 'Plasma',    '2025-09-05', '2025-09-25', 'yes'),
(006, NULL, 'B−', 'Plasma',    '2025-09-06', '2025-09-26', 'no'),
(007, NULL, 'O−', 'RBC',       '2025-09-07', '2025-09-27', 'yes'),
(008, NULL, 'AB−','Platelets', '2025-09-08', '2025-09-28', 'no'),
(009, NULL, 'A+', 'Whole',     '2025-09-09', '2025-09-29', 'yes'),
(010, NULL, 'O+', 'RBC',       '2025-09-10', '2025-09-30', 'no');

###Retrieve total available blood per group.

SELECT 
    donor_blood_group AS blood_group,
    COUNT(*) AS total_available_units
FROM 
    blood_unit
WHERE 
    availability = 'yes'
GROUP BY 
    donor_blood_group
ORDER BY 
    donor_blood_group;

###Update unit status after transfusion.

UPDATE blood_unit
SET availability = 'no'
WHERE donor_blood_group = 'O+'
  AND availability = 'yes';

  ###Identify staff who performed the most transfusions.

INSERT INTO Staff (staff_id,staff_full_name,depertement, staff_role,contact)
VALUES
(1,'Uwimana','clinic','nurse','0791111111'),
(2,'byukusenge','Doctor','surgery','0792222222'),
(3,'Mukasa','Lab Technician','laboratory','0793333333'),
(4,'byamungu','specialiste','neurology','0794444444');

INSERT INTO Transfusion (transfusion_id,unit_id, staff_id, date_transfused)
VALUES
(1, 001, 1,'2025-10-01'),
(2, 002, 2,'2025-10-02'),
(3, 003, 2,'2025-10-03'),
(4, 004, 1,'2025-10-04'),
(5, 001, 1,'2025-10-05'),
(6, 002, 1,'2025-10-06'),
(7, 003, 3,'2025-10-07'),
(8, 004, 2,'2025-10-08'),
(9, 005, 3,'2025-10-09'),
(10,005, 4,'2025-10-10');


SELECT 
    s.staff_id,  -- <-- specify the Staff table alias
    s.staff_full_name || ' ' || s.staff_full_name AS staff_full_name,
    COUNT(t.transfusion_id) AS total_transfusions
FROM 
    Staff s
JOIN 
    Transfusion t 
    ON s.staff_id = t.staff_id
GROUP BY 
    s.staff_id, s.staff_full_name, s.staff_full_name
ORDER BY 
    total_transfusions DESC
LIMIT 3;

######Create a view summarizing transfusions by hospital.

SELECT 
    r.hospital,
    COUNT(t.transfusion_id) AS total_transfusions
FROM 
    Transfusion t
JOIN 
    Recipient r 
    ON t.recipient_id = r.recipient_id
GROUP BY 
    r.hospital
ORDER BY 
    total_transfusions DESC;

    ### Implement a trigger to mark expired blood units automatically

UPDATE blood_unit
SET availability = 'no'
WHERE expiry_date < CURRENT_DATE;

SELECT * FROM blood_unit;


