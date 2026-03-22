create table elearning.students(
                                   students_id serial primary key ,
                                   first_name varchar(50) not null ,
                                   last_name varchar(50) not null ,
                                   email varchar(100) not null unique
);
create table elearning.instructors(
                                     instructors_id serial primary key ,
                                     first_name varchar(50) not null ,
                                     last_name varchar(50) not null ,
                                     email varchar(100) not null unique
);
create table elearning.courses(
                                  courses_id serial primary key ,
                                  courses_name varchar(100) not null ,
                                  instructors_id int,
                                  foreign key (instructors_id) references elearning.instructors(instructors_id)
);
create table elearning.enrollments(
                                      enrollments_id serial primary key ,
                                      students_id int,
                                      foreign key (students_id) references elearning.students (students_id),
                                      courses_id int,
                                      foreign key (courses_id) references elearning.courses(courses_id)
);
create table elearning.assignments(
                                      assignments_id serial primary key ,
                                      courses_id int ,
                                      foreign key (courses_id) references elearning.courses(courses_id),
                                      title varchar(100) not null ,
                                      due_date date not null
);
create table elearning.submissions(
                                      submissions_id serial primary key ,
                                      assignmets_id int ,
                                      foreign key (assignmets_id) references elearning.assignments(assignments_id),
                                      students_id int,
                                      foreign key (students_id) references elearning.students(students_id),
                                      submission_date date not null ,
                                      grade numeric (10,2) check ( grade >= 0 and grade <= 100 )
);