create database edu_management;
use edu_management;
CREATE TABLE Parents ( 
 ParentID INT PRIMARY KEY, 
 FirstName VARCHAR(50) NOT NULL, 
 LastName VARCHAR(50), 
 PhoneNumber VARCHAR(15) 
); 
 CREATE TABLE Departments ( 
 DepartmentID INT PRIMARY KEY, 
 DepartmentName VARCHAR(100) NOT NULL 
); 
CREATE TABLE TeacherType ( 
 TeacherTypeID INT PRIMARY KEY, 
 TypeName VARCHAR(50) NOT NULL 
); 
CREATE TABLE Teachers ( 
 TeacherID INT PRIMARY KEY, 
 FirstName VARCHAR(50) NOT NULL, 
 LastName VARCHAR(50), 
 DateOfBirth DATE, 
 Gender VARCHAR(10), 
 Email VARCHAR(100), 
 Phone VARCHAR(15), 
 DepartmentID INT, 
 TeacherTypeID INT, 
 FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID), 
 FOREIGN KEY (TeacherTypeID) REFERENCES TeacherType(TeacherTypeID) 
); 
CREATE TABLE Classrooms ( 
 ClassroomID INT PRIMARY KEY, 
 ClassroomName VARCHAR(50), 
 Capacity INT 
); 
CREATE TABLE Students ( 
 StudentID INT PRIMARY KEY, 
 FirstName VARCHAR(50) NOT NULL, 
 LastName VARCHAR(50), 
 DateOfBirth DATE, 
 Gender VARCHAR(10), 
 Address VARCHAR(200), 
 Phone VARCHAR(15), 
 Email VARCHAR(100), 
 ParentID INT, 
 ClassroomID INT, 
 FOREIGN KEY (ParentID) REFERENCES Parents(ParentID), 
 FOREIGN KEY (ClassroomID) REFERENCES Classrooms(ClassroomID) 
); 
CREATE TABLE Courses ( 
 CourseID INT PRIMARY KEY, 
 CourseName VARCHAR(100) NOT NULL, 
 Description TEXT, 
 TeacherID INT, 
 DepartmentID INT, 
 FOREIGN KEY (TeacherID) REFERENCES Teachers(TeacherID), 
 FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID) 
); 
CREATE TABLE Enrollments ( 
 EnrollmentID INT PRIMARY KEY, 
 StudentID INT, 
 CourseID INT, 
 EnrollmentDate DATE,
  FOREIGN KEY (StudentID) REFERENCES Students(StudentID), 
 FOREIGN KEY (CourseID) REFERENCES Courses(CourseID) 
); 
CREATE TABLE Attendance ( 
 AttendanceID INT PRIMARY KEY, 
 StudentID INT, 
 CourseID INT, 
 Date DATE, 
 Status VARCHAR(10) CHECK (Status IN ('Present', 'Absent')), 
 FOREIGN KEY (StudentID) REFERENCES Students(StudentID), 
 FOREIGN KEY (CourseID) REFERENCES Courses(CourseID) 
); 
CREATE TABLE Exams ( 
 ExamID INT PRIMARY KEY, 
 ExamName VARCHAR(100), 
 CourseID INT, 
 ExamDate DATE, 
 FOREIGN KEY (CourseID) REFERENCES Courses(CourseID) 
); 
CREATE TABLE ExamResults ( 
 ExamResultID INT PRIMARY KEY, 
 StudentID INT, 
 ExamID INT, 
 Score DECIMAL(5,2), 
 FOREIGN KEY (StudentID) REFERENCES Students(StudentID), 
 FOREIGN KEY (ExamID) REFERENCES Exams(ExamID) 
); 
CREATE TABLE Assignments ( 
 AssignmentID INT PRIMARY KEY, 
 AssignmentName VARCHAR(100), 
 CourseID INT, 
 DueDate DATE, 
 FOREIGN KEY (CourseID) REFERENCES Courses(CourseID) 
);
CREATE TABLE Events ( 
 EventID INT PRIMARY KEY, 
 EventName VARCHAR(100), 
 Date DATE, 
 Location VARCHAR(200) 
); 
CREATE TABLE Fees ( 
 FeeID INT PRIMARY KEY, 
 StudentID INT, 
 Amount DECIMAL(10,2), 
 DueDate DATE, 
 PaidDate DATE, 
 FOREIGN KEY (StudentID) REFERENCES Students(StudentID) 
); 
INSERT INTO Parents VALUES (1, 'Suresh', 'Kumar', '9470433895'); 
INSERT INTO Parents VALUES (2, 'Ananya', 'Pillai', '9212620246'); 
INSERT INTO Parents VALUES (3, 'Rohit', 'Naidu', '9263658288'); 
INSERT INTO Parents VALUES (4, 'Karthik', 'Reddy', '9927659234'); 
INSERT INTO Parents VALUES (5, 'Ishita', 'Verma', '9520659348'); 
INSERT INTO Parents VALUES (6, 'Arjun', 'Pillai', '9148259656'); 
INSERT INTO Parents VALUES (7, 'Aarav', 'Pillai', '9559678615'); 
INSERT INTO Parents VALUES (8, 'Sneha', 'Naidu', '9871714636'); 
INSERT INTO Parents VALUES (9, 'Sneha', 'Kumar', '9275787446'); 
INSERT INTO Parents VALUES (10, 'Ravi', 'Pillai', '9590890226'); 
INSERT INTO Parents VALUES (11, 'Neha', 'Gowda', '9917171900'); 
INSERT INTO Parents VALUES (12, 'Sneha', 'Patel', '9976244929'); 
INSERT INTO Parents VALUES (13, 'Pooja', 'Pillai', '9270454101'); 
INSERT INTO Parents VALUES (14, 'Suresh', 'Sharma', '9938738114'); 
INSERT INTO Parents VALUES (15, 'Vivaan', 'Iyer', '9830293767'); 
INSERT INTO Parents VALUES (16, 'Vivaan', 'Iyer', '9167079961'); 
INSERT INTO Parents VALUES (17, 'Sai', 'Patel', '9523380285'); 
INSERT INTO Parents VALUES (18, 'Ananya', 'Sharma', '9680056744'); 
INSERT INTO Parents VALUES (19, 'Latha', 'Patel', '9917189932'); 
INSERT INTO Parents VALUES (20, 'Latha', 'Gowda', '9763579141'); 
INSERT INTO Parents VALUES (21, 'Karthik', 'Iyer', '9427669314'); 
INSERT INTO Parents VALUES (22, 'Suresh', 'Sharma', '9329468715'); 
INSERT INTO Parents VALUES (23, 'Aarav', 'Sharma', '9307860758'); 
INSERT INTO Parents VALUES (24, 'Harini', 'Sharma', '9759043859'); 
INSERT INTO Parents VALUES (25, 'Pranav', 'Gowda', '9258352384'); 
INSERT INTO Parents VALUES (26, 'Aditya', 'Patel', '9639635482'); 
INSERT INTO Parents VALUES (27, 'Diya', 'Gowda', '9507240451'); 
INSERT INTO Parents VALUES (28, 'Sai', 'Gowda', '9678423148'); 
INSERT INTO Parents VALUES (29, 'Karthik', 'Naidu', '9788128134'); 
INSERT INTO Parents VALUES (30, 'Sai', 'Naidu', '9178524572'); 
INSERT INTO Parents VALUES (31, 'Arjun', 'Iyer', '9525763563'); 
INSERT INTO Parents VALUES (32, 'Ravi', 'Iyer', '9209176216'); 
INSERT INTO Parents VALUES (33, 'Meera', 'Iyer', '9592042777'); 
INSERT INTO Parents VALUES (34, 'Neha', 'Patel', '9592892686'); 
INSERT INTO Parents VALUES (35, 'Pranav', 'Kumar', '9480884380'); 
INSERT INTO Parents VALUES (36, 'Neha', 'Verma', '9432120258'); 
INSERT INTO Parents VALUES (37, 'Suresh', 'Naidu', '9313617265'); 
INSERT INTO Parents VALUES (38, 'Harini', 'Sharma', '9766180558'); 
INSERT INTO Parents VALUES (39, 'Suresh', 'Iyer', '9588656331'); 
INSERT INTO Parents VALUES (40, 'Sai', 'Gowda', '9619067330'); 
INSERT INTO Parents VALUES (41, 'Ravi', 'Verma', '9207383043'); 
INSERT INTO Parents VALUES (42, 'Vihaan', 'Pillai', '9939392131'); 
INSERT INTO Parents VALUES (43, 'Rohit', 'Sharma', '9705955258'); 
INSERT INTO Parents VALUES (44, 'Sneha', 'Sharma', '9240830471'); 
INSERT INTO Parents VALUES (45, 'Pranav', 'Naidu', '9635604696'); 
INSERT INTO Parents VALUES (46, 'Suresh', 'Mishra', '9968233103'); 
INSERT INTO Parents VALUES (47, 'Diya', 'Mishra', '9933292995'); 
INSERT INTO Parents VALUES (48, 'Harini', 'Sharma', '9911356838'); 
INSERT INTO Parents VALUES (49, 'Ananya', 'Mishra', '9565444069'); 
INSERT INTO Parents VALUES (50, 'Aarav', 'Verma', '9539944717'); 
INSERT INTO Parents VALUES (51, 'Aarav', 'Reddy', '9380991671'); 
INSERT INTO Parents VALUES (52, 'Pranav', 'Gowda', '9792234243'); 
INSERT INTO Parents VALUES (53, 'Harini', 'Verma', '9357223799'); 
INSERT INTO Parents VALUES (54, 'Sneha', 'Patel', '9303776690'); 
INSERT INTO Parents VALUES (55, 'Meera', 'Mishra', '9501899091'); 
INSERT INTO Parents VALUES (56, 'Ishita', 'Iyer', '9780775150'); 
INSERT INTO Parents VALUES (57, 'Karthik', 'Pillai', '9847686965'); 
INSERT INTO Parents VALUES (58, 'Pranav', 'Sharma', '9698497789'); 
INSERT INTO Parents VALUES (59, 'Ananya', 'Pillai', '9827331191'); 
INSERT INTO Parents VALUES (60, 'Ananya', 'Mishra', '9791276583'); 
INSERT INTO Departments VALUES (1, 'Computer Science'); 
INSERT INTO Departments VALUES (2, 'Mathematics'); 
INSERT INTO Departments VALUES (3, 'Physics'); 
INSERT INTO Departments VALUES (4, 'English'); 
INSERT INTO Departments VALUES (5, 'Commerce'); 
INSERT INTO Departments VALUES (6, 'Arts'); 
INSERT INTO TeacherType VALUES (1, 'Permanent'); 
INSERT INTO TeacherType VALUES (2, 'Visiting'); 
INSERT INTO TeacherType VALUES (3, 'Assistant'); 
INSERT INTO Teachers VALUES (1, 'Ravi', 'Verma', '1983-03-25', 'Female', 
'ravi.verma@school.com', '9675715311', 5, 1); 
INSERT INTO Teachers VALUES (2, 'Sai', 'Kumar', '1973-01-17', 'Male', 
'sai.kumar@school.com', '9422096529', 5, 1); 
INSERT INTO Teachers VALUES (3, 'Vivaan', 'Naidu', '1973-01-20', 'Female', 
'vivaan.naidu@school.com', '9197973489', 2, 2); 
INSERT INTO Teachers VALUES (4, 'Harini', 'Verma', '1974-07-06', 'Female', 
'harini.verma@school.com', '9218121265', 1, 1); 
INSERT INTO Teachers VALUES (5, 'Latha', 'Iyer', '1980-07-25', 'Female', 
'latha.iyer@school.com', '9450175634', 6, 3); 
INSERT INTO Teachers VALUES (6, 'Karthik', 'Naidu', '1971-12-08', 'Male', 
'karthik.naidu@school.com', '9128776505', 6, 2); 
INSERT INTO Teachers VALUES (7, 'Diya', 'Naidu', '1983-10-22', 'Male', 
'diya.naidu@school.com', '9506823496', 1, 3); 
INSERT INTO Teachers VALUES (8, 'Pooja', 'Naidu', '1986-01-12', 'Male', 
'pooja.naidu@school.com', '9135699694', 2, 1); 
INSERT INTO Teachers VALUES (9, 'Harini', 'Kumar', '1989-11-09', 'Female', 
'harini.kumar@school.com', '9960694211', 6, 3); 
INSERT INTO Teachers VALUES (10, 'Aditya', 'Sharma', '1976-04-06', 'Female', 
'aditya.sharma@school.com', '9941053103', 3, 1); 
INSERT INTO Teachers VALUES (11, 'Suresh', 'Reddy', '1987-04-02', 'Female', 
'suresh.reddy@school.com', '9943398606', 3, 3); 
INSERT INTO Teachers VALUES (12, 'Karthik', 'Reddy', '1987-01-14', 'Male', 
'karthik.reddy@school.com', '9670208832', 5, 1); 
INSERT INTO Teachers VALUES (13, 'Ravi', 'Gowda', '1984-03-08', 'Male', 
'ravi.gowda@school.com', '9416604813', 5, 2); 
INSERT INTO Teachers VALUES (14, 'Karthik', 'Sharma', '1975-08-24', 'Male', 
'karthik.sharma@school.com', '9375919118', 6, 2); 
INSERT INTO Teachers VALUES (15, 'Rohit', 'Verma', '1985-04-14', 'Male', 
'rohit.verma@school.com', '9116350640', 4, 3); 
INSERT INTO Teachers VALUES (16, 'Karthik', 'Kumar', '1990-07-02', 'Male', 
'karthik.kumar@school.com', '9603031168', 3, 2); 
INSERT INTO Teachers VALUES (17, 'Pranav', 'Kumar', '1990-05-17', 'Male', 
'pranav.kumar@school.com', '9543003675', 4, 3); 
INSERT INTO Teachers VALUES (18, 'Neha', 'Gowda', '1971-01-17', 'Female', 
'neha.gowda@school.com', '9553703461', 4, 2); 
INSERT INTO Teachers VALUES (19, 'Ananya', 'Gowda', '1983-09-30', 'Female', 
'ananya.gowda@school.com', '9775460954', 5, 2); 
INSERT INTO Teachers VALUES (20, 'Karthik', 'Verma', '1986-03-24', 'Female', 
'karthik.verma@school.com', '9667547900', 2, 3); 
INSERT INTO Teachers VALUES (21, 'Ravi', 'Mishra', '1979-01-11', 'Female', 
'ravi.mishra@school.com', '9549872468', 4, 3); 
INSERT INTO Teachers VALUES (22, 'Aditya', 'Gowda', '1976-04-26', 'Female', 
'aditya.gowda@school.com', '9846336408', 6, 3); 
INSERT INTO Teachers VALUES (23, 'Ishita', 'Naidu', '1972-11-01', 'Male', 
'ishita.naidu@school.com', '9273204586', 2, 3); 
INSERT INTO Teachers VALUES (24, 'Sai', 'Naidu', '1975-08-23', 'Male', 
'sai.naidu@school.com', '9247768557', 1, 3); 
INSERT INTO Teachers VALUES (25, 'Vihaan', 'Verma', '1974-05-07', 'Male', 
'vihaan.verma@school.com', '9910977926', 5, 3); 
INSERT INTO Teachers VALUES (26, 'Pooja', 'Pillai', '1976-03-09', 'Female', 
'pooja.pillai@school.com', '9176900460', 5, 3); 
INSERT INTO Teachers VALUES (27, 'Harini', 'Naidu', '1979-06-03', 'Female', 
'harini.naidu@school.com', '9696476977', 2, 1); 
INSERT INTO Teachers VALUES (28, 'Aarav', 'Sharma', '1981-11-24', 'Female', 
'aarav.sharma@school.com', '9580166623', 3, 1); 
INSERT INTO Teachers VALUES (29, 'Suresh', 'Verma', '1977-08-07', 'Male', 
'suresh.verma@school.com', '9918132980', 5, 2); 
INSERT INTO Teachers VALUES (30, 'Latha', 'Pillai', '1989-10-06', 'Female', 
'latha.pillai@school.com', '9105668481', 5, 2); 
INSERT INTO Teachers VALUES (31, 'Harini', 'Reddy', '1979-11-18', 'Female', 
'harini.reddy@school.com', '9544027284', 5, 3); 
INSERT INTO Teachers VALUES (32, 'Aditya', 'Pillai', '1990-10-23', 'Male', 
'aditya.pillai@school.com', '9224151477', 6, 2); 
INSERT INTO Teachers VALUES (33, 'Karthik', 'Reddy', '1984-03-14', 'Male', 
'karthik.reddy@school.com', '9811670142', 5, 3); 
INSERT INTO Teachers VALUES (34, 'Arjun', 'Patel', '1984-08-12', 'Female', 
'arjun.patel@school.com', '9123408432', 3, 2); 
INSERT INTO Teachers VALUES (35, 'Vivaan', 'Patel', '1972-05-17', 'Female', 
'vivaan.patel@school.com', '9407230265', 5, 3); 
INSERT INTO Teachers VALUES (36, 'Ishita', 'Reddy', '1972-09-26', 'Male', 
'ishita.reddy@school.com', '9262297473', 3, 2); 
INSERT INTO Teachers VALUES (37, 'Karthik', 'Patel', '1985-04-08', 'Female', 
'karthik.patel@school.com', '9696709366', 1, 2); 
INSERT INTO Teachers VALUES (38, 'Aarav', 'Gowda', '1972-09-02', 'Female', 
'aarav.gowda@school.com', '9601340663', 5, 1); 
INSERT INTO Teachers VALUES (39, 'Meera', 'Pillai', '1986-11-15', 'Male', 
'meera.pillai@school.com', '9292469455', 5, 1); 
INSERT INTO Teachers VALUES (40, 'Pranav', 'Verma', '1984-12-26', 'Female', 
'pranav.verma@school.com', '9871497769', 4, 2); 
INSERT INTO Teachers VALUES (41, 'Suresh', 'Iyer', '1972-08-13', 'Male', 
'suresh.iyer@school.com', '9356083599', 3, 1); 
INSERT INTO Teachers VALUES (42, 'Harini', 'Patel', '1984-01-16', 'Male', 
'harini.patel@school.com', '9847817243', 3, 2); 
INSERT INTO Teachers VALUES (43, 'Ishita', 'Gowda', '1985-07-19', 'Male', 
'ishita.gowda@school.com', '9665832703', 2, 2); 
INSERT INTO Teachers VALUES (44, 'Suresh', 'Verma', '1983-11-01', 'Male', 
'suresh.verma@school.com', '9827846978', 6, 1); 
INSERT INTO Teachers VALUES (45, 'Rohit', 'Naidu', '1990-12-27', 'Male', 
'rohit.naidu@school.com', '9525744232', 1, 1); 
INSERT INTO Teachers VALUES (46, 'Harini', 'Mishra', '1987-09-17', 'Male', 
'harini.mishra@school.com', '9423612350', 6, 3); 
INSERT INTO Teachers VALUES (47, 'Ishita', 'Iyer', '1980-07-30', 'Female', 
'ishita.iyer@school.com', '9287536521', 5, 3); 
INSERT INTO Teachers VALUES (48, 'Vihaan', 'Verma', '1990-08-25', 'Female', 
'vihaan.verma@school.com', '9744241845', 6, 1); 
INSERT INTO Teachers VALUES (49, 'Vihaan', 'Naidu', '1983-04-07', 'Male', 
'vihaan.naidu@school.com', '9118488244', 5, 2); 
INSERT INTO Teachers VALUES (50, 'Vivaan', 'Pillai', '1984-03-29', 'Female', 
'vivaan.pillai@school.com', '9472756535', 3, 1); 
INSERT INTO Teachers VALUES (51, 'Latha', 'Naidu', '1983-08-12', 'Male', 
'latha.naidu@school.com', '9788517534', 6, 2); 
INSERT INTO Teachers VALUES (52, 'Ishita', 'Verma', '1970-03-06', 'Male', 
'ishita.verma@school.com', '9880383767', 4, 1); 
INSERT INTO Teachers VALUES (53, 'Ravi', 'Mishra', '1989-08-02', 'Male', 
'ravi.mishra@school.com', '9375205426', 2, 1); 
INSERT INTO Teachers VALUES (54, 'Vihaan', 'Gowda', '1978-06-09', 'Female', 
'vihaan.gowda@school.com', '9690827572', 6, 2); 
INSERT INTO Teachers VALUES (55, 'Pooja', 'Pillai', '1984-03-08', 'Male', 
'pooja.pillai@school.com', '9664557072', 3, 2); 
INSERT INTO Teachers VALUES (56, 'Neha', 'Mishra', '1975-06-02', 'Male', 
'neha.mishra@school.com', '9940168341', 5, 1); 
INSERT INTO Teachers VALUES (57, 'Diya', 'Iyer', '1976-08-11', 'Female', 
'diya.iyer@school.com', '9940977003', 1, 1); 
INSERT INTO Teachers VALUES (58, 'Rohit', 'Verma', '1988-07-11', 'Male', 
'rohit.verma@school.com', '9767149794', 3, 3); 
INSERT INTO Teachers VALUES (59, 'Latha', 'Reddy', '1989-01-11', 'Female', 
'latha.reddy@school.com', '9348865111', 4, 1); 
INSERT INTO Teachers VALUES (60, 'Ravi', 'Naidu', '1978-03-03', 'Male', 
'ravi.naidu@school.com', '9251994068', 5, 1); 
INSERT INTO Classrooms VALUES (1, 'Class A', 33); 
INSERT INTO Classrooms VALUES (2, 'Class B', 36); 
INSERT INTO Classrooms VALUES (3, 'Class C', 32); 
INSERT INTO Classrooms VALUES (4, 'Class D', 30); 
INSERT INTO Classrooms VALUES (5, 'Class E', 30); 
INSERT INTO Classrooms VALUES (6, 'Class F', 30); 
INSERT INTO Classrooms VALUES (7, 'Class G', 31); 
INSERT INTO Classrooms VALUES (8, 'Class H', 36); 
INSERT INTO Classrooms VALUES (9, 'Class I', 37); 
INSERT INTO Classrooms VALUES (10, 'Class J', 40); 
INSERT INTO Students VALUES (1, 'Meera', 'Iyer', '2003-12-14', 'Male', '959, Street Name, 
City', '9342370548', 'meera.iyer@student.com', 1, 10); 
INSERT INTO Students VALUES (2, 'Arjun', 'Verma', '2005-09-13', 'Female', '428, Street 
Name, City', '9551791546', 'arjun.verma@student.com', 2, 4); 
INSERT INTO Students VALUES (3, 'Sneha', 'Naidu', '2004-11-24', 'Female', '203, Street 
Name, City', '9612157549', 'sneha.naidu@student.com', 3, 8); 
INSERT INTO Students VALUES (4, 'Ananya', 'Mishra', '2005-11-01', 'Female', '163, Street 
Name, City', '9436960827', 'ananya.mishra@student.com', 4, 3); 
INSERT INTO Students VALUES (5, 'Diya', 'Gowda', '2004-10-04', 'Male', '575, Street Name, 
City', '9682961006', 'diya.gowda@student.com', 5, 9); 
INSERT INTO Students VALUES (6, 'Aarav', 'Mishra', '2004-11-16', 'Male', '696, Street Name, 
City', '9544549221', 'aarav.mishra@student.com', 6, 1); 
INSERT INTO Students VALUES (7, 'Ishita', 'Mishra', '2004-08-30', 'Male', '733, Street Name, 
City', '9729489558', 'ishita.mishra@student.com', 7, 4); 
INSERT INTO Students VALUES (8, 'Vihaan', 'Verma', '2004-08-17', 'Female', '382, Street 
Name, City', '9429783814', 'vihaan.verma@student.com', 8, 1); 
INSERT INTO Students VALUES (9, 'Latha', 'Mishra', '2005-09-01', 'Female', '468, Street 
Name, City', '9392139189', 'latha.mishra@student.com', 9, 4); 
INSERT INTO Students VALUES (10, 'Meera', 'Gowda', '2004-12-18', 'Male', '4, Street Name, 
City', '9559873351', 'meera.gowda@student.com', 10, 4); 
INSERT INTO Students VALUES (11, 'Karthik', 'Patel', '2003-03-30', 'Male', '193, Street 
Name, City', '9713987313', 'karthik.patel@student.com', 11, 5); 
INSERT INTO Students VALUES (12, 'Pooja', 'Gowda', '2003-03-15', 'Female', '15, Street 
Name, City', '9761217435', 'pooja.gowda@student.com', 12, 8); 
INSERT INTO Students VALUES (13, 'Neha', 'Iyer', '2005-09-05', 'Male', '601, Street Name, 
City', '9883690059', 'neha.iyer@student.com', 13, 8); 
INSERT INTO Students VALUES (14, 'Arjun', 'Iyer', '2004-04-24', 'Male', '49, Street Name, 
City', '9978218465', 'arjun.iyer@student.com', 14, 4); 
INSERT INTO Students VALUES (15, 'Arjun', 'Patel', '2005-06-07', 'Male', '474, Street Name, 
City', '9237967564', 'arjun.patel@student.com', 15, 9); 
INSERT INTO Students VALUES (16, 'Vivaan', 'Pillai', '2004-03-12', 'Female', '544, Street 
Name, City', '9518070049', 'vivaan.pillai@student.com', 16, 5); 
INSERT INTO Students VALUES (17, 'Sai', 'Patel', '2004-04-15', 'Male', '127, Street Name, 
City', '9409581294', 'sai.patel@student.com', 17, 2); 
INSERT INTO Students VALUES (18, 'Arjun', 'Patel', '2004-07-05', 'Male', '92, Street Name, 
City', '9115152531', 'arjun.patel@student.com', 18, 1); 
INSERT INTO Students VALUES (19, 'Suresh', 'Naidu', '2005-06-21', 'Male', '181, Street 
Name, City', '9370987402', 'suresh.naidu@student.com', 19, 9); 
INSERT INTO Students VALUES (20, 'Diya', 'Gowda', '2003-05-24', 'Male', '760, Street Name, 
City', '9102618583', 'diya.gowda@student.com', 20, 7); 
INSERT INTO Students VALUES (21, 'Rohit', 'Sharma', '2005-12-07', 'Female', '812, Street 
Name, City', '9920619312', 'rohit.sharma@student.com', 21, 1); 
INSERT INTO Students VALUES (22, 'Arjun', 'Reddy', '2004-01-18', 'Male', '660, Street Name, 
City', '9147198347', 'arjun.reddy@student.com', 22, 8); 
INSERT INTO Students VALUES (23, 'Latha', 'Kumar', '2003-05-29', 'Male', '754, Street 
Name, City', '9289542323', 'latha.kumar@student.com', 23, 6); 
INSERT INTO Students VALUES (24, 'Ananya', 'Iyer', '2005-01-26', 'Female', '982, Street 
Name, City', '9691209961', 'ananya.iyer@student.com', 24, 9); 
INSERT INTO Students VALUES (25, 'Ravi', 'Verma', '2003-02-11', 'Female', '692, Street 
Name, City', '9697753465', 'ravi.verma@student.com', 25, 4); 
INSERT INTO Students VALUES (26, 'Vihaan', 'Reddy', '2005-06-25', 'Male', '526, Street 
Name, City', '9220791305', 'vihaan.reddy@student.com', 26, 5); 
INSERT INTO Students VALUES (27, 'Aarav', 'Naidu', '2005-02-06', 'Female', '670, Street 
Name, City', '9227247245', 'aarav.naidu@student.com', 27, 8); 
INSERT INTO Students VALUES (28, 'Pooja', 'Sharma', '2004-02-28', 'Female', '645, Street 
Name, City', '9808364473', 'pooja.sharma@student.com', 28, 3); 
INSERT INTO Students VALUES (29, 'Sneha', 'Naidu', '2003-11-28', 'Male', '670, Street Name, 
City', '9632326671', 'sneha.naidu@student.com', 29, 1); 
INSERT INTO Students VALUES (30, 'Latha', 'Sharma', '2004-02-27', 'Male', '639, Street 
Name, City', '9309470741', 'latha.sharma@student.com', 30, 1); 
INSERT INTO Students VALUES (31, 'Vihaan', 'Reddy', '2005-10-27', 'Female', '937, Street 
Name, City', '9190600526', 'vihaan.reddy@student.com', 31, 9); 
INSERT INTO Students VALUES (32, 'Ananya', 'Kumar', '2005-09-08', 'Male', '835, Street 
Name, City', '9832617341', 'ananya.kumar@student.com', 32, 3); 
INSERT INTO Students VALUES (33, 'Latha', 'Reddy', '2004-11-26', 'Female', '132, Street 
Name, City', '9328852221', 'latha.reddy@student.com', 33, 5); 
INSERT INTO Students VALUES (34, 'Sneha', 'Gowda', '2004-12-17', 'Female', '572, Street 
Name, City', '9487833322', 'sneha.gowda@student.com', 34, 8); 
INSERT INTO Students VALUES (35, 'Pooja', 'Sharma', '2003-02-18', 'Male', '469, Street 
Name, City', '9860808960', 'pooja.sharma@student.com', 35, 3); 
INSERT INTO Students VALUES (36, 'Sai', 'Pillai', '2003-01-25', 'Female', '303, Street Name, 
City', '9632931885', 'sai.pillai@student.com', 36, 1); 
INSERT INTO Students VALUES (37, 'Latha', 'Iyer', '2004-10-26', 'Male', '503, Street Name, 
City', '9759449939', 'latha.iyer@student.com', 37, 10); 
INSERT INTO Students VALUES (38, 'Arjun', 'Sharma', '2004-03-09', 'Female', '689, Street 
Name, City', '9766113288', 'arjun.sharma@student.com', 38, 2); 
INSERT INTO Students VALUES (39, 'Ravi', 'Gowda', '2004-08-17', 'Female', '710, Street 
Name, City', '9110451615', 'ravi.gowda@student.com', 39, 2); 
INSERT INTO Students VALUES (40, 'Meera', 'Gowda', '2004-03-09', 'Male', '157, Street 
Name, City', '9460955486', 'meera.gowda@student.com', 40, 7); 
INSERT INTO Students VALUES (41, 'Sai', 'Iyer', '2005-10-04', 'Female', '813, Street Name, 
City', '9722635822', 'sai.iyer@student.com', 41, 7); 
INSERT INTO Students VALUES (42, 'Pranav', 'Mishra', '2005-09-20', 'Female', '826, Street 
Name, City', '9962703220', 'pranav.mishra@student.com', 42, 9); 
INSERT INTO Students VALUES (43, 'Ishita', 'Sharma', '2003-06-17', 'Female', '554, Street 
Name, City', '9488306590', 'ishita.sharma@student.com', 43, 4); 
INSERT INTO Students VALUES (44, 'Pooja', 'Naidu', '2004-06-17', 'Male', '152, Street Name, 
City', '9135243632', 'pooja.naidu@student.com', 44, 6); 
INSERT INTO Students VALUES (45, 'Sai', 'Reddy', '2003-10-18', 'Female', '500, Street Name, 
City', '9761409478', 'sai.reddy@student.com', 45, 9); 
INSERT INTO Students VALUES (46, 'Vivaan', 'Iyer', '2003-09-18', 'Female', '914, Street 
Name, City', '9851369765', 'vivaan.iyer@student.com', 46, 8); 
INSERT INTO Students VALUES (47, 'Pooja', 'Gowda', '2003-07-07', 'Female', '60, Street 
Name, City', '9724925573', 'pooja.gowda@student.com', 47, 7); 
INSERT INTO Students VALUES (48, 'Pooja', 'Sharma', '2005-12-14', 'Female', '216, Street 
Name, City', '9873744460', 'pooja.sharma@student.com', 48, 9); 
INSERT INTO Students VALUES (49, 'Vivaan', 'Iyer', '2003-05-22', 'Female', '582, Street 
Name, City', '9605128651', 'vivaan.iyer@student.com', 49, 4); 
INSERT INTO Students VALUES (50, 'Diya', 'Reddy', '2004-04-16', 'Female', '307, Street 
Name, City', '9982083726', 'diya.reddy@student.com', 50, 9); 
INSERT INTO Students VALUES (51, 'Karthik', 'Pillai', '2004-09-21', 'Male', '745, Street 
Name, City', '9984338674', 'karthik.pillai@student.com', 51, 9); 
INSERT INTO Students VALUES (52, 'Vivaan', 'Sharma', '2003-08-16', 'Male', '516, Street 
Name, City', '9595844396', 'vivaan.sharma@student.com', 52, 1); 
INSERT INTO Students VALUES (53, 'Pranav', 'Gowda', '2004-03-15', 'Male', '139, Street 
Name, City', '9691694427', 'pranav.gowda@student.com', 53, 9); 
INSERT INTO Students VALUES (54, 'Ananya', 'Verma', '2004-12-22', 'Female', '709, Street 
Name, City', '9115069789', 'ananya.verma@student.com', 54, 7); 
INSERT INTO Students VALUES (55, 'Pooja', 'Gowda', '2004-07-13', 'Female', '992, Street 
Name, City', '9404333297', 'pooja.gowda@student.com', 55, 9); 
INSERT INTO Students VALUES (56, 'Ananya', 'Reddy', '2003-03-13', 'Female', '12, Street 
Name, City', '9954411999', 'ananya.reddy@student.com', 56, 3); 
INSERT INTO Students VALUES (57, 'Harini', 'Pillai', '2005-05-29', 'Female', '100, Street 
Name, City', '9493594433', 'harini.pillai@student.com', 57, 7); 
INSERT INTO Students VALUES (58, 'Latha', 'Patel', '2005-11-08', 'Male', '583, Street Name, 
City', '9394658320', 'latha.patel@student.com', 58, 3); 
INSERT INTO Students VALUES (59, 'Meera', 'Kumar', '2003-03-19', 'Female', '674, Street 
Name, City', '9840455562', 'meera.kumar@student.com', 59, 3); 
INSERT INTO Students VALUES (60, 'Sai', 'Patel', '2004-10-10', 'Female', '507, Street Name, 
City', '9124661851', 'sai.patel@student.com', 60, 4); 
INSERT INTO Courses VALUES (1, 'Data Structures', 'This is a course on Data Structures.', 
21, 2); 
INSERT INTO Courses VALUES (2, 'Algorithms', 'This is a course on Algorithms.', 51, 6); 
INSERT INTO Courses VALUES (3, 'Discrete Math', 'This is a course on Discrete Math.', 50, 
4); 
INSERT INTO Courses VALUES (4, 'Quantum Physics', 'This is a course on Quantum 
Physics.', 23, 4); 
INSERT INTO Courses VALUES (5, 'English Literature', 'This is a course on English 
Literature.', 29, 2); 
INSERT INTO Courses VALUES (6, 'Financial Accounting', 'This is a course on Financial 
Accounting.', 53, 4); 
INSERT INTO Courses VALUES (7, 'Macro Economics', 'This is a course on Macro 
Economics.', 38, 4); 
INSERT INTO Courses VALUES (8, 'Painting', 'This is a course on Painting.', 47, 1); 
INSERT INTO Courses VALUES (9, 'Machine Learning', 'This is a course on Machine 
Learning.', 38, 4); 
INSERT INTO Courses VALUES (10, 'Operating Systems', 'This is a course on Operating 
Systems.', 59, 5); 
INSERT INTO Courses VALUES (11, 'Linear Algebra', 'This is a course on Linear Algebra.', 56, 
2); 
INSERT INTO Courses VALUES (12, 'Astrophysics', 'This is a course on Astrophysics.', 30, 6); 
INSERT INTO Courses VALUES (13, 'Creative Writing', 'This is a course on Creative Writing.', 
11, 3); 
INSERT INTO Courses VALUES (14, 'Business Law', 'This is a course on Business Law.', 30, 
1); 
INSERT INTO Courses VALUES (15, 'Statistics', 'This is a course on Statistics.', 24, 2); 
INSERT INTO Courses VALUES (16, 'Artificial Intelligence', 'This is a course on Artificial 
Intelligence.', 11, 1); 
INSERT INTO Courses VALUES (17, 'Database Systems', 'This is a course on Database 
Systems.', 8, 6); 
INSERT INTO Courses VALUES (18, 'Modern History', 'This is a course on Modern History.', 
22, 5); 
INSERT INTO Courses VALUES (19, 'Micro Economics', 'This is a course on Micro 
Economics.', 52, 3); 
INSERT INTO Courses VALUES (20, 'Music Theory', 'This is a course on Music Theory.', 11, 
4); 
INSERT INTO Enrollments VALUES (1, 1, 20, '2023-12-31'); 
INSERT INTO Enrollments VALUES (2, 1, 7, '2023-07-23'); 
INSERT INTO Enrollments VALUES (3, 2, 14, '2024-08-30'); 
INSERT INTO Enrollments VALUES (4, 2, 3, '2024-03-19'); 
INSERT INTO Enrollments VALUES (5, 3, 8, '2024-03-04'); 
INSERT INTO Enrollments VALUES (6, 3, 7, '2024-05-21'); 
INSERT INTO Enrollments VALUES (7, 4, 17, '2023-06-10'); 
INSERT INTO Enrollments VALUES (8, 4, 16, '2023-06-17'); 
INSERT INTO Enrollments VALUES (9, 5, 1, '2023-02-22'); 
INSERT INTO Enrollments VALUES (10, 5, 7, '2023-07-12'); 
INSERT INTO Enrollments VALUES (11, 6, 1, '2024-04-19'); 
INSERT INTO Enrollments VALUES (12, 6, 10, '2024-09-09'); 
INSERT INTO Enrollments VALUES (13, 7, 3, '2025-01-07'); 
INSERT INTO Enrollments VALUES (14, 7, 16, '2025-03-21'); 
INSERT INTO Enrollments VALUES (15, 8, 19, '2024-12-21'); 
INSERT INTO Enrollments VALUES (16, 8, 19, '2024-01-02'); 
INSERT INTO Enrollments VALUES (17, 9, 9, '2024-07-26'); 
INSERT INTO Enrollments VALUES (18, 9, 17, '2025-04-09'); 
INSERT INTO Enrollments VALUES (19, 10, 3, '2024-07-25'); 
INSERT INTO Enrollments VALUES (20, 10, 20, '2023-12-29'); 
INSERT INTO Enrollments VALUES (21, 11, 19, '2024-12-08'); 
INSERT INTO Enrollments VALUES (22, 11, 3, '2024-02-17'); 
INSERT INTO Enrollments VALUES (23, 12, 11, '2025-01-16'); 
INSERT INTO Enrollments VALUES (24, 12, 2, '2025-04-24'); 
INSERT INTO Enrollments VALUES (25, 13, 10, '2025-12-10'); 
INSERT INTO Enrollments VALUES (26, 13, 10, '2024-08-23'); 
INSERT INTO Enrollments VALUES (27, 14, 10, '2023-12-29'); 
INSERT INTO Enrollments VALUES (28, 14, 4, '2024-08-09'); 
INSERT INTO Enrollments VALUES (29, 15, 17, '2023-08-11'); 
INSERT INTO Enrollments VALUES (30, 15, 13, '2023-12-05'); 
INSERT INTO Enrollments VALUES (31, 16, 5, '2025-10-11'); 
INSERT INTO Enrollments VALUES (32, 16, 20, '2023-05-20'); 
INSERT INTO Enrollments VALUES (33, 17, 11, '2023-09-09'); 
INSERT INTO Enrollments VALUES (34, 17, 18, '2024-02-07'); 
INSERT INTO Enrollments VALUES (35, 18, 12, '2023-09-06'); 
INSERT INTO Enrollments VALUES (36, 18, 3, '2023-05-19'); 
INSERT INTO Enrollments VALUES (37, 19, 14, '2023-12-03'); 
INSERT INTO Enrollments VALUES (38, 19, 1, '2023-11-23'); 
INSERT INTO Enrollments VALUES (39, 20, 17, '2023-09-03'); 
INSERT INTO Enrollments VALUES (40, 20, 18, '2023-07-05'); 
INSERT INTO Enrollments VALUES (41, 21, 8, '2025-01-19'); 
INSERT INTO Enrollments VALUES (42, 21, 10, '2023-03-04'); 
INSERT INTO Enrollments VALUES (43, 22, 20, '2024-01-19'); 
INSERT INTO Enrollments VALUES (44, 22, 6, '2024-11-28'); 
INSERT INTO Enrollments VALUES (45, 23, 14, '2025-10-06'); 
INSERT INTO Enrollments VALUES (46, 23, 16, '2023-01-03'); 
INSERT INTO Enrollments VALUES (47, 24, 16, '2023-07-16'); 
INSERT INTO Enrollments VALUES (48, 24, 3, '2025-04-01'); 
INSERT INTO Enrollments VALUES (49, 25, 20, '2025-11-02'); 
INSERT INTO Enrollments VALUES (50, 25, 17, '2024-12-17'); 
INSERT INTO Enrollments VALUES (51, 26, 3, '2023-10-18'); 
INSERT INTO Enrollments VALUES (52, 26, 6, '2023-02-26'); 
INSERT INTO Enrollments VALUES (53, 27, 1, '2023-08-14'); 
INSERT INTO Enrollments VALUES (54, 27, 14, '2023-02-19'); 
INSERT INTO Enrollments VALUES (55, 28, 9, '2025-08-08'); 
INSERT INTO Enrollments VALUES (56, 28, 17, '2023-01-06'); 
INSERT INTO Enrollments VALUES (57, 29, 15, '2024-01-28'); 
INSERT INTO Enrollments VALUES (58, 29, 15, '2023-10-10'); 
INSERT INTO Enrollments VALUES (59, 30, 8, '2024-11-05'); 
INSERT INTO Enrollments VALUES (60, 30, 5, '2025-11-17'); 
INSERT INTO Enrollments VALUES (61, 31, 6, '2024-05-17'); 
INSERT INTO Enrollments VALUES (62, 31, 5, '2024-02-29'); 
INSERT INTO Enrollments VALUES (63, 32, 8, '2025-09-17'); 
INSERT INTO Enrollments VALUES (64, 32, 6, '2025-05-02'); 
INSERT INTO Enrollments VALUES (65, 33, 11, '2023-07-24'); 
INSERT INTO Enrollments VALUES (66, 33, 8, '2025-05-21'); 
INSERT INTO Enrollments VALUES (67, 34, 4, '2024-10-17'); 
INSERT INTO Enrollments VALUES (68, 34, 3, '2023-01-06'); 
INSERT INTO Enrollments VALUES (69, 35, 5, '2024-03-18'); 
INSERT INTO Enrollments VALUES (70, 35, 15, '2025-03-26'); 
INSERT INTO Enrollments VALUES (71, 36, 17, '2024-12-31'); 
INSERT INTO Enrollments VALUES (72, 36, 12, '2025-05-12'); 
INSERT INTO Enrollments VALUES (73, 37, 14, '2024-03-28'); 
INSERT INTO Enrollments VALUES (74, 37, 2, '2025-08-25'); 
INSERT INTO Enrollments VALUES (75, 38, 8, '2024-09-24'); 
INSERT INTO Enrollments VALUES (76, 38, 2, '2023-06-02'); 
INSERT INTO Enrollments VALUES (77, 39, 3, '2025-06-13'); 
INSERT INTO Enrollments VALUES (78, 39, 18, '2025-08-16'); 
INSERT INTO Enrollments VALUES (79, 40, 9, '2024-04-16'); 
INSERT INTO Enrollments VALUES (80, 40, 20, '2024-09-23'); 
INSERT INTO Enrollments VALUES (81, 41, 1, '2023-08-28'); 
INSERT INTO Enrollments VALUES (82, 41, 10, '2025-11-16'); 
INSERT INTO Enrollments VALUES (83, 42, 1, '2025-11-22'); 
INSERT INTO Enrollments VALUES (84, 42, 4, '2023-08-05'); 
INSERT INTO Enrollments VALUES (85, 43, 6, '2023-06-08'); 
INSERT INTO Enrollments VALUES (86, 43, 4, '2025-03-14'); 
INSERT INTO Enrollments VALUES (87, 44, 19, '2025-06-21'); 
INSERT INTO Enrollments VALUES (88, 44, 18, '2023-11-03'); 
INSERT INTO Enrollments VALUES (89, 45, 7, '2025-08-01'); 
INSERT INTO Enrollments VALUES (90, 45, 4, '2024-07-01'); 
INSERT INTO Enrollments VALUES (91, 46, 12, '2023-08-28'); 
INSERT INTO Enrollments VALUES (92, 46, 4, '2024-02-21'); 
INSERT INTO Enrollments VALUES (93, 47, 1, '2025-11-16'); 
INSERT INTO Enrollments VALUES (94, 47, 4, '2025-07-28'); 
INSERT INTO Enrollments VALUES (95, 48, 18, '2024-07-27'); 
INSERT INTO Enrollments VALUES (96, 48, 12, '2023-12-06'); 
INSERT INTO Enrollments VALUES (97, 49, 4, '2023-11-10'); 
INSERT INTO Enrollments VALUES (98, 49, 18, '2024-02-29'); 
INSERT INTO Enrollments VALUES (99, 50, 10, '2025-07-03'); 
INSERT INTO Enrollments VALUES (100, 50, 8, '2025-06-14'); 
INSERT INTO Enrollments VALUES (101, 51, 6, '2023-04-01'); 
INSERT INTO Enrollments VALUES (102, 51, 6, '2024-11-06'); 
INSERT INTO Enrollments VALUES (103, 52, 7, '2025-01-04'); 
INSERT INTO Enrollments VALUES (104, 52, 10, '2025-01-09'); 
INSERT INTO Enrollments VALUES (105, 53, 20, '2023-12-27'); 
INSERT INTO Enrollments VALUES (106, 53, 15, '2023-07-14'); 
INSERT INTO Enrollments VALUES (107, 54, 11, '2025-07-17'); 
INSERT INTO Enrollments VALUES (108, 54, 14, '2024-11-18'); 
INSERT INTO Enrollments VALUES (109, 55, 16, '2025-10-25'); 
INSERT INTO Enrollments VALUES (110, 55, 4, '2025-10-09'); 
INSERT INTO Enrollments VALUES (111, 56, 18, '2024-08-19'); 
INSERT INTO Enrollments VALUES (112, 56, 3, '2025-06-16'); 
INSERT INTO Enrollments VALUES (113, 57, 10, '2024-01-28'); 
INSERT INTO Enrollments VALUES (114, 57, 6, '2024-04-07'); 
INSERT INTO Enrollments VALUES (115, 58, 2, '2024-04-03'); 
INSERT INTO Enrollments VALUES (116, 58, 10, '2025-05-13'); 
INSERT INTO Enrollments VALUES (117, 59, 17, '2025-06-19'); 
INSERT INTO Enrollments VALUES (118, 59, 13, '2023-03-11'); 
INSERT INTO Enrollments VALUES (119, 60, 1, '2025-05-14'); 
INSERT INTO Enrollments VALUES (120, 60, 18, '2023-02-24'); 
INSERT INTO Attendance VALUES (1, 1, 10, '2024-05-02', 'Absent'); 
INSERT INTO Attendance VALUES (2, 1, 7, '2024-11-26', 'Present'); 
INSERT INTO Attendance VALUES (3, 1, 5, '2024-09-23', 'Present'); 
INSERT INTO Attendance VALUES (4, 2, 10, '2025-11-23', 'Absent'); 
INSERT INTO Attendance VALUES (5, 2, 2, '2024-07-14', 'Present'); 
INSERT INTO Attendance VALUES (6, 2, 4, '2025-11-16', 'Present'); 
INSERT INTO Attendance VALUES (7, 3, 17, '2025-04-16', 'Present'); 
INSERT INTO Attendance VALUES (8, 3, 20, '2025-07-20', 'Present'); 
INSERT INTO Attendance VALUES (9, 3, 3, '2025-12-12', 'Absent'); 
INSERT INTO Attendance VALUES (10, 4, 1, '2024-07-10', 'Present'); 
INSERT INTO Attendance VALUES (11, 4, 16, '2024-06-17', 'Absent'); 
INSERT INTO Attendance VALUES (12, 4, 18, '2025-12-31', 'Absent'); 
INSERT INTO Attendance VALUES (13, 5, 3, '2024-01-02', 'Present'); 
INSERT INTO Attendance VALUES (14, 5, 5, '2025-07-27', 'Absent'); 
INSERT INTO Attendance VALUES (15, 5, 11, '2024-02-26', 'Present'); 
INSERT INTO Attendance VALUES (16, 6, 18, '2024-10-29', 'Present'); 
INSERT INTO Attendance VALUES (17, 6, 19, '2025-12-22', 'Present'); 
INSERT INTO Attendance VALUES (18, 6, 4, '2024-11-24', 'Present'); 
INSERT INTO Attendance VALUES (19, 7, 14, '2024-07-22', 'Absent'); 
INSERT INTO Attendance VALUES (20, 7, 7, '2025-07-14', 'Absent'); 
INSERT INTO Attendance VALUES (21, 7, 18, '2025-01-29', 'Present'); 
INSERT INTO Attendance VALUES (22, 8, 3, '2024-03-16', 'Present'); 
INSERT INTO Attendance VALUES (23, 8, 2, '2024-03-19', 'Absent'); 
INSERT INTO Attendance VALUES (24, 8, 11, '2025-12-04', 'Present'); 
INSERT INTO Attendance VALUES (25, 9, 16, '2025-08-19', 'Absent'); 
INSERT INTO Attendance VALUES (26, 9, 2, '2025-05-01', 'Absent'); 
INSERT INTO Attendance VALUES (27, 9, 3, '2024-04-24', 'Absent'); 
INSERT INTO Attendance VALUES (28, 10, 19, '2024-11-09', 'Absent'); 
INSERT INTO Attendance VALUES (29, 10, 19, '2025-08-07', 'Absent'); 
INSERT INTO Attendance VALUES (30, 10, 16, '2024-05-25', 'Absent'); 
INSERT INTO Attendance VALUES (31, 11, 8, '2024-04-15', 'Present'); 
INSERT INTO Attendance VALUES (32, 11, 19, '2024-05-19', 'Absent'); 
INSERT INTO Attendance VALUES (33, 11, 8, '2024-10-11', 'Absent'); 
INSERT INTO Attendance VALUES (34, 12, 1, '2024-03-13', 'Present'); 
INSERT INTO Attendance VALUES (35, 12, 18, '2025-02-16', 'Absent'); 
INSERT INTO Attendance VALUES (36, 12, 13, '2025-09-03', 'Absent'); 
INSERT INTO Attendance VALUES (37, 13, 8, '2025-08-04', 'Absent'); 
INSERT INTO Attendance VALUES (38, 13, 16, '2025-11-25', 'Absent'); 
INSERT INTO Attendance VALUES (39, 13, 11, '2025-12-17', 'Present'); 
INSERT INTO Attendance VALUES (40, 14, 17, '2025-06-22', 'Present'); 
INSERT INTO Attendance VALUES (41, 14, 7, '2025-02-15', 'Present'); 
INSERT INTO Attendance VALUES (42, 14, 11, '2024-06-27', 'Absent'); 
INSERT INTO Attendance VALUES (43, 15, 5, '2024-05-03', 'Absent'); 
INSERT INTO Attendance VALUES (44, 15, 11, '2025-11-23', 'Absent'); 
INSERT INTO Attendance VALUES (45, 15, 2, '2025-02-25', 'Absent'); 
INSERT INTO Attendance VALUES (46, 16, 9, '2024-03-19', 'Absent'); 
INSERT INTO Attendance VALUES (47, 16, 8, '2025-03-15', 'Present'); 
INSERT INTO Attendance VALUES (48, 16, 8, '2025-11-17', 'Absent'); 
INSERT INTO Attendance VALUES (49, 17, 15, '2025-08-14', 'Present'); 
INSERT INTO Attendance VALUES (50, 17, 1, '2024-11-24', 'Absent'); 
INSERT INTO Attendance VALUES (51, 17, 17, '2024-01-03', 'Present'); 
INSERT INTO Attendance VALUES (52, 18, 1, '2024-02-10', 'Present'); 
INSERT INTO Attendance VALUES (53, 18, 16, '2025-09-24', 'Absent'); 
INSERT INTO Attendance VALUES (54, 18, 19, '2024-02-06', 'Present'); 
INSERT INTO Attendance VALUES (55, 19, 12, '2025-09-05', 'Absent'); 
INSERT INTO Attendance VALUES (56, 19, 10, '2024-11-16', 'Present'); 
INSERT INTO Attendance VALUES (57, 19, 15, '2025-01-05', 'Present'); 
INSERT INTO Attendance VALUES (58, 20, 13, '2024-07-28', 'Present'); 
INSERT INTO Attendance VALUES (59, 20, 4, '2025-02-09', 'Present'); 
INSERT INTO Attendance VALUES (60, 20, 1, '2024-01-07', 'Present'); 
INSERT INTO Attendance VALUES (61, 21, 6, '2025-07-04', 'Present'); 
INSERT INTO Attendance VALUES (62, 21, 20, '2024-10-19', 'Absent'); 
INSERT INTO Attendance VALUES (63, 21, 19, '2024-04-23', 'Present'); 
INSERT INTO Attendance VALUES (64, 22, 12, '2025-12-22', 'Present'); 
INSERT INTO Attendance VALUES (65, 22, 11, '2024-07-16', 'Present'); 
INSERT INTO Attendance VALUES (66, 22, 11, '2025-04-24', 'Absent'); 
INSERT INTO Attendance VALUES (67, 23, 20, '2025-06-24', 'Absent'); 
INSERT INTO Attendance VALUES (68, 23, 20, '2025-10-30', 'Absent'); 
INSERT INTO Attendance VALUES (69, 23, 20, '2025-02-23', 'Present'); 
INSERT INTO Attendance VALUES (70, 24, 4, '2024-12-23', 'Present'); 
INSERT INTO Attendance VALUES (71, 24, 15, '2024-12-07', 'Absent'); 
INSERT INTO Attendance VALUES (72, 24, 18, '2025-06-28', 'Present'); 
INSERT INTO Attendance VALUES (73, 25, 17, '2025-04-15', 'Present'); 
INSERT INTO Attendance VALUES (74, 25, 10, '2025-04-13', 'Absent'); 
INSERT INTO Attendance VALUES (75, 25, 2, '2024-03-28', 'Present'); 
INSERT INTO Attendance VALUES (76, 26, 14, '2024-05-05', 'Absent'); 
INSERT INTO Attendance VALUES (77, 26, 5, '2025-01-01', 'Absent'); 
INSERT INTO Attendance VALUES (78, 26, 19, '2025-07-27', 'Absent'); 
INSERT INTO Attendance VALUES (79, 27, 19, '2024-09-19', 'Present'); 
INSERT INTO Attendance VALUES (80, 27, 1, '2025-12-11', 'Present'); 
INSERT INTO Attendance VALUES (81, 27, 13, '2025-01-22', 'Absent'); 
INSERT INTO Attendance VALUES (82, 28, 15, '2025-06-11', 'Absent'); 
INSERT INTO Attendance VALUES (83, 28, 18, '2024-03-19', 'Present'); 
INSERT INTO Attendance VALUES (84, 28, 12, '2025-04-12', 'Absent'); 
INSERT INTO Attendance VALUES (85, 29, 18, '2025-08-25', 'Present'); 
INSERT INTO Attendance VALUES (86, 29, 11, '2025-01-28', 'Absent'); 
INSERT INTO Attendance VALUES (87, 29, 16, '2024-01-09', 'Absent'); 
INSERT INTO Attendance VALUES (88, 30, 16, '2025-07-17', 'Absent'); 
INSERT INTO Attendance VALUES (89, 30, 8, '2025-11-15', 'Absent'); 
INSERT INTO Attendance VALUES (90, 30, 1, '2025-02-14', 'Absent'); 
INSERT INTO Attendance VALUES (91, 31, 7, '2025-01-07', 'Absent'); 
INSERT INTO Attendance VALUES (92, 31, 8, '2024-10-20', 'Absent'); 
INSERT INTO Attendance VALUES (93, 31, 19, '2025-12-26', 'Present'); 
INSERT INTO Attendance VALUES (94, 32, 9, '2025-03-21', 'Present'); 
INSERT INTO Attendance VALUES (95, 32, 16, '2025-06-25', 'Present'); 
INSERT INTO Attendance VALUES (96, 32, 19, '2024-04-12', 'Present'); 
INSERT INTO Attendance VALUES (97, 33, 11, '2025-02-25', 'Present'); 
INSERT INTO Attendance VALUES (98, 33, 3, '2024-07-22', 'Present'); 
INSERT INTO Attendance VALUES (99, 33, 8, '2024-01-01', 'Present'); 
INSERT INTO Attendance VALUES (100, 34, 9, '2025-07-27', 'Present'); 
INSERT INTO Attendance VALUES (101, 34, 5, '2024-07-27', 'Present'); 
INSERT INTO Attendance VALUES (102, 34, 17, '2025-05-31', 'Present'); 
INSERT INTO Attendance VALUES (103, 35, 19, '2024-05-03', 'Present'); 
INSERT INTO Attendance VALUES (104, 35, 5, '2025-03-17', 'Present'); 
INSERT INTO Attendance VALUES (105, 35, 19, '2025-08-20', 'Present'); 
INSERT INTO Attendance VALUES (106, 36, 18, '2025-01-21', 'Present'); 
INSERT INTO Attendance VALUES (107, 36, 16, '2024-05-28', 'Absent'); 
INSERT INTO Attendance VALUES (108, 36, 20, '2024-04-12', 'Present'); 
INSERT INTO Attendance VALUES (109, 37, 2, '2025-05-27', 'Present'); 
INSERT INTO Attendance VALUES (110, 37, 13, '2024-08-22', 'Absent'); 
INSERT INTO Attendance VALUES (111, 37, 20, '2024-11-10', 'Present'); 
INSERT INTO Attendance VALUES (112, 38, 8, '2025-12-24', 'Present'); 
INSERT INTO Attendance VALUES (113, 38, 9, '2025-12-24', 'Present'); 
INSERT INTO Attendance VALUES (114, 38, 16, '2025-06-26', 'Present'); 
INSERT INTO Attendance VALUES (115, 39, 5, '2025-07-19', 'Present'); 
INSERT INTO Attendance VALUES (116, 39, 3, '2024-10-09', 'Present'); 
INSERT INTO Attendance VALUES (117, 39, 11, '2024-05-21', 'Present'); 
INSERT INTO Attendance VALUES (118, 40, 20, '2025-12-05', 'Absent'); 
INSERT INTO Attendance VALUES (119, 40, 4, '2024-07-20', 'Present'); 
INSERT INTO Attendance VALUES (120, 40, 17, '2025-03-30', 'Present'); 
INSERT INTO Attendance VALUES (121, 41, 9, '2024-08-16', 'Present'); 
INSERT INTO Attendance VALUES (122, 41, 13, '2024-03-01', 'Present'); 
INSERT INTO Attendance VALUES (123, 41, 17, '2025-07-06', 'Absent'); 
INSERT INTO Attendance VALUES (124, 42, 4, '2025-08-28', 'Absent'); 
INSERT INTO Attendance VALUES (125, 42, 19, '2025-07-28', 'Absent'); 
INSERT INTO Attendance VALUES (126, 42, 10, '2025-08-19', 'Present'); 
INSERT INTO Attendance VALUES (127, 43, 14, '2025-06-26', 'Present'); 
INSERT INTO Attendance VALUES (128, 43, 14, '2024-04-03', 'Absent'); 
INSERT INTO Attendance VALUES (129, 43, 7, '2024-07-02', 'Absent'); 
INSERT INTO Attendance VALUES (130, 44, 8, '2024-03-26', 'Absent'); 
INSERT INTO Attendance VALUES (131, 44, 7, '2025-06-08', 'Present'); 
INSERT INTO Attendance VALUES (132, 44, 11, '2025-02-21', 'Absent'); 
INSERT INTO Attendance VALUES (133, 45, 15, '2025-02-14', 'Absent'); 
INSERT INTO Attendance VALUES (134, 45, 20, '2025-04-10', 'Present'); 
INSERT INTO Attendance VALUES (135, 45, 8, '2024-08-20', 'Absent'); 
INSERT INTO Attendance VALUES (136, 46, 2, '2025-04-23', 'Present'); 
INSERT INTO Attendance VALUES (137, 46, 5, '2024-01-29', 'Absent'); 
INSERT INTO Attendance VALUES (138, 46, 4, '2024-05-14', 'Present'); 
INSERT INTO Attendance VALUES (139, 47, 15, '2024-03-02', 'Present'); 
INSERT INTO Attendance VALUES (140, 47, 1, '2025-02-20', 'Absent'); 
INSERT INTO Attendance VALUES (141, 47, 7, '2024-03-08', 'Present'); 
INSERT INTO Attendance VALUES (142, 48, 18, '2024-07-12', 'Present'); 
INSERT INTO Attendance VALUES (143, 48, 10, '2025-08-19', 'Absent'); 
INSERT INTO Attendance VALUES (144, 48, 9, '2025-05-02', 'Absent'); 
INSERT INTO Attendance VALUES (145, 49, 18, '2025-03-11', 'Absent'); 
INSERT INTO Attendance VALUES (146, 49, 19, '2024-01-08', 'Absent'); 
INSERT INTO Attendance VALUES (147, 49, 2, '2024-12-29', 'Absent'); 
INSERT INTO Attendance VALUES (148, 50, 5, '2024-02-07', 'Absent'); 
INSERT INTO Attendance VALUES (149, 50, 12, '2025-07-04', 'Absent'); 
INSERT INTO Attendance VALUES (150, 50, 2, '2025-06-09', 'Absent'); 
INSERT INTO Attendance VALUES (151, 51, 10, '2025-09-18', 'Absent'); 
INSERT INTO Attendance VALUES (152, 51, 4, '2025-07-25', 'Present'); 
INSERT INTO Attendance VALUES (153, 51, 8, '2025-11-07', 'Present'); 
INSERT INTO Attendance VALUES (154, 52, 2, '2024-03-22', 'Absent'); 
INSERT INTO Attendance VALUES (155, 52, 11, '2025-10-20', 'Absent'); 
INSERT INTO Attendance VALUES (156, 52, 20, '2024-09-23', 'Present'); 
INSERT INTO Attendance VALUES (157, 53, 3, '2024-02-04', 'Absent'); 
INSERT INTO Attendance VALUES (158, 53, 16, '2024-06-18', 'Absent'); 
INSERT INTO Attendance VALUES (159, 53, 18, '2025-02-19', 'Present'); 
INSERT INTO Attendance VALUES (160, 54, 17, '2025-08-03', 'Absent'); 
INSERT INTO Attendance VALUES (161, 54, 20, '2024-07-31', 'Present'); 
INSERT INTO Attendance VALUES (162, 54, 2, '2025-08-20', 'Present'); 
INSERT INTO Attendance VALUES (163, 55, 1, '2024-04-14', 'Present'); 
INSERT INTO Attendance VALUES (164, 55, 8, '2024-06-27', 'Absent'); 
INSERT INTO Attendance VALUES (165, 55, 7, '2025-09-21', 'Absent'); 
INSERT INTO Attendance VALUES (166, 56, 18, '2025-12-26', 'Present'); 
INSERT INTO Attendance VALUES (167, 56, 3, '2024-07-17', 'Absent'); 
INSERT INTO Attendance VALUES (168, 56, 19, '2024-08-26', 'Present'); 
INSERT INTO Attendance VALUES (169, 57, 1, '2024-12-03', 'Absent'); 
INSERT INTO Attendance VALUES (170, 57, 11, '2024-08-25', 'Present'); 
INSERT INTO Attendance VALUES (171, 57, 17, '2024-06-05', 'Absent'); 
INSERT INTO Attendance VALUES (172, 58, 2, '2025-01-04', 'Absent'); 
INSERT INTO Attendance VALUES (173, 58, 10, '2024-04-01', 'Present'); 
INSERT INTO Attendance VALUES (174, 58, 15, '2025-09-09', 'Absent'); 
INSERT INTO Attendance VALUES (175, 59, 4, '2024-12-06', 'Absent'); 
INSERT INTO Attendance VALUES (176, 59, 1, '2024-06-24', 'Absent'); 
INSERT INTO Attendance VALUES (177, 59, 19, '2025-05-02', 'Present'); 
INSERT INTO Attendance VALUES (178, 60, 3, '2025-04-21', 'Absent'); 
INSERT INTO Attendance VALUES (179, 60, 7, '2025-07-22', 'Present'); 
INSERT INTO Attendance VALUES (180, 60, 2, '2024-06-04', 'Absent'); 
INSERT INTO Exams VALUES (1, 'Exam 1', 2, '2024-03-28'); 
INSERT INTO Exams VALUES (2, 'Exam 2', 10, '2025-09-19'); 
INSERT INTO Exams VALUES (3, 'Exam 3', 10, '2025-07-21'); 
INSERT INTO Exams VALUES (4, 'Exam 4', 5, '2025-10-12'); 
INSERT INTO Exams VALUES (5, 'Exam 5', 20, '2024-09-07'); 
INSERT INTO Exams VALUES (6, 'Exam 6', 11, '2025-12-06'); 
INSERT INTO Exams VALUES (7, 'Exam 7', 13, '2024-09-18'); 
INSERT INTO Exams VALUES (8, 'Exam 8', 17, '2025-05-02'); 
INSERT INTO Exams VALUES (9, 'Exam 9', 15, '2025-08-19'); 
INSERT INTO Exams VALUES (10, 'Exam 10', 12, '2024-12-10'); 
INSERT INTO Exams VALUES (11, 'Exam 11', 13, '2025-07-29'); 
INSERT INTO Exams VALUES (12, 'Exam 12', 18, '2025-10-19'); 
INSERT INTO Exams VALUES (13, 'Exam 13', 10, '2024-09-20'); 
INSERT INTO Exams VALUES (14, 'Exam 14', 4, '2024-06-11'); 
INSERT INTO Exams VALUES (15, 'Exam 15', 17, '2024-03-31'); 
INSERT INTO Exams VALUES (16, 'Exam 16', 2, '2025-05-21'); 
INSERT INTO Exams VALUES (17, 'Exam 17', 7, '2024-08-08'); 
INSERT INTO Exams VALUES (18, 'Exam 18', 12, '2025-08-24'); 
INSERT INTO Exams VALUES (19, 'Exam 19', 4, '2025-02-04'); 
INSERT INTO Exams VALUES (20, 'Exam 20', 4, '2024-12-07'); 
INSERT INTO ExamResults VALUES (1, 1, 12, 95.92); 
INSERT INTO ExamResults VALUES (2, 1, 17, 50.28); 
INSERT INTO ExamResults VALUES (3, 1, 20, 36.95); 
INSERT INTO ExamResults VALUES (4, 2, 17, 94.53); 
INSERT INTO ExamResults VALUES (5, 2, 11, 80.19); 
INSERT INTO ExamResults VALUES (6, 2, 14, 62.37); 
INSERT INTO ExamResults VALUES (7, 3, 11, 67.02); 
INSERT INTO ExamResults VALUES (8, 3, 11, 83.63); 
INSERT INTO ExamResults VALUES (9, 3, 9, 58.94); 
INSERT INTO ExamResults VALUES (10, 4, 1, 70.18); 
INSERT INTO ExamResults VALUES (11, 4, 16, 67.64); 
INSERT INTO ExamResults VALUES (12, 4, 1, 57.61); 
INSERT INTO ExamResults VALUES (13, 5, 4, 77.57); 
INSERT INTO ExamResults VALUES (14, 5, 13, 43.15); 
INSERT INTO ExamResults VALUES (15, 5, 19, 47.07); 
INSERT INTO ExamResults VALUES (16, 6, 4, 93.62); 
INSERT INTO ExamResults VALUES (17, 6, 19, 92.14); 
INSERT INTO ExamResults VALUES (18, 6, 7, 43.49); 
INSERT INTO ExamResults VALUES (19, 7, 1, 53.69); 
INSERT INTO ExamResults VALUES (20, 7, 10, 73.59); 
INSERT INTO ExamResults VALUES (21, 7, 8, 61.31); 
INSERT INTO ExamResults VALUES (22, 8, 4, 59.8); 
INSERT INTO ExamResults VALUES (23, 8, 13, 46.13); 
INSERT INTO ExamResults VALUES (24, 8, 15, 54.64); 
INSERT INTO ExamResults VALUES (25, 9, 14, 68.92); 
INSERT INTO ExamResults VALUES (26, 9, 7, 60.45); 
INSERT INTO ExamResults VALUES (27, 9, 7, 97.52); 
INSERT INTO ExamResults VALUES (28, 10, 5, 47.48); 
INSERT INTO ExamResults VALUES (29, 10, 17, 98.28); 
INSERT INTO ExamResults VALUES (30, 10, 7, 68.64); 
INSERT INTO ExamResults VALUES (31, 11, 3, 71.45); 
INSERT INTO ExamResults VALUES (32, 11, 15, 89.35); 
INSERT INTO ExamResults VALUES (33, 11, 8, 48.09); 
INSERT INTO ExamResults VALUES (34, 12, 8, 67.88); 
INSERT INTO ExamResults VALUES (35, 12, 13, 51.75); 
INSERT INTO ExamResults VALUES (36, 12, 14, 51.79); 
INSERT INTO ExamResults VALUES (37, 13, 13, 68.67); 
INSERT INTO ExamResults VALUES (38, 13, 18, 58.18); 
INSERT INTO ExamResults VALUES (39, 13, 1, 88.03); 
INSERT INTO ExamResults VALUES (40, 14, 11, 44.66); 
INSERT INTO ExamResults VALUES (41, 14, 6, 89.33); 
INSERT INTO ExamResults VALUES (42, 14, 11, 75.16); 
INSERT INTO ExamResults VALUES (43, 15, 15, 73.21); 
INSERT INTO ExamResults VALUES (44, 15, 7, 82.08); 
INSERT INTO ExamResults VALUES (45, 15, 2, 91.04); 
INSERT INTO ExamResults VALUES (46, 16, 5, 62.43); 
INSERT INTO ExamResults VALUES (47, 16, 9, 91.97); 
INSERT INTO ExamResults VALUES (48, 16, 17, 85.0); 
INSERT INTO ExamResults VALUES (49, 17, 1, 84.31); 
INSERT INTO ExamResults VALUES (50, 17, 4, 46.85); 
INSERT INTO ExamResults VALUES (51, 17, 16, 51.47); 
INSERT INTO ExamResults VALUES (52, 18, 18, 86.56); 
INSERT INTO ExamResults VALUES (53, 18, 19, 87.88); 
INSERT INTO ExamResults VALUES (54, 18, 7, 78.76); 
INSERT INTO ExamResults VALUES (55, 19, 2, 91.86); 
INSERT INTO ExamResults VALUES (56, 19, 16, 40.07); 
INSERT INTO ExamResults VALUES (57, 19, 11, 45.5); 
INSERT INTO ExamResults VALUES (58, 20, 12, 98.16); 
INSERT INTO ExamResults VALUES (59, 20, 20, 50.23); 
INSERT INTO ExamResults VALUES (60, 20, 4, 66.1); 
INSERT INTO ExamResults VALUES (61, 21, 13, 49.33); 
INSERT INTO ExamResults VALUES (62, 21, 11, 53.71); 
INSERT INTO ExamResults VALUES (63, 21, 11, 39.09); 
INSERT INTO ExamResults VALUES (64, 22, 12, 36.53); 
INSERT INTO ExamResults VALUES (65, 22, 10, 55.49); 
INSERT INTO ExamResults VALUES (66, 22, 2, 39.99); 
INSERT INTO ExamResults VALUES (67, 23, 20, 41.54); 
INSERT INTO ExamResults VALUES (68, 23, 4, 61.88); 
INSERT INTO ExamResults VALUES (69, 23, 11, 71.3); 
INSERT INTO ExamResults VALUES (70, 24, 17, 90.6); 
INSERT INTO ExamResults VALUES (71, 24, 11, 87.2); 
INSERT INTO ExamResults VALUES (72, 24, 15, 70.27); 
INSERT INTO ExamResults VALUES (73, 25, 1, 82.87); 
INSERT INTO ExamResults VALUES (74, 25, 19, 96.56); 
INSERT INTO ExamResults VALUES (75, 25, 14, 76.53); 
INSERT INTO ExamResults VALUES (76, 26, 1, 57.29); 
INSERT INTO ExamResults VALUES (77, 26, 17, 89.59); 
INSERT INTO ExamResults VALUES (78, 26, 19, 82.81); 
INSERT INTO ExamResults VALUES (79, 27, 15, 76.56); 
INSERT INTO ExamResults VALUES (80, 27, 11, 65.08); 
INSERT INTO ExamResults VALUES (81, 27, 19, 98.16); 
INSERT INTO ExamResults VALUES (82, 28, 19, 64.96); 
INSERT INTO ExamResults VALUES (83, 28, 17, 88.48); 
INSERT INTO ExamResults VALUES (84, 28, 5, 86.52); 
INSERT INTO ExamResults VALUES (85, 29, 6, 71.36); 
INSERT INTO ExamResults VALUES (86, 29, 18, 44.93); 
INSERT INTO ExamResults VALUES (87, 29, 20, 64.73); 
INSERT INTO ExamResults VALUES (88, 30, 11, 44.53); 
INSERT INTO ExamResults VALUES (89, 30, 8, 53.6); 
INSERT INTO ExamResults VALUES (90, 30, 19, 36.95); 
INSERT INTO ExamResults VALUES (91, 31, 4, 69.54); 
INSERT INTO ExamResults VALUES (92, 31, 16, 52.36); 
INSERT INTO ExamResults VALUES (93, 31, 7, 51.3); 
INSERT INTO ExamResults VALUES (94, 32, 19, 52.92); 
INSERT INTO ExamResults VALUES (95, 32, 2, 38.49); 
INSERT INTO ExamResults VALUES (96, 32, 2, 72.77); 
INSERT INTO ExamResults VALUES (97, 33, 6, 87.99); 
INSERT INTO ExamResults VALUES (98, 33, 13, 61.12); 
INSERT INTO ExamResults VALUES (99, 33, 18, 97.89); 
INSERT INTO ExamResults VALUES (100, 34, 3, 90.62); 
INSERT INTO ExamResults VALUES (101, 34, 2, 92.87); 
INSERT INTO ExamResults VALUES (102, 34, 16, 69.76); 
INSERT INTO ExamResults VALUES (103, 35, 19, 41.91); 
INSERT INTO ExamResults VALUES (104, 35, 19, 58.49); 
INSERT INTO ExamResults VALUES (105, 35, 10, 52.77); 
INSERT INTO ExamResults VALUES (106, 36, 10, 73.0); 
INSERT INTO ExamResults VALUES (107, 36, 16, 88.41); 
INSERT INTO ExamResults VALUES (108, 36, 5, 77.73); 
INSERT INTO ExamResults VALUES (109, 37, 17, 54.85); 
INSERT INTO ExamResults VALUES (110, 37, 13, 60.51); 
INSERT INTO ExamResults VALUES (111, 37, 16, 50.64); 
INSERT INTO ExamResults VALUES (112, 38, 15, 42.59); 
INSERT INTO ExamResults VALUES (113, 38, 10, 51.18); 
INSERT INTO ExamResults VALUES (114, 38, 2, 76.19); 
INSERT INTO ExamResults VALUES (115, 39, 7, 35.7); 
INSERT INTO ExamResults VALUES (116, 39, 16, 83.69); 
INSERT INTO ExamResults VALUES (117, 39, 1, 92.22); 
INSERT INTO ExamResults VALUES (118, 40, 15, 69.15); 
INSERT INTO ExamResults VALUES (119, 40, 20, 57.76); 
INSERT INTO ExamResults VALUES (120, 40, 8, 98.99); 
INSERT INTO ExamResults VALUES (121, 41, 2, 93.31); 
INSERT INTO ExamResults VALUES (122, 41, 1, 65.22); 
INSERT INTO ExamResults VALUES (123, 41, 10, 73.97); 
INSERT INTO ExamResults VALUES (124, 42, 5, 78.76); 
INSERT INTO ExamResults VALUES (125, 42, 3, 47.8); 
INSERT INTO ExamResults VALUES (126, 42, 20, 46.07); 
INSERT INTO ExamResults VALUES (127, 43, 20, 91.6); 
INSERT INTO ExamResults VALUES (128, 43, 18, 99.65); 
INSERT INTO ExamResults VALUES (129, 43, 17, 78.49); 
INSERT INTO ExamResults VALUES (130, 44, 18, 81.38); 
INSERT INTO ExamResults VALUES (131, 44, 14, 68.54); 
INSERT INTO ExamResults VALUES (132, 44, 12, 55.32); 
INSERT INTO ExamResults VALUES (133, 45, 8, 60.28); 
INSERT INTO ExamResults VALUES (134, 45, 10, 80.95); 
INSERT INTO ExamResults VALUES (135, 45, 18, 96.23); 
INSERT INTO ExamResults VALUES (136, 46, 20, 88.84); 
INSERT INTO ExamResults VALUES (137, 46, 10, 63.68); 
INSERT INTO ExamResults VALUES (138, 46, 17, 51.21); 
INSERT INTO ExamResults VALUES (139, 47, 7, 83.85); 
INSERT INTO ExamResults VALUES (140, 47, 7, 39.05); 
INSERT INTO ExamResults VALUES (141, 47, 10, 39.37); 
INSERT INTO ExamResults VALUES (142, 48, 6, 97.82); 
INSERT INTO ExamResults VALUES (143, 48, 4, 99.41); 
INSERT INTO ExamResults VALUES (144, 48, 6, 50.42); 
INSERT INTO ExamResults VALUES (145, 49, 19, 52.07); 
INSERT INTO ExamResults VALUES (146, 49, 16, 41.65); 
INSERT INTO ExamResults VALUES (147, 49, 2, 37.46); 
INSERT INTO ExamResults VALUES (148, 50, 7, 70.51); 
INSERT INTO ExamResults VALUES (149, 50, 3, 84.35); 
INSERT INTO ExamResults VALUES (150, 50, 14, 59.48); 
INSERT INTO ExamResults VALUES (151, 51, 9, 52.85); 
INSERT INTO ExamResults VALUES (152, 51, 8, 88.88); 
INSERT INTO ExamResults VALUES (153, 51, 16, 59.43); 
INSERT INTO ExamResults VALUES (154, 52, 6, 39.33); 
INSERT INTO ExamResults VALUES (155, 52, 6, 76.79); 
INSERT INTO ExamResults VALUES (156, 52, 19, 57.79); 
INSERT INTO ExamResults VALUES (157, 53, 20, 58.33); 
INSERT INTO ExamResults VALUES (158, 53, 2, 84.99); 
INSERT INTO ExamResults VALUES (159, 53, 11, 83.54); 
INSERT INTO ExamResults VALUES (160, 54, 4, 49.15); 
INSERT INTO ExamResults VALUES (161, 54, 5, 98.91); 
INSERT INTO ExamResults VALUES (162, 54, 13, 80.06); 
INSERT INTO ExamResults VALUES (163, 55, 11, 80.02); 
INSERT INTO ExamResults VALUES (164, 55, 15, 71.82); 
INSERT INTO ExamResults VALUES (165, 55, 20, 88.51); 
INSERT INTO ExamResults VALUES (166, 56, 8, 75.94); 
INSERT INTO ExamResults VALUES (167, 56, 11, 75.86); 
INSERT INTO ExamResults VALUES (168, 56, 7, 49.81); 
INSERT INTO ExamResults VALUES (169, 57, 7, 71.61); 
INSERT INTO ExamResults VALUES (170, 57, 8, 57.67); 
INSERT INTO ExamResults VALUES (171, 57, 4, 73.42); 
INSERT INTO ExamResults VALUES (172, 58, 8, 73.3); 
INSERT INTO ExamResults VALUES (173, 58, 11, 51.9); 
INSERT INTO ExamResults VALUES (174, 58, 2, 58.74); 
INSERT INTO ExamResults VALUES (175, 59, 5, 39.21); 
INSERT INTO ExamResults VALUES (176, 59, 6, 70.76); 
INSERT INTO ExamResults VALUES (177, 59, 8, 75.78); 
INSERT INTO ExamResults VALUES (178, 60, 2, 89.94); 
INSERT INTO ExamResults VALUES (179, 60, 2, 82.07); 
INSERT INTO ExamResults VALUES (180, 60, 13, 38.01); 
INSERT INTO Assignments VALUES (1, 'Assignment 1', 18, '2024-03-21'); 
INSERT INTO Assignments VALUES (2, 'Assignment 2', 6, '2024-05-31'); 
INSERT INTO Assignments VALUES (3, 'Assignment 3', 5, '2024-01-18'); 
INSERT INTO Assignments VALUES (4, 'Assignment 4', 11, '2024-09-30'); 
INSERT INTO Assignments VALUES (5, 'Assignment 5', 20, '2024-03-22'); 
INSERT INTO Assignments VALUES (6, 'Assignment 6', 18, '2024-12-25'); 
INSERT INTO Assignments VALUES (7, 'Assignment 7', 9, '2024-09-05'); 
INSERT INTO Assignments VALUES (8, 'Assignment 8', 7, '2025-12-20'); 
INSERT INTO Assignments VALUES (9, 'Assignment 9', 11, '2025-07-23'); 
INSERT INTO Assignments VALUES (10, 'Assignment 10', 19, '2024-02-01'); 
INSERT INTO Assignments VALUES (11, 'Assignment 11', 1, '2024-05-17'); 
INSERT INTO Assignments VALUES (12, 'Assignment 12', 19, '2024-10-30'); 
INSERT INTO Assignments VALUES (13, 'Assignment 13', 13, '2025-10-23'); 
INSERT INTO Assignments VALUES (14, 'Assignment 14', 5, '2024-09-01'); 
INSERT INTO Assignments VALUES (15, 'Assignment 15', 11, '2024-04-01'); 
INSERT INTO Assignments VALUES (16, 'Assignment 16', 2, '2025-04-06'); 
INSERT INTO Assignments VALUES (17, 'Assignment 17', 6, '2025-08-12'); 
INSERT INTO Assignments VALUES (18, 'Assignment 18', 6, '2024-11-17'); 
INSERT INTO Assignments VALUES (19, 'Assignment 19', 20, '2025-01-25'); 
INSERT INTO Assignments VALUES (20, 'Assignment 20', 15, '2025-05-27'); 
INSERT INTO Events VALUES (1, 'Annual Day', '2025-08-16', 'Auditorium 4'); 
INSERT INTO Events VALUES (2, 'Sports Day', '2024-06-14', 'Auditorium 2'); 
INSERT INTO Events VALUES (3, 'Science Exhibition', '2024-10-18', 'Auditorium 1'); 
INSERT INTO Events VALUES (4, 'Art Fest', '2025-07-20', 'Auditorium 4'); 
INSERT INTO Events VALUES (5, 'Music Concert', '2024-02-18', 'Auditorium 5'); 
INSERT INTO Events VALUES (6, 'Debate Competition', '2024-09-06', 'Auditorium 3'); 
INSERT INTO Events VALUES (7, 'Teachers Day', '2024-12-09', 'Auditorium 5'); 
INSERT INTO Events VALUES (8, 'Independence Day', '2025-04-22', 'Auditorium 2'); 
INSERT INTO Events VALUES (9, 'Republic Day', '2024-08-21', 'Auditorium 2'); 
INSERT INTO Events VALUES (10, 'Farewell Party', '2024-06-01', 'Auditorium 1'); 
INSERT INTO Events VALUES (11, 'Freshers Welcome', '2024-12-15', 'Auditorium 3'); 
INSERT INTO Events VALUES (12, 'Cultural Fest', '2024-03-16', 'Auditorium 1'); 
INSERT INTO Events VALUES (13, 'Book Fair', '2025-12-10', 'Auditorium 2'); 
INSERT INTO Events VALUES (14, 'Hackathon', '2024-12-04', 'Auditorium 2'); 
INSERT INTO Events VALUES (15, 'Blood Donation Camp', '2024-02-08', 'Auditorium 4'); 
INSERT INTO Fees VALUES (1, 1, 48758, '2024-03-07', '2024-03-12'); 
INSERT INTO Fees VALUES (2, 2, 41054, '2024-11-03', '2024-11-08'); 
INSERT INTO Fees VALUES (3, 3, 34628, '2025-09-08', NULL); 
INSERT INTO Fees VALUES (4, 4, 36041, '2024-01-19', NULL); 
INSERT INTO Fees VALUES (5, 5, 33491, '2025-05-13', '2025-05-15'); 
INSERT INTO Fees VALUES (6, 6, 35487, '2025-12-06', NULL); 
INSERT INTO Fees VALUES (7, 7, 26844, '2025-09-25', NULL); 
INSERT INTO Fees VALUES (8, 8, 35661, '2024-01-18', '2024-02-13'); 
INSERT INTO Fees VALUES (9, 9, 36940, '2025-11-30', '2025-12-19'); 
INSERT INTO Fees VALUES (10, 10, 47654, '2025-09-12', '2025-09-27'); 
INSERT INTO Fees VALUES (11, 11, 27652, '2024-10-21', '2024-11-03'); 
INSERT INTO Fees VALUES (12, 12, 22519, '2025-08-28', NULL); 
INSERT INTO Fees VALUES (13, 13, 38551, '2025-10-09', '2025-10-15'); 
INSERT INTO Fees VALUES (14, 14, 22517, '2024-04-16', NULL); 
INSERT INTO Fees VALUES (15, 15, 22058, '2025-12-15', NULL); 
INSERT INTO Fees VALUES (16, 16, 20672, '2025-02-01', '2025-02-10'); 
INSERT INTO Fees VALUES (17, 17, 28411, '2025-10-11', '2025-10-24'); 
INSERT INTO Fees VALUES (18, 18, 34265, '2025-12-23', NULL); 
INSERT INTO Fees VALUES (19, 19, 28111, '2024-09-05', '2024-10-05'); 
INSERT INTO Fees VALUES (20, 20, 48484, '2025-08-28', '2025-09-16'); 
INSERT INTO Fees VALUES (21, 21, 21496, '2024-01-05', NULL); 
INSERT INTO Fees VALUES (22, 22, 28838, '2024-01-12', NULL); 
INSERT INTO Fees VALUES (23, 23, 31319, '2025-08-01', NULL); 
INSERT INTO Fees VALUES (24, 24, 36192, '2024-02-18', '2024-02-20'); 
INSERT INTO Fees VALUES (25, 25, 26417, '2024-12-15', NULL); 
INSERT INTO Fees VALUES (26, 26, 43686, '2024-05-04', NULL); 
INSERT INTO Fees VALUES (27, 27, 45719, '2024-12-31', NULL); 
INSERT INTO Fees VALUES (28, 28, 41178, '2024-01-29', '2024-02-04'); 
INSERT INTO Fees VALUES (29, 29, 31954, '2025-06-10', '2025-07-08'); 
INSERT INTO Fees VALUES (30, 30, 36266, '2024-06-28', '2024-07-14'); 
INSERT INTO Fees VALUES (31, 31, 41530, '2024-01-10', NULL); 
INSERT INTO Fees VALUES (32, 32, 45512, '2024-07-18', '2024-07-20'); 
INSERT INTO Fees VALUES (33, 33, 40561, '2025-10-28', NULL); 
INSERT INTO Fees VALUES (34, 34, 21890, '2025-09-13', '2025-10-07'); 
INSERT INTO Fees VALUES (35, 35, 32103, '2024-07-12', '2024-08-09'); 
INSERT INTO Fees VALUES (36, 36, 22994, '2024-12-21', NULL); 
INSERT INTO Fees VALUES (37, 37, 24860, '2025-02-25', '2025-03-25'); 
INSERT INTO Fees VALUES (38, 38, 33145, '2024-03-17', NULL); 
INSERT INTO Fees VALUES (39, 39, 30989, '2025-05-22', NULL); 
INSERT INTO Fees VALUES (40, 40, 38538, '2024-10-28', '2024-11-03'); 
INSERT INTO Fees VALUES (41, 41, 36446, '2025-01-27', NULL); 
INSERT INTO Fees VALUES (42, 42, 49070, '2025-04-16', '2025-05-01'); 
INSERT INTO Fees VALUES (43, 43, 30973, '2024-03-30', '2024-04-07'); 
INSERT INTO Fees VALUES (44, 44, 45333, '2025-01-11', '2025-01-20'); 
INSERT INTO Fees VALUES (45, 45, 39369, '2025-02-09', NULL); 
INSERT INTO Fees VALUES (46, 46, 44491, '2024-05-30', '2024-05-31'); 
INSERT INTO Fees VALUES (47, 47, 49198, '2025-07-03', '2025-07-30'); 
INSERT INTO Fees VALUES (48, 48, 28514, '2025-11-25', NULL); 
INSERT INTO Fees VALUES (49, 49, 28358, '2025-08-02', '2025-08-30'); 
INSERT INTO Fees VALUES (50, 50, 34534, '2024-08-05', '2024-08-16'); 
INSERT INTO Fees VALUES (51, 51, 46887, '2025-10-07', '2025-10-21'); 
INSERT INTO Fees VALUES (52, 52, 46358, '2024-06-23', NULL); 
INSERT INTO Fees VALUES (53, 53, 25312, '2025-03-03', '2025-03-05'); 
INSERT INTO Fees VALUES (54, 54, 20385, '2024-05-16', NULL); 
INSERT INTO Fees VALUES (55, 55, 42404, '2024-03-05', NULL); 
INSERT INTO Fees VALUES (56, 56, 23771, '2024-05-13', NULL); 
INSERT INTO Fees VALUES (57, 57, 33435, '2024-06-01', '2024-06-26'); 
INSERT INTO Fees VALUES (58, 58, 29955, '2024-10-01', '2024-10-14'); 
INSERT INTO Fees VALUES (59, 59, 20285, '2024-01-27', '2024-01-29'); 
INSERT INTO Fees VALUES (60, 60, 21504, '2025-08-03', '2025-08-24'); 

#####Student and Parent info 

CREATE VIEW STUPAR_INFO AS SELECT S.FIRSTNAME AS Student_FirstName, 
 S.LASTNAME AS Student_LastName, 
 S.STUDENTID, 
 P.PARENTID,P.FIRSTNAME AS PARENT_FIRSTNAME,P.LASTNAME AS 
PARENT_LASTNAME FROM STUDENTS S,PARENTS P WHERE S.PARENTID=P.PARENTID; 
select * from STUPAR_INFO;

##########Student Enrollments info 

create view stuenroll_info as 
select s.firstname,s.lastname,s.studentid as students_stuid,e.* from students s ,enrollments e 
where s.studentid=e.studentid; 

select * from stuenroll_info ;

######Course Count 

CREATE VIEW COURSE_COUNT AS 
SELECT c.COURSEID,c.COURSENAME,COUNT(e.STUDENTID) AS Total_Students 
FROM COURSES c 
LEFT JOIN ENROLLMENTS e ON c.COURSEID = e.COURSEID 
GROUP BY c.COURSEID, c.COURSENAME;

select * from COURSE_COUNT ;

##########Teacher Course Assignments 
CREATE VIEW TEACHER_C_ASSIGNMENTS AS 
SELECT A.*,C.COURSENAME,C.COURSEID AS 
COURSEIDSD,T.TEACHERID,T.FIRSTNAME,T.LASTNAME FROM TEACHERS T JOIN COURSES C ON T.TEACHERID=C.TEACHERID JOIN ASSIGNMENTS 
A ON A.COURSEID=C.COURSEID; 

select * from TEACHER_C_ASSIGNMENTS;

#######Attendance Summary 
CREATE VIEW Attendance_Summary AS 
SELECT s.STUDENTID, 
 s.FIRSTNAME, 
 s.LASTNAME, 
 COUNT(a.ATTENDANCEID) AS Total_Classes, 
 SUM(CASE WHEN a.STATUS = 'PRESENT' THEN 1 ELSE 0 END) AS Present_Count, 
 SUM(CASE WHEN a.STATUS = 'ABSENT' THEN 1 ELSE 0 END) AS Absent_Count 
FROM STUDENTS s 
JOIN ATTENDANCE a ON s.STUDENTID = a.STUDENTID 
GROUP BY s.STUDENTID, s.FIRSTNAME, s.LASTNAME; 

select * from Attendance_Summary;

#######Outstanding fees 
CREATE VIEW Outstanding_Fees AS 
SELECT s.STUDENTID, 
 s.FIRSTNAME, 
 s.LASTNAME, 
 f.AMOUNT 
FROM STUDENTS s 
JOIN FEES f ON s.STUDENTID = f.STUDENTID 
WHERE PAIDDATE IS NULL; 

select * from Outstanding_Fees ;

#####Exam Results of Students 
CREATE VIEW EXAM_RESULTS_STUDENTS AS 
SELECT s.STUDENTID,s.FIRSTNAME,s.LASTNAME, 
 ex.COURSEID,ex.EXAMDATE,e.score,e.examid 
FROM STUDENTS s 
JOIN EXAMRESULTS e ON s.STUDENTID = e.STUDENTID 
JOIN EXAMS ex ON e.examid=ex.examid order by s.studentid;

select * from  EXAM_RESULTS_STUDENTS;

#########Courses Without Enrollments 
CREATE VIEW Courses_Without_Enrollments AS 
SELECT c.COURSEID, 
 c.COURSENAME 
FROM COURSES c 
LEFT JOIN ENROLLMENTS e ON c.COURSEID = e.COURSEID 
WHERE e.STUDENTID IS NULL; 
select * from Courses_Without_Enrollments ;

#####Upcoming Events 
CREATE VIEW Upcoming_Events AS 
SELECT EVENTID, 
 EVENTNAME, 
 DATE, 
 LOCATION 
FROM EVENTS 
WHERE DATE >= CURRENT_DATE; 
select * from Upcoming_Events;

######Students With Grades 
CREATE VIEW vw_StudentDetailsWithGrades AS 
SELECT 
 s.StudentID, 
 s.FirstName, 
 s.LastName, 
 s.DateOfBirth, 
 s.Gender, 
 s.Address, 
 s.Phone, 
 s.Email, 
 c.ClassroomName, 
 ex.ExamName, er.Score 
FROM Students s 
JOIN Classrooms c ON s.ClassroomID = c.ClassroomID 
LEFT JOIN ExamResults er ON s.StudentID = er.StudentID 
LEFT JOIN Exams ex ON er.ExamID = ex.ExamID; 

 select * from vw_StudentDetailsWithGrades;
 
 ###Unique Index on Student Email
 
CREATE UNIQUE INDEX idx_students_email 
ON Students (Email); 
#####Composite Index on Student LastName & DateOfBirth
CREATE INDEX idx_students_lastname_dob 
ON Students (LastName, DateOfBirth); 
#######3Composite Index on Teacher Department & Type
 
CREATE INDEX idx_teachers_dept_type 
ON Teachers (DepartmentID, TeacherTypeID); 
##########3Index on Parent Phone Number
CREATE INDEX idx_parents_phone 
ON Parents (PhoneNumber); 
############Index on Courses by Teacher
CREATE INDEX idx_courses_teacher 
ON Courses (TeacherID); 
############Index on Attendance (Student & Date)
CREATE INDEX idx_attendance_student_date 
ON Attendance (StudentID, Date); 
############Composite Index on Enrollments (Student & Course)
CREATE INDEX idx_enrollments_student_course 
ON Enrollments (StudentID, CourseID); 
#############Index on Fees (Student & DueDate)
CREATE INDEX idx_fees_student_duedate 
ON Fees (StudentID, DueDate); 
##########Composite Index on Exams (CourseID & ExamDate)
CREATE INDEX idx_exams_course_date 
ON Exams (CourseID, ExamDate); 
############Composite Index on Assignments (CourseID & DueDate)
CREATE INDEX idx_assignments_course_duedate 
ON Assignments (CourseID, DueDate); 

########Prevent Changing Primary Key After Insert (Students Table)
DELIMITER $$

CREATE TRIGGER trg_prevent_studentid_update
BEFORE UPDATE ON Students
FOR EACH ROW
BEGIN
    IF NEW.StudentID <> OLD.StudentID THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Cannot change StudentID once inserted.';
    END IF;
END$$

DELIMITER ;

###33Auto-Set Creation Timestamp for Parents
CREATE TRIGGER trg_parents_set_timestamp 
BEFORE INSERT ON Parents 
FOR EACH ROW 
BEGIN 
SET NEW.PhoneNumber = IFNULL(NEW.PhoneNumber, 'Not Provided'); 
END; 
Prevent Negative or >100 Exam Scores
CREATE TRIGGER trg_validate_exam_score 
BEFORE INSERT ON ExamResults 
FOR EACH ROW 
BEGIN 
IF NEW.Score < 0 OR NEW.Score > 100 THEN 
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Score must be between 0 and 100.'; 
END IF; 
END; 
Auto-Update Course Enrollment Counts
CREATE TRIGGER trg_update_course_enrollments 
AFTER INSERT ON Enrollments 
FOR EACH ROW 
BEGIN 
UPDATE Courses 
SET Description = CONCAT(IFNULL(Description,''), ' | Enrollment Updated') 
WHERE CourseID = NEW.CourseID; 
END; 
Auto-Set DueDate If Null in Fees
CREATE TRIGGER trg_set_fee_duedate 
BEFORE INSERT ON Fees 
FOR EACH ROW 
BEGIN 
IF NEW.DueDate IS NULL THEN 
SET NEW.DueDate = DATE_ADD(CURDATE(), INTERVAL 30 DAY); 
END IF; 
END; 
Prevent Attendance Entry for Future Dates
CREATE TRIGGER trg_attendance_prevent_future 
BEFORE INSERT ON Attendance 
FOR EACH ROW 
BEGIN 
IF NEW.Date > CURDATE() THEN 
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Attendance cannot be marked for a 
future date.'; 
END IF; 
END; 
Log New Parents in Audit Table
CREATE TABLE Parent_Audit ( 
AuditID INT AUTO_INCREMENT PRIMARY KEY, 
ParentID INT, 
Action VARCHAR(50), 
ActionDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP 
); 
CREATE TRIGGER trg_log_new_parent 
AFTER INSERT ON Parents 
FOR EACH ROW 
BEGIN 
INSERT INTO Parent_Audit (ParentID, Action) 
VALUES (NEW.ParentID, 'Parent Added'); 
END; 
Send Notification to Teacher After Adding Assignment
CREATE TABLE TeacherNotifications ( 
NotificationID INT AUTO_INCREMENT PRIMARY KEY, 
TeacherID INT, 
Message VARCHAR(255), 
CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP 
); 
CREATE TRIGGER trg_notify_teacher_assignment 
AFTER INSERT ON Assignments 
FOR EACH ROW 
BEGIN 
INSERT INTO TeacherNotifications (TeacherID, Message) 
SELECT TeacherID, CONCAT('New Assignment Added: ', NEW.AssignmentName) 
FROM Courses WHERE CourseID = NEW.CourseID; 
END; 
Enforce Email Uniqueness in Students
CREATE TRIGGER trg_unique_student_email 
BEFORE INSERT ON Students 
FOR EACH ROW 
BEGIN 
IF EXISTS (SELECT 1 FROM Students WHERE Email = NEW.Email) THEN 
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Email must be unique for each student.'; 
END IF; 
END; 
########3Prevent Deletion of Teachers Who Still Have Courses
CREATE TRIGGER trg_prevent_teacher_delete 
BEFORE DELETE ON Teachers 
FOR EACH ROW 
BEGIN 
IF EXISTS (SELECT 1 FROM Courses WHERE TeacherID = OLD.TeacherID) THEN 
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cannot delete teacher assigned to a 
course.'; 
END IF; 
END; 

RegisterStudent – Inserts new student records 
DELIMITER $$ 
CREATE PROCEDURE RegisterStudent ( 
 IN p_StudentID INT, 
 IN p_FirstName VARCHAR(50), 
 IN p_LastName VARCHAR(50), 
 IN p_DOB DATE, 
 IN p_Gender VARCHAR(10), 
 IN p_Address VARCHAR(100), 
 IN p_Phone VARCHAR(20), 
 IN p_Email VARCHAR(100), 
 IN p_ParentID INT, 
 IN p_ClassRoomID INT 
) 
BEGIN 
 -- Check if StudentID already exists 
 IF EXISTS (SELECT 1 FROM Students WHERE StudentID = p_StudentID) THEN 
 SIGNAL SQLSTATE '45000' 
 SET MESSAGE_TEXT = 'Error: StudentID already exists!'; 
 ELSE 
 -- Insert new student 
 INSERT INTO Students (StudentID, FirstName, LastName, DOB, Gender, Address, Phone, 
Email, ParentID, ClassRoomID) 
 VALUES (p_StudentID, p_FirstName, p_LastName, p_DOB, p_Gender, p_Address, 
p_Phone, p_Email, p_ParentID, p_ClassRoomID); 
 END IF; 
END$$ 
DELIMITER ; 
PayFee – Updates fee payment details 
DELIMITER $$ 
CREATE PROCEDURE PayFee ( 
 IN p_FeeID INT, 
 IN p_Amount DECIMAL(10,2) 
) 
BEGIN 
 UPDATE Fees 
 SET Amount = p_Amount, 
 PaidDate = CURDATE() 
 WHERE FeeID = p_FeeID; 
END$$ 
DELIMITER ; 
GetStudentsInCourse – Returns all students enrolled in a course 
DELIMITER $$ 
CREATE PROCEDURE GetStudentsInCourse ( 
 IN p_CourseID INT 
) 
BEGIN 
 SELECT s.StudentID, s.FirstName, s.LastName, s.Email, c.ClassroomName 
 FROM Students s 
 JOIN Enrollments e ON s.StudentID = e.StudentID 
 JOIN Classrooms c ON s.ClassroomID = c.ClassroomID 
 WHERE e.CourseID = p_CourseID; 
END$$ 
DELIMITER ;
