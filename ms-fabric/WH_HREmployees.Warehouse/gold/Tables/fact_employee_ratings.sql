CREATE TABLE [gold].[fact_employee_ratings] (

	[Employee Rating Key] varchar(400) NULL, 
	[Employee Key] varchar(400) NULL, 
	[Self Rating Level Key] varchar(400) NULL, 
	[Manager Rating Level Key] varchar(400) NULL, 
	[Performance ID] varchar(6) NULL, 
	[Review Date] date NULL, 
	[Training Opportunities within Year] smallint NULL, 
	[Training Opportunities Taken] smallint NULL, 
	[Loaded at (UTC)] datetime2(0) NULL
);