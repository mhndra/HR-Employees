CREATE TABLE [gold].[fact_employee_satisfactions] (

	[Employee Satisfaction Key] varchar(400) NULL, 
	[Employee Key] varchar(400) NULL, 
	[Environment Satisfaction Level Key] varchar(400) NULL, 
	[Job Satisfaction Level Key] varchar(400) NULL, 
	[Relationship Satisfaction Level Key] varchar(400) NULL, 
	[Work Life Balance Satisfaction Level Key] varchar(400) NULL, 
	[Performance ID] varchar(6) NULL, 
	[Review Date] date NULL, 
	[Loaded at (UTC)] datetime2(0) NULL
);