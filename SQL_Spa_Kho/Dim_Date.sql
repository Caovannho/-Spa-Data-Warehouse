DECLARE @StartDate DATE = '2018-01-01';
DECLARE @EndDate DATE = '2026-12-31';

WHILE @StartDate <= @EndDate
BEGIN
    INSERT INTO DIM_Date (dateKey, fullDate, year, quarter, month)
    VALUES (
        CONVERT(INT, CONVERT(VARCHAR(8), @StartDate, 112)),  -- dateKey: 20220101
        @StartDate,                                          -- fullDate
        YEAR(@StartDate),                                    -- year
        DATEPART(QUARTER, @StartDate),                       -- quarter
        MONTH(@StartDate)                                    -- month
    );
    
    SET @StartDate = DATEADD(DAY, 1, @StartDate);
END;


select*  from Dim_Date