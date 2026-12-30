
USE [CustomerDataGovernance];
GO

/* =====================================================
   1. DATA QUALITY ASSESSMENT
   ===================================================== */

CREATE OR ALTER PROCEDURE dbo.RunDataQualityAssessment
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @TotalRecords INT;

    SELECT @TotalRecords = COUNT(*)
    FROM dbo.Customers;

    DECLARE @Results TABLE (
        RuleCode NVARCHAR(20),
        FailedRecords INT
    );

    INSERT INTO @Results
    SELECT 'DQ01',
        SUM(CASE WHEN Email IS NULL AND Phone IS NULL
            THEN 1 ELSE 0 END)
    FROM dbo.Customers

    UNION ALL

    SELECT 'DQ02',
        SUM(CASE WHEN Email IS NOT NULL
            AND Email NOT LIKE '%_@_%._%'
            THEN 1 ELSE 0 END)
    FROM dbo.Customers

    UNION ALL

    SELECT 'DQ03',
        ISNULL(SUM(DuplicateCount - 1), 0)
    FROM (
        SELECT COUNT(*) AS DuplicateCount
        FROM dbo.Customers
        GROUP BY FirstName, LastName, Email, Phone
        HAVING COUNT(*) > 1
    ) AS Duplicates

    UNION ALL

    SELECT 'DQ04',
        SUM(CASE WHEN City NOT IN
            (N'Ankara', N'Bursa', N'Ýstanbul', N'Ýzmir')
            THEN 1 ELSE 0 END)
    FROM dbo.Customers

    UNION ALL

    SELECT 'DQ05',
        SUM(CASE WHEN CustomerStatus NOT IN
            ('Active', 'Inactive', 'Pending')
            THEN 1 ELSE 0 END)
    FROM dbo.Customers

    UNION ALL

    SELECT 'DQ06',
        SUM(CASE WHEN RegistrationDate > GETDATE()
            THEN 1 ELSE 0 END)
    FROM dbo.Customers;

    UPDATE DQR
    SET
        TotalRecords = @TotalRecords,
        FailedRecords = R.FailedRecords,
        PassRate = CAST(
            (1.0 - CAST(R.FailedRecords AS DECIMAL(10,2))
            / NULLIF(@TotalRecords, 0)) * 100
            AS DECIMAL(5,2)
        ),
        TestDate = CAST(GETDATE() AS DATE),
        Evaluation = CASE
            WHEN R.FailedRecords = 0 THEN 'Passed'
            ELSE 'Failed'
        END
    FROM dbo.DataQualityResults AS DQR
    INNER JOIN @Results AS R
        ON DQR.RuleCode = R.RuleCode;

    SELECT *
    FROM dbo.DataQualityResults
    ORDER BY RuleCode;
END;
GO


/* =====================================================
   2. AUTOMATIC DATA QUALITY ISSUE DETECTION
   ===================================================== */

CREATE OR ALTER PROCEDURE dbo.DetectDataQualityIssues
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.DataQualityIssues
    (
        CustomerID,
        IssueType,
        IssueDescription,
        ResponsibleTeam,
        IssueStatus,
        Priority,
        RemediationAction
    )
    SELECT
        C.CustomerID,
        D.IssueType,
        D.IssueDescription,
        D.ResponsibleTeam,
        'Open',
        D.Priority,
        D.RemediationAction
    FROM dbo.Customers C
    CROSS APPLY (
        SELECT
            'Completeness' AS IssueType,
            'Customer email address is missing.' AS IssueDescription,
            'Customer Operations' AS ResponsibleTeam,
            'Medium' AS Priority,
            'Request the missing email address from the customer and validate it before updating the record.' AS RemediationAction
        WHERE C.Email IS NULL

        UNION ALL

        SELECT
            'Completeness',
            'Customer phone number is missing.',
            'Customer Operations',
            'Medium',
            'Request the missing phone number from the customer and validate it before updating the record.'
        WHERE C.Phone IS NULL

        UNION ALL

        SELECT
            'Validity',
            'Email address has an invalid format.',
            'Customer Operations',
            'High',
            'Contact the customer to verify the correct email address and update the record after confirmation.'
        WHERE C.Email IS NOT NULL
          AND C.Email NOT LIKE '%_@_%._%'

        UNION ALL

        SELECT
            'Uniqueness',
            'Possible duplicate customer profile.',
            'Customer Data Management',
            'High',
            'Investigate the potential duplicate profile, verify customer identity and merge records only after approval.'
        WHERE EXISTS (
            SELECT 1
            FROM dbo.Customers D
            WHERE D.CustomerID < C.CustomerID
              AND D.FirstName = C.FirstName
              AND D.LastName = C.LastName
              AND D.Email = C.Email
              AND D.Phone = C.Phone
        )

        UNION ALL

        SELECT
            'Validity',
            'Customer status contains an invalid value.',
            'Customer Data Management',
            'High',
            'Confirm the correct customer status with Customer Data Management and update it according to approved business rules.'
        WHERE C.CustomerStatus NOT IN ('Active', 'Inactive', 'Pending')
    ) D
    WHERE NOT EXISTS (
        SELECT 1
        FROM dbo.DataQualityIssues I
        WHERE I.CustomerID = C.CustomerID
          AND I.IssueType = D.IssueType
          AND I.IssueStatus IN ('Open', 'In Progress')
    );

    SELECT @@ROWCOUNT AS NewIssuesDetected;
END;
GO


/* =====================================================
   3. COMPLETE DATA QUALITY MONITORING
   ===================================================== */

CREATE OR ALTER PROCEDURE dbo.RunCustomerDataQualityMonitoring
AS
BEGIN
    SET NOCOUNT ON;

    PRINT 'Step 1: Running data quality assessment...';

    EXEC dbo.RunDataQualityAssessment;

    PRINT 'Step 2: Detecting new data quality issues...';

    EXEC dbo.DetectDataQualityIssues;

    PRINT 'Monitoring process completed successfully.';
END;
GO
