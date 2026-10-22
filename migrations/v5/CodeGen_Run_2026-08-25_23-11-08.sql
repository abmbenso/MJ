/* SQL text to insert 4 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '60cf2c90-975e-47fc-93eb-2dfe12f85113' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'FinalDeterminationSourceDocumentID')) BEGIN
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
            '60cf2c90-975e-47fc-93eb-2dfe12f85113',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
            100044,
            'FinalDeterminationSourceDocumentID',
            'Final Determination Source Document ID',
            'The SourceDocument row for the monthly Final Determination batch PDF that confirmed this appeal''s outcome, matched by (parcel, assessment year) against a real Form 115 within that batch. NULL means this appeal''s agenda-reported outcome has NOT yet been confirmed by an actual Final Determination -- do not treat DecisionStatus/AfterTotalAV as final while this is NULL; see the migration header for a real example of an agenda "Final Agreement" label that turned out to be premature.',
            'uniqueidentifier',
            16,
            0,
            0,
            1,
            NULL,
            0,
            1,
            0,
            0,
            '30AF9254-9D7A-442A-A064-0B4448E21AB1',
            'ID',
            0,
            0,
            1,
            0,
            0,
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '43c82e54-2c8c-4deb-882c-6081abd1babc' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'FinalDeterminationLandAV')) BEGIN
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
            '43c82e54-2c8c-4deb-882c-6081abd1babc',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
            100045,
            'FinalDeterminationLandAV',
            'Final Determination Land AV',
            'Land assessed value from the actual ratified Form 115 (SECTION III: FINAL DETERMINATION), once confirmed. Compare against BeforeLandAV (the agenda''s own before-figure) -- do NOT assume this always equals AfterLandAV; the rare case where it differs is exactly the discrepancy this column exists to catch.',
            'decimal',
            9,
            14,
            2,
            1,
            NULL,
            0,
            1,
            0,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c54ca082-3251-4101-a1f1-1068bc2bc8ed' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'FinalDeterminationImprovementAV')) BEGIN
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
            'c54ca082-3251-4101-a1f1-1068bc2bc8ed',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
            100046,
            'FinalDeterminationImprovementAV',
            'Final Determination Improvement AV',
            'Improvement assessed value from the actual ratified Form 115, once confirmed. See FinalDeterminationLandAV''s comment.',
            'decimal',
            9,
            14,
            2,
            1,
            NULL,
            0,
            1,
            0,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a41d7fa0-e004-4f30-b49c-d859dba4f66c' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'FinalDeterminationTotalAV')) BEGIN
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
            'a41d7fa0-e004-4f30-b49c-d859dba4f66c',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
            100047,
            'FinalDeterminationTotalAV',
            'Final Determination Total AV',
            'Total assessed value (Land + Improvement) from the actual ratified Form 115, once confirmed. Compare against AfterTotalAV (the agenda''s own prediction) -- a mismatch here is a genuine "the board changed what the parties proposed" case, the specific scenario this table''s Final Determination columns exist to catch. NULL (unconfirmed) is expected for most recent appeals -- Final Determination batches lag the agenda by weeks to months.',
            'decimal',
            9,
            14,
            2,
            1,
            NULL,
            0,
            1,
            0,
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

/* SQL text to insert entity field value with ID 71e6ea9d-7cf6-4032-8c80-a148ef6597a5 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('71e6ea9d-7cf6-4032-8c80-a148ef6597a5', '87A89E7B-9AF6-4231-B9BC-CED6EFAB3A89', 6, 'PTABOAFinalDeterminationApproval', 'PTABOAFinalDeterminationApproval', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 1bcede69-90c7-4160-b48f-b419ba156448 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('1bcede69-90c7-4160-b48f-b419ba156448', '87A89E7B-9AF6-4231-B9BC-CED6EFAB3A89', 7, 'PTABOAFinalDeterminationWithdrawal', 'PTABOAFinalDeterminationWithdrawal', GETUTCDATE(), GETUTCDATE());

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=8 WHERE ID='59F7518E-4B47-4445-BEE0-44EC6024CEA5';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=9 WHERE ID='665D9FB7-5DDD-4DB1-816C-5A9043FA286F';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=10 WHERE ID='B035527C-561F-4884-8C1F-943ECBD7D1EE';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=11 WHERE ID='906F415E-A30F-4349-81BE-C9D85C14A5FD';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=12 WHERE ID='E858C2C5-EB97-41AE-933C-FCA80E47D19F';


/* Create Entity Relationship: Source Documents -> PTABOA Appeals (One To Many via FinalDeterminationSourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'bd43d624-fbff-4daa-a5d8-36494ec1851d'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('bd43d624-fbff-4daa-a5d8-36494ec1851d', '30AF9254-9D7A-442A-A064-0B4448E21AB1', 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', 'FinalDeterminationSourceDocumentID', 'One To Many', 1, 1, 11, GETUTCDATE(), GETUTCDATE())
   END;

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
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel]
FROM
    [indiana_tax].[PTABOAAppeal] AS p
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [p].[ParcelID] = indianataxParcel_ParcelID.[ID]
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
    @FinalDeterminationTotalAV decimal(14, 2) = NULL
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
                [FinalDeterminationTotalAV]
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
                CASE WHEN @FinalDeterminationTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationTotalAV, NULL) END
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
                [FinalDeterminationTotalAV]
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
                CASE WHEN @FinalDeterminationTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationTotalAV, NULL) END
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
    @FinalDeterminationTotalAV decimal(14, 2) = NULL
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
        [FinalDeterminationTotalAV] = CASE WHEN @FinalDeterminationTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationTotalAV, [FinalDeterminationTotalAV]) END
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
               SET DefaultInView = 1
               WHERE ID = '639E7CA5-E3A4-42A0-854F-1D8C14B8B0D4'
               AND AutoUpdateDefaultInView = 1;

/* Set categories for 24 fields */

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
   CodeType = NULL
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
   CodeType = NULL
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

-- UPDATE Entity Field Category Info PTABOA Appeals.DecisionStatus 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E2C7328B-A782-4BCF-85FE-26DF8A07D931' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.Circumstances 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9883E952-0B69-45E0-8A04-64CBD74C5D28' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '52BE5110-B8CE-4AEE-A5BA-F9D12A12867E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.FinalDeterminationSourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Outcome',
   GeneratedFormSection = 'Category',
   DisplayName = 'Final Determination Document',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '60CF2C90-975E-47FC-93EB-2DFE12F85113' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.BeforeLandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Before Land Assessment Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BF954779-C52B-44B9-B795-BDFD4508DBF1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.BeforeImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Before Improvement Assessment Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F89DA061-4C70-4E39-943A-69CC5CF24173' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.BeforeTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Before Total Assessment Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DB01BBB9-46F9-4F51-8F79-FF72F21D790F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.AfterLandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'After Land Assessment Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9EBBBEAB-FB75-4C62-BC38-187A861232E3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.AfterImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'After Improvement Assessment Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '21377FDD-8AE0-4ACA-BFED-B13FFE1ECDDB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.AfterTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'After Total Assessment Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B328240D-492E-45E6-B69B-828AB353D98F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.FinalDeterminationLandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Final Determination Land Assessment Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '43C82E54-2C8C-4DEB-882C-6081ABD1BABC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.FinalDeterminationImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Final Determination Improvement Assessment Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C54CA082-3251-4101-A1F1-1068BC2BC8ED' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.FinalDeterminationTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Final Determination Total Assessment Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A41D7FA0-E004-4F30-B49C-D859DBA4F66C' AND AutoUpdateCategory = 1;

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
               SET [Value] = '{"Appeal Outcome":{"icon":"fa fa-check-circle","description":"Appeal decision status, circumstances, and confirmation documents"}}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND [Name] = 'FieldCategoryInfo';

/* Update FieldCategoryIcons setting (legacy) */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Appeal Outcome":"fa fa-check-circle"}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND [Name] = 'FieldCategoryIcons';

