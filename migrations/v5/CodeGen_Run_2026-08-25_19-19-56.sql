/* SQL text to insert 6 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bf954779-c52b-44b9-b795-bdfd4508dbf1' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'BeforeLandAV')) BEGIN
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
            'bf954779-c52b-44b9-b795-bdfd4508dbf1',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
            100030,
            'BeforeLandAV',
            'Before Land AV',
            'Land assessed value BEFORE this appeal/exemption was decided, as printed on the PTABOA agenda.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f89da061-4c70-4e39-943a-69cc5cf24173' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'BeforeImprovementAV')) BEGIN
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
            'f89da061-4c70-4e39-943a-69cc5cf24173',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
            100031,
            'BeforeImprovementAV',
            'Before Improvement AV',
            'Improvement assessed value BEFORE this appeal/exemption was decided, as printed on the PTABOA agenda.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'db01bbb9-46f9-4f51-8f79-ff72f21d790f' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'BeforeTotalAV')) BEGIN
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
            'db01bbb9-46f9-4f51-8f79-ff72f21d790f',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
            100032,
            'BeforeTotalAV',
            'Before Total AV',
            'Total assessed value (Land + Improvement) BEFORE this appeal/exemption was decided.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9ebbbeab-fb75-4c62-bc38-187a861232e3' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'AfterLandAV')) BEGIN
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
            '9ebbbeab-fb75-4c62-bc38-187a861232e3',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
            100033,
            'AfterLandAV',
            'After Land AV',
            'Land assessed value AFTER this appeal/exemption was decided, as printed on the PTABOA agenda. Equal to BeforeLandAV when the appeal produced no land-value change.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '21377fdd-8ae0-4aca-bfed-b13ffe1ecddb' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'AfterImprovementAV')) BEGIN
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
            '21377fdd-8ae0-4aca-bfed-b13ffe1ecddb',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
            100034,
            'AfterImprovementAV',
            'After Improvement AV',
            'Improvement assessed value AFTER this appeal/exemption was decided, as printed on the PTABOA agenda. Equal to BeforeImprovementAV when the appeal produced no improvement-value change.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b328240d-492e-45e6-b69b-828ab353d98f' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'AfterTotalAV')) BEGIN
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
            'b328240d-492e-45e6-b69b-828ab353d98f',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
            100035,
            'AfterTotalAV',
            'After Total AV',
            'Total assessed value (Land + Improvement) AFTER this appeal/exemption was decided. AfterTotalAV - BeforeTotalAV is this appeal''s AV change (negative = a reduction) -- computed at query/display time rather than stored, to avoid drift.',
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
    @AfterTotalAV decimal(14, 2) = NULL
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
                [AfterTotalAV]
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
                CASE WHEN @AfterTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterTotalAV, NULL) END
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
                [AfterTotalAV]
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
                CASE WHEN @AfterTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterTotalAV, NULL) END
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
    @AfterTotalAV decimal(14, 2) = NULL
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
        [AfterTotalAV] = CASE WHEN @AfterTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterTotalAV, [AfterTotalAV]) END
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
               WHERE ID = 'D2887EBA-2A35-4B9B-BF69-A3868F1B14FB'
               AND AutoUpdateDefaultInView = 1;

/* Set categories for 18 fields */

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
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '52BE5110-B8CE-4AEE-A5BA-F9D12A12867E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.TaxRepresentative 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D2887EBA-2A35-4B9B-BF69-A3868F1B14FB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.BeforeLandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Before Land Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BF954779-C52B-44B9-B795-BDFD4508DBF1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.BeforeImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Before Improvement Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F89DA061-4C70-4E39-943A-69CC5CF24173' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.BeforeTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Before Total Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DB01BBB9-46F9-4F51-8F79-FF72F21D790F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.AfterLandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'After Land Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9EBBBEAB-FB75-4C62-BC38-187A861232E3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.AfterImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'After Improvement Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '21377FDD-8AE0-4ACA-BFED-B13FFE1ECDDB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.AfterTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'After Total Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B328240D-492E-45E6-B69B-828AB353D98F' AND AutoUpdateCategory = 1;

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
               SET [Value] = '{"Assessed Values":{"icon":"fa fa-calculator","description":"Land, improvement, and total assessed values before and after the appeal decision"}}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND [Name] = 'FieldCategoryInfo';

/* Update FieldCategoryIcons setting (legacy) */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Assessed Values":"fa fa-calculator"}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND [Name] = 'FieldCategoryIcons';

