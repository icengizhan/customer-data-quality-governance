IF DB_ID(N'CustomerDataGovernance') IS NULL
BEGIN
    CREATE DATABASE [CustomerDataGovernance];
END
GO

USE [CustomerDataGovernance];
GO
/****** Object:  Table [dbo].[Customers]    Script Date: 30.12.2026 15:37:37 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Customers](
	[CustomerID] [int] NOT NULL,
	[FirstName] [nvarchar](50) NOT NULL,
	[LastName] [nvarchar](50) NOT NULL,
	[Email] [nvarchar](100) NULL,
	[Phone] [nvarchar](30) NULL,
	[City] [nvarchar](50) NOT NULL,
	[Country] [nvarchar](50) NOT NULL,
	[RegistrationDate] [date] NOT NULL,
	[CustomerStatus] [nvarchar](20) NOT NULL,
 CONSTRAINT [PK_Customers] PRIMARY KEY CLUSTERED 
(
	[CustomerID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DataOwnership]    Script Date: 30.12.2026 15:37:37 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DataOwnership](
	[OwnershipID] [int] IDENTITY(1,1) NOT NULL,
	[DataDomain] [nvarchar](100) NOT NULL,
	[DataOwner] [nvarchar](100) NOT NULL,
	[DataSteward] [nvarchar](100) NOT NULL,
	[ResponsibleTeam] [nvarchar](100) NOT NULL,
	[Description] [nvarchar](255) NULL,
PRIMARY KEY CLUSTERED 
(
	[OwnershipID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DataQualityIssues]    Script Date: 30.12.2026 15:37:37 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DataQualityIssues](
	[IssueID] [int] IDENTITY(1,1) NOT NULL,
	[CustomerID] [int] NOT NULL,
	[IssueType] [nvarchar](50) NOT NULL,
	[IssueDescription] [nvarchar](255) NOT NULL,
	[ResponsibleTeam] [nvarchar](100) NULL,
	[IssueStatus] [nvarchar](30) NOT NULL,
	[DetectionDate] [date] NOT NULL,
	[ResolutionDate] [date] NULL,
	[Priority] [nvarchar](20) NULL,
	[RemediationAction] [nvarchar](255) NULL,
PRIMARY KEY CLUSTERED 
(
	[IssueID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DataQualityResults]    Script Date: 30.12.2026 15:37:37 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DataQualityResults](
	[ResultID] [int] IDENTITY(1,1) NOT NULL,
	[RuleCode] [nvarchar](20) NOT NULL,
	[TotalRecords] [int] NOT NULL,
	[FailedRecords] [int] NOT NULL,
	[PassRate] [decimal](5, 2) NOT NULL,
	[TestDate] [date] NOT NULL,
	[Evaluation] [nvarchar](50) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ResultID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DataQualityRules]    Script Date: 30.12.2026 15:37:37 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DataQualityRules](
	[RuleID] [int] IDENTITY(1,1) NOT NULL,
	[RuleCode] [nvarchar](20) NOT NULL,
	[QualityDimension] [nvarchar](50) NOT NULL,
	[RuleName] [nvarchar](150) NOT NULL,
	[RuleDescription] [nvarchar](255) NOT NULL,
	[Severity] [nvarchar](20) NOT NULL,
	[ResponsibleTeam] [nvarchar](100) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[RuleID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[RACIMatrix]    Script Date: 30.12.2026 15:37:37 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[RACIMatrix](
	[RACI_ID] [int] IDENTITY(1,1) NOT NULL,
	[ProcessName] [nvarchar](150) NOT NULL,
	[Responsible] [nvarchar](100) NOT NULL,
	[Accountable] [nvarchar](100) NOT NULL,
	[Consulted] [nvarchar](100) NULL,
	[Informed] [nvarchar](100) NULL,
	[Description] [nvarchar](255) NULL,
PRIMARY KEY CLUSTERED 
(
	[RACI_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
INSERT [dbo].[Customers] ([CustomerID], [FirstName], [LastName], [Email], [Phone], [City], [Country], [RegistrationDate], [CustomerStatus]) VALUES (1, N'Ayşe', N'Yılmaz', N'ayse.yilmaz@gmail.com', N'05551234567', N'İstanbul', N'Türkiye', CAST(N'2024-01-15' AS Date), N'Active')
INSERT [dbo].[Customers] ([CustomerID], [FirstName], [LastName], [Email], [Phone], [City], [Country], [RegistrationDate], [CustomerStatus]) VALUES (2, N'Mehmet', N'Demir', N'mehmet.demir@gmail.com', N'05559876543', N'Ankara', N'Türkiye', CAST(N'2024-02-10' AS Date), N'Active')
INSERT [dbo].[Customers] ([CustomerID], [FirstName], [LastName], [Email], [Phone], [City], [Country], [RegistrationDate], [CustomerStatus]) VALUES (3, N'Zeynep', N'Kaya', NULL, N'05551112233', N'İzmir', N'Türkiye', CAST(N'2024-03-05' AS Date), N'Active')
INSERT [dbo].[Customers] ([CustomerID], [FirstName], [LastName], [Email], [Phone], [City], [Country], [RegistrationDate], [CustomerStatus]) VALUES (4, N'Ali', N'Çelik', N'ali.celikgmail.com', N'05554443322', N'İstanbul', N'Türkiye', CAST(N'2024-03-12' AS Date), N'Active')
INSERT [dbo].[Customers] ([CustomerID], [FirstName], [LastName], [Email], [Phone], [City], [Country], [RegistrationDate], [CustomerStatus]) VALUES (5, N'Elif', N'Şahin', N'elif.sahin@gmail.com', NULL, N'Bursa', N'Türkiye', CAST(N'2024-04-01' AS Date), N'Active')
INSERT [dbo].[Customers] ([CustomerID], [FirstName], [LastName], [Email], [Phone], [City], [Country], [RegistrationDate], [CustomerStatus]) VALUES (6, N'Can', N'Yıldız', N'can.yildiz@gmail.com', N'05556667788', N'İstanbul', N'Türkiye', CAST(N'2024-04-15' AS Date), N'Active')
INSERT [dbo].[Customers] ([CustomerID], [FirstName], [LastName], [Email], [Phone], [City], [Country], [RegistrationDate], [CustomerStatus]) VALUES (7, N'Merve', N'Aydın', N'merve.aydin@gmail.com', N'05559998877', N'İstanbul', N'Türkiye', CAST(N'2024-05-20' AS Date), N'Inactive')
INSERT [dbo].[Customers] ([CustomerID], [FirstName], [LastName], [Email], [Phone], [City], [Country], [RegistrationDate], [CustomerStatus]) VALUES (8, N'Emre', N'Koç', N'emre.koc@gmail.com', N'05553334455', N'Ankara', N'Türkiye', CAST(N'2024-06-10' AS Date), N'Active')
INSERT [dbo].[Customers] ([CustomerID], [FirstName], [LastName], [Email], [Phone], [City], [Country], [RegistrationDate], [CustomerStatus]) VALUES (9, N'Deniz', N'Arslan', N'deniz.arslan@gmail.com', N'05552221100', N'İzmir', N'Türkiye', CAST(N'2024-06-25' AS Date), N'Active')
INSERT [dbo].[Customers] ([CustomerID], [FirstName], [LastName], [Email], [Phone], [City], [Country], [RegistrationDate], [CustomerStatus]) VALUES (10, N'Ece', N'Öztürk', N'ece.ozturk@gmail.com', N'05557778899', N'Bursa', N'Türkiye', CAST(N'2024-07-01' AS Date), N'Pending')
INSERT [dbo].[Customers] ([CustomerID], [FirstName], [LastName], [Email], [Phone], [City], [Country], [RegistrationDate], [CustomerStatus]) VALUES (11, N'Burak', N'Kurt', N'burak.kurt@gmail.com', N'05554445566', N'İstanbul', N'Türkiye', CAST(N'2024-07-15' AS Date), N'Active')
INSERT [dbo].[Customers] ([CustomerID], [FirstName], [LastName], [Email], [Phone], [City], [Country], [RegistrationDate], [CustomerStatus]) VALUES (12, N'Selin', N'Polat', N'selin.polat@gmail.com', N'05551119988', N'Ankara', N'Türkiye', CAST(N'2024-08-01' AS Date), N'Active')
INSERT [dbo].[Customers] ([CustomerID], [FirstName], [LastName], [Email], [Phone], [City], [Country], [RegistrationDate], [CustomerStatus]) VALUES (13, N'Okan', N'Şimşek', N'okan.simsek@gmail.com', N'05553332211', N'İzmir', N'Türkiye', CAST(N'2024-08-12' AS Date), N'Active')
INSERT [dbo].[Customers] ([CustomerID], [FirstName], [LastName], [Email], [Phone], [City], [Country], [RegistrationDate], [CustomerStatus]) VALUES (14, N'Derya', N'Aksoy', N'derya.aksoy@gmail.com', N'05556665544', N'Bursa', N'Türkiye', CAST(N'2024-09-05' AS Date), N'Inactive')
INSERT [dbo].[Customers] ([CustomerID], [FirstName], [LastName], [Email], [Phone], [City], [Country], [RegistrationDate], [CustomerStatus]) VALUES (15, N'Ayşe', N'Yılmaz', N'ayse.yilmaz@gmail.com', N'05551234567', N'İstanbul', N'Türkiye', CAST(N'2024-01-15' AS Date), N'Active')
INSERT [dbo].[Customers] ([CustomerID], [FirstName], [LastName], [Email], [Phone], [City], [Country], [RegistrationDate], [CustomerStatus]) VALUES (16, N'Kerem', N'Aslan', N'kerem.aslan@gmail.com', N'05559991122', N'İstanbul', N'Türkiye', CAST(N'2024-09-20' AS Date), N'Active')
INSERT [dbo].[Customers] ([CustomerID], [FirstName], [LastName], [Email], [Phone], [City], [Country], [RegistrationDate], [CustomerStatus]) VALUES (17, N'Buse', N'Kılıç', N'buse.kilic@gmail.com', N'05552223344', N'Ankara', N'Türkiye', CAST(N'2024-10-01' AS Date), N'Unknown')
INSERT [dbo].[Customers] ([CustomerID], [FirstName], [LastName], [Email], [Phone], [City], [Country], [RegistrationDate], [CustomerStatus]) VALUES (18, N'Eren', N'Taş', N'eren.tas@gmail.com', N'05554446677', N'İzmir', N'Türkiye', CAST(N'2024-10-15' AS Date), N'Active')
INSERT [dbo].[Customers] ([CustomerID], [FirstName], [LastName], [Email], [Phone], [City], [Country], [RegistrationDate], [CustomerStatus]) VALUES (19, N'Naz', N'Yalçın', N'naz.yalcin@gmail.com', N'05557779900', N'İstanbul', N'Türkiye', CAST(N'2024-11-01' AS Date), N'Active')
INSERT [dbo].[Customers] ([CustomerID], [FirstName], [LastName], [Email], [Phone], [City], [Country], [RegistrationDate], [CustomerStatus]) VALUES (20, N'Onur', N'Güneş', N'onur.gunes@gmail.com', N'05558889900', N'İstanbul', N'Türkiye', CAST(N'2024-11-15' AS Date), N'Active')
GO
SET IDENTITY_INSERT [dbo].[DataOwnership] ON 

INSERT [dbo].[DataOwnership] ([OwnershipID], [DataDomain], [DataOwner], [DataSteward], [ResponsibleTeam], [Description]) VALUES (1, N'Customer Data', N'Customer Operations Manager', N'Data Quality Analyst', N'Customer Operations', N'Responsible for customer data completeness, accuracy and quality monitoring.')
INSERT [dbo].[DataOwnership] ([OwnershipID], [DataDomain], [DataOwner], [DataSteward], [ResponsibleTeam], [Description]) VALUES (2, N'Data Quality Rules', N'Data Governance Manager', N'Data Quality Analyst', N'IT / Data Team', N'Responsible for implementing, maintaining and monitoring data quality rules and validation controls.')
SET IDENTITY_INSERT [dbo].[DataOwnership] OFF
GO
SET IDENTITY_INSERT [dbo].[DataQualityIssues] ON 

INSERT [dbo].[DataQualityIssues] ([IssueID], [CustomerID], [IssueType], [IssueDescription], [ResponsibleTeam], [IssueStatus], [DetectionDate], [ResolutionDate], [Priority], [RemediationAction]) VALUES (1, 3, N'Completeness', N'Customer email address is missing.', N'Customer Operations', N'Open', CAST(N'2026-12-29' AS Date), NULL, N'Medium', N'Request the missing email address from the customer and validate it before updating the record.')
INSERT [dbo].[DataQualityIssues] ([IssueID], [CustomerID], [IssueType], [IssueDescription], [ResponsibleTeam], [IssueStatus], [DetectionDate], [ResolutionDate], [Priority], [RemediationAction]) VALUES (2, 5, N'Completeness', N'Customer phone number is missing.', N'Customer Operations', N'Open', CAST(N'2026-12-29' AS Date), NULL, N'Medium', N'Request the missing phone number from the customer and validate it before updating the record.')
INSERT [dbo].[DataQualityIssues] ([IssueID], [CustomerID], [IssueType], [IssueDescription], [ResponsibleTeam], [IssueStatus], [DetectionDate], [ResolutionDate], [Priority], [RemediationAction]) VALUES (5, 4, N'Validity', N'Email address has an invalid format. Missing @ symbol.', N'Customer Operations', N'Open', CAST(N'2026-12-29' AS Date), NULL, N'High', N'Contact the customer to verify the correct email address and update the record after confirmation.')
INSERT [dbo].[DataQualityIssues] ([IssueID], [CustomerID], [IssueType], [IssueDescription], [ResponsibleTeam], [IssueStatus], [DetectionDate], [ResolutionDate], [Priority], [RemediationAction]) VALUES (6, 15, N'Uniqueness', N'Possible duplicate customer profile. Matches CustomerID 1.', N'Customer Data Management', N'Open', CAST(N'2026-12-29' AS Date), NULL, N'High', N'Investigate the potential duplicate profile, verify customer identity and merge records only after approval.')
INSERT [dbo].[DataQualityIssues] ([IssueID], [CustomerID], [IssueType], [IssueDescription], [ResponsibleTeam], [IssueStatus], [DetectionDate], [ResolutionDate], [Priority], [RemediationAction]) VALUES (7, 17, N'Validity', N'Customer status contains an invalid value: Unknown.', N'Customer Data Management', N'Open', CAST(N'2026-12-29' AS Date), NULL, N'High', N'Confirm the correct customer status with Customer Data Management and update it according to approved business rules.')
INSERT [dbo].[DataQualityIssues] ([IssueID], [CustomerID], [IssueType], [IssueDescription], [ResponsibleTeam], [IssueStatus], [DetectionDate], [ResolutionDate], [Priority], [RemediationAction]) VALUES (8, 6, N'Consistency', N'City name was stored as ISTANBUL instead of İstanbul.', N'Customer Data Management', N'Resolved', CAST(N'2026-12-29' AS Date), CAST(N'2026-12-29' AS Date), N'Low', N'Standardize the city value to İstanbul and verify consistency with approved reference data.')
SET IDENTITY_INSERT [dbo].[DataQualityIssues] OFF
GO
SET IDENTITY_INSERT [dbo].[DataQualityResults] ON 

INSERT [dbo].[DataQualityResults] ([ResultID], [RuleCode], [TotalRecords], [FailedRecords], [PassRate], [TestDate], [Evaluation]) VALUES (1, N'DQ01', 20, 0, CAST(100.00 AS Decimal(5, 2)), CAST(N'2026-12-29' AS Date), N'Passed')
INSERT [dbo].[DataQualityResults] ([ResultID], [RuleCode], [TotalRecords], [FailedRecords], [PassRate], [TestDate], [Evaluation]) VALUES (2, N'DQ02', 20, 1, CAST(95.00 AS Decimal(5, 2)), CAST(N'2026-12-29' AS Date), N'Failed')
INSERT [dbo].[DataQualityResults] ([ResultID], [RuleCode], [TotalRecords], [FailedRecords], [PassRate], [TestDate], [Evaluation]) VALUES (3, N'DQ03', 20, 1, CAST(95.00 AS Decimal(5, 2)), CAST(N'2026-12-29' AS Date), N'Failed')
INSERT [dbo].[DataQualityResults] ([ResultID], [RuleCode], [TotalRecords], [FailedRecords], [PassRate], [TestDate], [Evaluation]) VALUES (4, N'DQ04', 20, 0, CAST(100.00 AS Decimal(5, 2)), CAST(N'2026-12-29' AS Date), N'Passed')
INSERT [dbo].[DataQualityResults] ([ResultID], [RuleCode], [TotalRecords], [FailedRecords], [PassRate], [TestDate], [Evaluation]) VALUES (5, N'DQ05', 20, 1, CAST(95.00 AS Decimal(5, 2)), CAST(N'2026-12-29' AS Date), N'Failed')
INSERT [dbo].[DataQualityResults] ([ResultID], [RuleCode], [TotalRecords], [FailedRecords], [PassRate], [TestDate], [Evaluation]) VALUES (6, N'DQ06', 20, 0, CAST(100.00 AS Decimal(5, 2)), CAST(N'2026-12-29' AS Date), N'Passed')
SET IDENTITY_INSERT [dbo].[DataQualityResults] OFF
GO
SET IDENTITY_INSERT [dbo].[DataQualityRules] ON 

INSERT [dbo].[DataQualityRules] ([RuleID], [RuleCode], [QualityDimension], [RuleName], [RuleDescription], [Severity], [ResponsibleTeam]) VALUES (1, N'DQ01', N'Completeness', N'Customer Contact Information', N'At least one of Email or Phone fields must be provided.', N'High', N'Customer Operations')
INSERT [dbo].[DataQualityRules] ([RuleID], [RuleCode], [QualityDimension], [RuleName], [RuleDescription], [Severity], [ResponsibleTeam]) VALUES (2, N'DQ02', N'Validity', N'Email Format Validation', N'Email addresses must follow a valid email format.', N'High', N'Customer Operations')
INSERT [dbo].[DataQualityRules] ([RuleID], [RuleCode], [QualityDimension], [RuleName], [RuleDescription], [Severity], [ResponsibleTeam]) VALUES (3, N'DQ03', N'Uniqueness', N'Duplicate Customer Detection', N'Customer profiles should not contain duplicate records.', N'High', N'Customer Data Management')
INSERT [dbo].[DataQualityRules] ([RuleID], [RuleCode], [QualityDimension], [RuleName], [RuleDescription], [Severity], [ResponsibleTeam]) VALUES (4, N'DQ04', N'Consistency', N'City Name Standardization', N'City names must follow approved standardized naming conventions.', N'Medium', N'Customer Data Management')
INSERT [dbo].[DataQualityRules] ([RuleID], [RuleCode], [QualityDimension], [RuleName], [RuleDescription], [Severity], [ResponsibleTeam]) VALUES (5, N'DQ05', N'Validity', N'Customer Status Validation', N'Customer status must be Active, Inactive, or Pending.', N'High', N'Customer Data Management')
INSERT [dbo].[DataQualityRules] ([RuleID], [RuleCode], [QualityDimension], [RuleName], [RuleDescription], [Severity], [ResponsibleTeam]) VALUES (6, N'DQ06', N'Accuracy', N'Customer Information Accuracy', N'Customer information must be verified against an authoritative source.', N'Medium', N'Customer Operations')
SET IDENTITY_INSERT [dbo].[DataQualityRules] OFF
GO
SET IDENTITY_INSERT [dbo].[RACIMatrix] ON 

INSERT [dbo].[RACIMatrix] ([RACI_ID], [ProcessName], [Responsible], [Accountable], [Consulted], [Informed], [Description]) VALUES (1, N'Customer Data Standards', N'Data Quality Analyst', N'Data Governance Manager', N'Customer Operations Manager', N'IT / Data Team', N'Defining and maintaining customer data standards and business rules.')
INSERT [dbo].[RACIMatrix] ([RACI_ID], [ProcessName], [Responsible], [Accountable], [Consulted], [Informed], [Description]) VALUES (2, N'Data Quality Monitoring', N'Data Quality Analyst', N'Data Governance Manager', N'Customer Operations Manager', N'IT / Data Team', N'Monitoring data quality dimensions and reporting identified data quality issues.')
INSERT [dbo].[RACIMatrix] ([RACI_ID], [ProcessName], [Responsible], [Accountable], [Consulted], [Informed], [Description]) VALUES (3, N'Missing Customer Information Correction', N'Customer Operations', N'Customer Operations Manager', N'Data Quality Analyst', N'Data Governance Manager', N'Investigating and correcting missing customer contact information.')
INSERT [dbo].[RACIMatrix] ([RACI_ID], [ProcessName], [Responsible], [Accountable], [Consulted], [Informed], [Description]) VALUES (4, N'Duplicate Customer Investigation', N'Data Quality Analyst', N'Customer Operations Manager', N'Customer Operations', N'Data Governance Manager', N'Identifying duplicate customer profiles and coordinating investigation and resolution.')
INSERT [dbo].[RACIMatrix] ([RACI_ID], [ProcessName], [Responsible], [Accountable], [Consulted], [Informed], [Description]) VALUES (5, N'Data Validation Rules Management', N'IT / Data Team', N'Data Governance Manager', N'Data Quality Analyst', N'Customer Operations Manager', N'Implementing and maintaining technical data validation rules and database constraints.')
INSERT [dbo].[RACIMatrix] ([RACI_ID], [ProcessName], [Responsible], [Accountable], [Consulted], [Informed], [Description]) VALUES (6, N'Customer Status Standardization', N'Customer Data Management', N'Data Governance Manager', N'Customer Operations Manager', N'IT / Data Team', N'Ensuring customer status values follow approved business definitions and standards.')
INSERT [dbo].[RACIMatrix] ([RACI_ID], [ProcessName], [Responsible], [Accountable], [Consulted], [Informed], [Description]) VALUES (7, N'Reference Data Management', N'Data Quality Analyst', N'Data Governance Manager', N'Customer Operations Manager', N'IT / Data Team', N'Maintaining standardized reference values such as city names and preventing inconsistent entries.')
INSERT [dbo].[RACIMatrix] ([RACI_ID], [ProcessName], [Responsible], [Accountable], [Consulted], [Informed], [Description]) VALUES (8, N'Data Quality Reporting', N'Data Quality Analyst', N'Data Governance Manager', N'Customer Operations Manager', N'IT / Data Team', N'Preparing periodic data quality reports and communicating quality trends and improvement needs.')
SET IDENTITY_INSERT [dbo].[RACIMatrix] OFF
GO
ALTER TABLE [dbo].[DataQualityIssues] ADD  DEFAULT ('Open') FOR [IssueStatus]
GO
ALTER TABLE [dbo].[DataQualityIssues] ADD  DEFAULT (getdate()) FOR [DetectionDate]
GO
ALTER TABLE [dbo].[DataQualityResults] ADD  DEFAULT (getdate()) FOR [TestDate]
GO
ALTER TABLE [dbo].[DataQualityIssues]  WITH CHECK ADD  CONSTRAINT [FK_DataQualityIssues_Customers] FOREIGN KEY([CustomerID])
REFERENCES [dbo].[Customers] ([CustomerID])
GO
ALTER TABLE [dbo].[DataQualityIssues] CHECK CONSTRAINT [FK_DataQualityIssues_Customers]
GO
ALTER TABLE [dbo].[Customers]  WITH CHECK ADD  CONSTRAINT [CK_Customers_City] CHECK  (([City]=N'İzmir' OR [City]=N'İstanbul' OR [City]=N'Bursa' OR [City]=N'Ankara'))
GO
ALTER TABLE [dbo].[Customers] CHECK CONSTRAINT [CK_Customers_City]
GO
ALTER TABLE [dbo].[Customers]  WITH NOCHECK ADD  CONSTRAINT [CK_Customers_CustomerStatus] CHECK  (([CustomerStatus]='Pending' OR [CustomerStatus]='Inactive' OR [CustomerStatus]='Active'))
GO
ALTER TABLE [dbo].[Customers] CHECK CONSTRAINT [CK_Customers_CustomerStatus]
GO
ALTER TABLE [dbo].[Customers]  WITH NOCHECK ADD  CONSTRAINT [CK_Customers_EmailFormat] CHECK  (([Email] IS NULL OR [Email] like '%_@_%._%'))
GO
ALTER TABLE [dbo].[Customers] CHECK CONSTRAINT [CK_Customers_EmailFormat]
GO
ALTER TABLE [dbo].[Customers]  WITH CHECK ADD  CONSTRAINT [CK_Customers_EmailOrPhone] CHECK  (([Email] IS NOT NULL OR [Phone] IS NOT NULL))
GO
ALTER TABLE [dbo].[Customers] CHECK CONSTRAINT [CK_Customers_EmailOrPhone]
GO
ALTER TABLE [dbo].[DataQualityIssues]  WITH CHECK ADD  CONSTRAINT [CK_DataQualityIssues_Priority] CHECK  (([Priority]='Low' OR [Priority]='Medium' OR [Priority]='High'))
GO
ALTER TABLE [dbo].[DataQualityIssues] CHECK CONSTRAINT [CK_DataQualityIssues_Priority]
GO
ALTER TABLE [dbo].[DataQualityIssues]  WITH CHECK ADD  CONSTRAINT [CK_DataQualityIssues_Status] CHECK  (([IssueStatus]='Resolved' OR [IssueStatus]='In Progress' OR [IssueStatus]='Open'))
GO
ALTER TABLE [dbo].[DataQualityIssues] CHECK CONSTRAINT [CK_DataQualityIssues_Status]
GO
