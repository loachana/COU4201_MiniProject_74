%main_manu

menu:- 
	write('============================'), nl,
	write('press 1 to get all students '), nl,
	write('press 2 to student\'s details'), nl,
	write('press 3 to get course details'), nl,
	write('press 4 to get lecturer details'), nl,
	write('press 0 to abort'), nl, 
	read(Input), 
	(Input =:= 1 -> show_students;
	Input =:= 2 -> student_details;
	Input =:= 3 -> course_details;
	Input =:= 4 -> lecturer_details;
	Input =:= 0 -> abort),
	menu.



%facts

%student_list
student(1000, amal, 3.01, level3, [cou3303, itu3201], [lte3431, ade3430, fde3022]).
student(2000, john, 2.86, level4, [cou4300, itu4201], [cou3303, fde3022, lte3431]).
student(3000, steve, 3.70, level3, [cou3000, itu3201], [lte3431, fde3022]).
student(4000, kamal, 3.44, level5, [adu4202, fde3022], [adu4202, cou4300, isu4201]).
student(5000, taylor, 2.98, level4, [ade3430, lte3431], [itu3201, cou3000, cou3303]).

%department_list
department(computer_science, cou4300).
department(computer_science, cou3303).
department(computer_science, itu3201).
department(mathematics, adu4202).

%course_list
course(adu4202, discrete_math, 2, []).
course(cou4300, algorithms, 3, [cou3303]).
course(isu4201, ethics, 2, []).
course(itu3201, web_dev, 2, []).
course(cou3303, soft_eng, 3, []).

%continuing_education_cpurses_level_3
course(lte3431, egap, 4, []).
course(fde3022, efil, 0, []).
course(ade3430, foundational_math, 4, []).
course(cou3000, communication_skills, 0, []).

%teacher_list
teacher(100, dr_kevin, com_dpt, [cou4300]).
teacher(200, dr_liyanage, math_dpt, [adu4202]).
teacher(300, dr_newton, com_dpt, [cou3303]).
teacher(400, dr_priyantha, com_eng_dpt, [cou3000]).
teacher(500, dr_alex, math_dpt, [adu4202]).






%rules
show_students :- 
	student(ID, Name, GPA, Level, RegCourses, CompletedCourses), 
	write(ID), write(' '),
	write(Name), write(' '),
	write(GPA), write(' '), 
	write(Level), write(' '), 
	write(RegCourses), write(' '),
	write(CompletedCourses), nl, 
	fail. 
	show_students.
	
student_details :-
	write('Enter student ID: '),
	read(UserStudentID),
	student(UserStudentID, Name, GPA, Level, RegCourses, CompletedCourses), nl,
	write('Name: '), write(Name), nl,
	write('GPA: '), write(GPA), nl,
	write('Level: '), write(Level), nl,
	write('Registered Courses: '), write(RegCourses),nl, 
	write('Completed Courses: '), write(CompletedCourses), nl,
	student_total_credit_count(UserStudentID),	nl.
	
course_details :-
	write('Enter course code: '),
	read(UserCourceCode),
	course(UserCourceCode, Name, Credits, Prerequisite),
	student_count_in_course(UserCourceCode, List),
	length(List, Length), nl,	
	write('Code: '), write(UserCourceCode), nl,
	write('Name: '), write(Name), nl,
	write('Credits: '), write(Credits), nl,
	write('Prerequisites: '), write(Prerequisite), nl,
	write('Enrolled Students: '), write(List) ,nl,
	write('Enroll Count: '), write(Length), nl, nl.

%counts sum students in given course	
student_count_in_course(Course, List) :-
    findall(Name,
        (student(_, Name, _, _, Courses, _),
         member(Course, Courses)),
    List).
	
lecturer_details:-
	teacher(ID, Name, Dpt, Coordinator),
	write('ID: '), write(ID), nl,
	write('Name: '), write(Name), nl,
	write('Department: '), write(Dpt), nl,
	write('Coordinate: '), write(Coordinator), nl, nl,
	fail.
	lecturer_details.
	
%calculate sum credits selected student.
student_total_credit_count(ID):-
	student(ID, _, _, _, _, CompletedCourses),
	sum_list(CompletedCourses, Sum), nl,
	write('Total credits earned: '), write(Sum), nl.

%convert course code to credit
sum_list([], 0).
sum_list([H|T], Sum) :-
    sum_list(T, Rest),
	course(H, _, Credit, _),
    Sum is Credit + Rest.
	