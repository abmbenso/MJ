/* SQL text to insert 4 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '022d5736-0db1-43e5-bf7a-6a47c3b70ec7' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'TransactionKind')) BEGIN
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
            '022d5736-0db1-43e5-bf7a-6a47c3b70ec7',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100068,
            'TransactionKind',
            'Transaction Kind',
            'ClosedSale (a completed transaction -- the only kind that should enter comp selection), UnderContract (pending), or ActiveListing (currently for sale; SalePrice is the list/asking price). Listings are retained for lead generation -- a property listed below its assessed value is an appeal signal -- but must be filtered out of any comp analysis.',
            'nvarchar',
            40,
            0,
            0,
            0,
            'ClosedSale',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'daff00b3-8a1e-4709-ac16-4919b1838780' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'AssessedValueAtSale')) BEGIN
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
            'daff00b3-8a1e-4709-ac16-4919b1838780',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100069,
            'AssessedValueAtSale',
            'Assessed Value At Sale',
            'The county assessed (total) value applicable around the transaction date. From the CoStar export directly for CoStar rows; backfilled from indiana_tax.Assessment (nearest AssessmentYear within +/- 2 of the sale year) for PRC-sourced transfers. NULL when no contemporaneous AV is available (older transfers).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '631189b8-f099-4a74-badb-7c5504d006a9' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'AssessedYearAtSale')) BEGIN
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
            '631189b8-f099-4a74-badb-7c5504d006a9',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100070,
            'AssessedYearAtSale',
            'Assessed Year At Sale',
            'The assessment year of AssessedValueAtSale.',
            'smallint',
            2,
            5,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b57c5bbc-73ed-46c3-815a-c2dcaf397542' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'SaleToAssessedRatio')) BEGIN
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
            'b57c5bbc-73ed-46c3-815a-c2dcaf397542',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100071,
            'SaleToAssessedRatio',
            'Sale To Assessed Ratio',
            'SalePrice / AssessedValueAtSale, computed at load. Below ~1.0 means the property sold for less than its assessment -- an over-assessment / appeal candidate. Interpret with the sale''s IsArmsLength and any allocation/portfolio note: a per-parcel slice price of a portfolio deal against a whole-portfolio AV produces a misleadingly low ratio.',
            'decimal',
            5,
            9,
            4,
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

/* SQL text to insert entity field value with ID 06ee8aca-9080-4e03-9197-c1bb45df916c */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('06ee8aca-9080-4e03-9197-c1bb45df916c', '022D5736-0DB1-43E5-BF7A-6A47C3B70EC7', 1, 'ActiveListing', 'ActiveListing', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 92cbb82b-6124-42cd-b338-6bf815ceffad */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('92cbb82b-6124-42cd-b338-6bf815ceffad', '022D5736-0DB1-43E5-BF7A-6A47C3B70EC7', 2, 'ClosedSale', 'ClosedSale', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID fc671dbb-11cb-44ef-b430-957232195fb2 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('fc671dbb-11cb-44ef-b430-957232195fb2', '022D5736-0DB1-43E5-BF7A-6A47C3B70EC7', 3, 'UnderContract', 'UnderContract', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 022D5736-0DB1-43E5-BF7A-6A47C3B70EC7 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='022D5736-0DB1-43E5-BF7A-6A47C3B70EC7';

/* Index for Foreign Keys for SaleTransaction */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Sale Transactions
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key SourceDocumentID in table SaleTransaction
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_SaleTransaction_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[SaleTransaction]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_SaleTransaction_SourceDocumentID ON [indiana_tax].[SaleTransaction] ([SourceDocumentID]);

-- Index for foreign key ParcelID in table SaleTransaction
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_SaleTransaction_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[SaleTransaction]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_SaleTransaction_ParcelID ON [indiana_tax].[SaleTransaction] ([ParcelID]);

/* Base View SQL for Sale Transactions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Sale Transactions
-- Item: vwSaleTransactions
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Sale Transactions
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  SaleTransaction
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwSaleTransactions]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwSaleTransactions];
GO

CREATE VIEW [indiana_tax].[vwSaleTransactions]
AS
SELECT
    s.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    ${flyway:defaultSchema}_rgc.[Latitude] AS [${flyway:defaultSchema}_Latitude],
    ${flyway:defaultSchema}_rgc.[Longitude] AS [${flyway:defaultSchema}_Longitude]
FROM
    [indiana_tax].[SaleTransaction] AS s
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [s].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [${flyway:defaultSchema}].[vwRecordGeoCodes] AS ${flyway:defaultSchema}_rgc
  ON
    ${flyway:defaultSchema}_rgc.[EntityID] = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485'
    AND ${flyway:defaultSchema}_rgc.[RecordID] = CAST([s].[ID] AS NVARCHAR(450))
    AND ${flyway:defaultSchema}_rgc.[LocationType] = 'Primary'
GO
GRANT SELECT ON [indiana_tax].[vwSaleTransactions] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Sale Transactions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Sale Transactions
-- Item: Permissions for vwSaleTransactions
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwSaleTransactions] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Sale Transactions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Sale Transactions
-- Item: spCreateSaleTransaction
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR SaleTransaction
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateSaleTransaction]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateSaleTransaction];
GO

CREATE PROCEDURE [indiana_tax].[spCreateSaleTransaction]
    @ID uniqueidentifier = NULL,
    @Source nvarchar(20),
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @CountyNumber_Clear bit = 0,
    @CountyNumber smallint = NULL,
    @SitusAddress_Clear bit = 0,
    @SitusAddress nvarchar(200) = NULL,
    @City_Clear bit = 0,
    @City nvarchar(80) = NULL,
    @Submarket_Clear bit = 0,
    @Submarket nvarchar(80) = NULL,
    @PropertyClassCode_Clear bit = 0,
    @PropertyClassCode nvarchar(10) = NULL,
    @PropertyTypeGroup_Clear bit = 0,
    @PropertyTypeGroup nvarchar(30) = NULL,
    @SaleDate date,
    @SalePrice decimal(14, 2),
    @Grantor_Clear bit = 0,
    @Grantor nvarchar(200) = NULL,
    @Grantee_Clear bit = 0,
    @Grantee nvarchar(200) = NULL,
    @DeedOrSaleType_Clear bit = 0,
    @DeedOrSaleType nvarchar(30) = NULL,
    @CountyValidForTrending_Clear bit = 0,
    @CountyValidForTrending bit = NULL,
    @CountyValidityNote_Clear bit = 0,
    @CountyValidityNote nvarchar(200) = NULL,
    @IsArmsLength_Clear bit = 0,
    @IsArmsLength bit = NULL,
    @VerificationNote_Clear bit = 0,
    @VerificationNote nvarchar(400) = NULL,
    @BuildingSqFt_Clear bit = 0,
    @BuildingSqFt int = NULL,
    @UnitCount_Clear bit = 0,
    @UnitCount int = NULL,
    @Acres_Clear bit = 0,
    @Acres decimal(10, 4) = NULL,
    @YearBuilt_Clear bit = 0,
    @YearBuilt smallint = NULL,
    @ConditionGrade_Clear bit = 0,
    @ConditionGrade nvarchar(20) = NULL,
    @PricePerSqFt_Clear bit = 0,
    @PricePerSqFt decimal(12, 2) = NULL,
    @PricePerUnit_Clear bit = 0,
    @PricePerUnit decimal(14, 2) = NULL,
    @PricePerAcre_Clear bit = 0,
    @PricePerAcre decimal(14, 2) = NULL,
    @Notes_Clear bit = 0,
    @Notes nvarchar(MAX) = NULL,
    @TransactionKind nvarchar(20) = NULL,
    @AssessedValueAtSale_Clear bit = 0,
    @AssessedValueAtSale decimal(14, 2) = NULL,
    @AssessedYearAtSale_Clear bit = 0,
    @AssessedYearAtSale smallint = NULL,
    @SaleToAssessedRatio_Clear bit = 0,
    @SaleToAssessedRatio decimal(9, 4) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[SaleTransaction]
            (
                [ID],
                [Source],
                [SourceDocumentID],
                [ParcelID],
                [CountyNumber],
                [SitusAddress],
                [City],
                [Submarket],
                [PropertyClassCode],
                [PropertyTypeGroup],
                [SaleDate],
                [SalePrice],
                [Grantor],
                [Grantee],
                [DeedOrSaleType],
                [CountyValidForTrending],
                [CountyValidityNote],
                [IsArmsLength],
                [VerificationNote],
                [BuildingSqFt],
                [UnitCount],
                [Acres],
                [YearBuilt],
                [ConditionGrade],
                [PricePerSqFt],
                [PricePerUnit],
                [PricePerAcre],
                [Notes],
                [TransactionKind],
                [AssessedValueAtSale],
                [AssessedYearAtSale],
                [SaleToAssessedRatio]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @Source,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @CountyNumber_Clear = 1 THEN NULL ELSE ISNULL(@CountyNumber, NULL) END,
                CASE WHEN @SitusAddress_Clear = 1 THEN NULL ELSE ISNULL(@SitusAddress, NULL) END,
                CASE WHEN @City_Clear = 1 THEN NULL ELSE ISNULL(@City, NULL) END,
                CASE WHEN @Submarket_Clear = 1 THEN NULL ELSE ISNULL(@Submarket, NULL) END,
                CASE WHEN @PropertyClassCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClassCode, NULL) END,
                CASE WHEN @PropertyTypeGroup_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeGroup, NULL) END,
                @SaleDate,
                @SalePrice,
                CASE WHEN @Grantor_Clear = 1 THEN NULL ELSE ISNULL(@Grantor, NULL) END,
                CASE WHEN @Grantee_Clear = 1 THEN NULL ELSE ISNULL(@Grantee, NULL) END,
                CASE WHEN @DeedOrSaleType_Clear = 1 THEN NULL ELSE ISNULL(@DeedOrSaleType, NULL) END,
                CASE WHEN @CountyValidForTrending_Clear = 1 THEN NULL ELSE ISNULL(@CountyValidForTrending, NULL) END,
                CASE WHEN @CountyValidityNote_Clear = 1 THEN NULL ELSE ISNULL(@CountyValidityNote, NULL) END,
                CASE WHEN @IsArmsLength_Clear = 1 THEN NULL ELSE ISNULL(@IsArmsLength, NULL) END,
                CASE WHEN @VerificationNote_Clear = 1 THEN NULL ELSE ISNULL(@VerificationNote, NULL) END,
                CASE WHEN @BuildingSqFt_Clear = 1 THEN NULL ELSE ISNULL(@BuildingSqFt, NULL) END,
                CASE WHEN @UnitCount_Clear = 1 THEN NULL ELSE ISNULL(@UnitCount, NULL) END,
                CASE WHEN @Acres_Clear = 1 THEN NULL ELSE ISNULL(@Acres, NULL) END,
                CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, NULL) END,
                CASE WHEN @ConditionGrade_Clear = 1 THEN NULL ELSE ISNULL(@ConditionGrade, NULL) END,
                CASE WHEN @PricePerSqFt_Clear = 1 THEN NULL ELSE ISNULL(@PricePerSqFt, NULL) END,
                CASE WHEN @PricePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@PricePerUnit, NULL) END,
                CASE WHEN @PricePerAcre_Clear = 1 THEN NULL ELSE ISNULL(@PricePerAcre, NULL) END,
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END,
                ISNULL(@TransactionKind, 'ClosedSale'),
                CASE WHEN @AssessedValueAtSale_Clear = 1 THEN NULL ELSE ISNULL(@AssessedValueAtSale, NULL) END,
                CASE WHEN @AssessedYearAtSale_Clear = 1 THEN NULL ELSE ISNULL(@AssessedYearAtSale, NULL) END,
                CASE WHEN @SaleToAssessedRatio_Clear = 1 THEN NULL ELSE ISNULL(@SaleToAssessedRatio, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[SaleTransaction]
            (
                [Source],
                [SourceDocumentID],
                [ParcelID],
                [CountyNumber],
                [SitusAddress],
                [City],
                [Submarket],
                [PropertyClassCode],
                [PropertyTypeGroup],
                [SaleDate],
                [SalePrice],
                [Grantor],
                [Grantee],
                [DeedOrSaleType],
                [CountyValidForTrending],
                [CountyValidityNote],
                [IsArmsLength],
                [VerificationNote],
                [BuildingSqFt],
                [UnitCount],
                [Acres],
                [YearBuilt],
                [ConditionGrade],
                [PricePerSqFt],
                [PricePerUnit],
                [PricePerAcre],
                [Notes],
                [TransactionKind],
                [AssessedValueAtSale],
                [AssessedYearAtSale],
                [SaleToAssessedRatio]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @Source,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @CountyNumber_Clear = 1 THEN NULL ELSE ISNULL(@CountyNumber, NULL) END,
                CASE WHEN @SitusAddress_Clear = 1 THEN NULL ELSE ISNULL(@SitusAddress, NULL) END,
                CASE WHEN @City_Clear = 1 THEN NULL ELSE ISNULL(@City, NULL) END,
                CASE WHEN @Submarket_Clear = 1 THEN NULL ELSE ISNULL(@Submarket, NULL) END,
                CASE WHEN @PropertyClassCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClassCode, NULL) END,
                CASE WHEN @PropertyTypeGroup_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeGroup, NULL) END,
                @SaleDate,
                @SalePrice,
                CASE WHEN @Grantor_Clear = 1 THEN NULL ELSE ISNULL(@Grantor, NULL) END,
                CASE WHEN @Grantee_Clear = 1 THEN NULL ELSE ISNULL(@Grantee, NULL) END,
                CASE WHEN @DeedOrSaleType_Clear = 1 THEN NULL ELSE ISNULL(@DeedOrSaleType, NULL) END,
                CASE WHEN @CountyValidForTrending_Clear = 1 THEN NULL ELSE ISNULL(@CountyValidForTrending, NULL) END,
                CASE WHEN @CountyValidityNote_Clear = 1 THEN NULL ELSE ISNULL(@CountyValidityNote, NULL) END,
                CASE WHEN @IsArmsLength_Clear = 1 THEN NULL ELSE ISNULL(@IsArmsLength, NULL) END,
                CASE WHEN @VerificationNote_Clear = 1 THEN NULL ELSE ISNULL(@VerificationNote, NULL) END,
                CASE WHEN @BuildingSqFt_Clear = 1 THEN NULL ELSE ISNULL(@BuildingSqFt, NULL) END,
                CASE WHEN @UnitCount_Clear = 1 THEN NULL ELSE ISNULL(@UnitCount, NULL) END,
                CASE WHEN @Acres_Clear = 1 THEN NULL ELSE ISNULL(@Acres, NULL) END,
                CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, NULL) END,
                CASE WHEN @ConditionGrade_Clear = 1 THEN NULL ELSE ISNULL(@ConditionGrade, NULL) END,
                CASE WHEN @PricePerSqFt_Clear = 1 THEN NULL ELSE ISNULL(@PricePerSqFt, NULL) END,
                CASE WHEN @PricePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@PricePerUnit, NULL) END,
                CASE WHEN @PricePerAcre_Clear = 1 THEN NULL ELSE ISNULL(@PricePerAcre, NULL) END,
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END,
                ISNULL(@TransactionKind, 'ClosedSale'),
                CASE WHEN @AssessedValueAtSale_Clear = 1 THEN NULL ELSE ISNULL(@AssessedValueAtSale, NULL) END,
                CASE WHEN @AssessedYearAtSale_Clear = 1 THEN NULL ELSE ISNULL(@AssessedYearAtSale, NULL) END,
                CASE WHEN @SaleToAssessedRatio_Clear = 1 THEN NULL ELSE ISNULL(@SaleToAssessedRatio, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwSaleTransactions] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateSaleTransaction] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Sale Transactions */

GRANT EXECUTE ON [indiana_tax].[spCreateSaleTransaction] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Sale Transactions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Sale Transactions
-- Item: spUpdateSaleTransaction
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR SaleTransaction
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateSaleTransaction]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateSaleTransaction];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateSaleTransaction]
    @ID uniqueidentifier,
    @Source nvarchar(20) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @CountyNumber_Clear bit = 0,
    @CountyNumber smallint = NULL,
    @SitusAddress_Clear bit = 0,
    @SitusAddress nvarchar(200) = NULL,
    @City_Clear bit = 0,
    @City nvarchar(80) = NULL,
    @Submarket_Clear bit = 0,
    @Submarket nvarchar(80) = NULL,
    @PropertyClassCode_Clear bit = 0,
    @PropertyClassCode nvarchar(10) = NULL,
    @PropertyTypeGroup_Clear bit = 0,
    @PropertyTypeGroup nvarchar(30) = NULL,
    @SaleDate date = NULL,
    @SalePrice decimal(14, 2) = NULL,
    @Grantor_Clear bit = 0,
    @Grantor nvarchar(200) = NULL,
    @Grantee_Clear bit = 0,
    @Grantee nvarchar(200) = NULL,
    @DeedOrSaleType_Clear bit = 0,
    @DeedOrSaleType nvarchar(30) = NULL,
    @CountyValidForTrending_Clear bit = 0,
    @CountyValidForTrending bit = NULL,
    @CountyValidityNote_Clear bit = 0,
    @CountyValidityNote nvarchar(200) = NULL,
    @IsArmsLength_Clear bit = 0,
    @IsArmsLength bit = NULL,
    @VerificationNote_Clear bit = 0,
    @VerificationNote nvarchar(400) = NULL,
    @BuildingSqFt_Clear bit = 0,
    @BuildingSqFt int = NULL,
    @UnitCount_Clear bit = 0,
    @UnitCount int = NULL,
    @Acres_Clear bit = 0,
    @Acres decimal(10, 4) = NULL,
    @YearBuilt_Clear bit = 0,
    @YearBuilt smallint = NULL,
    @ConditionGrade_Clear bit = 0,
    @ConditionGrade nvarchar(20) = NULL,
    @PricePerSqFt_Clear bit = 0,
    @PricePerSqFt decimal(12, 2) = NULL,
    @PricePerUnit_Clear bit = 0,
    @PricePerUnit decimal(14, 2) = NULL,
    @PricePerAcre_Clear bit = 0,
    @PricePerAcre decimal(14, 2) = NULL,
    @Notes_Clear bit = 0,
    @Notes nvarchar(MAX) = NULL,
    @TransactionKind nvarchar(20) = NULL,
    @AssessedValueAtSale_Clear bit = 0,
    @AssessedValueAtSale decimal(14, 2) = NULL,
    @AssessedYearAtSale_Clear bit = 0,
    @AssessedYearAtSale smallint = NULL,
    @SaleToAssessedRatio_Clear bit = 0,
    @SaleToAssessedRatio decimal(9, 4) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[SaleTransaction]
    SET
        [Source] = ISNULL(@Source, [Source]),
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END,
        [ParcelID] = CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, [ParcelID]) END,
        [CountyNumber] = CASE WHEN @CountyNumber_Clear = 1 THEN NULL ELSE ISNULL(@CountyNumber, [CountyNumber]) END,
        [SitusAddress] = CASE WHEN @SitusAddress_Clear = 1 THEN NULL ELSE ISNULL(@SitusAddress, [SitusAddress]) END,
        [City] = CASE WHEN @City_Clear = 1 THEN NULL ELSE ISNULL(@City, [City]) END,
        [Submarket] = CASE WHEN @Submarket_Clear = 1 THEN NULL ELSE ISNULL(@Submarket, [Submarket]) END,
        [PropertyClassCode] = CASE WHEN @PropertyClassCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClassCode, [PropertyClassCode]) END,
        [PropertyTypeGroup] = CASE WHEN @PropertyTypeGroup_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeGroup, [PropertyTypeGroup]) END,
        [SaleDate] = ISNULL(@SaleDate, [SaleDate]),
        [SalePrice] = ISNULL(@SalePrice, [SalePrice]),
        [Grantor] = CASE WHEN @Grantor_Clear = 1 THEN NULL ELSE ISNULL(@Grantor, [Grantor]) END,
        [Grantee] = CASE WHEN @Grantee_Clear = 1 THEN NULL ELSE ISNULL(@Grantee, [Grantee]) END,
        [DeedOrSaleType] = CASE WHEN @DeedOrSaleType_Clear = 1 THEN NULL ELSE ISNULL(@DeedOrSaleType, [DeedOrSaleType]) END,
        [CountyValidForTrending] = CASE WHEN @CountyValidForTrending_Clear = 1 THEN NULL ELSE ISNULL(@CountyValidForTrending, [CountyValidForTrending]) END,
        [CountyValidityNote] = CASE WHEN @CountyValidityNote_Clear = 1 THEN NULL ELSE ISNULL(@CountyValidityNote, [CountyValidityNote]) END,
        [IsArmsLength] = CASE WHEN @IsArmsLength_Clear = 1 THEN NULL ELSE ISNULL(@IsArmsLength, [IsArmsLength]) END,
        [VerificationNote] = CASE WHEN @VerificationNote_Clear = 1 THEN NULL ELSE ISNULL(@VerificationNote, [VerificationNote]) END,
        [BuildingSqFt] = CASE WHEN @BuildingSqFt_Clear = 1 THEN NULL ELSE ISNULL(@BuildingSqFt, [BuildingSqFt]) END,
        [UnitCount] = CASE WHEN @UnitCount_Clear = 1 THEN NULL ELSE ISNULL(@UnitCount, [UnitCount]) END,
        [Acres] = CASE WHEN @Acres_Clear = 1 THEN NULL ELSE ISNULL(@Acres, [Acres]) END,
        [YearBuilt] = CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, [YearBuilt]) END,
        [ConditionGrade] = CASE WHEN @ConditionGrade_Clear = 1 THEN NULL ELSE ISNULL(@ConditionGrade, [ConditionGrade]) END,
        [PricePerSqFt] = CASE WHEN @PricePerSqFt_Clear = 1 THEN NULL ELSE ISNULL(@PricePerSqFt, [PricePerSqFt]) END,
        [PricePerUnit] = CASE WHEN @PricePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@PricePerUnit, [PricePerUnit]) END,
        [PricePerAcre] = CASE WHEN @PricePerAcre_Clear = 1 THEN NULL ELSE ISNULL(@PricePerAcre, [PricePerAcre]) END,
        [Notes] = CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, [Notes]) END,
        [TransactionKind] = ISNULL(@TransactionKind, [TransactionKind]),
        [AssessedValueAtSale] = CASE WHEN @AssessedValueAtSale_Clear = 1 THEN NULL ELSE ISNULL(@AssessedValueAtSale, [AssessedValueAtSale]) END,
        [AssessedYearAtSale] = CASE WHEN @AssessedYearAtSale_Clear = 1 THEN NULL ELSE ISNULL(@AssessedYearAtSale, [AssessedYearAtSale]) END,
        [SaleToAssessedRatio] = CASE WHEN @SaleToAssessedRatio_Clear = 1 THEN NULL ELSE ISNULL(@SaleToAssessedRatio, [SaleToAssessedRatio]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwSaleTransactions] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwSaleTransactions]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateSaleTransaction] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the SaleTransaction table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateSaleTransaction]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateSaleTransaction];
GO
CREATE TRIGGER [indiana_tax].trgUpdateSaleTransaction
ON [indiana_tax].[SaleTransaction]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[SaleTransaction]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[SaleTransaction] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Sale Transactions */

GRANT EXECUTE ON [indiana_tax].[spUpdateSaleTransaction] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Sale Transactions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Sale Transactions
-- Item: spDeleteSaleTransaction
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR SaleTransaction
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteSaleTransaction]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteSaleTransaction];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteSaleTransaction]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[SaleTransaction]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteSaleTransaction] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Sale Transactions */

GRANT EXECUTE ON [indiana_tax].[spDeleteSaleTransaction] TO [cdp_Developer], [cdp_Integration];

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '022D5736-0DB1-43E5-BF7A-6A47C3B70EC7'
               AND AutoUpdateDefaultInView = 1;

/* Set categories for 37 fields */

-- UPDATE Entity Field Category Info Sale Transactions.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5214E384-99C0-4387-B896-3BBE2B36D4F5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Source 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9E530A3E-9D96-40CA-A606-BCB2082667FE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6EC18D31-4C48-4C0A-987D-1B115C18313F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '77C90347-F090-40F8-B074-F766A8DFBD8C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.SaleDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B6C19E00-19CF-47E6-BB13-B631DF3CFFDE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.SalePrice 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FAA95978-33D7-4A5B-9CFA-197D5D95EC08' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.DeedOrSaleType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2004C63A-1927-4294-86BF-CAB856FAFED2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.TransactionKind 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transaction Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '022D5736-0DB1-43E5-BF7A-6A47C3B70EC7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.CountyNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '59789D1D-97C9-42E9-8BE2-70B936BC27E5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.SitusAddress 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoAddress',
   CodeType = NULL
WHERE 
   ID = '7DCCD10E-F51E-4086-B680-7A1712303817' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.City 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoCity',
   CodeType = NULL
WHERE 
   ID = '25E64B45-6F9B-4FE9-AFFF-E5223277914D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Submarket 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1012CCB9-6F3A-416A-A0D1-CF957CA48BFD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.${flyway:defaultSchema}_Latitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   DisplayName = 'Latitude',
   ExtendedType = 'GeoLatitude',
   CodeType = NULL
WHERE 
   ID = '87CEDF5E-5C21-45FA-B0AE-2A8782156EEC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.${flyway:defaultSchema}_Longitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   DisplayName = 'Longitude',
   ExtendedType = 'GeoLongitude',
   CodeType = NULL
WHERE 
   ID = 'EF9027F9-471B-43EA-A13F-F0C23BA40F7E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.PropertyClassCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = '7895B1D9-DF3A-445C-931D-5C9699871A05' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.PropertyTypeGroup 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '906A4D33-759A-4C4E-A042-A72C5186F2CE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Grantor 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C780F843-1BF9-4EB8-BCCC-57595FA3BD34' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Grantee 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8620912C-2F00-41C1-BB5A-30EC5AD0323B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.BuildingSqFt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8E57DCC6-DFB3-4879-95CD-732392B41D6B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.UnitCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6BB5005D-F3D6-4839-92D8-17DF6E8B8277' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Acres 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FFB307EC-AA53-4E55-9795-205A7E2124D7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.YearBuilt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E5D0CFC5-A822-43FD-84AA-C3608F921946' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.ConditionGrade 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A19B219C-D64F-42F6-A704-0BD19A8F83FB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.PricePerSqFt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '12EE98B6-FD2B-4782-A846-54AF3F2CD390' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.PricePerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3BCBE1CE-5D00-49A2-A170-1CEC52D9C72A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.PricePerAcre 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0E2FF6BB-673E-490E-BC79-03D4D4B9FFB1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.CountyValidForTrending 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'County Valid for Trending',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '420CF861-C698-4D4D-A270-898ECBC3FDD5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.CountyValidityNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '54091325-8F36-4A63-A23F-4DA5C86D33A2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.IsArmsLength 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4E65CD84-E4B4-485D-9A2E-7ACEBE3AB03B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.VerificationNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C0B85706-7DC3-4C40-8F09-6426B3CA7341' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.AssessedValueAtSale 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation and Assessment',
   GeneratedFormSection = 'Category',
   DisplayName = 'Assessed Value at Sale',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DAFF00B3-8A1E-4709-AC16-4919B1838780' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.AssessedYearAtSale 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation and Assessment',
   GeneratedFormSection = 'Category',
   DisplayName = 'Assessed Year at Sale',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '631189B8-F099-4A74-BADB-7C5504D006A9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.SaleToAssessedRatio 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation and Assessment',
   GeneratedFormSection = 'Category',
   DisplayName = 'Sale to Assessed Ratio',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B57C5BBC-73ED-46C3-815A-C2DCAF397542' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Notes 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '01109D71-7B3A-47D9-9FDB-823156274F50' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '406CE4F1-1206-4D76-A9A9-6A88A239D4B5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4E96F195-4DB3-466E-AF78-A59B7036E9C5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C26BDD32-145E-4084-A8C9-C7DCD7DECDE2' AND AutoUpdateCategory = 1;

/* Update FieldCategoryInfo setting for entity */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Valuation and Assessment":{"icon":"fa fa-chart-line","description":"Assessed property value and computed sale-to-assessed ratios for market analysis"}}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND [Name] = 'FieldCategoryInfo';

/* Update FieldCategoryIcons setting (legacy) */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Valuation and Assessment":"fa fa-chart-line"}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND [Name] = 'FieldCategoryIcons';

