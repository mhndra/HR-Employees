CREATE TABLE [gold].[fact_employee_satisfactions] (

	[Employee Satisfaction Key] varchar(400) NULL, 
	[Employee Key] varchar(400) NULL, 
	[Performance ID] varchar(6) NULL, 
	[Employee ID] varchar(9) NULL, 
	[Review Date] date NULL, 
	[Environment Satisfaction Level] smallint NULL, 
	[Job Satisfaction Level] smallint NULL, 
	[Relationship Satisfaction Level] smallint NULL, 
	[Work Life Balance Satisfaction Level] smallint NULL, 
	[Loaded at (UTC)] datetime2(0) NULL
);