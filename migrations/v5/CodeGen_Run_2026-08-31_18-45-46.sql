/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'da772aab-85be-470c-9ef5-c0f5ad149c40' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'SourceDocumentID')) BEGIN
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
            'da772aab-85be-470c-9ef5-c0f5ad149c40',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100079,
            'SourceDocumentID',
            'Source Document ID',
            'The CoStar export .xlsx this row was parsed from (SourceFile is the filename text). CoStar data is a labeled cross-check, not authority.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f1150cb2-8b7c-4c8f-8639-967f3d144b8f' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'SourceDocumentID')) BEGIN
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
            'f1150cb2-8b7c-4c8f-8639-967f3d144b8f',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100116,
            'SourceDocumentID',
            'Source Document ID',
            'The CoStar export .xlsx this row was parsed from (SourceExportFile is the short label). CoStar data is a labeled cross-check, not authority.',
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

/* SQL text to insert entity field value with ID fc0812a9-ce82-49ec-817b-cd47ef66e33b */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('fc0812a9-ce82-49ec-817b-cd47ef66e33b', '87A89E7B-9AF6-4231-B9BC-CED6EFAB3A89', 4, 'MarketDataExport', 'MarketDataExport', GETUTCDATE(), GETUTCDATE());

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=5 WHERE ID='50199183-966D-48EC-9C44-AF20BE0ECE7F';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=6 WHERE ID='300F56F6-E740-41FB-B6D9-DAC6EB6961AC';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=7 WHERE ID='FB69C6AE-C7D3-4222-9525-C82784868686';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=8 WHERE ID='71E6EA9D-7CF6-4032-8C80-A148EF6597A5';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=9 WHERE ID='1BCEDE69-90C7-4160-B48F-B419BA156448';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=10 WHERE ID='59F7518E-4B47-4445-BEE0-44EC6024CEA5';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=11 WHERE ID='665D9FB7-5DDD-4DB1-816C-5A9043FA286F';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=12 WHERE ID='B035527C-561F-4884-8C1F-943ECBD7D1EE';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=13 WHERE ID='1CD799F8-E71B-48D8-8BAC-8ADFEA01A441';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=14 WHERE ID='906F415E-A30F-4349-81BE-C9D85C14A5FD';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=15 WHERE ID='E858C2C5-EB97-41AE-933C-FCA80E47D19F';


/* Create Entity Relationship: Source Documents -> Co Star Income Inputs (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '0900e03e-578a-49c8-be1e-f3d724006e59'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('0900e03e-578a-49c8-be1e-f3d724006e59', '30AF9254-9D7A-442A-A064-0B4448E21AB1', 'D84B19B0-05CC-454F-812E-10B49ACCF8C2', 'SourceDocumentID', 'One To Many', 1, 1, 17, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Source Documents -> Co Star Properties (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '0f519e33-1495-4846-b1ee-980e4a26b67e'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('0f519e33-1495-4846-b1ee-980e4a26b67e', '30AF9254-9D7A-442A-A064-0B4448E21AB1', '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', 'SourceDocumentID', 'One To Many', 1, 1, 18, GETUTCDATE(), GETUTCDATE())
   END;

/* Index for Foreign Keys for CoStarIncomeInput */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Income Inputs
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table CoStarIncomeInput
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CoStarIncomeInput_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CoStarIncomeInput]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CoStarIncomeInput_ParcelID ON [indiana_tax].[CoStarIncomeInput] ([ParcelID]);

-- Index for foreign key SourceDocumentID in table CoStarIncomeInput
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CoStarIncomeInput_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CoStarIncomeInput]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CoStarIncomeInput_SourceDocumentID ON [indiana_tax].[CoStarIncomeInput] ([SourceDocumentID]);

/* Index for Foreign Keys for CoStarProperty */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Properties
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table CoStarProperty
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CoStarProperty_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CoStarProperty]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CoStarProperty_ParcelID ON [indiana_tax].[CoStarProperty] ([ParcelID]);

-- Index for foreign key CoStarSecondaryParcelID in table CoStarProperty
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CoStarProperty_CoStarSecondaryParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CoStarProperty]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CoStarProperty_CoStarSecondaryParcelID ON [indiana_tax].[CoStarProperty] ([CoStarSecondaryParcelID]);

-- Index for foreign key SourceDocumentID in table CoStarProperty
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CoStarProperty_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CoStarProperty]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CoStarProperty_SourceDocumentID ON [indiana_tax].[CoStarProperty] ([SourceDocumentID]);

/* Base View SQL for Co Star Income Inputs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Income Inputs
-- Item: vwCoStarIncomeInputs
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Co Star Income Inputs
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  CoStarIncomeInput
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwCoStarIncomeInputs]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwCoStarIncomeInputs];
GO

CREATE VIEW [indiana_tax].[vwCoStarIncomeInputs]
AS
SELECT
    c.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    ${flyway:defaultSchema}_rgc.[Latitude] AS [${flyway:defaultSchema}_Latitude],
    ${flyway:defaultSchema}_rgc.[Longitude] AS [${flyway:defaultSchema}_Longitude]
FROM
    [indiana_tax].[CoStarIncomeInput] AS c
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [c].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [${flyway:defaultSchema}].[vwRecordGeoCodes] AS ${flyway:defaultSchema}_rgc
  ON
    ${flyway:defaultSchema}_rgc.[EntityID] = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2'
    AND ${flyway:defaultSchema}_rgc.[RecordID] = CAST([c].[ID] AS NVARCHAR(450))
    AND ${flyway:defaultSchema}_rgc.[LocationType] = 'Primary'
GO
GRANT SELECT ON [indiana_tax].[vwCoStarIncomeInputs] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Co Star Income Inputs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Income Inputs
-- Item: Permissions for vwCoStarIncomeInputs
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwCoStarIncomeInputs] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Co Star Income Inputs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Income Inputs
-- Item: spCreateCoStarIncomeInput
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR CoStarIncomeInput
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateCoStarIncomeInput]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateCoStarIncomeInput];
GO

CREATE PROCEDURE [indiana_tax].[spCreateCoStarIncomeInput]
    @ID uniqueidentifier = NULL,
    @CoStarPropertyID bigint,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @ParcelNumberMin_Clear bit = 0,
    @ParcelNumberMin nvarchar(30) = NULL,
    @ParcelNumberMax_Clear bit = 0,
    @ParcelNumberMax nvarchar(30) = NULL,
    @MultiParcel bit = NULL,
    @PropertyTypeGroup_Clear bit = 0,
    @PropertyTypeGroup nvarchar(20) = NULL,
    @CoStarPropertyType_Clear bit = 0,
    @CoStarPropertyType nvarchar(60) = NULL,
    @SecondaryType_Clear bit = 0,
    @SecondaryType nvarchar(80) = NULL,
    @Submarket_Clear bit = 0,
    @Submarket nvarchar(80) = NULL,
    @City_Clear bit = 0,
    @City nvarchar(80) = NULL,
    @PropertyName_Clear bit = 0,
    @PropertyName nvarchar(200) = NULL,
    @PropertyAddress_Clear bit = 0,
    @PropertyAddress nvarchar(200) = NULL,
    @StarRating_Clear bit = 0,
    @StarRating decimal(2, 1) = NULL,
    @YearBuilt_Clear bit = 0,
    @YearBuilt smallint = NULL,
    @YearRenovated_Clear bit = 0,
    @YearRenovated smallint = NULL,
    @Units_Clear bit = 0,
    @Units int = NULL,
    @RBA_Clear bit = 0,
    @RBA int = NULL,
    @Rooms_Clear bit = 0,
    @Rooms int = NULL,
    @Beds_Clear bit = 0,
    @Beds int = NULL,
    @AvgEffectiveRentPerUnit_Clear bit = 0,
    @AvgEffectiveRentPerUnit decimal(10, 2) = NULL,
    @AvgAskingRentPerUnit_Clear bit = 0,
    @AvgAskingRentPerUnit decimal(10, 2) = NULL,
    @AvgEffectiveRentPerSF_Clear bit = 0,
    @AvgEffectiveRentPerSF decimal(8, 2) = NULL,
    @AvgAskingRentPerSF_Clear bit = 0,
    @AvgAskingRentPerSF decimal(8, 2) = NULL,
    @ConcessionsPct_Clear bit = 0,
    @ConcessionsPct decimal(6, 3) = NULL,
    @VacancyPct_Clear bit = 0,
    @VacancyPct decimal(6, 3) = NULL,
    @PercentLeased_Clear bit = 0,
    @PercentLeased decimal(6, 3) = NULL,
    @RentPerSFYrLow_Clear bit = 0,
    @RentPerSFYrLow decimal(8, 2) = NULL,
    @RentPerSFYrHigh_Clear bit = 0,
    @RentPerSFYrHigh decimal(8, 2) = NULL,
    @AverageWeightedRent_Clear bit = 0,
    @AverageWeightedRent decimal(8, 2) = NULL,
    @CapRate_Clear bit = 0,
    @CapRate decimal(6, 4) = NULL,
    @TaxesTotal_Clear bit = 0,
    @TaxesTotal decimal(14, 2) = NULL,
    @LastSalePrice_Clear bit = 0,
    @LastSalePrice decimal(14, 2) = NULL,
    @LastSaleDate_Clear bit = 0,
    @LastSaleDate date = NULL,
    @SourceFile_Clear bit = 0,
    @SourceFile nvarchar(120) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[CoStarIncomeInput]
            (
                [ID],
                [CoStarPropertyID],
                [ParcelID],
                [ParcelNumberMin],
                [ParcelNumberMax],
                [MultiParcel],
                [PropertyTypeGroup],
                [CoStarPropertyType],
                [SecondaryType],
                [Submarket],
                [City],
                [PropertyName],
                [PropertyAddress],
                [StarRating],
                [YearBuilt],
                [YearRenovated],
                [Units],
                [RBA],
                [Rooms],
                [Beds],
                [AvgEffectiveRentPerUnit],
                [AvgAskingRentPerUnit],
                [AvgEffectiveRentPerSF],
                [AvgAskingRentPerSF],
                [ConcessionsPct],
                [VacancyPct],
                [PercentLeased],
                [RentPerSFYrLow],
                [RentPerSFYrHigh],
                [AverageWeightedRent],
                [CapRate],
                [TaxesTotal],
                [LastSalePrice],
                [LastSaleDate],
                [SourceFile],
                [SourceDocumentID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @CoStarPropertyID,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @ParcelNumberMin_Clear = 1 THEN NULL ELSE ISNULL(@ParcelNumberMin, NULL) END,
                CASE WHEN @ParcelNumberMax_Clear = 1 THEN NULL ELSE ISNULL(@ParcelNumberMax, NULL) END,
                ISNULL(@MultiParcel, 0),
                CASE WHEN @PropertyTypeGroup_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeGroup, NULL) END,
                CASE WHEN @CoStarPropertyType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyType, NULL) END,
                CASE WHEN @SecondaryType_Clear = 1 THEN NULL ELSE ISNULL(@SecondaryType, NULL) END,
                CASE WHEN @Submarket_Clear = 1 THEN NULL ELSE ISNULL(@Submarket, NULL) END,
                CASE WHEN @City_Clear = 1 THEN NULL ELSE ISNULL(@City, NULL) END,
                CASE WHEN @PropertyName_Clear = 1 THEN NULL ELSE ISNULL(@PropertyName, NULL) END,
                CASE WHEN @PropertyAddress_Clear = 1 THEN NULL ELSE ISNULL(@PropertyAddress, NULL) END,
                CASE WHEN @StarRating_Clear = 1 THEN NULL ELSE ISNULL(@StarRating, NULL) END,
                CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, NULL) END,
                CASE WHEN @YearRenovated_Clear = 1 THEN NULL ELSE ISNULL(@YearRenovated, NULL) END,
                CASE WHEN @Units_Clear = 1 THEN NULL ELSE ISNULL(@Units, NULL) END,
                CASE WHEN @RBA_Clear = 1 THEN NULL ELSE ISNULL(@RBA, NULL) END,
                CASE WHEN @Rooms_Clear = 1 THEN NULL ELSE ISNULL(@Rooms, NULL) END,
                CASE WHEN @Beds_Clear = 1 THEN NULL ELSE ISNULL(@Beds, NULL) END,
                CASE WHEN @AvgEffectiveRentPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AvgEffectiveRentPerUnit, NULL) END,
                CASE WHEN @AvgAskingRentPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AvgAskingRentPerUnit, NULL) END,
                CASE WHEN @AvgEffectiveRentPerSF_Clear = 1 THEN NULL ELSE ISNULL(@AvgEffectiveRentPerSF, NULL) END,
                CASE WHEN @AvgAskingRentPerSF_Clear = 1 THEN NULL ELSE ISNULL(@AvgAskingRentPerSF, NULL) END,
                CASE WHEN @ConcessionsPct_Clear = 1 THEN NULL ELSE ISNULL(@ConcessionsPct, NULL) END,
                CASE WHEN @VacancyPct_Clear = 1 THEN NULL ELSE ISNULL(@VacancyPct, NULL) END,
                CASE WHEN @PercentLeased_Clear = 1 THEN NULL ELSE ISNULL(@PercentLeased, NULL) END,
                CASE WHEN @RentPerSFYrLow_Clear = 1 THEN NULL ELSE ISNULL(@RentPerSFYrLow, NULL) END,
                CASE WHEN @RentPerSFYrHigh_Clear = 1 THEN NULL ELSE ISNULL(@RentPerSFYrHigh, NULL) END,
                CASE WHEN @AverageWeightedRent_Clear = 1 THEN NULL ELSE ISNULL(@AverageWeightedRent, NULL) END,
                CASE WHEN @CapRate_Clear = 1 THEN NULL ELSE ISNULL(@CapRate, NULL) END,
                CASE WHEN @TaxesTotal_Clear = 1 THEN NULL ELSE ISNULL(@TaxesTotal, NULL) END,
                CASE WHEN @LastSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@LastSalePrice, NULL) END,
                CASE WHEN @LastSaleDate_Clear = 1 THEN NULL ELSE ISNULL(@LastSaleDate, NULL) END,
                CASE WHEN @SourceFile_Clear = 1 THEN NULL ELSE ISNULL(@SourceFile, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[CoStarIncomeInput]
            (
                [CoStarPropertyID],
                [ParcelID],
                [ParcelNumberMin],
                [ParcelNumberMax],
                [MultiParcel],
                [PropertyTypeGroup],
                [CoStarPropertyType],
                [SecondaryType],
                [Submarket],
                [City],
                [PropertyName],
                [PropertyAddress],
                [StarRating],
                [YearBuilt],
                [YearRenovated],
                [Units],
                [RBA],
                [Rooms],
                [Beds],
                [AvgEffectiveRentPerUnit],
                [AvgAskingRentPerUnit],
                [AvgEffectiveRentPerSF],
                [AvgAskingRentPerSF],
                [ConcessionsPct],
                [VacancyPct],
                [PercentLeased],
                [RentPerSFYrLow],
                [RentPerSFYrHigh],
                [AverageWeightedRent],
                [CapRate],
                [TaxesTotal],
                [LastSalePrice],
                [LastSaleDate],
                [SourceFile],
                [SourceDocumentID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @CoStarPropertyID,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @ParcelNumberMin_Clear = 1 THEN NULL ELSE ISNULL(@ParcelNumberMin, NULL) END,
                CASE WHEN @ParcelNumberMax_Clear = 1 THEN NULL ELSE ISNULL(@ParcelNumberMax, NULL) END,
                ISNULL(@MultiParcel, 0),
                CASE WHEN @PropertyTypeGroup_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeGroup, NULL) END,
                CASE WHEN @CoStarPropertyType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyType, NULL) END,
                CASE WHEN @SecondaryType_Clear = 1 THEN NULL ELSE ISNULL(@SecondaryType, NULL) END,
                CASE WHEN @Submarket_Clear = 1 THEN NULL ELSE ISNULL(@Submarket, NULL) END,
                CASE WHEN @City_Clear = 1 THEN NULL ELSE ISNULL(@City, NULL) END,
                CASE WHEN @PropertyName_Clear = 1 THEN NULL ELSE ISNULL(@PropertyName, NULL) END,
                CASE WHEN @PropertyAddress_Clear = 1 THEN NULL ELSE ISNULL(@PropertyAddress, NULL) END,
                CASE WHEN @StarRating_Clear = 1 THEN NULL ELSE ISNULL(@StarRating, NULL) END,
                CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, NULL) END,
                CASE WHEN @YearRenovated_Clear = 1 THEN NULL ELSE ISNULL(@YearRenovated, NULL) END,
                CASE WHEN @Units_Clear = 1 THEN NULL ELSE ISNULL(@Units, NULL) END,
                CASE WHEN @RBA_Clear = 1 THEN NULL ELSE ISNULL(@RBA, NULL) END,
                CASE WHEN @Rooms_Clear = 1 THEN NULL ELSE ISNULL(@Rooms, NULL) END,
                CASE WHEN @Beds_Clear = 1 THEN NULL ELSE ISNULL(@Beds, NULL) END,
                CASE WHEN @AvgEffectiveRentPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AvgEffectiveRentPerUnit, NULL) END,
                CASE WHEN @AvgAskingRentPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AvgAskingRentPerUnit, NULL) END,
                CASE WHEN @AvgEffectiveRentPerSF_Clear = 1 THEN NULL ELSE ISNULL(@AvgEffectiveRentPerSF, NULL) END,
                CASE WHEN @AvgAskingRentPerSF_Clear = 1 THEN NULL ELSE ISNULL(@AvgAskingRentPerSF, NULL) END,
                CASE WHEN @ConcessionsPct_Clear = 1 THEN NULL ELSE ISNULL(@ConcessionsPct, NULL) END,
                CASE WHEN @VacancyPct_Clear = 1 THEN NULL ELSE ISNULL(@VacancyPct, NULL) END,
                CASE WHEN @PercentLeased_Clear = 1 THEN NULL ELSE ISNULL(@PercentLeased, NULL) END,
                CASE WHEN @RentPerSFYrLow_Clear = 1 THEN NULL ELSE ISNULL(@RentPerSFYrLow, NULL) END,
                CASE WHEN @RentPerSFYrHigh_Clear = 1 THEN NULL ELSE ISNULL(@RentPerSFYrHigh, NULL) END,
                CASE WHEN @AverageWeightedRent_Clear = 1 THEN NULL ELSE ISNULL(@AverageWeightedRent, NULL) END,
                CASE WHEN @CapRate_Clear = 1 THEN NULL ELSE ISNULL(@CapRate, NULL) END,
                CASE WHEN @TaxesTotal_Clear = 1 THEN NULL ELSE ISNULL(@TaxesTotal, NULL) END,
                CASE WHEN @LastSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@LastSalePrice, NULL) END,
                CASE WHEN @LastSaleDate_Clear = 1 THEN NULL ELSE ISNULL(@LastSaleDate, NULL) END,
                CASE WHEN @SourceFile_Clear = 1 THEN NULL ELSE ISNULL(@SourceFile, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwCoStarIncomeInputs] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateCoStarIncomeInput] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Co Star Income Inputs */

GRANT EXECUTE ON [indiana_tax].[spCreateCoStarIncomeInput] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Co Star Income Inputs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Income Inputs
-- Item: spUpdateCoStarIncomeInput
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR CoStarIncomeInput
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateCoStarIncomeInput]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateCoStarIncomeInput];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateCoStarIncomeInput]
    @ID uniqueidentifier,
    @CoStarPropertyID bigint = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @ParcelNumberMin_Clear bit = 0,
    @ParcelNumberMin nvarchar(30) = NULL,
    @ParcelNumberMax_Clear bit = 0,
    @ParcelNumberMax nvarchar(30) = NULL,
    @MultiParcel bit = NULL,
    @PropertyTypeGroup_Clear bit = 0,
    @PropertyTypeGroup nvarchar(20) = NULL,
    @CoStarPropertyType_Clear bit = 0,
    @CoStarPropertyType nvarchar(60) = NULL,
    @SecondaryType_Clear bit = 0,
    @SecondaryType nvarchar(80) = NULL,
    @Submarket_Clear bit = 0,
    @Submarket nvarchar(80) = NULL,
    @City_Clear bit = 0,
    @City nvarchar(80) = NULL,
    @PropertyName_Clear bit = 0,
    @PropertyName nvarchar(200) = NULL,
    @PropertyAddress_Clear bit = 0,
    @PropertyAddress nvarchar(200) = NULL,
    @StarRating_Clear bit = 0,
    @StarRating decimal(2, 1) = NULL,
    @YearBuilt_Clear bit = 0,
    @YearBuilt smallint = NULL,
    @YearRenovated_Clear bit = 0,
    @YearRenovated smallint = NULL,
    @Units_Clear bit = 0,
    @Units int = NULL,
    @RBA_Clear bit = 0,
    @RBA int = NULL,
    @Rooms_Clear bit = 0,
    @Rooms int = NULL,
    @Beds_Clear bit = 0,
    @Beds int = NULL,
    @AvgEffectiveRentPerUnit_Clear bit = 0,
    @AvgEffectiveRentPerUnit decimal(10, 2) = NULL,
    @AvgAskingRentPerUnit_Clear bit = 0,
    @AvgAskingRentPerUnit decimal(10, 2) = NULL,
    @AvgEffectiveRentPerSF_Clear bit = 0,
    @AvgEffectiveRentPerSF decimal(8, 2) = NULL,
    @AvgAskingRentPerSF_Clear bit = 0,
    @AvgAskingRentPerSF decimal(8, 2) = NULL,
    @ConcessionsPct_Clear bit = 0,
    @ConcessionsPct decimal(6, 3) = NULL,
    @VacancyPct_Clear bit = 0,
    @VacancyPct decimal(6, 3) = NULL,
    @PercentLeased_Clear bit = 0,
    @PercentLeased decimal(6, 3) = NULL,
    @RentPerSFYrLow_Clear bit = 0,
    @RentPerSFYrLow decimal(8, 2) = NULL,
    @RentPerSFYrHigh_Clear bit = 0,
    @RentPerSFYrHigh decimal(8, 2) = NULL,
    @AverageWeightedRent_Clear bit = 0,
    @AverageWeightedRent decimal(8, 2) = NULL,
    @CapRate_Clear bit = 0,
    @CapRate decimal(6, 4) = NULL,
    @TaxesTotal_Clear bit = 0,
    @TaxesTotal decimal(14, 2) = NULL,
    @LastSalePrice_Clear bit = 0,
    @LastSalePrice decimal(14, 2) = NULL,
    @LastSaleDate_Clear bit = 0,
    @LastSaleDate date = NULL,
    @SourceFile_Clear bit = 0,
    @SourceFile nvarchar(120) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CoStarIncomeInput]
    SET
        [CoStarPropertyID] = ISNULL(@CoStarPropertyID, [CoStarPropertyID]),
        [ParcelID] = CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, [ParcelID]) END,
        [ParcelNumberMin] = CASE WHEN @ParcelNumberMin_Clear = 1 THEN NULL ELSE ISNULL(@ParcelNumberMin, [ParcelNumberMin]) END,
        [ParcelNumberMax] = CASE WHEN @ParcelNumberMax_Clear = 1 THEN NULL ELSE ISNULL(@ParcelNumberMax, [ParcelNumberMax]) END,
        [MultiParcel] = ISNULL(@MultiParcel, [MultiParcel]),
        [PropertyTypeGroup] = CASE WHEN @PropertyTypeGroup_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeGroup, [PropertyTypeGroup]) END,
        [CoStarPropertyType] = CASE WHEN @CoStarPropertyType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyType, [CoStarPropertyType]) END,
        [SecondaryType] = CASE WHEN @SecondaryType_Clear = 1 THEN NULL ELSE ISNULL(@SecondaryType, [SecondaryType]) END,
        [Submarket] = CASE WHEN @Submarket_Clear = 1 THEN NULL ELSE ISNULL(@Submarket, [Submarket]) END,
        [City] = CASE WHEN @City_Clear = 1 THEN NULL ELSE ISNULL(@City, [City]) END,
        [PropertyName] = CASE WHEN @PropertyName_Clear = 1 THEN NULL ELSE ISNULL(@PropertyName, [PropertyName]) END,
        [PropertyAddress] = CASE WHEN @PropertyAddress_Clear = 1 THEN NULL ELSE ISNULL(@PropertyAddress, [PropertyAddress]) END,
        [StarRating] = CASE WHEN @StarRating_Clear = 1 THEN NULL ELSE ISNULL(@StarRating, [StarRating]) END,
        [YearBuilt] = CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, [YearBuilt]) END,
        [YearRenovated] = CASE WHEN @YearRenovated_Clear = 1 THEN NULL ELSE ISNULL(@YearRenovated, [YearRenovated]) END,
        [Units] = CASE WHEN @Units_Clear = 1 THEN NULL ELSE ISNULL(@Units, [Units]) END,
        [RBA] = CASE WHEN @RBA_Clear = 1 THEN NULL ELSE ISNULL(@RBA, [RBA]) END,
        [Rooms] = CASE WHEN @Rooms_Clear = 1 THEN NULL ELSE ISNULL(@Rooms, [Rooms]) END,
        [Beds] = CASE WHEN @Beds_Clear = 1 THEN NULL ELSE ISNULL(@Beds, [Beds]) END,
        [AvgEffectiveRentPerUnit] = CASE WHEN @AvgEffectiveRentPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AvgEffectiveRentPerUnit, [AvgEffectiveRentPerUnit]) END,
        [AvgAskingRentPerUnit] = CASE WHEN @AvgAskingRentPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AvgAskingRentPerUnit, [AvgAskingRentPerUnit]) END,
        [AvgEffectiveRentPerSF] = CASE WHEN @AvgEffectiveRentPerSF_Clear = 1 THEN NULL ELSE ISNULL(@AvgEffectiveRentPerSF, [AvgEffectiveRentPerSF]) END,
        [AvgAskingRentPerSF] = CASE WHEN @AvgAskingRentPerSF_Clear = 1 THEN NULL ELSE ISNULL(@AvgAskingRentPerSF, [AvgAskingRentPerSF]) END,
        [ConcessionsPct] = CASE WHEN @ConcessionsPct_Clear = 1 THEN NULL ELSE ISNULL(@ConcessionsPct, [ConcessionsPct]) END,
        [VacancyPct] = CASE WHEN @VacancyPct_Clear = 1 THEN NULL ELSE ISNULL(@VacancyPct, [VacancyPct]) END,
        [PercentLeased] = CASE WHEN @PercentLeased_Clear = 1 THEN NULL ELSE ISNULL(@PercentLeased, [PercentLeased]) END,
        [RentPerSFYrLow] = CASE WHEN @RentPerSFYrLow_Clear = 1 THEN NULL ELSE ISNULL(@RentPerSFYrLow, [RentPerSFYrLow]) END,
        [RentPerSFYrHigh] = CASE WHEN @RentPerSFYrHigh_Clear = 1 THEN NULL ELSE ISNULL(@RentPerSFYrHigh, [RentPerSFYrHigh]) END,
        [AverageWeightedRent] = CASE WHEN @AverageWeightedRent_Clear = 1 THEN NULL ELSE ISNULL(@AverageWeightedRent, [AverageWeightedRent]) END,
        [CapRate] = CASE WHEN @CapRate_Clear = 1 THEN NULL ELSE ISNULL(@CapRate, [CapRate]) END,
        [TaxesTotal] = CASE WHEN @TaxesTotal_Clear = 1 THEN NULL ELSE ISNULL(@TaxesTotal, [TaxesTotal]) END,
        [LastSalePrice] = CASE WHEN @LastSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@LastSalePrice, [LastSalePrice]) END,
        [LastSaleDate] = CASE WHEN @LastSaleDate_Clear = 1 THEN NULL ELSE ISNULL(@LastSaleDate, [LastSaleDate]) END,
        [SourceFile] = CASE WHEN @SourceFile_Clear = 1 THEN NULL ELSE ISNULL(@SourceFile, [SourceFile]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwCoStarIncomeInputs] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwCoStarIncomeInputs]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateCoStarIncomeInput] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the CoStarIncomeInput table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateCoStarIncomeInput]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateCoStarIncomeInput];
GO
CREATE TRIGGER [indiana_tax].trgUpdateCoStarIncomeInput
ON [indiana_tax].[CoStarIncomeInput]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CoStarIncomeInput]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[CoStarIncomeInput] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Co Star Income Inputs */

GRANT EXECUTE ON [indiana_tax].[spUpdateCoStarIncomeInput] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for Co Star Properties */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Properties
-- Item: vwCoStarProperties
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Co Star Properties
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  CoStarProperty
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwCoStarProperties]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwCoStarProperties];
GO

CREATE VIEW [indiana_tax].[vwCoStarProperties]
AS
SELECT
    c.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    indianataxParcel_CoStarSecondaryParcelID.[ParcelNumber] AS [CoStarSecondaryParcel],
    [c].[CoStarLatitude] AS [${flyway:defaultSchema}_Latitude],
    [c].[CoStarLongitude] AS [${flyway:defaultSchema}_Longitude]
FROM
    [indiana_tax].[CoStarProperty] AS c
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [c].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_CoStarSecondaryParcelID
  ON
    [c].[CoStarSecondaryParcelID] = indianataxParcel_CoStarSecondaryParcelID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwCoStarProperties] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Co Star Properties */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Properties
-- Item: Permissions for vwCoStarProperties
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwCoStarProperties] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Co Star Properties */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Properties
-- Item: spCreateCoStarProperty
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR CoStarProperty
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateCoStarProperty]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateCoStarProperty];
GO

CREATE PROCEDURE [indiana_tax].[spCreateCoStarProperty]
    @ID uniqueidentifier = NULL,
    @CoStarPropertyID int,
    @SourceExportFile nvarchar(100),
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @CoStarSecondaryParcelID_Clear bit = 0,
    @CoStarSecondaryParcelID uniqueidentifier = NULL,
    @CoStarIsMultiParcel bit = NULL,
    @MatchMethod_Clear bit = 0,
    @MatchMethod nvarchar(20) = NULL,
    @CoStarAddress_Clear bit = 0,
    @CoStarAddress nvarchar(200) = NULL,
    @CoStarPropertyName_Clear bit = 0,
    @CoStarPropertyName nvarchar(200) = NULL,
    @CoStarPropertyType_Clear bit = 0,
    @CoStarPropertyType nvarchar(50) = NULL,
    @CoStarSecondaryType_Clear bit = 0,
    @CoStarSecondaryType nvarchar(50) = NULL,
    @CoStarCity_Clear bit = 0,
    @CoStarCity nvarchar(100) = NULL,
    @CoStarState_Clear bit = 0,
    @CoStarState nvarchar(10) = NULL,
    @CoStarZip_Clear bit = 0,
    @CoStarZip nvarchar(20) = NULL,
    @CoStarCountyName_Clear bit = 0,
    @CoStarCountyName nvarchar(50) = NULL,
    @CoStarLatitude_Clear bit = 0,
    @CoStarLatitude decimal(10, 6) = NULL,
    @CoStarLongitude_Clear bit = 0,
    @CoStarLongitude decimal(10, 6) = NULL,
    @CoStarParcelNumberMin_Clear bit = 0,
    @CoStarParcelNumberMin nvarchar(40) = NULL,
    @CoStarParcelNumberMax_Clear bit = 0,
    @CoStarParcelNumberMax nvarchar(40) = NULL,
    @CoStarOwnerName_Clear bit = 0,
    @CoStarOwnerName nvarchar(300) = NULL,
    @CoStarRecordedOwnerName_Clear bit = 0,
    @CoStarRecordedOwnerName nvarchar(300) = NULL,
    @CoStarTrueOwnerName_Clear bit = 0,
    @CoStarTrueOwnerName nvarchar(300) = NULL,
    @CoStarNumberOfUnits_Clear bit = 0,
    @CoStarNumberOfUnits int = NULL,
    @CoStarRooms_Clear bit = 0,
    @CoStarRooms int = NULL,
    @CoStarRBA_Clear bit = 0,
    @CoStarRBA int = NULL,
    @CoStarTotalBuildings_Clear bit = 0,
    @CoStarTotalBuildings int = NULL,
    @CoStarLandAreaAcres_Clear bit = 0,
    @CoStarLandAreaAcres decimal(10, 4) = NULL,
    @CoStarLandAreaSF_Clear bit = 0,
    @CoStarLandAreaSF decimal(14, 2) = NULL,
    @CoStarNumberOfStories_Clear bit = 0,
    @CoStarNumberOfStories int = NULL,
    @CoStarYearBuilt_Clear bit = 0,
    @CoStarYearBuilt smallint = NULL,
    @CoStarYearRenovated_Clear bit = 0,
    @CoStarYearRenovated smallint = NULL,
    @CoStarBuildingClass_Clear bit = 0,
    @CoStarBuildingClass nvarchar(10) = NULL,
    @CoStarStarRating_Clear bit = 0,
    @CoStarStarRating tinyint = NULL,
    @CoStarLastSalePrice_Clear bit = 0,
    @CoStarLastSalePrice decimal(14, 2) = NULL,
    @CoStarLastSaleDate_Clear bit = 0,
    @CoStarLastSaleDate date = NULL,
    @CoStarForSalePrice_Clear bit = 0,
    @CoStarForSalePrice decimal(14, 2) = NULL,
    @CoStarForSalePricePerUnit_Clear bit = 0,
    @CoStarForSalePricePerUnit decimal(14, 2) = NULL,
    @CoStarForSalePricePerSF_Clear bit = 0,
    @CoStarForSalePricePerSF decimal(14, 2) = NULL,
    @CoStarForSalePricePerRoom_Clear bit = 0,
    @CoStarForSalePricePerRoom decimal(14, 2) = NULL,
    @CoStarForSaleStatus_Clear bit = 0,
    @CoStarForSaleStatus nvarchar(10) = NULL,
    @CoStarCapRate_Clear bit = 0,
    @CoStarCapRate decimal(9, 4) = NULL,
    @CoStarTaxesTotal_Clear bit = 0,
    @CoStarTaxesTotal decimal(14, 2) = NULL,
    @CoStarTaxesPerSF_Clear bit = 0,
    @CoStarTaxesPerSF decimal(9, 4) = NULL,
    @CoStarTaxYear_Clear bit = 0,
    @CoStarTaxYear smallint = NULL,
    @CoStarAvgAskingPerSF_Clear bit = 0,
    @CoStarAvgAskingPerSF decimal(9, 4) = NULL,
    @CoStarAvgAskingPerUnit_Clear bit = 0,
    @CoStarAvgAskingPerUnit decimal(14, 2) = NULL,
    @CoStarAvgEffectivePerSF_Clear bit = 0,
    @CoStarAvgEffectivePerSF decimal(9, 4) = NULL,
    @CoStarAvgEffectivePerUnit_Clear bit = 0,
    @CoStarAvgEffectivePerUnit decimal(14, 2) = NULL,
    @CoStarPercentLeased_Clear bit = 0,
    @CoStarPercentLeased decimal(6, 3) = NULL,
    @CoStarVacancyPct_Clear bit = 0,
    @CoStarVacancyPct decimal(6, 3) = NULL,
    @CoStarDaysOnMarket_Clear bit = 0,
    @CoStarDaysOnMarket int = NULL,
    @CoStarSubmarketName_Clear bit = 0,
    @CoStarSubmarketName nvarchar(100) = NULL,
    @CoStarMarketName_Clear bit = 0,
    @CoStarMarketName nvarchar(100) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[CoStarProperty]
            (
                [ID],
                [CoStarPropertyID],
                [SourceExportFile],
                [ParcelID],
                [CoStarSecondaryParcelID],
                [CoStarIsMultiParcel],
                [MatchMethod],
                [CoStarAddress],
                [CoStarPropertyName],
                [CoStarPropertyType],
                [CoStarSecondaryType],
                [CoStarCity],
                [CoStarState],
                [CoStarZip],
                [CoStarCountyName],
                [CoStarLatitude],
                [CoStarLongitude],
                [CoStarParcelNumberMin],
                [CoStarParcelNumberMax],
                [CoStarOwnerName],
                [CoStarRecordedOwnerName],
                [CoStarTrueOwnerName],
                [CoStarNumberOfUnits],
                [CoStarRooms],
                [CoStarRBA],
                [CoStarTotalBuildings],
                [CoStarLandAreaAcres],
                [CoStarLandAreaSF],
                [CoStarNumberOfStories],
                [CoStarYearBuilt],
                [CoStarYearRenovated],
                [CoStarBuildingClass],
                [CoStarStarRating],
                [CoStarLastSalePrice],
                [CoStarLastSaleDate],
                [CoStarForSalePrice],
                [CoStarForSalePricePerUnit],
                [CoStarForSalePricePerSF],
                [CoStarForSalePricePerRoom],
                [CoStarForSaleStatus],
                [CoStarCapRate],
                [CoStarTaxesTotal],
                [CoStarTaxesPerSF],
                [CoStarTaxYear],
                [CoStarAvgAskingPerSF],
                [CoStarAvgAskingPerUnit],
                [CoStarAvgEffectivePerSF],
                [CoStarAvgEffectivePerUnit],
                [CoStarPercentLeased],
                [CoStarVacancyPct],
                [CoStarDaysOnMarket],
                [CoStarSubmarketName],
                [CoStarMarketName],
                [SourceDocumentID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @CoStarPropertyID,
                @SourceExportFile,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @CoStarSecondaryParcelID_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSecondaryParcelID, NULL) END,
                ISNULL(@CoStarIsMultiParcel, 0),
                CASE WHEN @MatchMethod_Clear = 1 THEN NULL ELSE ISNULL(@MatchMethod, NULL) END,
                CASE WHEN @CoStarAddress_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAddress, NULL) END,
                CASE WHEN @CoStarPropertyName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyName, NULL) END,
                CASE WHEN @CoStarPropertyType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyType, NULL) END,
                CASE WHEN @CoStarSecondaryType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSecondaryType, NULL) END,
                CASE WHEN @CoStarCity_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCity, NULL) END,
                CASE WHEN @CoStarState_Clear = 1 THEN NULL ELSE ISNULL(@CoStarState, NULL) END,
                CASE WHEN @CoStarZip_Clear = 1 THEN NULL ELSE ISNULL(@CoStarZip, NULL) END,
                CASE WHEN @CoStarCountyName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCountyName, NULL) END,
                CASE WHEN @CoStarLatitude_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLatitude, NULL) END,
                CASE WHEN @CoStarLongitude_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLongitude, NULL) END,
                CASE WHEN @CoStarParcelNumberMin_Clear = 1 THEN NULL ELSE ISNULL(@CoStarParcelNumberMin, NULL) END,
                CASE WHEN @CoStarParcelNumberMax_Clear = 1 THEN NULL ELSE ISNULL(@CoStarParcelNumberMax, NULL) END,
                CASE WHEN @CoStarOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarOwnerName, NULL) END,
                CASE WHEN @CoStarRecordedOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRecordedOwnerName, NULL) END,
                CASE WHEN @CoStarTrueOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTrueOwnerName, NULL) END,
                CASE WHEN @CoStarNumberOfUnits_Clear = 1 THEN NULL ELSE ISNULL(@CoStarNumberOfUnits, NULL) END,
                CASE WHEN @CoStarRooms_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRooms, NULL) END,
                CASE WHEN @CoStarRBA_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRBA, NULL) END,
                CASE WHEN @CoStarTotalBuildings_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTotalBuildings, NULL) END,
                CASE WHEN @CoStarLandAreaAcres_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLandAreaAcres, NULL) END,
                CASE WHEN @CoStarLandAreaSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLandAreaSF, NULL) END,
                CASE WHEN @CoStarNumberOfStories_Clear = 1 THEN NULL ELSE ISNULL(@CoStarNumberOfStories, NULL) END,
                CASE WHEN @CoStarYearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@CoStarYearBuilt, NULL) END,
                CASE WHEN @CoStarYearRenovated_Clear = 1 THEN NULL ELSE ISNULL(@CoStarYearRenovated, NULL) END,
                CASE WHEN @CoStarBuildingClass_Clear = 1 THEN NULL ELSE ISNULL(@CoStarBuildingClass, NULL) END,
                CASE WHEN @CoStarStarRating_Clear = 1 THEN NULL ELSE ISNULL(@CoStarStarRating, NULL) END,
                CASE WHEN @CoStarLastSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLastSalePrice, NULL) END,
                CASE WHEN @CoStarLastSaleDate_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLastSaleDate, NULL) END,
                CASE WHEN @CoStarForSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePrice, NULL) END,
                CASE WHEN @CoStarForSalePricePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerUnit, NULL) END,
                CASE WHEN @CoStarForSalePricePerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerSF, NULL) END,
                CASE WHEN @CoStarForSalePricePerRoom_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerRoom, NULL) END,
                CASE WHEN @CoStarForSaleStatus_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSaleStatus, NULL) END,
                CASE WHEN @CoStarCapRate_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCapRate, NULL) END,
                CASE WHEN @CoStarTaxesTotal_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxesTotal, NULL) END,
                CASE WHEN @CoStarTaxesPerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxesPerSF, NULL) END,
                CASE WHEN @CoStarTaxYear_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxYear, NULL) END,
                CASE WHEN @CoStarAvgAskingPerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgAskingPerSF, NULL) END,
                CASE WHEN @CoStarAvgAskingPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgAskingPerUnit, NULL) END,
                CASE WHEN @CoStarAvgEffectivePerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgEffectivePerSF, NULL) END,
                CASE WHEN @CoStarAvgEffectivePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgEffectivePerUnit, NULL) END,
                CASE WHEN @CoStarPercentLeased_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPercentLeased, NULL) END,
                CASE WHEN @CoStarVacancyPct_Clear = 1 THEN NULL ELSE ISNULL(@CoStarVacancyPct, NULL) END,
                CASE WHEN @CoStarDaysOnMarket_Clear = 1 THEN NULL ELSE ISNULL(@CoStarDaysOnMarket, NULL) END,
                CASE WHEN @CoStarSubmarketName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSubmarketName, NULL) END,
                CASE WHEN @CoStarMarketName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarMarketName, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[CoStarProperty]
            (
                [CoStarPropertyID],
                [SourceExportFile],
                [ParcelID],
                [CoStarSecondaryParcelID],
                [CoStarIsMultiParcel],
                [MatchMethod],
                [CoStarAddress],
                [CoStarPropertyName],
                [CoStarPropertyType],
                [CoStarSecondaryType],
                [CoStarCity],
                [CoStarState],
                [CoStarZip],
                [CoStarCountyName],
                [CoStarLatitude],
                [CoStarLongitude],
                [CoStarParcelNumberMin],
                [CoStarParcelNumberMax],
                [CoStarOwnerName],
                [CoStarRecordedOwnerName],
                [CoStarTrueOwnerName],
                [CoStarNumberOfUnits],
                [CoStarRooms],
                [CoStarRBA],
                [CoStarTotalBuildings],
                [CoStarLandAreaAcres],
                [CoStarLandAreaSF],
                [CoStarNumberOfStories],
                [CoStarYearBuilt],
                [CoStarYearRenovated],
                [CoStarBuildingClass],
                [CoStarStarRating],
                [CoStarLastSalePrice],
                [CoStarLastSaleDate],
                [CoStarForSalePrice],
                [CoStarForSalePricePerUnit],
                [CoStarForSalePricePerSF],
                [CoStarForSalePricePerRoom],
                [CoStarForSaleStatus],
                [CoStarCapRate],
                [CoStarTaxesTotal],
                [CoStarTaxesPerSF],
                [CoStarTaxYear],
                [CoStarAvgAskingPerSF],
                [CoStarAvgAskingPerUnit],
                [CoStarAvgEffectivePerSF],
                [CoStarAvgEffectivePerUnit],
                [CoStarPercentLeased],
                [CoStarVacancyPct],
                [CoStarDaysOnMarket],
                [CoStarSubmarketName],
                [CoStarMarketName],
                [SourceDocumentID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @CoStarPropertyID,
                @SourceExportFile,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @CoStarSecondaryParcelID_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSecondaryParcelID, NULL) END,
                ISNULL(@CoStarIsMultiParcel, 0),
                CASE WHEN @MatchMethod_Clear = 1 THEN NULL ELSE ISNULL(@MatchMethod, NULL) END,
                CASE WHEN @CoStarAddress_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAddress, NULL) END,
                CASE WHEN @CoStarPropertyName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyName, NULL) END,
                CASE WHEN @CoStarPropertyType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyType, NULL) END,
                CASE WHEN @CoStarSecondaryType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSecondaryType, NULL) END,
                CASE WHEN @CoStarCity_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCity, NULL) END,
                CASE WHEN @CoStarState_Clear = 1 THEN NULL ELSE ISNULL(@CoStarState, NULL) END,
                CASE WHEN @CoStarZip_Clear = 1 THEN NULL ELSE ISNULL(@CoStarZip, NULL) END,
                CASE WHEN @CoStarCountyName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCountyName, NULL) END,
                CASE WHEN @CoStarLatitude_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLatitude, NULL) END,
                CASE WHEN @CoStarLongitude_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLongitude, NULL) END,
                CASE WHEN @CoStarParcelNumberMin_Clear = 1 THEN NULL ELSE ISNULL(@CoStarParcelNumberMin, NULL) END,
                CASE WHEN @CoStarParcelNumberMax_Clear = 1 THEN NULL ELSE ISNULL(@CoStarParcelNumberMax, NULL) END,
                CASE WHEN @CoStarOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarOwnerName, NULL) END,
                CASE WHEN @CoStarRecordedOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRecordedOwnerName, NULL) END,
                CASE WHEN @CoStarTrueOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTrueOwnerName, NULL) END,
                CASE WHEN @CoStarNumberOfUnits_Clear = 1 THEN NULL ELSE ISNULL(@CoStarNumberOfUnits, NULL) END,
                CASE WHEN @CoStarRooms_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRooms, NULL) END,
                CASE WHEN @CoStarRBA_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRBA, NULL) END,
                CASE WHEN @CoStarTotalBuildings_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTotalBuildings, NULL) END,
                CASE WHEN @CoStarLandAreaAcres_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLandAreaAcres, NULL) END,
                CASE WHEN @CoStarLandAreaSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLandAreaSF, NULL) END,
                CASE WHEN @CoStarNumberOfStories_Clear = 1 THEN NULL ELSE ISNULL(@CoStarNumberOfStories, NULL) END,
                CASE WHEN @CoStarYearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@CoStarYearBuilt, NULL) END,
                CASE WHEN @CoStarYearRenovated_Clear = 1 THEN NULL ELSE ISNULL(@CoStarYearRenovated, NULL) END,
                CASE WHEN @CoStarBuildingClass_Clear = 1 THEN NULL ELSE ISNULL(@CoStarBuildingClass, NULL) END,
                CASE WHEN @CoStarStarRating_Clear = 1 THEN NULL ELSE ISNULL(@CoStarStarRating, NULL) END,
                CASE WHEN @CoStarLastSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLastSalePrice, NULL) END,
                CASE WHEN @CoStarLastSaleDate_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLastSaleDate, NULL) END,
                CASE WHEN @CoStarForSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePrice, NULL) END,
                CASE WHEN @CoStarForSalePricePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerUnit, NULL) END,
                CASE WHEN @CoStarForSalePricePerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerSF, NULL) END,
                CASE WHEN @CoStarForSalePricePerRoom_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerRoom, NULL) END,
                CASE WHEN @CoStarForSaleStatus_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSaleStatus, NULL) END,
                CASE WHEN @CoStarCapRate_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCapRate, NULL) END,
                CASE WHEN @CoStarTaxesTotal_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxesTotal, NULL) END,
                CASE WHEN @CoStarTaxesPerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxesPerSF, NULL) END,
                CASE WHEN @CoStarTaxYear_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxYear, NULL) END,
                CASE WHEN @CoStarAvgAskingPerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgAskingPerSF, NULL) END,
                CASE WHEN @CoStarAvgAskingPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgAskingPerUnit, NULL) END,
                CASE WHEN @CoStarAvgEffectivePerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgEffectivePerSF, NULL) END,
                CASE WHEN @CoStarAvgEffectivePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgEffectivePerUnit, NULL) END,
                CASE WHEN @CoStarPercentLeased_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPercentLeased, NULL) END,
                CASE WHEN @CoStarVacancyPct_Clear = 1 THEN NULL ELSE ISNULL(@CoStarVacancyPct, NULL) END,
                CASE WHEN @CoStarDaysOnMarket_Clear = 1 THEN NULL ELSE ISNULL(@CoStarDaysOnMarket, NULL) END,
                CASE WHEN @CoStarSubmarketName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSubmarketName, NULL) END,
                CASE WHEN @CoStarMarketName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarMarketName, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwCoStarProperties] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateCoStarProperty] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Co Star Properties */

GRANT EXECUTE ON [indiana_tax].[spCreateCoStarProperty] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Co Star Properties */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Properties
-- Item: spUpdateCoStarProperty
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR CoStarProperty
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateCoStarProperty]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateCoStarProperty];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateCoStarProperty]
    @ID uniqueidentifier,
    @CoStarPropertyID int = NULL,
    @SourceExportFile nvarchar(100) = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @CoStarSecondaryParcelID_Clear bit = 0,
    @CoStarSecondaryParcelID uniqueidentifier = NULL,
    @CoStarIsMultiParcel bit = NULL,
    @MatchMethod_Clear bit = 0,
    @MatchMethod nvarchar(20) = NULL,
    @CoStarAddress_Clear bit = 0,
    @CoStarAddress nvarchar(200) = NULL,
    @CoStarPropertyName_Clear bit = 0,
    @CoStarPropertyName nvarchar(200) = NULL,
    @CoStarPropertyType_Clear bit = 0,
    @CoStarPropertyType nvarchar(50) = NULL,
    @CoStarSecondaryType_Clear bit = 0,
    @CoStarSecondaryType nvarchar(50) = NULL,
    @CoStarCity_Clear bit = 0,
    @CoStarCity nvarchar(100) = NULL,
    @CoStarState_Clear bit = 0,
    @CoStarState nvarchar(10) = NULL,
    @CoStarZip_Clear bit = 0,
    @CoStarZip nvarchar(20) = NULL,
    @CoStarCountyName_Clear bit = 0,
    @CoStarCountyName nvarchar(50) = NULL,
    @CoStarLatitude_Clear bit = 0,
    @CoStarLatitude decimal(10, 6) = NULL,
    @CoStarLongitude_Clear bit = 0,
    @CoStarLongitude decimal(10, 6) = NULL,
    @CoStarParcelNumberMin_Clear bit = 0,
    @CoStarParcelNumberMin nvarchar(40) = NULL,
    @CoStarParcelNumberMax_Clear bit = 0,
    @CoStarParcelNumberMax nvarchar(40) = NULL,
    @CoStarOwnerName_Clear bit = 0,
    @CoStarOwnerName nvarchar(300) = NULL,
    @CoStarRecordedOwnerName_Clear bit = 0,
    @CoStarRecordedOwnerName nvarchar(300) = NULL,
    @CoStarTrueOwnerName_Clear bit = 0,
    @CoStarTrueOwnerName nvarchar(300) = NULL,
    @CoStarNumberOfUnits_Clear bit = 0,
    @CoStarNumberOfUnits int = NULL,
    @CoStarRooms_Clear bit = 0,
    @CoStarRooms int = NULL,
    @CoStarRBA_Clear bit = 0,
    @CoStarRBA int = NULL,
    @CoStarTotalBuildings_Clear bit = 0,
    @CoStarTotalBuildings int = NULL,
    @CoStarLandAreaAcres_Clear bit = 0,
    @CoStarLandAreaAcres decimal(10, 4) = NULL,
    @CoStarLandAreaSF_Clear bit = 0,
    @CoStarLandAreaSF decimal(14, 2) = NULL,
    @CoStarNumberOfStories_Clear bit = 0,
    @CoStarNumberOfStories int = NULL,
    @CoStarYearBuilt_Clear bit = 0,
    @CoStarYearBuilt smallint = NULL,
    @CoStarYearRenovated_Clear bit = 0,
    @CoStarYearRenovated smallint = NULL,
    @CoStarBuildingClass_Clear bit = 0,
    @CoStarBuildingClass nvarchar(10) = NULL,
    @CoStarStarRating_Clear bit = 0,
    @CoStarStarRating tinyint = NULL,
    @CoStarLastSalePrice_Clear bit = 0,
    @CoStarLastSalePrice decimal(14, 2) = NULL,
    @CoStarLastSaleDate_Clear bit = 0,
    @CoStarLastSaleDate date = NULL,
    @CoStarForSalePrice_Clear bit = 0,
    @CoStarForSalePrice decimal(14, 2) = NULL,
    @CoStarForSalePricePerUnit_Clear bit = 0,
    @CoStarForSalePricePerUnit decimal(14, 2) = NULL,
    @CoStarForSalePricePerSF_Clear bit = 0,
    @CoStarForSalePricePerSF decimal(14, 2) = NULL,
    @CoStarForSalePricePerRoom_Clear bit = 0,
    @CoStarForSalePricePerRoom decimal(14, 2) = NULL,
    @CoStarForSaleStatus_Clear bit = 0,
    @CoStarForSaleStatus nvarchar(10) = NULL,
    @CoStarCapRate_Clear bit = 0,
    @CoStarCapRate decimal(9, 4) = NULL,
    @CoStarTaxesTotal_Clear bit = 0,
    @CoStarTaxesTotal decimal(14, 2) = NULL,
    @CoStarTaxesPerSF_Clear bit = 0,
    @CoStarTaxesPerSF decimal(9, 4) = NULL,
    @CoStarTaxYear_Clear bit = 0,
    @CoStarTaxYear smallint = NULL,
    @CoStarAvgAskingPerSF_Clear bit = 0,
    @CoStarAvgAskingPerSF decimal(9, 4) = NULL,
    @CoStarAvgAskingPerUnit_Clear bit = 0,
    @CoStarAvgAskingPerUnit decimal(14, 2) = NULL,
    @CoStarAvgEffectivePerSF_Clear bit = 0,
    @CoStarAvgEffectivePerSF decimal(9, 4) = NULL,
    @CoStarAvgEffectivePerUnit_Clear bit = 0,
    @CoStarAvgEffectivePerUnit decimal(14, 2) = NULL,
    @CoStarPercentLeased_Clear bit = 0,
    @CoStarPercentLeased decimal(6, 3) = NULL,
    @CoStarVacancyPct_Clear bit = 0,
    @CoStarVacancyPct decimal(6, 3) = NULL,
    @CoStarDaysOnMarket_Clear bit = 0,
    @CoStarDaysOnMarket int = NULL,
    @CoStarSubmarketName_Clear bit = 0,
    @CoStarSubmarketName nvarchar(100) = NULL,
    @CoStarMarketName_Clear bit = 0,
    @CoStarMarketName nvarchar(100) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CoStarProperty]
    SET
        [CoStarPropertyID] = ISNULL(@CoStarPropertyID, [CoStarPropertyID]),
        [SourceExportFile] = ISNULL(@SourceExportFile, [SourceExportFile]),
        [ParcelID] = CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, [ParcelID]) END,
        [CoStarSecondaryParcelID] = CASE WHEN @CoStarSecondaryParcelID_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSecondaryParcelID, [CoStarSecondaryParcelID]) END,
        [CoStarIsMultiParcel] = ISNULL(@CoStarIsMultiParcel, [CoStarIsMultiParcel]),
        [MatchMethod] = CASE WHEN @MatchMethod_Clear = 1 THEN NULL ELSE ISNULL(@MatchMethod, [MatchMethod]) END,
        [CoStarAddress] = CASE WHEN @CoStarAddress_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAddress, [CoStarAddress]) END,
        [CoStarPropertyName] = CASE WHEN @CoStarPropertyName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyName, [CoStarPropertyName]) END,
        [CoStarPropertyType] = CASE WHEN @CoStarPropertyType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyType, [CoStarPropertyType]) END,
        [CoStarSecondaryType] = CASE WHEN @CoStarSecondaryType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSecondaryType, [CoStarSecondaryType]) END,
        [CoStarCity] = CASE WHEN @CoStarCity_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCity, [CoStarCity]) END,
        [CoStarState] = CASE WHEN @CoStarState_Clear = 1 THEN NULL ELSE ISNULL(@CoStarState, [CoStarState]) END,
        [CoStarZip] = CASE WHEN @CoStarZip_Clear = 1 THEN NULL ELSE ISNULL(@CoStarZip, [CoStarZip]) END,
        [CoStarCountyName] = CASE WHEN @CoStarCountyName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCountyName, [CoStarCountyName]) END,
        [CoStarLatitude] = CASE WHEN @CoStarLatitude_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLatitude, [CoStarLatitude]) END,
        [CoStarLongitude] = CASE WHEN @CoStarLongitude_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLongitude, [CoStarLongitude]) END,
        [CoStarParcelNumberMin] = CASE WHEN @CoStarParcelNumberMin_Clear = 1 THEN NULL ELSE ISNULL(@CoStarParcelNumberMin, [CoStarParcelNumberMin]) END,
        [CoStarParcelNumberMax] = CASE WHEN @CoStarParcelNumberMax_Clear = 1 THEN NULL ELSE ISNULL(@CoStarParcelNumberMax, [CoStarParcelNumberMax]) END,
        [CoStarOwnerName] = CASE WHEN @CoStarOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarOwnerName, [CoStarOwnerName]) END,
        [CoStarRecordedOwnerName] = CASE WHEN @CoStarRecordedOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRecordedOwnerName, [CoStarRecordedOwnerName]) END,
        [CoStarTrueOwnerName] = CASE WHEN @CoStarTrueOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTrueOwnerName, [CoStarTrueOwnerName]) END,
        [CoStarNumberOfUnits] = CASE WHEN @CoStarNumberOfUnits_Clear = 1 THEN NULL ELSE ISNULL(@CoStarNumberOfUnits, [CoStarNumberOfUnits]) END,
        [CoStarRooms] = CASE WHEN @CoStarRooms_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRooms, [CoStarRooms]) END,
        [CoStarRBA] = CASE WHEN @CoStarRBA_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRBA, [CoStarRBA]) END,
        [CoStarTotalBuildings] = CASE WHEN @CoStarTotalBuildings_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTotalBuildings, [CoStarTotalBuildings]) END,
        [CoStarLandAreaAcres] = CASE WHEN @CoStarLandAreaAcres_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLandAreaAcres, [CoStarLandAreaAcres]) END,
        [CoStarLandAreaSF] = CASE WHEN @CoStarLandAreaSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLandAreaSF, [CoStarLandAreaSF]) END,
        [CoStarNumberOfStories] = CASE WHEN @CoStarNumberOfStories_Clear = 1 THEN NULL ELSE ISNULL(@CoStarNumberOfStories, [CoStarNumberOfStories]) END,
        [CoStarYearBuilt] = CASE WHEN @CoStarYearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@CoStarYearBuilt, [CoStarYearBuilt]) END,
        [CoStarYearRenovated] = CASE WHEN @CoStarYearRenovated_Clear = 1 THEN NULL ELSE ISNULL(@CoStarYearRenovated, [CoStarYearRenovated]) END,
        [CoStarBuildingClass] = CASE WHEN @CoStarBuildingClass_Clear = 1 THEN NULL ELSE ISNULL(@CoStarBuildingClass, [CoStarBuildingClass]) END,
        [CoStarStarRating] = CASE WHEN @CoStarStarRating_Clear = 1 THEN NULL ELSE ISNULL(@CoStarStarRating, [CoStarStarRating]) END,
        [CoStarLastSalePrice] = CASE WHEN @CoStarLastSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLastSalePrice, [CoStarLastSalePrice]) END,
        [CoStarLastSaleDate] = CASE WHEN @CoStarLastSaleDate_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLastSaleDate, [CoStarLastSaleDate]) END,
        [CoStarForSalePrice] = CASE WHEN @CoStarForSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePrice, [CoStarForSalePrice]) END,
        [CoStarForSalePricePerUnit] = CASE WHEN @CoStarForSalePricePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerUnit, [CoStarForSalePricePerUnit]) END,
        [CoStarForSalePricePerSF] = CASE WHEN @CoStarForSalePricePerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerSF, [CoStarForSalePricePerSF]) END,
        [CoStarForSalePricePerRoom] = CASE WHEN @CoStarForSalePricePerRoom_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerRoom, [CoStarForSalePricePerRoom]) END,
        [CoStarForSaleStatus] = CASE WHEN @CoStarForSaleStatus_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSaleStatus, [CoStarForSaleStatus]) END,
        [CoStarCapRate] = CASE WHEN @CoStarCapRate_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCapRate, [CoStarCapRate]) END,
        [CoStarTaxesTotal] = CASE WHEN @CoStarTaxesTotal_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxesTotal, [CoStarTaxesTotal]) END,
        [CoStarTaxesPerSF] = CASE WHEN @CoStarTaxesPerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxesPerSF, [CoStarTaxesPerSF]) END,
        [CoStarTaxYear] = CASE WHEN @CoStarTaxYear_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxYear, [CoStarTaxYear]) END,
        [CoStarAvgAskingPerSF] = CASE WHEN @CoStarAvgAskingPerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgAskingPerSF, [CoStarAvgAskingPerSF]) END,
        [CoStarAvgAskingPerUnit] = CASE WHEN @CoStarAvgAskingPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgAskingPerUnit, [CoStarAvgAskingPerUnit]) END,
        [CoStarAvgEffectivePerSF] = CASE WHEN @CoStarAvgEffectivePerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgEffectivePerSF, [CoStarAvgEffectivePerSF]) END,
        [CoStarAvgEffectivePerUnit] = CASE WHEN @CoStarAvgEffectivePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgEffectivePerUnit, [CoStarAvgEffectivePerUnit]) END,
        [CoStarPercentLeased] = CASE WHEN @CoStarPercentLeased_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPercentLeased, [CoStarPercentLeased]) END,
        [CoStarVacancyPct] = CASE WHEN @CoStarVacancyPct_Clear = 1 THEN NULL ELSE ISNULL(@CoStarVacancyPct, [CoStarVacancyPct]) END,
        [CoStarDaysOnMarket] = CASE WHEN @CoStarDaysOnMarket_Clear = 1 THEN NULL ELSE ISNULL(@CoStarDaysOnMarket, [CoStarDaysOnMarket]) END,
        [CoStarSubmarketName] = CASE WHEN @CoStarSubmarketName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSubmarketName, [CoStarSubmarketName]) END,
        [CoStarMarketName] = CASE WHEN @CoStarMarketName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarMarketName, [CoStarMarketName]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwCoStarProperties] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwCoStarProperties]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateCoStarProperty] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the CoStarProperty table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateCoStarProperty]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateCoStarProperty];
GO
CREATE TRIGGER [indiana_tax].trgUpdateCoStarProperty
ON [indiana_tax].[CoStarProperty]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CoStarProperty]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[CoStarProperty] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Co Star Properties */

GRANT EXECUTE ON [indiana_tax].[spUpdateCoStarProperty] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Co Star Income Inputs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Income Inputs
-- Item: spDeleteCoStarIncomeInput
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR CoStarIncomeInput
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteCoStarIncomeInput]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteCoStarIncomeInput];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteCoStarIncomeInput]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[CoStarIncomeInput]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteCoStarIncomeInput] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Co Star Income Inputs */

GRANT EXECUTE ON [indiana_tax].[spDeleteCoStarIncomeInput] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Co Star Properties */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Properties
-- Item: spDeleteCoStarProperty
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR CoStarProperty
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteCoStarProperty]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteCoStarProperty];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteCoStarProperty]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[CoStarProperty]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteCoStarProperty] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Co Star Properties */

GRANT EXECUTE ON [indiana_tax].[spDeleteCoStarProperty] TO [cdp_Developer], [cdp_Integration];

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'BF087E71-DBB4-48A3-8310-968ED8CAD41A'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'ED4BFCE3-CE04-46D8-B9B9-CEE5711A5CF3'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'AA416210-DAA0-4C11-9DD3-6283D7979815'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'BF087E71-DBB4-48A3-8310-968ED8CAD41A'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '3E42827E-2311-4BE6-B396-A8CE1ABEDBB0'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'BF087E71-DBB4-48A3-8310-968ED8CAD41A'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = 'AA416210-DAA0-4C11-9DD3-6283D7979815'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Contains'
               WHERE ID = '7996B780-2B4F-463F-9E77-D9A829903D48'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Contains'
               WHERE ID = '1D463C88-0F7E-4ACE-AB46-4DE7AEE15601'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Contains'
               WHERE ID = '2352655F-4482-4E7A-A362-0BBCABC1D87A'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 60 fields */

-- UPDATE Entity Field Category Info Co Star Properties.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '46D04DC9-4FEC-4B3F-AC4F-57CBAB6FCF48' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarPropertyID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AC21F120-6135-4FE8-BB3C-57EEBBA707F3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.SourceExportFile 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '99F824A5-7840-452E-8525-313E347CE033' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C77E80D4-474A-4EA4-8FF9-EE8D6BE6CB08' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarSecondaryParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'CoStar Secondary Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '21C1C4FE-9C50-4669-B04C-729F93EDFD3D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarIsMultiParcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '241C157B-77DA-4843-B8DF-6CFF3254C000' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.MatchMethod 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FC6198C2-FFF5-4FF0-9CFA-081985958A78' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarAddress 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoAddress',
   CodeType = NULL
WHERE 
   ID = '1D463C88-0F7E-4ACE-AB46-4DE7AEE15601' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarCity 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoCity',
   CodeType = NULL
WHERE 
   ID = 'C9E99259-3631-4DAD-B3E3-3F76494477A0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarState 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoStateProvince',
   CodeType = NULL
WHERE 
   ID = 'B6DEDD0B-B2B9-4C6C-81A8-D2FFCF2484B4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarZip 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoPostalCode',
   CodeType = NULL
WHERE 
   ID = '9C659A0D-AA90-4F3B-9FFB-FC5D45417AF0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarCountyName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C780140C-B3D7-447E-84D1-0B25682D363C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarLatitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoLatitude',
   CodeType = NULL
WHERE 
   ID = '25CAA70D-436C-447A-BAEB-45447FF58E49' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarLongitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoLongitude',
   CodeType = NULL
WHERE 
   ID = 'D919367C-549D-4CD6-B7BD-48E110BD433F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.${flyway:defaultSchema}_Latitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   DisplayName = 'System Latitude',
   ExtendedType = 'GeoLatitude',
   CodeType = NULL
WHERE 
   ID = 'CDCB803C-AE88-42AE-BD77-D2D3E8637520' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.${flyway:defaultSchema}_Longitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   DisplayName = 'System Longitude',
   ExtendedType = 'GeoLongitude',
   CodeType = NULL
WHERE 
   ID = 'F2E9A3E4-9280-45F1-A9F4-329B7A6704F3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarPropertyName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7996B780-2B4F-463F-9E77-D9A829903D48' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarPropertyType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A20F0C67-4E45-45A4-B300-D2C0DF820649' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarSecondaryType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B1D98370-3550-431C-81FA-BF8278752795' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarParcelNumberMin 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DA6158B9-743F-4FC3-952B-A913BF283F15' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarParcelNumberMax 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0459361C-64D9-489A-BFD2-D724B87EC610' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Display',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2D3C5F14-D95E-496D-80EE-5D0FD74FCD60' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarSecondaryParcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Secondary Parcel Display',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CF17CAE1-C85C-42B5-A53E-95908874C69B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarOwnerName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2352655F-4482-4E7A-A362-0BBCABC1D87A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarRecordedOwnerName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F5CB0838-B567-49B4-985D-48A073288F3E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarTrueOwnerName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D9983FFD-AF96-4D36-AA15-38AE95678BC6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarNumberOfUnits 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B82E8441-E900-49C2-921B-BA41554AD868' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarRooms 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '23F84D9B-A00E-4C57-8972-5B2216849B8F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarRBA 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5346D2BF-5CB0-4626-8AC9-52687208DA27' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarTotalBuildings 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F9FC4764-1B01-4FEB-B417-A252C7636C43' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarLandAreaAcres 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3B8C2A7F-B338-45B4-A851-3810FC3A048B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarLandAreaSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '606E3E65-330F-49EB-BEA3-AD01C8DF9BA0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarNumberOfStories 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BD83C9A3-ECC2-4E36-8D0E-28EF7F604378' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarYearBuilt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '482C2626-8828-4B85-A3D0-5C1C6798338F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarYearRenovated 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3495063C-83AB-4752-88F8-9A71D6DF291A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarBuildingClass 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '76F75678-A1C4-4121-91B8-37E8D1AC020A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarStarRating 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D0B46091-0731-4FC2-A077-CA22A1AE81C7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarLastSalePrice 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B1D8799B-1FCC-460C-808F-4A3D89910CD1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarLastSaleDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B6A3B0AC-F4A3-40DD-ABCC-B1965EB7EC8F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarForSalePrice 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '07714A1F-2D34-4F56-BBF4-E689D754522E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarForSalePricePerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AF140B4F-25D5-41AE-9274-2ED15AE03D7F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarForSalePricePerSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '15710747-4323-4E3E-98A8-16FEE1692137' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarForSalePricePerRoom 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '62F4B02E-4A85-40B3-96D1-F19294B12389' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarForSaleStatus 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '18E9CC5B-6AA2-4C12-9646-BC7DB10C0643' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarCapRate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6A371E90-24CE-4598-8884-3E41ACBF321D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarTaxesTotal 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '031C57F1-B8EA-4B68-8A3A-2062FB1BB308' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarTaxesPerSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F4F39E47-2213-4D94-A602-6922CE80D3C7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarTaxYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '51EA683A-FACE-476C-ADDA-A3DDA8AE8284' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarAvgAskingPerSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DACD77A7-2201-4696-A121-5AF7390ECCB6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarAvgAskingPerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A88B7F77-6EBD-4BAE-A10E-AFE9F891293A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarAvgEffectivePerSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9DF40800-2580-4E3F-85AF-32AC3CA233CB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarAvgEffectivePerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '22936493-D586-4989-8EB2-7AC8A23E4A0C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarPercentLeased 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Percent Leased (%)',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D8574C33-5E8E-4AC0-8317-32BB3489DF02' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarVacancyPct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Vacancy Rate (%)',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '33E73CAD-A0EB-4E1F-B3D9-396CF04DA8E6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarDaysOnMarket 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1FE474C5-F02F-4198-B627-8ED9522B8D6C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarSubmarketName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '449E558B-D949-443D-8A88-239E7B401C90' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarMarketName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E9AC21DD-088A-4DF1-AC71-879EB96DECF7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F1150CB2-8B7C-4C8F-8639-967F3D144B8F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '85052874-CB7C-4E95-BEBC-9B6078BFA311' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C1ED1CB8-B279-4AFE-AF76-B04F3D20C473' AND AutoUpdateCategory = 1;

/* Set categories for 41 fields */

-- UPDATE Entity Field Category Info Co Star Income Inputs.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0C8BBA57-0B2B-4F53-8018-C43738567454' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.CoStarPropertyID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0B6F0CC7-2276-493E-A770-98A6B895FA87' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F311D1A0-1A8D-41BF-97CD-B1E1B17D9190' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.ParcelNumberMin 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AA416210-DAA0-4C11-9DD3-6283D7979815' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.ParcelNumberMax 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '351FAFE7-9195-43C1-93E5-E8A7F9CBB982' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.MultiParcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B990DE2D-4DD8-4356-838C-7E853BBB8811' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A1020943-C7D2-4EA7-A57D-147DEA3D4BC2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.PropertyTypeGroup 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DF81617B-405B-4114-A254-057B5363665B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.CoStarPropertyType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BF087E71-DBB4-48A3-8310-968ED8CAD41A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.SecondaryType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8FC27318-08B7-4532-A8CC-39C059995459' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.Submarket 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8D951C38-CF85-4513-BE9A-BE002C3F433E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.City 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoCity',
   CodeType = NULL
WHERE 
   ID = '784E6072-EA5D-44F6-A5B8-9815487E7EF4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.PropertyName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D8CE0162-F31A-43DC-88C0-E006A302FF22' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.PropertyAddress 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoAddress',
   CodeType = NULL
WHERE 
   ID = '3E42827E-2311-4BE6-B396-A8CE1ABEDBB0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.StarRating 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '93490B98-E0DE-4A97-8686-353E6DCB9777' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.YearBuilt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '446EDCBA-731F-49E2-8AA3-215B0B55D077' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.YearRenovated 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C51FCF01-850D-4D6C-B30F-61CD84651E13' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.Units 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '35EB72EF-FD66-44D2-89B7-E7AE16FF4C21' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.RBA 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'RBA',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'ED4BFCE3-CE04-46D8-B9B9-CEE5711A5CF3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.Rooms 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8DC357BB-21E2-4B2F-AE08-62AD97F8862C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.Beds 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Beds',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F8F226B6-1582-4E11-BAD1-34FECF7CBB5B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.AvgEffectiveRentPerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Avg Effective Rent Per Unit',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D4189B00-EC29-4D46-ADDE-C2D56B33B800' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.AvgAskingRentPerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '823EAFEC-C4D0-49A4-A67A-43B75FC5F328' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.AvgEffectiveRentPerSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '76C4CFE5-51C3-4B6E-815D-0F26DEC44F3A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.AvgAskingRentPerSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FE218784-BE85-4B61-8264-32C97F4883B2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.RentPerSFYrLow 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Rent Per SF Year Low',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '83BFBDDD-0A81-4076-9EF2-DD13FC35B4D5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.RentPerSFYrHigh 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Rent Per SF Year High',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7B0C339C-424A-4740-BF4F-20D97BB56724' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.AverageWeightedRent 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6AA0E5AC-49E7-489C-A9A4-EDDB7D91272A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.CapRate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1537B6C1-0932-490F-9D43-564352B3ACEE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.ConcessionsPct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E2177081-CAC6-47F0-BD74-206DEA5DF2F0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.VacancyPct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BDA140CE-7BBA-47C5-A419-0E501613C372' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.PercentLeased 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '750A4A92-E24F-4055-9654-54595C1B17F6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.TaxesTotal 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Taxes Total',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4B998421-D14C-494E-8C4A-7C31B4F1B7FC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.LastSalePrice 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0A19E7AA-55C3-4749-9295-051FE63A6A53' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.LastSaleDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E2575235-CDE6-4F3E-8C33-5E1787F172D3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.SourceFile 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7BA5FE47-40AD-4EDE-838D-9BE8E7C4937E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DA772AAB-85BE-470C-9EF5-C0F5AD149C40' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '184E692E-B48F-465D-B977-88664D84D602' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '85FF81D2-BEA2-4152-AC47-64A7B011EAC5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.${flyway:defaultSchema}_Latitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   DisplayName = 'Latitude',
   ExtendedType = 'GeoLatitude',
   CodeType = NULL
WHERE 
   ID = 'A4CA9D25-9D00-425E-9C3D-755058B81AD4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.${flyway:defaultSchema}_Longitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   DisplayName = 'Longitude',
   ExtendedType = 'GeoLongitude',
   CodeType = NULL
WHERE 
   ID = '46020D2F-3282-4D57-84E8-71D7025F1BEB' AND AutoUpdateCategory = 1;

/* Update FieldCategoryInfo setting for entity */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Property Location":{"icon":"fa fa-map-marker-alt","description":"Geographic coordinates for property mapping and geocoding"}}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND [Name] = 'FieldCategoryInfo';

/* Update FieldCategoryIcons setting (legacy) */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Property Location":"fa fa-map-marker-alt"}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND [Name] = 'FieldCategoryIcons';

