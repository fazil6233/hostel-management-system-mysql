

DROP DATABASE IF EXISTS hostel_db;
CREATE DATABASE hostel_db;
USE hostel_db;


CREATE TABLE hostels (
  hostel_id     INT AUTO_INCREMENT PRIMARY KEY,
  hostel_name   VARCHAR(50) NOT NULL UNIQUE,
  type          ENUM('Boys','Girls') NOT NULL,
  total_floors  INT CHECK (total_floors > 0),
  warden_name   VARCHAR(100) NOT NULL,
  warden_phone  VARCHAR(15) NOT NULL
);

CREATE TABLE students (
  student_id     INT AUTO_INCREMENT PRIMARY KEY,
  name           VARCHAR(100) NOT NULL,
  gender         ENUM('M','F','Other') NOT NULL,
  phone          VARCHAR(15) UNIQUE,
  email          VARCHAR(100) UNIQUE,
  address        VARCHAR(200),
  guardian_name  VARCHAR(100),
  guardian_phone VARCHAR(15),
  course         VARCHAR(50),
  join_date      DATE
);

CREATE TABLE rooms (
  room_id     INT AUTO_INCREMENT PRIMARY KEY,
  hostel_id   INT NOT NULL,
  room_number VARCHAR(10) NOT NULL,
  floor       INT,
  capacity    INT NOT NULL CHECK (capacity > 0),
  room_type   ENUM('AC','Non-AC') DEFAULT 'Non-AC',
  rent        DECIMAL(10,2) NOT NULL,
  UNIQUE (hostel_id, room_number),
  FOREIGN KEY (hostel_id) REFERENCES hostels(hostel_id)
    ON DELETE CASCADE
);

CREATE TABLE allocations (
  allocation_id  INT AUTO_INCREMENT PRIMARY KEY,
  student_id     INT NOT NULL,
  room_id        INT NOT NULL,
  check_in_date  DATE NOT NULL,
  check_out_date DATE,
  status         ENUM('Active','Vacated') DEFAULT 'Active',
  FOREIGN KEY (student_id) REFERENCES students(student_id)
    ON DELETE CASCADE,
  FOREIGN KEY (room_id) REFERENCES rooms(room_id)
    ON DELETE CASCADE
);

CREATE TABLE fees (
  fee_id       INT AUTO_INCREMENT PRIMARY KEY,
  student_id   INT NOT NULL,
  fee_type     ENUM('Rent','Mess','Deposit') NOT NULL,
  amount       DECIMAL(10,2) NOT NULL CHECK (amount > 0),
  amount_paid  DECIMAL(10,2) DEFAULT 0,
  due_date     DATE NOT NULL,
  payment_date DATE,
  payment_mode ENUM('Cash','UPI','Card','Bank Transfer'),
  status       ENUM('Pending','Partial','Paid') DEFAULT 'Pending',
  FOREIGN KEY (student_id) REFERENCES students(student_id)
    ON DELETE CASCADE
);

CREATE TABLE complaints (
  complaint_id  INT AUTO_INCREMENT PRIMARY KEY,
  student_id    INT NOT NULL,
  room_id       INT,
  category      ENUM('Electrical','Plumbing','Cleaning','Food','Furniture','Other') NOT NULL,
  description   VARCHAR(255),
  date_raised   DATE NOT NULL,
  status        ENUM('Open','In Progress','Resolved') DEFAULT 'Open',
  resolved_date DATE,
  FOREIGN KEY (student_id) REFERENCES students(student_id)
    ON DELETE CASCADE,
  FOREIGN KEY (room_id) REFERENCES rooms(room_id)
    ON DELETE SET NULL
);




INSERT INTO hostels (hostel_name, type, total_floors, warden_name, warden_phone) VALUES
('Sunrise Boys Hostel', 'Boys',  3, 'Ramesh Kulkarni',  '9822001001'),
('Everest Boys Hostel', 'Boys',  2, 'Anil Joshi',       '9822001003'),
('Lotus Girls Hostel',  'Girls', 2, 'Sunita Deshpande', '9822001002');

INSERT INTO students (name, gender, phone, email, address, guardian_name, guardian_phone, course, join_date) VALUES
('Rahul Sharma',   'M', '9000000001', 'rahul.s@mail.com',  'Pune, Maharashtra',      'Vijay Sharma',    '9100000001', 'B.Tech CSE',  '2025-07-01'),
('Amit Patil',     'M', '9000000002', 'amit.p@mail.com',   'Nashik, Maharashtra',    'Suresh Patil',    '9100000002', 'B.Tech CSE',  '2024-07-01'),
('Karan Mehta',    'M', '9000000003', 'karan.m@mail.com',  'Mumbai, Maharashtra',    'Rajesh Mehta',    '9100000003', 'B.Com',       '2025-07-01'),
('Sahil Khan',     'M', '9000000004', 'sahil.k@mail.com',  'Nagpur, Maharashtra',    'Iqbal Khan',      '9100000004', 'BBA',         '2024-07-01'),
('Rohan Verma',    'M', '9000000005', 'rohan.v@mail.com',  'Indore, Madhya Pradesh', 'Manoj Verma',     '9100000005', 'B.Sc IT',     '2026-07-01'),
('Vikram Singh',   'M', '9000000006', 'vikram.s@mail.com', 'Jaipur, Rajasthan',      'Harpal Singh',    '9100000006', 'B.Tech Mech', '2023-07-01'),
('Priya Nair',     'F', '9000000007', 'priya.n@mail.com',  'Kochi, Kerala',          'Mohan Nair',      '9100000007', 'B.Tech IT',   '2025-07-01'),
('Sneha Kulkarni', 'F', '9000000008', 'sneha.k@mail.com',  'Kolhapur, Maharashtra',  'Prakash Kulkarni','9100000008', 'BCA',         '2025-07-01'),
('Ananya Iyer',    'F', '9000000009', 'ananya.i@mail.com', 'Chennai, Tamil Nadu',    'Ravi Iyer',       '9100000009', 'MBA',         '2026-07-01'),
('Pooja Reddy',    'F', '9000000010', 'pooja.r@mail.com',  'Hyderabad, Telangana',   'Srinivas Reddy',  '9100000010', 'B.Tech ECE',  '2023-07-01');

INSERT INTO rooms (hostel_id, room_number, floor, capacity, room_type, rent) VALUES
(1, '101', 1, 2, 'Non-AC', 3000.00),
(1, '102', 1, 2, 'Non-AC', 3000.00),
(1, '201', 2, 3, 'AC',     5000.00),
(2, '101', 1, 2, 'Non-AC', 3200.00),
(2, '102', 1, 1, 'AC',     6000.00),
(2, '201', 2, 2, 'Non-AC', 3200.00),
(3, '101', 1, 2, 'Non-AC', 3000.00),
(3, '102', 1, 2, 'AC',     5000.00),
(3, '201', 2, 1, 'AC',     5500.00),
(3, '202', 2, 3, 'Non-AC', 2800.00);

INSERT INTO allocations (student_id, room_id, check_in_date, check_out_date, status) VALUES
(3,  3, '2025-07-01', '2026-01-15', 'Vacated'),
(1,  1, '2025-07-01', NULL, 'Active'),
(2,  1, '2024-07-01', NULL, 'Active'),
(3,  2, '2026-01-16', NULL, 'Active'),
(4,  4, '2024-07-01', NULL, 'Active'),
(5,  4, '2026-07-01', NULL, 'Active'),
(6,  5, '2023-07-01', NULL, 'Active'),
(7,  7, '2025-07-01', NULL, 'Active'),
(8,  7, '2025-07-01', NULL, 'Active'),
(9,  8, '2026-07-01', NULL, 'Active'),
(10, 9, '2023-07-01', NULL, 'Active');

INSERT INTO fees (student_id, fee_type, amount, amount_paid, due_date, payment_date, payment_mode, status) VALUES
(1,  'Deposit', 5000.00, 5000.00, '2026-06-30', '2026-06-25', 'UPI',           'Paid'),
(1,  'Rent',    3000.00, 3000.00, '2026-07-10', '2026-07-08', 'Cash',          'Paid'),
(2,  'Rent',    3000.00, 3000.00, '2026-07-10', '2026-07-09', 'UPI',           'Paid'),
(3,  'Rent',    3000.00, 0.00,    '2026-07-10', NULL,         NULL,            'Pending'),
(4,  'Rent',    3200.00, 3200.00, '2026-07-10', '2026-07-05', 'Card',          'Paid'),
(5,  'Rent',    3200.00, 1500.00, '2026-07-10', '2026-07-12', 'Cash',          'Partial'),
(6,  'Rent',    6000.00, 6000.00, '2026-07-10', '2026-07-07', 'Bank Transfer', 'Paid'),
(7,  'Rent',    3000.00, 3000.00, '2026-07-10', '2026-07-10', 'UPI',           'Paid'),
(8,  'Mess',    2500.00, 0.00,    '2026-07-10', NULL,         NULL,            'Pending'),
(9,  'Rent',    5000.00, 5000.00, '2026-07-10', '2026-07-06', 'UPI',           'Paid'),
(10, 'Rent',    5500.00, 2500.00, '2026-07-10', '2026-07-15', 'UPI',           'Partial'),
(2,  'Mess',    2500.00, 0.00,    '2026-08-10', NULL,         NULL,            'Pending');

INSERT INTO complaints (student_id, room_id, category, description, date_raised, status, resolved_date) VALUES
(1,  1, 'Electrical', 'Ceiling fan not working',      '2026-08-03', 'Resolved',    '2026-08-05'),
(4,  4, 'Plumbing',   'Tap leaking in bathroom',      '2026-08-10', 'Resolved',    '2026-08-12'),
(7,  7, 'Cleaning',   'Room not cleaned for 3 days',  '2026-09-02', 'In Progress', NULL),
(3,  2, 'Furniture',  'Study table broken',           '2026-09-15', 'Open',        NULL),
(8,  7, 'Food',       'Poor quality food in dinner',  '2026-10-01', 'Open',        NULL),
(10, 9, 'Electrical', 'Light bulb needs replacement', '2026-10-06', 'Resolved',    '2026-10-07');


