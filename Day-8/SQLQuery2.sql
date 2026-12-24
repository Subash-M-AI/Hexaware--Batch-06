BEGIN TRY

    BEGIN TRANSACTION;

    DECLARE @NewEnrollmentID INT;

    -- Step 1: Generate the next Enrollment ID

    SELECT @NewEnrollmentID = ISNULL(MAX(Enrollment_ID), 0) + 1
    FROM Enrollment WITH (UPDLOCK, HOLDLOCK);

    -- Step 2: Reserve one available seat

    UPDATE Batch
    SET Available_Seats = Available_Seats - 1
    WHERE Batch_ID = 401
      AND Available_Seats > 0;

    -- Step 3: Check seat availability

    IF @@ROWCOUNT = 0
    BEGIN
        THROW 50001, 'No seats available in this batch.', 1;
    END;

    -- Step 4: Insert enrollment details

    INSERT INTO Enrollment
    (
        Enrollment_ID,
        Learner_ID,
        Batch_ID,
        Enrollment_Date,
        Status,
        completion_status,
        Course_ID
    )
    SELECT
        @NewEnrollmentID,
        104,
        Batch_ID,
        GETDATE(),
        'Active',
        'In Progress',
        Course_ID
    FROM Batch
    WHERE Batch_ID = 401;

    -- Step 5: Commit transaction

    COMMIT TRANSACTION;

    PRINT 'Enrollment successful.';
    PRINT 'New Enrollment ID: ' + CAST(@NewEnrollmentID AS VARCHAR(10));

END TRY

BEGIN CATCH

    -- Step 6: Rollback if an error occurs

    IF @@TRANCOUNT > 0
    BEGIN
        ROLLBACK TRANSACTION;
    END;

    PRINT 'Enrollment failed.';
    PRINT ERROR_MESSAGE();

END CATCH;