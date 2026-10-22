/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8fea0e92-d7c4-47c7-8525-c90c9f317a8b' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'ComparisonUnitType')) BEGIN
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
            '8fea0e92-d7c4-47c7-8525-c90c9f317a8b',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100089,
            'ComparisonUnitType',
            'Comparison Unit Type',
            'The non-SF/non-acre unit of comparison this property should be valued per, when one applies: Unit (apartment dwelling units), Key (hotel/motel rooms), Bed (nursing home/hospital beds), or Door (self-storage doors). NULL means this property is compared per square foot (the default -- see EstimatedSqFt) or per acre (vacant land -- see Acreage), not per a unit count. Not populated by PRC parsing -- see ComparisonUnitCount.',
            'nvarchar',
            40,
            0,
            0,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3114520a-1114-4bb9-bfab-2e843b0bc5ed' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'ComparisonUnitCount')) BEGIN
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
            '3114520a-1114-4bb9-bfab-2e843b0bc5ed',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100090,
            'ComparisonUnitCount',
            'Comparison Unit Count',
            'The count of ComparisonUnitType for this property (e.g. number of apartment units, hotel keys, nursing beds, or storage doors). NULL until populated by a future CoStar-export import -- confirmed 2026-08-25 that Marion County''s Property Record Card does not reliably expose this as a structured field (one large hotel''s card had a free-text renovation note giving a room count; the rest of a small real sample had nothing usable).',
            'decimal',
            9,
            10,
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

/* SQL text to insert entity field value with ID 38c1e555-5bb8-4f89-854e-f374b6441364 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('38c1e555-5bb8-4f89-854e-f374b6441364', '8FEA0E92-D7C4-47C7-8525-C90C9F317A8B', 1, 'Bed', 'Bed', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 8fbe9cee-08ba-4396-a682-609f13f85c59 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('8fbe9cee-08ba-4396-a682-609f13f85c59', '8FEA0E92-D7C4-47C7-8525-C90C9F317A8B', 2, 'Door', 'Door', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 06f0b422-decf-44c9-95b5-c197c68db39f */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('06f0b422-decf-44c9-95b5-c197c68db39f', '8FEA0E92-D7C4-47C7-8525-C90C9F317A8B', 3, 'Key', 'Key', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 6e2c9c19-02ba-4a0f-9b46-31b8fb097595 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('6e2c9c19-02ba-4a0f-9b46-31b8fb097595', '8FEA0E92-D7C4-47C7-8525-C90C9F317A8B', 4, 'Unit', 'Unit', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 8FEA0E92-D7C4-47C7-8525-C90C9F317A8B */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='8FEA0E92-D7C4-47C7-8525-C90C9F317A8B';

/* Index for Foreign Keys for CountyAssessorRecord */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table CountyAssessorRecord
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CountyAssessorRecord_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CountyAssessorRecord]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CountyAssessorRecord_ParcelID ON [indiana_tax].[CountyAssessorRecord] ([ParcelID]);

-- Index for foreign key SourceRegistryID in table CountyAssessorRecord
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CountyAssessorRecord_SourceRegistryID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CountyAssessorRecord]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CountyAssessorRecord_SourceRegistryID ON [indiana_tax].[CountyAssessorRecord] ([SourceRegistryID]);

-- Index for foreign key SourceDocumentID in table CountyAssessorRecord
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CountyAssessorRecord_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CountyAssessorRecord]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CountyAssessorRecord_SourceDocumentID ON [indiana_tax].[CountyAssessorRecord] ([SourceDocumentID]);

-- Index for foreign key TaxHistorySourceDocumentID in table CountyAssessorRecord
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CountyAssessorRecord_TaxHistorySourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CountyAssessorRecord]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CountyAssessorRecord_TaxHistorySourceDocumentID ON [indiana_tax].[CountyAssessorRecord] ([TaxHistorySourceDocumentID]);

/* Base View SQL for County Assessor Records */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: vwCountyAssessorRecords
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      County Assessor Records
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  CountyAssessorRecord
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwCountyAssessorRecords]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwCountyAssessorRecords];
GO

CREATE VIEW [indiana_tax].[vwCountyAssessorRecords]
AS
SELECT
    c.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    indianataxSourceRegistry_SourceRegistryID.[Name] AS [SourceRegistry],
    ${flyway:defaultSchema}_rgc.[Latitude] AS [${flyway:defaultSchema}_Latitude],
    ${flyway:defaultSchema}_rgc.[Longitude] AS [${flyway:defaultSchema}_Longitude]
FROM
    [indiana_tax].[CountyAssessorRecord] AS c
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [c].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[SourceRegistry] AS indianataxSourceRegistry_SourceRegistryID
  ON
    [c].[SourceRegistryID] = indianataxSourceRegistry_SourceRegistryID.[ID]
LEFT OUTER JOIN
    [${flyway:defaultSchema}].[vwRecordGeoCodes] AS ${flyway:defaultSchema}_rgc
  ON
    ${flyway:defaultSchema}_rgc.[EntityID] = '43815D48-5A63-4FF9-BC25-232DBFB790FE'
    AND ${flyway:defaultSchema}_rgc.[RecordID] = CAST([c].[ID] AS NVARCHAR(450))
    AND ${flyway:defaultSchema}_rgc.[LocationType] = 'Primary'
GO
GRANT SELECT ON [indiana_tax].[vwCountyAssessorRecords] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for County Assessor Records */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: Permissions for vwCountyAssessorRecords
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwCountyAssessorRecords] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for County Assessor Records */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: spCreateCountyAssessorRecord
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR CountyAssessorRecord
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateCountyAssessorRecord]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateCountyAssessorRecord];
GO

CREATE PROCEDURE [indiana_tax].[spCreateCountyAssessorRecord]
    @ID uniqueidentifier = NULL,
    @ParcelID uniqueidentifier,
    @CountyNumber smallint,
    @OwnerName_Clear bit = 0,
    @OwnerName nvarchar(500) = NULL,
    @OwnerAddress_Clear bit = 0,
    @OwnerAddress nvarchar(200) = NULL,
    @OwnerCity_Clear bit = 0,
    @OwnerCity nvarchar(100) = NULL,
    @OwnerState_Clear bit = 0,
    @OwnerState nvarchar(10) = NULL,
    @OwnerZip_Clear bit = 0,
    @OwnerZip nvarchar(20) = NULL,
    @PropertyClass_Clear bit = 0,
    @PropertyClass nvarchar(32) = NULL,
    @PropertySubClassDescription_Clear bit = 0,
    @PropertySubClassDescription nvarchar(64) = NULL,
    @AssessedLandAV_Clear bit = 0,
    @AssessedLandAV decimal(14, 2) = NULL,
    @AssessedImprovementAV_Clear bit = 0,
    @AssessedImprovementAV decimal(14, 2) = NULL,
    @AssessedTotalAV_Clear bit = 0,
    @AssessedTotalAV decimal(14, 2) = NULL,
    @CountyParcelID_Clear bit = 0,
    @CountyParcelID nvarchar(50) = NULL,
    @Neighborhood_Clear bit = 0,
    @Neighborhood nvarchar(32) = NULL,
    @TaxDistrictID_Clear bit = 0,
    @TaxDistrictID nvarchar(5) = NULL,
    @LegalDescription_Clear bit = 0,
    @LegalDescription nvarchar(1500) = NULL,
    @Acreage_Clear bit = 0,
    @Acreage nvarchar(10) = NULL,
    @EstimatedSqFt_Clear bit = 0,
    @EstimatedSqFt int = NULL,
    @Status_Clear bit = 0,
    @Status nvarchar(8) = NULL,
    @SourceModDate_Clear bit = 0,
    @SourceModDate datetimeoffset = NULL,
    @RetrievedAt datetimeoffset = NULL,
    @SourceRegistryID_Clear bit = 0,
    @SourceRegistryID uniqueidentifier = NULL,
    @YearBuilt_Clear bit = 0,
    @YearBuilt smallint = NULL,
    @LastAssessmentChangeDate_Clear bit = 0,
    @LastAssessmentChangeDate date = NULL,
    @TaxYear_Clear bit = 0,
    @TaxYear smallint = NULL,
    @GrossAssessment_Clear bit = 0,
    @GrossAssessment decimal(14, 2) = NULL,
    @DeductionsExemptionsTotal_Clear bit = 0,
    @DeductionsExemptionsTotal decimal(14, 2) = NULL,
    @NetAssessment_Clear bit = 0,
    @NetAssessment decimal(14, 2) = NULL,
    @TaxRate_Clear bit = 0,
    @TaxRate decimal(9, 6) = NULL,
    @NetAnnualTax_Clear bit = 0,
    @NetAnnualTax decimal(14, 2) = NULL,
    @CurrentTaxDue_Clear bit = 0,
    @CurrentTaxDue decimal(14, 2) = NULL,
    @DeedType_Clear bit = 0,
    @DeedType nvarchar(50) = NULL,
    @DeedDate_Clear bit = 0,
    @DeedDate date = NULL,
    @FileDate_Clear bit = 0,
    @FileDate date = NULL,
    @ReportRetrievedAt_Clear bit = 0,
    @ReportRetrievedAt datetimeoffset = NULL,
    @SqFtSource_Clear bit = 0,
    @SqFtSource nvarchar(20) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @TaxHistorySourceDocumentID_Clear bit = 0,
    @TaxHistorySourceDocumentID uniqueidentifier = NULL,
    @ComparisonUnitType_Clear bit = 0,
    @ComparisonUnitType nvarchar(20) = NULL,
    @ComparisonUnitCount_Clear bit = 0,
    @ComparisonUnitCount decimal(10, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[CountyAssessorRecord]
            (
                [ID],
                [ParcelID],
                [CountyNumber],
                [OwnerName],
                [OwnerAddress],
                [OwnerCity],
                [OwnerState],
                [OwnerZip],
                [PropertyClass],
                [PropertySubClassDescription],
                [AssessedLandAV],
                [AssessedImprovementAV],
                [AssessedTotalAV],
                [CountyParcelID],
                [Neighborhood],
                [TaxDistrictID],
                [LegalDescription],
                [Acreage],
                [EstimatedSqFt],
                [Status],
                [SourceModDate],
                [RetrievedAt],
                [SourceRegistryID],
                [YearBuilt],
                [LastAssessmentChangeDate],
                [TaxYear],
                [GrossAssessment],
                [DeductionsExemptionsTotal],
                [NetAssessment],
                [TaxRate],
                [NetAnnualTax],
                [CurrentTaxDue],
                [DeedType],
                [DeedDate],
                [FileDate],
                [ReportRetrievedAt],
                [SqFtSource],
                [SourceDocumentID],
                [TaxHistorySourceDocumentID],
                [ComparisonUnitType],
                [ComparisonUnitCount]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ParcelID,
                @CountyNumber,
                CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, NULL) END,
                CASE WHEN @OwnerAddress_Clear = 1 THEN NULL ELSE ISNULL(@OwnerAddress, NULL) END,
                CASE WHEN @OwnerCity_Clear = 1 THEN NULL ELSE ISNULL(@OwnerCity, NULL) END,
                CASE WHEN @OwnerState_Clear = 1 THEN NULL ELSE ISNULL(@OwnerState, NULL) END,
                CASE WHEN @OwnerZip_Clear = 1 THEN NULL ELSE ISNULL(@OwnerZip, NULL) END,
                CASE WHEN @PropertyClass_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClass, NULL) END,
                CASE WHEN @PropertySubClassDescription_Clear = 1 THEN NULL ELSE ISNULL(@PropertySubClassDescription, NULL) END,
                CASE WHEN @AssessedLandAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedLandAV, NULL) END,
                CASE WHEN @AssessedImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedImprovementAV, NULL) END,
                CASE WHEN @AssessedTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedTotalAV, NULL) END,
                CASE WHEN @CountyParcelID_Clear = 1 THEN NULL ELSE ISNULL(@CountyParcelID, NULL) END,
                CASE WHEN @Neighborhood_Clear = 1 THEN NULL ELSE ISNULL(@Neighborhood, NULL) END,
                CASE WHEN @TaxDistrictID_Clear = 1 THEN NULL ELSE ISNULL(@TaxDistrictID, NULL) END,
                CASE WHEN @LegalDescription_Clear = 1 THEN NULL ELSE ISNULL(@LegalDescription, NULL) END,
                CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, NULL) END,
                CASE WHEN @EstimatedSqFt_Clear = 1 THEN NULL ELSE ISNULL(@EstimatedSqFt, NULL) END,
                CASE WHEN @Status_Clear = 1 THEN NULL ELSE ISNULL(@Status, NULL) END,
                CASE WHEN @SourceModDate_Clear = 1 THEN NULL ELSE ISNULL(@SourceModDate, NULL) END,
                ISNULL(@RetrievedAt, sysdatetimeoffset()),
                CASE WHEN @SourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@SourceRegistryID, NULL) END,
                CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, NULL) END,
                CASE WHEN @LastAssessmentChangeDate_Clear = 1 THEN NULL ELSE ISNULL(@LastAssessmentChangeDate, NULL) END,
                CASE WHEN @TaxYear_Clear = 1 THEN NULL ELSE ISNULL(@TaxYear, NULL) END,
                CASE WHEN @GrossAssessment_Clear = 1 THEN NULL ELSE ISNULL(@GrossAssessment, NULL) END,
                CASE WHEN @DeductionsExemptionsTotal_Clear = 1 THEN NULL ELSE ISNULL(@DeductionsExemptionsTotal, NULL) END,
                CASE WHEN @NetAssessment_Clear = 1 THEN NULL ELSE ISNULL(@NetAssessment, NULL) END,
                CASE WHEN @TaxRate_Clear = 1 THEN NULL ELSE ISNULL(@TaxRate, NULL) END,
                CASE WHEN @NetAnnualTax_Clear = 1 THEN NULL ELSE ISNULL(@NetAnnualTax, NULL) END,
                CASE WHEN @CurrentTaxDue_Clear = 1 THEN NULL ELSE ISNULL(@CurrentTaxDue, NULL) END,
                CASE WHEN @DeedType_Clear = 1 THEN NULL ELSE ISNULL(@DeedType, NULL) END,
                CASE WHEN @DeedDate_Clear = 1 THEN NULL ELSE ISNULL(@DeedDate, NULL) END,
                CASE WHEN @FileDate_Clear = 1 THEN NULL ELSE ISNULL(@FileDate, NULL) END,
                CASE WHEN @ReportRetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@ReportRetrievedAt, NULL) END,
                CASE WHEN @SqFtSource_Clear = 1 THEN NULL ELSE ISNULL(@SqFtSource, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @TaxHistorySourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@TaxHistorySourceDocumentID, NULL) END,
                CASE WHEN @ComparisonUnitType_Clear = 1 THEN NULL ELSE ISNULL(@ComparisonUnitType, NULL) END,
                CASE WHEN @ComparisonUnitCount_Clear = 1 THEN NULL ELSE ISNULL(@ComparisonUnitCount, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[CountyAssessorRecord]
            (
                [ParcelID],
                [CountyNumber],
                [OwnerName],
                [OwnerAddress],
                [OwnerCity],
                [OwnerState],
                [OwnerZip],
                [PropertyClass],
                [PropertySubClassDescription],
                [AssessedLandAV],
                [AssessedImprovementAV],
                [AssessedTotalAV],
                [CountyParcelID],
                [Neighborhood],
                [TaxDistrictID],
                [LegalDescription],
                [Acreage],
                [EstimatedSqFt],
                [Status],
                [SourceModDate],
                [RetrievedAt],
                [SourceRegistryID],
                [YearBuilt],
                [LastAssessmentChangeDate],
                [TaxYear],
                [GrossAssessment],
                [DeductionsExemptionsTotal],
                [NetAssessment],
                [TaxRate],
                [NetAnnualTax],
                [CurrentTaxDue],
                [DeedType],
                [DeedDate],
                [FileDate],
                [ReportRetrievedAt],
                [SqFtSource],
                [SourceDocumentID],
                [TaxHistorySourceDocumentID],
                [ComparisonUnitType],
                [ComparisonUnitCount]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                @CountyNumber,
                CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, NULL) END,
                CASE WHEN @OwnerAddress_Clear = 1 THEN NULL ELSE ISNULL(@OwnerAddress, NULL) END,
                CASE WHEN @OwnerCity_Clear = 1 THEN NULL ELSE ISNULL(@OwnerCity, NULL) END,
                CASE WHEN @OwnerState_Clear = 1 THEN NULL ELSE ISNULL(@OwnerState, NULL) END,
                CASE WHEN @OwnerZip_Clear = 1 THEN NULL ELSE ISNULL(@OwnerZip, NULL) END,
                CASE WHEN @PropertyClass_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClass, NULL) END,
                CASE WHEN @PropertySubClassDescription_Clear = 1 THEN NULL ELSE ISNULL(@PropertySubClassDescription, NULL) END,
                CASE WHEN @AssessedLandAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedLandAV, NULL) END,
                CASE WHEN @AssessedImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedImprovementAV, NULL) END,
                CASE WHEN @AssessedTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedTotalAV, NULL) END,
                CASE WHEN @CountyParcelID_Clear = 1 THEN NULL ELSE ISNULL(@CountyParcelID, NULL) END,
                CASE WHEN @Neighborhood_Clear = 1 THEN NULL ELSE ISNULL(@Neighborhood, NULL) END,
                CASE WHEN @TaxDistrictID_Clear = 1 THEN NULL ELSE ISNULL(@TaxDistrictID, NULL) END,
                CASE WHEN @LegalDescription_Clear = 1 THEN NULL ELSE ISNULL(@LegalDescription, NULL) END,
                CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, NULL) END,
                CASE WHEN @EstimatedSqFt_Clear = 1 THEN NULL ELSE ISNULL(@EstimatedSqFt, NULL) END,
                CASE WHEN @Status_Clear = 1 THEN NULL ELSE ISNULL(@Status, NULL) END,
                CASE WHEN @SourceModDate_Clear = 1 THEN NULL ELSE ISNULL(@SourceModDate, NULL) END,
                ISNULL(@RetrievedAt, sysdatetimeoffset()),
                CASE WHEN @SourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@SourceRegistryID, NULL) END,
                CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, NULL) END,
                CASE WHEN @LastAssessmentChangeDate_Clear = 1 THEN NULL ELSE ISNULL(@LastAssessmentChangeDate, NULL) END,
                CASE WHEN @TaxYear_Clear = 1 THEN NULL ELSE ISNULL(@TaxYear, NULL) END,
                CASE WHEN @GrossAssessment_Clear = 1 THEN NULL ELSE ISNULL(@GrossAssessment, NULL) END,
                CASE WHEN @DeductionsExemptionsTotal_Clear = 1 THEN NULL ELSE ISNULL(@DeductionsExemptionsTotal, NULL) END,
                CASE WHEN @NetAssessment_Clear = 1 THEN NULL ELSE ISNULL(@NetAssessment, NULL) END,
                CASE WHEN @TaxRate_Clear = 1 THEN NULL ELSE ISNULL(@TaxRate, NULL) END,
                CASE WHEN @NetAnnualTax_Clear = 1 THEN NULL ELSE ISNULL(@NetAnnualTax, NULL) END,
                CASE WHEN @CurrentTaxDue_Clear = 1 THEN NULL ELSE ISNULL(@CurrentTaxDue, NULL) END,
                CASE WHEN @DeedType_Clear = 1 THEN NULL ELSE ISNULL(@DeedType, NULL) END,
                CASE WHEN @DeedDate_Clear = 1 THEN NULL ELSE ISNULL(@DeedDate, NULL) END,
                CASE WHEN @FileDate_Clear = 1 THEN NULL ELSE ISNULL(@FileDate, NULL) END,
                CASE WHEN @ReportRetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@ReportRetrievedAt, NULL) END,
                CASE WHEN @SqFtSource_Clear = 1 THEN NULL ELSE ISNULL(@SqFtSource, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @TaxHistorySourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@TaxHistorySourceDocumentID, NULL) END,
                CASE WHEN @ComparisonUnitType_Clear = 1 THEN NULL ELSE ISNULL(@ComparisonUnitType, NULL) END,
                CASE WHEN @ComparisonUnitCount_Clear = 1 THEN NULL ELSE ISNULL(@ComparisonUnitCount, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwCountyAssessorRecords] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for County Assessor Records */

GRANT EXECUTE ON [indiana_tax].[spCreateCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for County Assessor Records */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: spUpdateCountyAssessorRecord
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR CountyAssessorRecord
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateCountyAssessorRecord]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateCountyAssessorRecord];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateCountyAssessorRecord]
    @ID uniqueidentifier,
    @ParcelID uniqueidentifier = NULL,
    @CountyNumber smallint = NULL,
    @OwnerName_Clear bit = 0,
    @OwnerName nvarchar(500) = NULL,
    @OwnerAddress_Clear bit = 0,
    @OwnerAddress nvarchar(200) = NULL,
    @OwnerCity_Clear bit = 0,
    @OwnerCity nvarchar(100) = NULL,
    @OwnerState_Clear bit = 0,
    @OwnerState nvarchar(10) = NULL,
    @OwnerZip_Clear bit = 0,
    @OwnerZip nvarchar(20) = NULL,
    @PropertyClass_Clear bit = 0,
    @PropertyClass nvarchar(32) = NULL,
    @PropertySubClassDescription_Clear bit = 0,
    @PropertySubClassDescription nvarchar(64) = NULL,
    @AssessedLandAV_Clear bit = 0,
    @AssessedLandAV decimal(14, 2) = NULL,
    @AssessedImprovementAV_Clear bit = 0,
    @AssessedImprovementAV decimal(14, 2) = NULL,
    @AssessedTotalAV_Clear bit = 0,
    @AssessedTotalAV decimal(14, 2) = NULL,
    @CountyParcelID_Clear bit = 0,
    @CountyParcelID nvarchar(50) = NULL,
    @Neighborhood_Clear bit = 0,
    @Neighborhood nvarchar(32) = NULL,
    @TaxDistrictID_Clear bit = 0,
    @TaxDistrictID nvarchar(5) = NULL,
    @LegalDescription_Clear bit = 0,
    @LegalDescription nvarchar(1500) = NULL,
    @Acreage_Clear bit = 0,
    @Acreage nvarchar(10) = NULL,
    @EstimatedSqFt_Clear bit = 0,
    @EstimatedSqFt int = NULL,
    @Status_Clear bit = 0,
    @Status nvarchar(8) = NULL,
    @SourceModDate_Clear bit = 0,
    @SourceModDate datetimeoffset = NULL,
    @RetrievedAt datetimeoffset = NULL,
    @SourceRegistryID_Clear bit = 0,
    @SourceRegistryID uniqueidentifier = NULL,
    @YearBuilt_Clear bit = 0,
    @YearBuilt smallint = NULL,
    @LastAssessmentChangeDate_Clear bit = 0,
    @LastAssessmentChangeDate date = NULL,
    @TaxYear_Clear bit = 0,
    @TaxYear smallint = NULL,
    @GrossAssessment_Clear bit = 0,
    @GrossAssessment decimal(14, 2) = NULL,
    @DeductionsExemptionsTotal_Clear bit = 0,
    @DeductionsExemptionsTotal decimal(14, 2) = NULL,
    @NetAssessment_Clear bit = 0,
    @NetAssessment decimal(14, 2) = NULL,
    @TaxRate_Clear bit = 0,
    @TaxRate decimal(9, 6) = NULL,
    @NetAnnualTax_Clear bit = 0,
    @NetAnnualTax decimal(14, 2) = NULL,
    @CurrentTaxDue_Clear bit = 0,
    @CurrentTaxDue decimal(14, 2) = NULL,
    @DeedType_Clear bit = 0,
    @DeedType nvarchar(50) = NULL,
    @DeedDate_Clear bit = 0,
    @DeedDate date = NULL,
    @FileDate_Clear bit = 0,
    @FileDate date = NULL,
    @ReportRetrievedAt_Clear bit = 0,
    @ReportRetrievedAt datetimeoffset = NULL,
    @SqFtSource_Clear bit = 0,
    @SqFtSource nvarchar(20) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @TaxHistorySourceDocumentID_Clear bit = 0,
    @TaxHistorySourceDocumentID uniqueidentifier = NULL,
    @ComparisonUnitType_Clear bit = 0,
    @ComparisonUnitType nvarchar(20) = NULL,
    @ComparisonUnitCount_Clear bit = 0,
    @ComparisonUnitCount decimal(10, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CountyAssessorRecord]
    SET
        [ParcelID] = ISNULL(@ParcelID, [ParcelID]),
        [CountyNumber] = ISNULL(@CountyNumber, [CountyNumber]),
        [OwnerName] = CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, [OwnerName]) END,
        [OwnerAddress] = CASE WHEN @OwnerAddress_Clear = 1 THEN NULL ELSE ISNULL(@OwnerAddress, [OwnerAddress]) END,
        [OwnerCity] = CASE WHEN @OwnerCity_Clear = 1 THEN NULL ELSE ISNULL(@OwnerCity, [OwnerCity]) END,
        [OwnerState] = CASE WHEN @OwnerState_Clear = 1 THEN NULL ELSE ISNULL(@OwnerState, [OwnerState]) END,
        [OwnerZip] = CASE WHEN @OwnerZip_Clear = 1 THEN NULL ELSE ISNULL(@OwnerZip, [OwnerZip]) END,
        [PropertyClass] = CASE WHEN @PropertyClass_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClass, [PropertyClass]) END,
        [PropertySubClassDescription] = CASE WHEN @PropertySubClassDescription_Clear = 1 THEN NULL ELSE ISNULL(@PropertySubClassDescription, [PropertySubClassDescription]) END,
        [AssessedLandAV] = CASE WHEN @AssessedLandAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedLandAV, [AssessedLandAV]) END,
        [AssessedImprovementAV] = CASE WHEN @AssessedImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedImprovementAV, [AssessedImprovementAV]) END,
        [AssessedTotalAV] = CASE WHEN @AssessedTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedTotalAV, [AssessedTotalAV]) END,
        [CountyParcelID] = CASE WHEN @CountyParcelID_Clear = 1 THEN NULL ELSE ISNULL(@CountyParcelID, [CountyParcelID]) END,
        [Neighborhood] = CASE WHEN @Neighborhood_Clear = 1 THEN NULL ELSE ISNULL(@Neighborhood, [Neighborhood]) END,
        [TaxDistrictID] = CASE WHEN @TaxDistrictID_Clear = 1 THEN NULL ELSE ISNULL(@TaxDistrictID, [TaxDistrictID]) END,
        [LegalDescription] = CASE WHEN @LegalDescription_Clear = 1 THEN NULL ELSE ISNULL(@LegalDescription, [LegalDescription]) END,
        [Acreage] = CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, [Acreage]) END,
        [EstimatedSqFt] = CASE WHEN @EstimatedSqFt_Clear = 1 THEN NULL ELSE ISNULL(@EstimatedSqFt, [EstimatedSqFt]) END,
        [Status] = CASE WHEN @Status_Clear = 1 THEN NULL ELSE ISNULL(@Status, [Status]) END,
        [SourceModDate] = CASE WHEN @SourceModDate_Clear = 1 THEN NULL ELSE ISNULL(@SourceModDate, [SourceModDate]) END,
        [RetrievedAt] = ISNULL(@RetrievedAt, [RetrievedAt]),
        [SourceRegistryID] = CASE WHEN @SourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@SourceRegistryID, [SourceRegistryID]) END,
        [YearBuilt] = CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, [YearBuilt]) END,
        [LastAssessmentChangeDate] = CASE WHEN @LastAssessmentChangeDate_Clear = 1 THEN NULL ELSE ISNULL(@LastAssessmentChangeDate, [LastAssessmentChangeDate]) END,
        [TaxYear] = CASE WHEN @TaxYear_Clear = 1 THEN NULL ELSE ISNULL(@TaxYear, [TaxYear]) END,
        [GrossAssessment] = CASE WHEN @GrossAssessment_Clear = 1 THEN NULL ELSE ISNULL(@GrossAssessment, [GrossAssessment]) END,
        [DeductionsExemptionsTotal] = CASE WHEN @DeductionsExemptionsTotal_Clear = 1 THEN NULL ELSE ISNULL(@DeductionsExemptionsTotal, [DeductionsExemptionsTotal]) END,
        [NetAssessment] = CASE WHEN @NetAssessment_Clear = 1 THEN NULL ELSE ISNULL(@NetAssessment, [NetAssessment]) END,
        [TaxRate] = CASE WHEN @TaxRate_Clear = 1 THEN NULL ELSE ISNULL(@TaxRate, [TaxRate]) END,
        [NetAnnualTax] = CASE WHEN @NetAnnualTax_Clear = 1 THEN NULL ELSE ISNULL(@NetAnnualTax, [NetAnnualTax]) END,
        [CurrentTaxDue] = CASE WHEN @CurrentTaxDue_Clear = 1 THEN NULL ELSE ISNULL(@CurrentTaxDue, [CurrentTaxDue]) END,
        [DeedType] = CASE WHEN @DeedType_Clear = 1 THEN NULL ELSE ISNULL(@DeedType, [DeedType]) END,
        [DeedDate] = CASE WHEN @DeedDate_Clear = 1 THEN NULL ELSE ISNULL(@DeedDate, [DeedDate]) END,
        [FileDate] = CASE WHEN @FileDate_Clear = 1 THEN NULL ELSE ISNULL(@FileDate, [FileDate]) END,
        [ReportRetrievedAt] = CASE WHEN @ReportRetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@ReportRetrievedAt, [ReportRetrievedAt]) END,
        [SqFtSource] = CASE WHEN @SqFtSource_Clear = 1 THEN NULL ELSE ISNULL(@SqFtSource, [SqFtSource]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END,
        [TaxHistorySourceDocumentID] = CASE WHEN @TaxHistorySourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@TaxHistorySourceDocumentID, [TaxHistorySourceDocumentID]) END,
        [ComparisonUnitType] = CASE WHEN @ComparisonUnitType_Clear = 1 THEN NULL ELSE ISNULL(@ComparisonUnitType, [ComparisonUnitType]) END,
        [ComparisonUnitCount] = CASE WHEN @ComparisonUnitCount_Clear = 1 THEN NULL ELSE ISNULL(@ComparisonUnitCount, [ComparisonUnitCount]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwCountyAssessorRecords] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwCountyAssessorRecords]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the CountyAssessorRecord table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateCountyAssessorRecord]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateCountyAssessorRecord];
GO
CREATE TRIGGER [indiana_tax].trgUpdateCountyAssessorRecord
ON [indiana_tax].[CountyAssessorRecord]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CountyAssessorRecord]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[CountyAssessorRecord] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for County Assessor Records */

GRANT EXECUTE ON [indiana_tax].[spUpdateCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for County Assessor Records */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: spDeleteCountyAssessorRecord
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR CountyAssessorRecord
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteCountyAssessorRecord]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteCountyAssessorRecord];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteCountyAssessorRecord]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[CountyAssessorRecord]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for County Assessor Records */

GRANT EXECUTE ON [indiana_tax].[spDeleteCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration];

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '23D122B6-FB91-40BC-8B0F-022A898F57A3'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '56690BB9-DACF-4A46-81AF-3AA95F283E06'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Contains'
               WHERE ID = '57AE271B-AF4B-4719-A650-D447A7E1BEA7'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '56690BB9-DACF-4A46-81AF-3AA95F283E06'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 47 fields */

-- UPDATE Entity Field Category Info County Assessor Records.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DD51C417-EBBC-487C-A05B-6D2C6D00700B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '194EF8B1-9C31-47EB-AD0A-2D3A0C37A263' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.CountyNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '23D122B6-FB91-40BC-8B0F-022A898F57A3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.OwnerName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '57AE271B-AF4B-4719-A650-D447A7E1BEA7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.OwnerAddress 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoAddress',
   CodeType = NULL
WHERE 
   ID = '3BAC1919-5C39-4E29-9B2F-ED4FB1B880C2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.OwnerCity 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoCity',
   CodeType = NULL
WHERE 
   ID = '56690BB9-DACF-4A46-81AF-3AA95F283E06' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.OwnerState 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoStateProvince',
   CodeType = NULL
WHERE 
   ID = '50A1EECD-D0EA-4141-9742-26944141C4C7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.OwnerZip 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoPostalCode',
   CodeType = NULL
WHERE 
   ID = 'FD22DDBF-DF66-4925-B653-21657F8AE174' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.PropertyClass 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '30E498DB-FA9C-4A2D-9DF8-7B64AA21AAB7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.PropertySubClassDescription 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Property Sub-Class Description',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '53BDB1CC-5888-4353-8127-8B953D17BBA7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.AssessedLandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '89666441-C26B-41FA-B11A-0DD8B7CC6534' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.AssessedImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8E4B39BF-CBDA-46A1-8313-3B63E405A7A5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.AssessedTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B6B555DF-07FE-4B07-A928-FE62A56A0DA9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.CountyParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '53EDF39B-AC09-436A-8019-43453AE834AD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.Neighborhood 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B27FE1DB-4312-4F0A-A3E3-A79F05939209' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.TaxDistrictID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '93473612-8B46-4A54-996A-E263FFA61067' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.LegalDescription 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '09B4786E-CE22-4BB6-8AC0-BA4DBB8C16A5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.Acreage 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '536593F3-F6A8-4D91-AAA6-A3FDF6052460' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.EstimatedSqFt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Estimated Square Footage',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F60AA594-B74D-4C6A-96F9-EED47A6E13E6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.Status 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E2325162-DF08-46F5-B677-8C9188719C3C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.SourceModDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Modification Date',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F2F8A630-5272-4053-8B7B-BD8C59EA2325' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.RetrievedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9CA4BD8D-7B48-463D-895C-F6EEB8A1165D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.SourceRegistryID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F6CD79C7-FE9D-46B3-B8D4-9EFF39C23DF6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.YearBuilt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CFD0FAF2-441D-44BD-AFB2-26FAE9F95DAD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.LastAssessmentChangeDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '78C0D405-E2F3-4B36-8B4C-06B1C2BFD865' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.TaxYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9B8D25BA-912A-477A-9C64-13DA22293CDC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.GrossAssessment 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '26C65A1B-27DD-4652-B22A-3E32C6826249' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.DeductionsExemptionsTotal 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A3A83D90-FC2E-4CC9-BAAB-13C17489C495' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.NetAssessment 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '918D4BEA-B7F0-42C9-B64B-32DA83D2E136' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.TaxRate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '10CBF6C8-92F0-451A-891D-37A31F5794B8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.NetAnnualTax 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B0785BB5-BE9B-4548-976F-6E9B32F89225' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.CurrentTaxDue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3215AAC4-A1AD-46F2-81A1-20FCFED3C15E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.DeedType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '06D62BBF-5E86-4997-9141-86F5005B6049' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.DeedDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B45FFEB3-CA05-4DFC-8939-9F38752C252D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.FileDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8318AEC7-FEAE-4C04-8918-30CCC433D69F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.ReportRetrievedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '75DAE713-17D4-4707-9201-2C8E4D6B6B18' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '348ACAEB-56DF-4662-808D-17E3E40EB851' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9BBB043A-91D5-4512-9FE9-79E6BAA3286D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.SqFtSource 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Square Footage Source',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AE00A369-7914-494B-8C84-9306BC2F3844' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9E34B634-D66C-4425-A55E-B3C8CCA194FF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.TaxHistorySourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '50D12797-E7B0-4D31-A906-F527B3BD1362' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.ComparisonUnitType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Approach',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8FEA0E92-D7C4-47C7-8525-C90C9F317A8B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.ComparisonUnitCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Approach',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3114520A-1114-4BB9-BFAB-2E843B0BC5ED' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9074B95F-478B-4607-A95A-6E0E5F471604' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.SourceRegistry 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C75DBD1B-A825-4C94-B7C2-32ED88D88E88' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.${flyway:defaultSchema}_Latitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoLatitude',
   CodeType = NULL
WHERE 
   ID = '6B59A92E-022F-4994-86CB-CBC4A186E4F6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.${flyway:defaultSchema}_Longitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoLongitude',
   CodeType = NULL
WHERE 
   ID = 'DE75612B-4F1A-4529-8C33-AFDF5CBD63B7' AND AutoUpdateCategory = 1;

/* Update FieldCategoryInfo setting for entity */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Data Source and Timeline":{"icon":"fa fa-calendar-alt","description":"Timestamps tracking when assessor records and reports were retrieved and last modified"},"Valuation Approach":{"icon":"fa fa-balance-scale","description":"Alternative valuation units for special property types (units, rooms, beds, doors)"}}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND [Name] = 'FieldCategoryInfo';

/* Update FieldCategoryIcons setting (legacy) */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Data Source and Timeline":"fa fa-calendar-alt","Valuation Approach":"fa fa-balance-scale"}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND [Name] = 'FieldCategoryIcons';

