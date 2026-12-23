/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bcbbf711-6774-4ca3-a20c-27d65ec52b3b' OR (EntityID = 'A2CADC30-2DC1-49BC-97BF-52E52C009AAA' AND Name = 'PTABOAForm115')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bcbbf711-6774-4ca3-a20c-27d65ec52b3b',
            'A2CADC30-2DC1-49BC-97BF-52E52C009AAA', -- Entity: Appeal Outcomes
            100055,
            'PTABOAForm115',
            'PTABOA Form 115',
            NULL,
            'nvarchar',
            100,
            0,
            0,
            1,
            NULL,
            0,
            0,
            1,
            0,
            NULL,
            NULL,
            0,
            0,
            0,
            0,
            0,
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bc9441ac-9ab2-40e3-8cbb-97837b6b9f75' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'PTABOAForm115')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bc9441ac-9ab2-40e3-8cbb-97837b6b9f75',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
            100059,
            'PTABOAForm115',
            'PTABOA Form 115',
            NULL,
            'nvarchar',
            100,
            0,
            0,
            1,
            NULL,
            0,
            0,
            1,
            0,
            NULL,
            NULL,
            0,
            0,
            0,
            0,
            0,
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

/* SQL text to insert entity field value with ID 305afb54-c2e5-4701-b51a-3e4a9305d15c */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('305afb54-c2e5-4701-b51a-3e4a9305d15c', '938F7918-B016-43C5-B966-14DF97B8CE2D', 5, 'Dismissal - other', 'Dismissal - other', GETUTCDATE(), GETUTCDATE());

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=6 WHERE ID='13076FEF-645C-4B75-B09C-B3F003C261B7';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=7 WHERE ID='D49C90AC-906C-4C9D-8A2E-1442B164230A';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=8 WHERE ID='13107566-15BD-4C56-AE54-0BA05E99922F';

/* SQL text to update virtual entity field UnverifiedCompCount for entity Store Analysis */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=70,
                                    Type='int',
                                    AllowsNull=1,
                                    
                                    Length=4,
                                    Precision=10,
                                    Scale=0
                                  WHERE
                                    ID = '377D324C-20CB-4A76-AB06-CB439830F01E';

/* Index for Foreign Keys for AppealOutcome */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Outcomes
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table AppealOutcome
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealOutcome_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealOutcome]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealOutcome_ParcelID ON [indiana_tax].[AppealOutcome] ([ParcelID]);

-- Index for foreign key SourceDocumentID in table AppealOutcome
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealOutcome_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealOutcome]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealOutcome_SourceDocumentID ON [indiana_tax].[AppealOutcome] ([SourceDocumentID]);

-- Index for foreign key PTABOAAppealID in table AppealOutcome
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealOutcome_PTABOAAppealID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealOutcome]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealOutcome_PTABOAAppealID ON [indiana_tax].[AppealOutcome] ([PTABOAAppealID]);

-- Index for foreign key IBTRAppealID in table AppealOutcome
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealOutcome_IBTRAppealID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealOutcome]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealOutcome_IBTRAppealID ON [indiana_tax].[AppealOutcome] ([IBTRAppealID]);

-- Index for foreign key CardValuationColumnID in table AppealOutcome
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealOutcome_CardValuationColumnID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealOutcome]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealOutcome_CardValuationColumnID ON [indiana_tax].[AppealOutcome] ([CardValuationColumnID]);

-- Index for foreign key PTABOAForm115ID in table AppealOutcome
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealOutcome_PTABOAForm115ID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealOutcome]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealOutcome_PTABOAForm115ID ON [indiana_tax].[AppealOutcome] ([PTABOAForm115ID]);

/* Base View SQL for Appeal Outcomes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Outcomes
-- Item: vwAppealOutcomes
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Appeal Outcomes
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  AppealOutcome
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwAppealOutcomes]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwAppealOutcomes];
GO

CREATE VIEW [indiana_tax].[vwAppealOutcomes]
AS
SELECT
    a.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    indianataxSourceDocument_SourceDocumentID.[Title] AS [SourceDocument],
    indianataxPTABOAAppeal_PTABOAAppealID.[CaseNumber] AS [PTABOAAppeal],
    indianataxIBTRAppeal_IBTRAppealID.[PetitionNumber] AS [IBTRAppeal],
    indianataxPTABOAForm115_PTABOAForm115ID.[PetitionNumber] AS [PTABOAForm115]
FROM
    [indiana_tax].[AppealOutcome] AS a
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [a].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[SourceDocument] AS indianataxSourceDocument_SourceDocumentID
  ON
    [a].[SourceDocumentID] = indianataxSourceDocument_SourceDocumentID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[PTABOAAppeal] AS indianataxPTABOAAppeal_PTABOAAppealID
  ON
    [a].[PTABOAAppealID] = indianataxPTABOAAppeal_PTABOAAppealID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[IBTRAppeal] AS indianataxIBTRAppeal_IBTRAppealID
  ON
    [a].[IBTRAppealID] = indianataxIBTRAppeal_IBTRAppealID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[PTABOAForm115] AS indianataxPTABOAForm115_PTABOAForm115ID
  ON
    [a].[PTABOAForm115ID] = indianataxPTABOAForm115_PTABOAForm115ID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwAppealOutcomes] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Appeal Outcomes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Outcomes
-- Item: Permissions for vwAppealOutcomes
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwAppealOutcomes] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Appeal Outcomes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Outcomes
-- Item: spCreateAppealOutcome
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR AppealOutcome
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateAppealOutcome]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateAppealOutcome];
GO

CREATE PROCEDURE [indiana_tax].[spCreateAppealOutcome]
    @ID uniqueidentifier = NULL,
    @ParcelID uniqueidentifier,
    @AssessmentYear int,
    @Level nvarchar(20),
    @Kind nvarchar(20),
    @Certainty nvarchar(20),
    @OriginalTotalAV_Clear bit = 0,
    @OriginalTotalAV decimal(18, 2) = NULL,
    @DeterminedLandAV_Clear bit = 0,
    @DeterminedLandAV decimal(18, 2) = NULL,
    @DeterminedImprovementAV_Clear bit = 0,
    @DeterminedImprovementAV decimal(18, 2) = NULL,
    @DeterminedTotalAV_Clear bit = 0,
    @DeterminedTotalAV decimal(18, 2) = NULL,
    @DecidedAt_Clear bit = 0,
    @DecidedAt date = NULL,
    @CaseNumber_Clear bit = 0,
    @CaseNumber nvarchar(60) = NULL,
    @DispositionText_Clear bit = 0,
    @DispositionText nvarchar(200) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @PTABOAAppealID_Clear bit = 0,
    @PTABOAAppealID uniqueidentifier = NULL,
    @IBTRAppealID_Clear bit = 0,
    @IBTRAppealID uniqueidentifier = NULL,
    @CardValuationColumnID_Clear bit = 0,
    @CardValuationColumnID uniqueidentifier = NULL,
    @IsCurrent bit = NULL,
    @Agenda115Differs bit = NULL,
    @RebuiltAt datetime2,
    @PTABOAForm115ID_Clear bit = 0,
    @PTABOAForm115ID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[AppealOutcome]
            (
                [ID],
                [ParcelID],
                [AssessmentYear],
                [Level],
                [Kind],
                [Certainty],
                [OriginalTotalAV],
                [DeterminedLandAV],
                [DeterminedImprovementAV],
                [DeterminedTotalAV],
                [DecidedAt],
                [CaseNumber],
                [DispositionText],
                [SourceDocumentID],
                [PTABOAAppealID],
                [IBTRAppealID],
                [CardValuationColumnID],
                [IsCurrent],
                [Agenda115Differs],
                [RebuiltAt],
                [PTABOAForm115ID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ParcelID,
                @AssessmentYear,
                @Level,
                @Kind,
                @Certainty,
                CASE WHEN @OriginalTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalTotalAV, NULL) END,
                CASE WHEN @DeterminedLandAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedLandAV, NULL) END,
                CASE WHEN @DeterminedImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedImprovementAV, NULL) END,
                CASE WHEN @DeterminedTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedTotalAV, NULL) END,
                CASE WHEN @DecidedAt_Clear = 1 THEN NULL ELSE ISNULL(@DecidedAt, NULL) END,
                CASE WHEN @CaseNumber_Clear = 1 THEN NULL ELSE ISNULL(@CaseNumber, NULL) END,
                CASE WHEN @DispositionText_Clear = 1 THEN NULL ELSE ISNULL(@DispositionText, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @PTABOAAppealID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAAppealID, NULL) END,
                CASE WHEN @IBTRAppealID_Clear = 1 THEN NULL ELSE ISNULL(@IBTRAppealID, NULL) END,
                CASE WHEN @CardValuationColumnID_Clear = 1 THEN NULL ELSE ISNULL(@CardValuationColumnID, NULL) END,
                ISNULL(@IsCurrent, 0),
                ISNULL(@Agenda115Differs, 0),
                @RebuiltAt,
                CASE WHEN @PTABOAForm115ID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAForm115ID, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[AppealOutcome]
            (
                [ParcelID],
                [AssessmentYear],
                [Level],
                [Kind],
                [Certainty],
                [OriginalTotalAV],
                [DeterminedLandAV],
                [DeterminedImprovementAV],
                [DeterminedTotalAV],
                [DecidedAt],
                [CaseNumber],
                [DispositionText],
                [SourceDocumentID],
                [PTABOAAppealID],
                [IBTRAppealID],
                [CardValuationColumnID],
                [IsCurrent],
                [Agenda115Differs],
                [RebuiltAt],
                [PTABOAForm115ID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                @AssessmentYear,
                @Level,
                @Kind,
                @Certainty,
                CASE WHEN @OriginalTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalTotalAV, NULL) END,
                CASE WHEN @DeterminedLandAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedLandAV, NULL) END,
                CASE WHEN @DeterminedImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedImprovementAV, NULL) END,
                CASE WHEN @DeterminedTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedTotalAV, NULL) END,
                CASE WHEN @DecidedAt_Clear = 1 THEN NULL ELSE ISNULL(@DecidedAt, NULL) END,
                CASE WHEN @CaseNumber_Clear = 1 THEN NULL ELSE ISNULL(@CaseNumber, NULL) END,
                CASE WHEN @DispositionText_Clear = 1 THEN NULL ELSE ISNULL(@DispositionText, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @PTABOAAppealID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAAppealID, NULL) END,
                CASE WHEN @IBTRAppealID_Clear = 1 THEN NULL ELSE ISNULL(@IBTRAppealID, NULL) END,
                CASE WHEN @CardValuationColumnID_Clear = 1 THEN NULL ELSE ISNULL(@CardValuationColumnID, NULL) END,
                ISNULL(@IsCurrent, 0),
                ISNULL(@Agenda115Differs, 0),
                @RebuiltAt,
                CASE WHEN @PTABOAForm115ID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAForm115ID, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwAppealOutcomes] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateAppealOutcome] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Appeal Outcomes */

GRANT EXECUTE ON [indiana_tax].[spCreateAppealOutcome] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Appeal Outcomes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Outcomes
-- Item: spUpdateAppealOutcome
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR AppealOutcome
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateAppealOutcome]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateAppealOutcome];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateAppealOutcome]
    @ID uniqueidentifier,
    @ParcelID uniqueidentifier = NULL,
    @AssessmentYear int = NULL,
    @Level nvarchar(20) = NULL,
    @Kind nvarchar(20) = NULL,
    @Certainty nvarchar(20) = NULL,
    @OriginalTotalAV_Clear bit = 0,
    @OriginalTotalAV decimal(18, 2) = NULL,
    @DeterminedLandAV_Clear bit = 0,
    @DeterminedLandAV decimal(18, 2) = NULL,
    @DeterminedImprovementAV_Clear bit = 0,
    @DeterminedImprovementAV decimal(18, 2) = NULL,
    @DeterminedTotalAV_Clear bit = 0,
    @DeterminedTotalAV decimal(18, 2) = NULL,
    @DecidedAt_Clear bit = 0,
    @DecidedAt date = NULL,
    @CaseNumber_Clear bit = 0,
    @CaseNumber nvarchar(60) = NULL,
    @DispositionText_Clear bit = 0,
    @DispositionText nvarchar(200) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @PTABOAAppealID_Clear bit = 0,
    @PTABOAAppealID uniqueidentifier = NULL,
    @IBTRAppealID_Clear bit = 0,
    @IBTRAppealID uniqueidentifier = NULL,
    @CardValuationColumnID_Clear bit = 0,
    @CardValuationColumnID uniqueidentifier = NULL,
    @IsCurrent bit = NULL,
    @Agenda115Differs bit = NULL,
    @RebuiltAt datetime2 = NULL,
    @PTABOAForm115ID_Clear bit = 0,
    @PTABOAForm115ID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealOutcome]
    SET
        [ParcelID] = ISNULL(@ParcelID, [ParcelID]),
        [AssessmentYear] = ISNULL(@AssessmentYear, [AssessmentYear]),
        [Level] = ISNULL(@Level, [Level]),
        [Kind] = ISNULL(@Kind, [Kind]),
        [Certainty] = ISNULL(@Certainty, [Certainty]),
        [OriginalTotalAV] = CASE WHEN @OriginalTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalTotalAV, [OriginalTotalAV]) END,
        [DeterminedLandAV] = CASE WHEN @DeterminedLandAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedLandAV, [DeterminedLandAV]) END,
        [DeterminedImprovementAV] = CASE WHEN @DeterminedImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedImprovementAV, [DeterminedImprovementAV]) END,
        [DeterminedTotalAV] = CASE WHEN @DeterminedTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedTotalAV, [DeterminedTotalAV]) END,
        [DecidedAt] = CASE WHEN @DecidedAt_Clear = 1 THEN NULL ELSE ISNULL(@DecidedAt, [DecidedAt]) END,
        [CaseNumber] = CASE WHEN @CaseNumber_Clear = 1 THEN NULL ELSE ISNULL(@CaseNumber, [CaseNumber]) END,
        [DispositionText] = CASE WHEN @DispositionText_Clear = 1 THEN NULL ELSE ISNULL(@DispositionText, [DispositionText]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END,
        [PTABOAAppealID] = CASE WHEN @PTABOAAppealID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAAppealID, [PTABOAAppealID]) END,
        [IBTRAppealID] = CASE WHEN @IBTRAppealID_Clear = 1 THEN NULL ELSE ISNULL(@IBTRAppealID, [IBTRAppealID]) END,
        [CardValuationColumnID] = CASE WHEN @CardValuationColumnID_Clear = 1 THEN NULL ELSE ISNULL(@CardValuationColumnID, [CardValuationColumnID]) END,
        [IsCurrent] = ISNULL(@IsCurrent, [IsCurrent]),
        [Agenda115Differs] = ISNULL(@Agenda115Differs, [Agenda115Differs]),
        [RebuiltAt] = ISNULL(@RebuiltAt, [RebuiltAt]),
        [PTABOAForm115ID] = CASE WHEN @PTABOAForm115ID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAForm115ID, [PTABOAForm115ID]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwAppealOutcomes] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwAppealOutcomes]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealOutcome] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the AppealOutcome table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateAppealOutcome]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateAppealOutcome];
GO
CREATE TRIGGER [indiana_tax].trgUpdateAppealOutcome
ON [indiana_tax].[AppealOutcome]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealOutcome]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[AppealOutcome] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Appeal Outcomes */

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealOutcome] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Appeal Outcomes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Outcomes
-- Item: spDeleteAppealOutcome
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR AppealOutcome
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteAppealOutcome]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteAppealOutcome];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteAppealOutcome]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[AppealOutcome]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteAppealOutcome] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Appeal Outcomes */

GRANT EXECUTE ON [indiana_tax].[spDeleteAppealOutcome] TO [cdp_Developer], [cdp_Integration];

/* Index for Foreign Keys for IBTRAppeal */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: IBTR Appeals
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table IBTRAppeal
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_IBTRAppeal_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[IBTRAppeal]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_IBTRAppeal_ParcelID ON [indiana_tax].[IBTRAppeal] ([ParcelID]);

-- Index for foreign key SourceDocumentID in table IBTRAppeal
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_IBTRAppeal_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[IBTRAppeal]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_IBTRAppeal_SourceDocumentID ON [indiana_tax].[IBTRAppeal] ([SourceDocumentID]);

-- Index for foreign key LegacyBoardDecisionID in table IBTRAppeal
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_IBTRAppeal_LegacyBoardDecisionID' 
    AND object_id = OBJECT_ID('[indiana_tax].[IBTRAppeal]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_IBTRAppeal_LegacyBoardDecisionID ON [indiana_tax].[IBTRAppeal] ([LegacyBoardDecisionID]);

/* Base View SQL for IBTR Appeals */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: IBTR Appeals
-- Item: vwIBTRAppeals
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      IBTR Appeals
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  IBTRAppeal
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwIBTRAppeals]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwIBTRAppeals];
GO

CREATE VIEW [indiana_tax].[vwIBTRAppeals]
AS
SELECT
    i.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    indianataxSourceDocument_SourceDocumentID.[Title] AS [SourceDocument],
    indianataxBoardDecision_LegacyBoardDecisionID.[CaseNumber] AS [LegacyBoardDecision],
    ${flyway:defaultSchema}_rgc.[Latitude] AS [${flyway:defaultSchema}_Latitude],
    ${flyway:defaultSchema}_rgc.[Longitude] AS [${flyway:defaultSchema}_Longitude]
FROM
    [indiana_tax].[IBTRAppeal] AS i
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [i].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[SourceDocument] AS indianataxSourceDocument_SourceDocumentID
  ON
    [i].[SourceDocumentID] = indianataxSourceDocument_SourceDocumentID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[BoardDecision] AS indianataxBoardDecision_LegacyBoardDecisionID
  ON
    [i].[LegacyBoardDecisionID] = indianataxBoardDecision_LegacyBoardDecisionID.[ID]
LEFT OUTER JOIN
    [${flyway:defaultSchema}].[vwRecordGeoCodes] AS ${flyway:defaultSchema}_rgc
  ON
    ${flyway:defaultSchema}_rgc.[EntityID] = '476A4E53-E135-4FEB-8D25-2385C741544F'
    AND ${flyway:defaultSchema}_rgc.[RecordID] = CAST([i].[ID] AS NVARCHAR(450))
    AND ${flyway:defaultSchema}_rgc.[LocationType] = 'Primary'
GO
GRANT SELECT ON [indiana_tax].[vwIBTRAppeals] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for IBTR Appeals */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: IBTR Appeals
-- Item: Permissions for vwIBTRAppeals
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwIBTRAppeals] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for IBTR Appeals */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: IBTR Appeals
-- Item: spCreateIBTRAppeal
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR IBTRAppeal
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateIBTRAppeal]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateIBTRAppeal];
GO

CREATE PROCEDURE [indiana_tax].[spCreateIBTRAppeal]
    @ID uniqueidentifier = NULL,
    @POPLARAppealID int,
    @PetitionNumber nvarchar(200),
    @PetitionerName_Clear bit = 0,
    @PetitionerName nvarchar(300) = NULL,
    @CountyNumber_Clear bit = 0,
    @CountyNumber smallint = NULL,
    @CountyName_Clear bit = 0,
    @CountyName nvarchar(50) = NULL,
    @TownshipName_Clear bit = 0,
    @TownshipName nvarchar(100) = NULL,
    @StateParcelNumber_Clear bit = 0,
    @StateParcelNumber nvarchar(60) = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @LocationAddress_Clear bit = 0,
    @LocationAddress nvarchar(300) = NULL,
    @AssessmentYear_Clear bit = 0,
    @AssessmentYear smallint = NULL,
    @AppealType_Clear bit = 0,
    @AppealType nvarchar(20) = NULL,
    @DateReceived_Clear bit = 0,
    @DateReceived date = NULL,
    @DecisionDate_Clear bit = 0,
    @DecisionDate date = NULL,
    @DispositionType nvarchar(40),
    @HearingOfficer_Clear bit = 0,
    @HearingOfficer nvarchar(100) = NULL,
    @YearFiled_Clear bit = 0,
    @YearFiled smallint = NULL,
    @StatusName_Clear bit = 0,
    @StatusName nvarchar(30) = NULL,
    @IssuesPhrase_Clear bit = 0,
    @IssuesPhrase nvarchar(500) = NULL,
    @IsSmallClaims_Clear bit = 0,
    @IsSmallClaims bit = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @TextChars_Clear bit = 0,
    @TextChars int = NULL,
    @TextIsOCR_Clear bit = 0,
    @TextIsOCR bit = NULL,
    @ExtractionStatus nvarchar(20) = NULL,
    @ModelConfidence_Clear bit = 0,
    @ModelConfidence nvarchar(10) = NULL,
    @Summary_Clear bit = 0,
    @Summary nvarchar(MAX) = NULL,
    @KeyReasoning_Clear bit = 0,
    @KeyReasoning nvarchar(MAX) = NULL,
    @PropertyType_Clear bit = 0,
    @PropertyType nvarchar(300) = NULL,
    @UseCategory_Clear bit = 0,
    @UseCategory nvarchar(40) = NULL,
    @LegacyBoardDecisionID_Clear bit = 0,
    @LegacyBoardDecisionID uniqueidentifier = NULL,
    @ParcelMatchMethod_Clear bit = 0,
    @ParcelMatchMethod nvarchar(30) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[IBTRAppeal]
            (
                [ID],
                [POPLARAppealID],
                [PetitionNumber],
                [PetitionerName],
                [CountyNumber],
                [CountyName],
                [TownshipName],
                [StateParcelNumber],
                [ParcelID],
                [LocationAddress],
                [AssessmentYear],
                [AppealType],
                [DateReceived],
                [DecisionDate],
                [DispositionType],
                [HearingOfficer],
                [YearFiled],
                [StatusName],
                [IssuesPhrase],
                [IsSmallClaims],
                [SourceDocumentID],
                [TextChars],
                [TextIsOCR],
                [ExtractionStatus],
                [ModelConfidence],
                [Summary],
                [KeyReasoning],
                [PropertyType],
                [UseCategory],
                [LegacyBoardDecisionID],
                [ParcelMatchMethod]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @POPLARAppealID,
                @PetitionNumber,
                CASE WHEN @PetitionerName_Clear = 1 THEN NULL ELSE ISNULL(@PetitionerName, NULL) END,
                CASE WHEN @CountyNumber_Clear = 1 THEN NULL ELSE ISNULL(@CountyNumber, NULL) END,
                CASE WHEN @CountyName_Clear = 1 THEN NULL ELSE ISNULL(@CountyName, NULL) END,
                CASE WHEN @TownshipName_Clear = 1 THEN NULL ELSE ISNULL(@TownshipName, NULL) END,
                CASE WHEN @StateParcelNumber_Clear = 1 THEN NULL ELSE ISNULL(@StateParcelNumber, NULL) END,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @LocationAddress_Clear = 1 THEN NULL ELSE ISNULL(@LocationAddress, NULL) END,
                CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, NULL) END,
                CASE WHEN @AppealType_Clear = 1 THEN NULL ELSE ISNULL(@AppealType, NULL) END,
                CASE WHEN @DateReceived_Clear = 1 THEN NULL ELSE ISNULL(@DateReceived, NULL) END,
                CASE WHEN @DecisionDate_Clear = 1 THEN NULL ELSE ISNULL(@DecisionDate, NULL) END,
                @DispositionType,
                CASE WHEN @HearingOfficer_Clear = 1 THEN NULL ELSE ISNULL(@HearingOfficer, NULL) END,
                CASE WHEN @YearFiled_Clear = 1 THEN NULL ELSE ISNULL(@YearFiled, NULL) END,
                CASE WHEN @StatusName_Clear = 1 THEN NULL ELSE ISNULL(@StatusName, NULL) END,
                CASE WHEN @IssuesPhrase_Clear = 1 THEN NULL ELSE ISNULL(@IssuesPhrase, NULL) END,
                CASE WHEN @IsSmallClaims_Clear = 1 THEN NULL ELSE ISNULL(@IsSmallClaims, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @TextChars_Clear = 1 THEN NULL ELSE ISNULL(@TextChars, NULL) END,
                CASE WHEN @TextIsOCR_Clear = 1 THEN NULL ELSE ISNULL(@TextIsOCR, NULL) END,
                ISNULL(@ExtractionStatus, 'None'),
                CASE WHEN @ModelConfidence_Clear = 1 THEN NULL ELSE ISNULL(@ModelConfidence, NULL) END,
                CASE WHEN @Summary_Clear = 1 THEN NULL ELSE ISNULL(@Summary, NULL) END,
                CASE WHEN @KeyReasoning_Clear = 1 THEN NULL ELSE ISNULL(@KeyReasoning, NULL) END,
                CASE WHEN @PropertyType_Clear = 1 THEN NULL ELSE ISNULL(@PropertyType, NULL) END,
                CASE WHEN @UseCategory_Clear = 1 THEN NULL ELSE ISNULL(@UseCategory, NULL) END,
                CASE WHEN @LegacyBoardDecisionID_Clear = 1 THEN NULL ELSE ISNULL(@LegacyBoardDecisionID, NULL) END,
                CASE WHEN @ParcelMatchMethod_Clear = 1 THEN NULL ELSE ISNULL(@ParcelMatchMethod, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[IBTRAppeal]
            (
                [POPLARAppealID],
                [PetitionNumber],
                [PetitionerName],
                [CountyNumber],
                [CountyName],
                [TownshipName],
                [StateParcelNumber],
                [ParcelID],
                [LocationAddress],
                [AssessmentYear],
                [AppealType],
                [DateReceived],
                [DecisionDate],
                [DispositionType],
                [HearingOfficer],
                [YearFiled],
                [StatusName],
                [IssuesPhrase],
                [IsSmallClaims],
                [SourceDocumentID],
                [TextChars],
                [TextIsOCR],
                [ExtractionStatus],
                [ModelConfidence],
                [Summary],
                [KeyReasoning],
                [PropertyType],
                [UseCategory],
                [LegacyBoardDecisionID],
                [ParcelMatchMethod]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @POPLARAppealID,
                @PetitionNumber,
                CASE WHEN @PetitionerName_Clear = 1 THEN NULL ELSE ISNULL(@PetitionerName, NULL) END,
                CASE WHEN @CountyNumber_Clear = 1 THEN NULL ELSE ISNULL(@CountyNumber, NULL) END,
                CASE WHEN @CountyName_Clear = 1 THEN NULL ELSE ISNULL(@CountyName, NULL) END,
                CASE WHEN @TownshipName_Clear = 1 THEN NULL ELSE ISNULL(@TownshipName, NULL) END,
                CASE WHEN @StateParcelNumber_Clear = 1 THEN NULL ELSE ISNULL(@StateParcelNumber, NULL) END,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @LocationAddress_Clear = 1 THEN NULL ELSE ISNULL(@LocationAddress, NULL) END,
                CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, NULL) END,
                CASE WHEN @AppealType_Clear = 1 THEN NULL ELSE ISNULL(@AppealType, NULL) END,
                CASE WHEN @DateReceived_Clear = 1 THEN NULL ELSE ISNULL(@DateReceived, NULL) END,
                CASE WHEN @DecisionDate_Clear = 1 THEN NULL ELSE ISNULL(@DecisionDate, NULL) END,
                @DispositionType,
                CASE WHEN @HearingOfficer_Clear = 1 THEN NULL ELSE ISNULL(@HearingOfficer, NULL) END,
                CASE WHEN @YearFiled_Clear = 1 THEN NULL ELSE ISNULL(@YearFiled, NULL) END,
                CASE WHEN @StatusName_Clear = 1 THEN NULL ELSE ISNULL(@StatusName, NULL) END,
                CASE WHEN @IssuesPhrase_Clear = 1 THEN NULL ELSE ISNULL(@IssuesPhrase, NULL) END,
                CASE WHEN @IsSmallClaims_Clear = 1 THEN NULL ELSE ISNULL(@IsSmallClaims, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @TextChars_Clear = 1 THEN NULL ELSE ISNULL(@TextChars, NULL) END,
                CASE WHEN @TextIsOCR_Clear = 1 THEN NULL ELSE ISNULL(@TextIsOCR, NULL) END,
                ISNULL(@ExtractionStatus, 'None'),
                CASE WHEN @ModelConfidence_Clear = 1 THEN NULL ELSE ISNULL(@ModelConfidence, NULL) END,
                CASE WHEN @Summary_Clear = 1 THEN NULL ELSE ISNULL(@Summary, NULL) END,
                CASE WHEN @KeyReasoning_Clear = 1 THEN NULL ELSE ISNULL(@KeyReasoning, NULL) END,
                CASE WHEN @PropertyType_Clear = 1 THEN NULL ELSE ISNULL(@PropertyType, NULL) END,
                CASE WHEN @UseCategory_Clear = 1 THEN NULL ELSE ISNULL(@UseCategory, NULL) END,
                CASE WHEN @LegacyBoardDecisionID_Clear = 1 THEN NULL ELSE ISNULL(@LegacyBoardDecisionID, NULL) END,
                CASE WHEN @ParcelMatchMethod_Clear = 1 THEN NULL ELSE ISNULL(@ParcelMatchMethod, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwIBTRAppeals] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateIBTRAppeal] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for IBTR Appeals */

GRANT EXECUTE ON [indiana_tax].[spCreateIBTRAppeal] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for IBTR Appeals */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: IBTR Appeals
-- Item: spUpdateIBTRAppeal
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR IBTRAppeal
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateIBTRAppeal]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateIBTRAppeal];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateIBTRAppeal]
    @ID uniqueidentifier,
    @POPLARAppealID int = NULL,
    @PetitionNumber nvarchar(200) = NULL,
    @PetitionerName_Clear bit = 0,
    @PetitionerName nvarchar(300) = NULL,
    @CountyNumber_Clear bit = 0,
    @CountyNumber smallint = NULL,
    @CountyName_Clear bit = 0,
    @CountyName nvarchar(50) = NULL,
    @TownshipName_Clear bit = 0,
    @TownshipName nvarchar(100) = NULL,
    @StateParcelNumber_Clear bit = 0,
    @StateParcelNumber nvarchar(60) = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @LocationAddress_Clear bit = 0,
    @LocationAddress nvarchar(300) = NULL,
    @AssessmentYear_Clear bit = 0,
    @AssessmentYear smallint = NULL,
    @AppealType_Clear bit = 0,
    @AppealType nvarchar(20) = NULL,
    @DateReceived_Clear bit = 0,
    @DateReceived date = NULL,
    @DecisionDate_Clear bit = 0,
    @DecisionDate date = NULL,
    @DispositionType nvarchar(40) = NULL,
    @HearingOfficer_Clear bit = 0,
    @HearingOfficer nvarchar(100) = NULL,
    @YearFiled_Clear bit = 0,
    @YearFiled smallint = NULL,
    @StatusName_Clear bit = 0,
    @StatusName nvarchar(30) = NULL,
    @IssuesPhrase_Clear bit = 0,
    @IssuesPhrase nvarchar(500) = NULL,
    @IsSmallClaims_Clear bit = 0,
    @IsSmallClaims bit = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @TextChars_Clear bit = 0,
    @TextChars int = NULL,
    @TextIsOCR_Clear bit = 0,
    @TextIsOCR bit = NULL,
    @ExtractionStatus nvarchar(20) = NULL,
    @ModelConfidence_Clear bit = 0,
    @ModelConfidence nvarchar(10) = NULL,
    @Summary_Clear bit = 0,
    @Summary nvarchar(MAX) = NULL,
    @KeyReasoning_Clear bit = 0,
    @KeyReasoning nvarchar(MAX) = NULL,
    @PropertyType_Clear bit = 0,
    @PropertyType nvarchar(300) = NULL,
    @UseCategory_Clear bit = 0,
    @UseCategory nvarchar(40) = NULL,
    @LegacyBoardDecisionID_Clear bit = 0,
    @LegacyBoardDecisionID uniqueidentifier = NULL,
    @ParcelMatchMethod_Clear bit = 0,
    @ParcelMatchMethod nvarchar(30) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[IBTRAppeal]
    SET
        [POPLARAppealID] = ISNULL(@POPLARAppealID, [POPLARAppealID]),
        [PetitionNumber] = ISNULL(@PetitionNumber, [PetitionNumber]),
        [PetitionerName] = CASE WHEN @PetitionerName_Clear = 1 THEN NULL ELSE ISNULL(@PetitionerName, [PetitionerName]) END,
        [CountyNumber] = CASE WHEN @CountyNumber_Clear = 1 THEN NULL ELSE ISNULL(@CountyNumber, [CountyNumber]) END,
        [CountyName] = CASE WHEN @CountyName_Clear = 1 THEN NULL ELSE ISNULL(@CountyName, [CountyName]) END,
        [TownshipName] = CASE WHEN @TownshipName_Clear = 1 THEN NULL ELSE ISNULL(@TownshipName, [TownshipName]) END,
        [StateParcelNumber] = CASE WHEN @StateParcelNumber_Clear = 1 THEN NULL ELSE ISNULL(@StateParcelNumber, [StateParcelNumber]) END,
        [ParcelID] = CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, [ParcelID]) END,
        [LocationAddress] = CASE WHEN @LocationAddress_Clear = 1 THEN NULL ELSE ISNULL(@LocationAddress, [LocationAddress]) END,
        [AssessmentYear] = CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, [AssessmentYear]) END,
        [AppealType] = CASE WHEN @AppealType_Clear = 1 THEN NULL ELSE ISNULL(@AppealType, [AppealType]) END,
        [DateReceived] = CASE WHEN @DateReceived_Clear = 1 THEN NULL ELSE ISNULL(@DateReceived, [DateReceived]) END,
        [DecisionDate] = CASE WHEN @DecisionDate_Clear = 1 THEN NULL ELSE ISNULL(@DecisionDate, [DecisionDate]) END,
        [DispositionType] = ISNULL(@DispositionType, [DispositionType]),
        [HearingOfficer] = CASE WHEN @HearingOfficer_Clear = 1 THEN NULL ELSE ISNULL(@HearingOfficer, [HearingOfficer]) END,
        [YearFiled] = CASE WHEN @YearFiled_Clear = 1 THEN NULL ELSE ISNULL(@YearFiled, [YearFiled]) END,
        [StatusName] = CASE WHEN @StatusName_Clear = 1 THEN NULL ELSE ISNULL(@StatusName, [StatusName]) END,
        [IssuesPhrase] = CASE WHEN @IssuesPhrase_Clear = 1 THEN NULL ELSE ISNULL(@IssuesPhrase, [IssuesPhrase]) END,
        [IsSmallClaims] = CASE WHEN @IsSmallClaims_Clear = 1 THEN NULL ELSE ISNULL(@IsSmallClaims, [IsSmallClaims]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END,
        [TextChars] = CASE WHEN @TextChars_Clear = 1 THEN NULL ELSE ISNULL(@TextChars, [TextChars]) END,
        [TextIsOCR] = CASE WHEN @TextIsOCR_Clear = 1 THEN NULL ELSE ISNULL(@TextIsOCR, [TextIsOCR]) END,
        [ExtractionStatus] = ISNULL(@ExtractionStatus, [ExtractionStatus]),
        [ModelConfidence] = CASE WHEN @ModelConfidence_Clear = 1 THEN NULL ELSE ISNULL(@ModelConfidence, [ModelConfidence]) END,
        [Summary] = CASE WHEN @Summary_Clear = 1 THEN NULL ELSE ISNULL(@Summary, [Summary]) END,
        [KeyReasoning] = CASE WHEN @KeyReasoning_Clear = 1 THEN NULL ELSE ISNULL(@KeyReasoning, [KeyReasoning]) END,
        [PropertyType] = CASE WHEN @PropertyType_Clear = 1 THEN NULL ELSE ISNULL(@PropertyType, [PropertyType]) END,
        [UseCategory] = CASE WHEN @UseCategory_Clear = 1 THEN NULL ELSE ISNULL(@UseCategory, [UseCategory]) END,
        [LegacyBoardDecisionID] = CASE WHEN @LegacyBoardDecisionID_Clear = 1 THEN NULL ELSE ISNULL(@LegacyBoardDecisionID, [LegacyBoardDecisionID]) END,
        [ParcelMatchMethod] = CASE WHEN @ParcelMatchMethod_Clear = 1 THEN NULL ELSE ISNULL(@ParcelMatchMethod, [ParcelMatchMethod]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwIBTRAppeals] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwIBTRAppeals]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateIBTRAppeal] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the IBTRAppeal table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateIBTRAppeal]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateIBTRAppeal];
GO
CREATE TRIGGER [indiana_tax].trgUpdateIBTRAppeal
ON [indiana_tax].[IBTRAppeal]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[IBTRAppeal]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[IBTRAppeal] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for IBTR Appeals */

GRANT EXECUTE ON [indiana_tax].[spUpdateIBTRAppeal] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for IBTR Appeals */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: IBTR Appeals
-- Item: spDeleteIBTRAppeal
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR IBTRAppeal
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteIBTRAppeal]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteIBTRAppeal];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteIBTRAppeal]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[IBTRAppeal]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteIBTRAppeal] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for IBTR Appeals */

GRANT EXECUTE ON [indiana_tax].[spDeleteIBTRAppeal] TO [cdp_Developer], [cdp_Integration];

/* Index for Foreign Keys for PTABOAAppeal */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeals
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table PTABOAAppeal
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_PTABOAAppeal_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[PTABOAAppeal]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_PTABOAAppeal_ParcelID ON [indiana_tax].[PTABOAAppeal] ([ParcelID]);

-- Index for foreign key SourceDocumentID in table PTABOAAppeal
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_PTABOAAppeal_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[PTABOAAppeal]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_PTABOAAppeal_SourceDocumentID ON [indiana_tax].[PTABOAAppeal] ([SourceDocumentID]);

-- Index for foreign key FinalDeterminationSourceDocumentID in table PTABOAAppeal
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_PTABOAAppeal_FinalDeterminationSourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[PTABOAAppeal]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_PTABOAAppeal_FinalDeterminationSourceDocumentID ON [indiana_tax].[PTABOAAppeal] ([FinalDeterminationSourceDocumentID]);

-- Index for foreign key PTABOAForm115ID in table PTABOAAppeal
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_PTABOAAppeal_PTABOAForm115ID' 
    AND object_id = OBJECT_ID('[indiana_tax].[PTABOAAppeal]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_PTABOAAppeal_PTABOAForm115ID ON [indiana_tax].[PTABOAAppeal] ([PTABOAForm115ID]);

/* Base View SQL for PTABOA Appeals */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeals
-- Item: vwPTABOAAppeals
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      PTABOA Appeals
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  PTABOAAppeal
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwPTABOAAppeals]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwPTABOAAppeals];
GO

CREATE VIEW [indiana_tax].[vwPTABOAAppeals]
AS
SELECT
    p.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    indianataxSourceDocument_SourceDocumentID.[Title] AS [SourceDocument],
    indianataxSourceDocument_FinalDeterminationSourceDocumentID.[Title] AS [FinalDeterminationSourceDocument],
    indianataxPTABOAForm115_PTABOAForm115ID.[PetitionNumber] AS [PTABOAForm115]
FROM
    [indiana_tax].[PTABOAAppeal] AS p
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [p].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[SourceDocument] AS indianataxSourceDocument_SourceDocumentID
  ON
    [p].[SourceDocumentID] = indianataxSourceDocument_SourceDocumentID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[SourceDocument] AS indianataxSourceDocument_FinalDeterminationSourceDocumentID
  ON
    [p].[FinalDeterminationSourceDocumentID] = indianataxSourceDocument_FinalDeterminationSourceDocumentID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[PTABOAForm115] AS indianataxPTABOAForm115_PTABOAForm115ID
  ON
    [p].[PTABOAForm115ID] = indianataxPTABOAForm115_PTABOAForm115ID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwPTABOAAppeals] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for PTABOA Appeals */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeals
-- Item: Permissions for vwPTABOAAppeals
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwPTABOAAppeals] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for PTABOA Appeals */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeals
-- Item: spCreatePTABOAAppeal
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR PTABOAAppeal
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreatePTABOAAppeal]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreatePTABOAAppeal];
GO

CREATE PROCEDURE [indiana_tax].[spCreatePTABOAAppeal]
    @ID uniqueidentifier = NULL,
    @ParcelID uniqueidentifier,
    @AssessmentYear_Clear bit = 0,
    @AssessmentYear smallint = NULL,
    @HearingDate_Clear bit = 0,
    @HearingDate date = NULL,
    @DecisionStatus_Clear bit = 0,
    @DecisionStatus nvarchar(50) = NULL,
    @Circumstances_Clear bit = 0,
    @Circumstances nvarchar(MAX) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @CaseNumber_Clear bit = 0,
    @CaseNumber nvarchar(50) = NULL,
    @TaxRepresentative_Clear bit = 0,
    @TaxRepresentative nvarchar(200) = NULL,
    @BeforeLandAV_Clear bit = 0,
    @BeforeLandAV decimal(14, 2) = NULL,
    @BeforeImprovementAV_Clear bit = 0,
    @BeforeImprovementAV decimal(14, 2) = NULL,
    @BeforeTotalAV_Clear bit = 0,
    @BeforeTotalAV decimal(14, 2) = NULL,
    @AfterLandAV_Clear bit = 0,
    @AfterLandAV decimal(14, 2) = NULL,
    @AfterImprovementAV_Clear bit = 0,
    @AfterImprovementAV decimal(14, 2) = NULL,
    @AfterTotalAV_Clear bit = 0,
    @AfterTotalAV decimal(14, 2) = NULL,
    @RecordKind_Clear bit = 0,
    @RecordKind nvarchar(20) = NULL,
    @AppealType_Clear bit = 0,
    @AppealType nvarchar(20) = NULL,
    @FinalDeterminationSourceDocumentID_Clear bit = 0,
    @FinalDeterminationSourceDocumentID uniqueidentifier = NULL,
    @FinalDeterminationLandAV_Clear bit = 0,
    @FinalDeterminationLandAV decimal(14, 2) = NULL,
    @FinalDeterminationImprovementAV_Clear bit = 0,
    @FinalDeterminationImprovementAV decimal(14, 2) = NULL,
    @FinalDeterminationTotalAV_Clear bit = 0,
    @FinalDeterminationTotalAV decimal(14, 2) = NULL,
    @SourcePage_Clear bit = 0,
    @SourcePage int = NULL,
    @PetitionerName_Clear bit = 0,
    @PetitionerName nvarchar(200) = NULL,
    @PTABOAForm115ID_Clear bit = 0,
    @PTABOAForm115ID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[PTABOAAppeal]
            (
                [ID],
                [ParcelID],
                [AssessmentYear],
                [HearingDate],
                [DecisionStatus],
                [Circumstances],
                [SourceDocumentID],
                [CaseNumber],
                [TaxRepresentative],
                [BeforeLandAV],
                [BeforeImprovementAV],
                [BeforeTotalAV],
                [AfterLandAV],
                [AfterImprovementAV],
                [AfterTotalAV],
                [RecordKind],
                [AppealType],
                [FinalDeterminationSourceDocumentID],
                [FinalDeterminationLandAV],
                [FinalDeterminationImprovementAV],
                [FinalDeterminationTotalAV],
                [SourcePage],
                [PetitionerName],
                [PTABOAForm115ID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ParcelID,
                CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, NULL) END,
                CASE WHEN @HearingDate_Clear = 1 THEN NULL ELSE ISNULL(@HearingDate, NULL) END,
                CASE WHEN @DecisionStatus_Clear = 1 THEN NULL ELSE ISNULL(@DecisionStatus, NULL) END,
                CASE WHEN @Circumstances_Clear = 1 THEN NULL ELSE ISNULL(@Circumstances, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @CaseNumber_Clear = 1 THEN NULL ELSE ISNULL(@CaseNumber, NULL) END,
                CASE WHEN @TaxRepresentative_Clear = 1 THEN NULL ELSE ISNULL(@TaxRepresentative, NULL) END,
                CASE WHEN @BeforeLandAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeLandAV, NULL) END,
                CASE WHEN @BeforeImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeImprovementAV, NULL) END,
                CASE WHEN @BeforeTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeTotalAV, NULL) END,
                CASE WHEN @AfterLandAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterLandAV, NULL) END,
                CASE WHEN @AfterImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterImprovementAV, NULL) END,
                CASE WHEN @AfterTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterTotalAV, NULL) END,
                CASE WHEN @RecordKind_Clear = 1 THEN NULL ELSE ISNULL(@RecordKind, NULL) END,
                CASE WHEN @AppealType_Clear = 1 THEN NULL ELSE ISNULL(@AppealType, NULL) END,
                CASE WHEN @FinalDeterminationSourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationSourceDocumentID, NULL) END,
                CASE WHEN @FinalDeterminationLandAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationLandAV, NULL) END,
                CASE WHEN @FinalDeterminationImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationImprovementAV, NULL) END,
                CASE WHEN @FinalDeterminationTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationTotalAV, NULL) END,
                CASE WHEN @SourcePage_Clear = 1 THEN NULL ELSE ISNULL(@SourcePage, NULL) END,
                CASE WHEN @PetitionerName_Clear = 1 THEN NULL ELSE ISNULL(@PetitionerName, NULL) END,
                CASE WHEN @PTABOAForm115ID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAForm115ID, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[PTABOAAppeal]
            (
                [ParcelID],
                [AssessmentYear],
                [HearingDate],
                [DecisionStatus],
                [Circumstances],
                [SourceDocumentID],
                [CaseNumber],
                [TaxRepresentative],
                [BeforeLandAV],
                [BeforeImprovementAV],
                [BeforeTotalAV],
                [AfterLandAV],
                [AfterImprovementAV],
                [AfterTotalAV],
                [RecordKind],
                [AppealType],
                [FinalDeterminationSourceDocumentID],
                [FinalDeterminationLandAV],
                [FinalDeterminationImprovementAV],
                [FinalDeterminationTotalAV],
                [SourcePage],
                [PetitionerName],
                [PTABOAForm115ID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, NULL) END,
                CASE WHEN @HearingDate_Clear = 1 THEN NULL ELSE ISNULL(@HearingDate, NULL) END,
                CASE WHEN @DecisionStatus_Clear = 1 THEN NULL ELSE ISNULL(@DecisionStatus, NULL) END,
                CASE WHEN @Circumstances_Clear = 1 THEN NULL ELSE ISNULL(@Circumstances, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @CaseNumber_Clear = 1 THEN NULL ELSE ISNULL(@CaseNumber, NULL) END,
                CASE WHEN @TaxRepresentative_Clear = 1 THEN NULL ELSE ISNULL(@TaxRepresentative, NULL) END,
                CASE WHEN @BeforeLandAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeLandAV, NULL) END,
                CASE WHEN @BeforeImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeImprovementAV, NULL) END,
                CASE WHEN @BeforeTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeTotalAV, NULL) END,
                CASE WHEN @AfterLandAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterLandAV, NULL) END,
                CASE WHEN @AfterImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterImprovementAV, NULL) END,
                CASE WHEN @AfterTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterTotalAV, NULL) END,
                CASE WHEN @RecordKind_Clear = 1 THEN NULL ELSE ISNULL(@RecordKind, NULL) END,
                CASE WHEN @AppealType_Clear = 1 THEN NULL ELSE ISNULL(@AppealType, NULL) END,
                CASE WHEN @FinalDeterminationSourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationSourceDocumentID, NULL) END,
                CASE WHEN @FinalDeterminationLandAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationLandAV, NULL) END,
                CASE WHEN @FinalDeterminationImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationImprovementAV, NULL) END,
                CASE WHEN @FinalDeterminationTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationTotalAV, NULL) END,
                CASE WHEN @SourcePage_Clear = 1 THEN NULL ELSE ISNULL(@SourcePage, NULL) END,
                CASE WHEN @PetitionerName_Clear = 1 THEN NULL ELSE ISNULL(@PetitionerName, NULL) END,
                CASE WHEN @PTABOAForm115ID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAForm115ID, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwPTABOAAppeals] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreatePTABOAAppeal] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for PTABOA Appeals */

GRANT EXECUTE ON [indiana_tax].[spCreatePTABOAAppeal] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for PTABOA Appeals */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeals
-- Item: spUpdatePTABOAAppeal
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR PTABOAAppeal
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdatePTABOAAppeal]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdatePTABOAAppeal];
GO

CREATE PROCEDURE [indiana_tax].[spUpdatePTABOAAppeal]
    @ID uniqueidentifier,
    @ParcelID uniqueidentifier = NULL,
    @AssessmentYear_Clear bit = 0,
    @AssessmentYear smallint = NULL,
    @HearingDate_Clear bit = 0,
    @HearingDate date = NULL,
    @DecisionStatus_Clear bit = 0,
    @DecisionStatus nvarchar(50) = NULL,
    @Circumstances_Clear bit = 0,
    @Circumstances nvarchar(MAX) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @CaseNumber_Clear bit = 0,
    @CaseNumber nvarchar(50) = NULL,
    @TaxRepresentative_Clear bit = 0,
    @TaxRepresentative nvarchar(200) = NULL,
    @BeforeLandAV_Clear bit = 0,
    @BeforeLandAV decimal(14, 2) = NULL,
    @BeforeImprovementAV_Clear bit = 0,
    @BeforeImprovementAV decimal(14, 2) = NULL,
    @BeforeTotalAV_Clear bit = 0,
    @BeforeTotalAV decimal(14, 2) = NULL,
    @AfterLandAV_Clear bit = 0,
    @AfterLandAV decimal(14, 2) = NULL,
    @AfterImprovementAV_Clear bit = 0,
    @AfterImprovementAV decimal(14, 2) = NULL,
    @AfterTotalAV_Clear bit = 0,
    @AfterTotalAV decimal(14, 2) = NULL,
    @RecordKind_Clear bit = 0,
    @RecordKind nvarchar(20) = NULL,
    @AppealType_Clear bit = 0,
    @AppealType nvarchar(20) = NULL,
    @FinalDeterminationSourceDocumentID_Clear bit = 0,
    @FinalDeterminationSourceDocumentID uniqueidentifier = NULL,
    @FinalDeterminationLandAV_Clear bit = 0,
    @FinalDeterminationLandAV decimal(14, 2) = NULL,
    @FinalDeterminationImprovementAV_Clear bit = 0,
    @FinalDeterminationImprovementAV decimal(14, 2) = NULL,
    @FinalDeterminationTotalAV_Clear bit = 0,
    @FinalDeterminationTotalAV decimal(14, 2) = NULL,
    @SourcePage_Clear bit = 0,
    @SourcePage int = NULL,
    @PetitionerName_Clear bit = 0,
    @PetitionerName nvarchar(200) = NULL,
    @PTABOAForm115ID_Clear bit = 0,
    @PTABOAForm115ID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[PTABOAAppeal]
    SET
        [ParcelID] = ISNULL(@ParcelID, [ParcelID]),
        [AssessmentYear] = CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, [AssessmentYear]) END,
        [HearingDate] = CASE WHEN @HearingDate_Clear = 1 THEN NULL ELSE ISNULL(@HearingDate, [HearingDate]) END,
        [DecisionStatus] = CASE WHEN @DecisionStatus_Clear = 1 THEN NULL ELSE ISNULL(@DecisionStatus, [DecisionStatus]) END,
        [Circumstances] = CASE WHEN @Circumstances_Clear = 1 THEN NULL ELSE ISNULL(@Circumstances, [Circumstances]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END,
        [CaseNumber] = CASE WHEN @CaseNumber_Clear = 1 THEN NULL ELSE ISNULL(@CaseNumber, [CaseNumber]) END,
        [TaxRepresentative] = CASE WHEN @TaxRepresentative_Clear = 1 THEN NULL ELSE ISNULL(@TaxRepresentative, [TaxRepresentative]) END,
        [BeforeLandAV] = CASE WHEN @BeforeLandAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeLandAV, [BeforeLandAV]) END,
        [BeforeImprovementAV] = CASE WHEN @BeforeImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeImprovementAV, [BeforeImprovementAV]) END,
        [BeforeTotalAV] = CASE WHEN @BeforeTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeTotalAV, [BeforeTotalAV]) END,
        [AfterLandAV] = CASE WHEN @AfterLandAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterLandAV, [AfterLandAV]) END,
        [AfterImprovementAV] = CASE WHEN @AfterImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterImprovementAV, [AfterImprovementAV]) END,
        [AfterTotalAV] = CASE WHEN @AfterTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterTotalAV, [AfterTotalAV]) END,
        [RecordKind] = CASE WHEN @RecordKind_Clear = 1 THEN NULL ELSE ISNULL(@RecordKind, [RecordKind]) END,
        [AppealType] = CASE WHEN @AppealType_Clear = 1 THEN NULL ELSE ISNULL(@AppealType, [AppealType]) END,
        [FinalDeterminationSourceDocumentID] = CASE WHEN @FinalDeterminationSourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationSourceDocumentID, [FinalDeterminationSourceDocumentID]) END,
        [FinalDeterminationLandAV] = CASE WHEN @FinalDeterminationLandAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationLandAV, [FinalDeterminationLandAV]) END,
        [FinalDeterminationImprovementAV] = CASE WHEN @FinalDeterminationImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationImprovementAV, [FinalDeterminationImprovementAV]) END,
        [FinalDeterminationTotalAV] = CASE WHEN @FinalDeterminationTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationTotalAV, [FinalDeterminationTotalAV]) END,
        [SourcePage] = CASE WHEN @SourcePage_Clear = 1 THEN NULL ELSE ISNULL(@SourcePage, [SourcePage]) END,
        [PetitionerName] = CASE WHEN @PetitionerName_Clear = 1 THEN NULL ELSE ISNULL(@PetitionerName, [PetitionerName]) END,
        [PTABOAForm115ID] = CASE WHEN @PTABOAForm115ID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAForm115ID, [PTABOAForm115ID]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwPTABOAAppeals] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwPTABOAAppeals]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdatePTABOAAppeal] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the PTABOAAppeal table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdatePTABOAAppeal]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdatePTABOAAppeal];
GO
CREATE TRIGGER [indiana_tax].trgUpdatePTABOAAppeal
ON [indiana_tax].[PTABOAAppeal]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[PTABOAAppeal]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[PTABOAAppeal] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for PTABOA Appeals */

GRANT EXECUTE ON [indiana_tax].[spUpdatePTABOAAppeal] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for PTABOA Appeals */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeals
-- Item: spDeletePTABOAAppeal
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR PTABOAAppeal
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeletePTABOAAppeal]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeletePTABOAAppeal];
GO

CREATE PROCEDURE [indiana_tax].[spDeletePTABOAAppeal]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[PTABOAAppeal]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeletePTABOAAppeal] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for PTABOA Appeals */

GRANT EXECUTE ON [indiana_tax].[spDeletePTABOAAppeal] TO [cdp_Developer], [cdp_Integration];

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '245BE293-7A97-48F3-9B79-F70ECDD40493'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Contains'
               WHERE ID = '0246094B-BDB3-495B-8BF9-7E18618C0D16'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '563C9122-6230-41EA-8713-DCB322428668'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'D9D0D5D5-BED3-4F60-BA0E-D84BAF50DCE5'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '245BE293-7A97-48F3-9B79-F70ECDD40493'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'B1ED7EDF-693B-48DE-8A2B-383E15846C4A'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'B1ED7EDF-693B-48DE-8A2B-383E15846C4A'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '48A66BB4-5DAC-41DD-91C2-8AD7430EE4AB'
               AND AutoUpdateDefaultInView = 1;

/* Set categories for 28 fields */

-- UPDATE Entity Field Category Info Appeal Outcomes.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '467FD33C-77DC-4E9B-80B0-F4FB1AC18606' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel ID',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AC894816-9980-4DB0-87DF-DEF58B1FE6FD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '13EC653D-849F-482B-A91F-C9E5DE7002EB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.Level 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '563C9122-6230-41EA-8713-DCB322428668' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.Kind 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D9D0D5D5-BED3-4F60-BA0E-D84BAF50DCE5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.Certainty 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '245BE293-7A97-48F3-9B79-F70ECDD40493' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.OriginalTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '546D25AD-26B4-4A33-91A5-763EFC370529' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.DeterminedLandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B2E87A66-E198-4974-BFA4-92D84B71B673' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.DeterminedImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8C18B57C-5BC4-4335-9ED9-DCAD9F812A07' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.DeterminedTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0C119DBF-2355-4DC6-BE74-3C3C80B0D1E4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.DecidedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '43A4D08C-AF83-4D36-8D64-E7EED360BD31' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.CaseNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = '0246094B-BDB3-495B-8BF9-7E18618C0D16' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.DispositionText 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Disposition Text',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A24E0DDC-90C7-40FD-BF76-196BA3948ABC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document ID',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '203026FC-CB18-4AEB-8B15-1011D10D6177' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.PTABOAAppealID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'PTABOA Appeal ID',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B2DD73B8-0DC4-447C-9A94-5F3C5BE7B160' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.IBTRAppealID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'IBTR Appeal ID',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8CF6AF75-E27B-46E8-B7CB-D46DA19335FE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.CardValuationColumnID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Card Valuation Column ID',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '23BA54B4-2717-4756-829C-A2A07C65CEC6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.IsCurrent 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F4998A88-33F4-43D7-845A-BB0E4C788928' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.Agenda115Differs 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Agenda Form 115 Differs',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1C9F8A69-59C5-4BD1-9B3B-06ACAF0CA140' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.RebuiltAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8ED351EB-E893-4253-9A58-CB2B142ED051' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '742CF01D-9BF4-46AD-AB35-F6E3E36CEDB8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DB32CA1D-6665-4137-9BF0-4E980C4B59FA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.PTABOAForm115ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'PTABOA Form 115 ID',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '11298BC0-8FEE-4B37-8FFC-CBFBD561E171' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = '8519AA4D-E05F-4DDA-852C-FB772211B39D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.SourceDocument 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B7D9139C-7FAC-473E-825F-2BB10DC3F2DB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.PTABOAAppeal 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'PTABOA Appeal',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '36C36805-4FF8-48A5-864E-357C7E9ED090' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.IBTRAppeal 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'IBTR Appeal',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '438C823C-F620-47B1-A5D4-BBDBDB48981C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.PTABOAForm115 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BCBBF711-6774-4CA3-A20C-27D65EC52B3B' AND AutoUpdateCategory = 1;

/* Update FieldCategoryInfo setting for entity */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields including creation timestamps and rebuild status"}}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = 'A2CADC30-2DC1-49BC-97BF-52E52C009AAA' AND [Name] = 'FieldCategoryInfo';

/* Update FieldCategoryIcons setting (legacy) */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"System Metadata":"fa fa-cog"}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = 'A2CADC30-2DC1-49BC-97BF-52E52C009AAA' AND [Name] = 'FieldCategoryIcons';

/* Set categories for 30 fields */

-- UPDATE Entity Field Category Info PTABOA Appeals.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9C17574E-FEC3-4CE5-B836-C6CA713F662C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '639E7CA5-E3A4-42A0-854F-1D8C14B8B0D4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.CaseNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = '2EF669ED-1802-4B0F-B856-25BE6E3AE3EF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9F89642B-FB3E-4E18-967A-886B25BD41A8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8E50BFE2-BB2C-46E3-B397-B58DD7100DF3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.HearingDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1A2DB095-143A-43DF-B4A6-A393F8433519' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.RecordKind 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '48A66BB4-5DAC-41DD-91C2-8AD7430EE4AB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.AppealType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = '524D0E76-812D-4AAE-866F-45578AB9884E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.TaxRepresentative 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D2887EBA-2A35-4B9B-BF69-A3868F1B14FB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.PetitionerName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1D25554F-AD70-4D43-B753-D1B133AECEAD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.Circumstances 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9883E952-0B69-45E0-8A04-64CBD74C5D28' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.SourcePage 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DDCF400D-64B1-4BE0-A72B-096933B0A91B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '52BE5110-B8CE-4AEE-A5BA-F9D12A12867E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.SourceDocument 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '92D1E30F-BE88-4F7E-8F24-3BEE0AF7D14B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.DecisionStatus 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E2C7328B-A782-4BCF-85FE-26DF8A07D931' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.BeforeLandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BF954779-C52B-44B9-B795-BDFD4508DBF1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.BeforeImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F89DA061-4C70-4E39-943A-69CC5CF24173' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.BeforeTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DB01BBB9-46F9-4F51-8F79-FF72F21D790F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.AfterLandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9EBBBEAB-FB75-4C62-BC38-187A861232E3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.AfterImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '21377FDD-8AE0-4ACA-BFED-B13FFE1ECDDB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.AfterTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B328240D-492E-45E6-B69B-828AB353D98F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.FinalDeterminationSourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '60CF2C90-975E-47FC-93EB-2DFE12F85113' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.FinalDeterminationSourceDocument 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AE10ADF0-D957-43DD-A92E-C5CE89981067' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.FinalDeterminationLandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '43C82E54-2C8C-4DEB-882C-6081ABD1BABC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.FinalDeterminationImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C54CA082-3251-4101-A1F1-1068BC2BC8ED' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.FinalDeterminationTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A41D7FA0-E004-4F30-B49C-D859DBA4F66C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.PTABOAForm115ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Outcome',
   GeneratedFormSection = 'Category',
   DisplayName = 'PTABOA Form 115',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '14B1EED0-EAD9-46F2-91A1-21FF43477AA9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.PTABOAForm115 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Outcome',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BC9441AC-9AB2-40E3-8CBB-97837B6B9F75' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '08E23A0F-C536-4EF9-891C-C2AD4E8A28EB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B410C024-812B-4B17-B876-1EE48AD40C09' AND AutoUpdateCategory = 1;

/* Update FieldCategoryInfo setting for entity */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Appeal Identification":{"icon":"fa fa-file-contract","description":"Unique identifiers for the appeal case and associated property parcel"},"Appeal Details":{"icon":"fa fa-info-circle","description":"Appeal filing information including type, representative, petitioner, and source document details"},"Appeal Outcome":{"icon":"fa fa-check-square","description":"Appeal decision status and final determination confirmation documents"},"Assessed Values - Before Appeal":{"icon":"fa fa-arrow-left","description":"Property assessed values (land, improvement, total) prior to appeal decision"},"Assessed Values - After Appeal":{"icon":"fa fa-arrow-right","description":"Property assessed values (land, improvement, total) following appeal decision per agenda"},"Assessed Values - Final Determination":{"icon":"fa fa-certificate","description":"Property assessed values from the ratified Form 115 final determination"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND [Name] = 'FieldCategoryInfo';

/* Update FieldCategoryIcons setting (legacy) */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Appeal Identification":"fa fa-file-contract","Appeal Details":"fa fa-info-circle","Appeal Outcome":"fa fa-check-square","Assessed Values - Before Appeal":"fa fa-arrow-left","Assessed Values - After Appeal":"fa fa-arrow-right","Assessed Values - Final Determination":"fa fa-certificate","System Metadata":"fa fa-cog"}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND [Name] = 'FieldCategoryIcons';

