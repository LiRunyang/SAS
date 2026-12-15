/* cap input rows for the captured run */
options obs=100;

/* sample rows standing in for home.employee_donations */
libname home ".";
data home.employee_donations;
	input Employee_ID Recipients $ Qtr1 Qtr2 Qtr3 Qtr4;
	datalines;
120265 Cancer_Fund 25 25 25 25
120267 Red_Cross 10 10 10 .
120269 Cancer_Fund 15 15 15 15
120270 Child_Fund 30 30 30 30
120271 Red_Cross 5 5 5 5
;
run;
data home.employee_information;
	input Employee_ID Employee_Gender $ Salary;
	datalines;
1 F 2000000
2 M 3000000
3 F 1500000
4 F 1797940
5 M 2500000
6 F 1500000
;
run;
