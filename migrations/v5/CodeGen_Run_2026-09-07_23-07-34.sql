/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3173f37c-0955-4844-9f2c-e1cebf227820' OR (EntityID = '57B1433E-F36B-1410-8D36-00F6C896F66E' AND Name = 'OwnershipStructure')) BEGIN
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
            '3173f37c-0955-4844-9f2c-e1cebf227820',
            '57B1433E-F36B-1410-8D36-00F6C896F66E', -- Entity: Store Analysis
            100061,
            'OwnershipStructure',
            'Ownership Structure',
            NULL,
            'nvarchar',
            60,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '65e279b9-5adb-429f-a1b3-78e6b9636d9e' OR (EntityID = '264D8245-EDFE-4635-8E69-2FA450171711' AND Name = 'OwnershipStructure')) BEGIN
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
            '65e279b9-5adb-429f-a1b3-78e6b9636d9e',
            '264D8245-EDFE-4635-8E69-2FA450171711', -- Entity: Stores
            100076,
            'OwnershipStructure',
            'Ownership Structure',
            'Heuristic inference of whether this store appears owner-occupied or leased/investor-held, derived by comparing the county''s assessed owner name against the store''s brand name (''likely owner-occupied'' / ''likely leased/investor''), or ''mixed'' when a multi-parcel store''s parcels disagree. This is an ownership-structure heuristic only -- it is NOT an occupancy or dark-store (vacant/operating) indicator, and no vacancy data feeds it.',
            'nvarchar',
            60,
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

/* SQL text to remove fields from entity Store Analysis */
DELETE FROM [${flyway:defaultSchema}].[EntityField] WHERE ID IN ('5F77F810-7F7B-4808-AD2F-CAC03ECED6E6');

/* SQL text to update virtual entity field OwnershipStructure for entity Store Analysis */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=14,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=60,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = '3173F37C-0955-4844-9F2C-E1CEBF227820';

/* SQL text to update virtual entity updated date for Store Analysis */
UPDATE [${flyway:defaultSchema}].[Entity] SET [__mj_UpdatedAt]=GETUTCDATE() WHERE ID='57B1433E-F36B-1410-8D36-00F6C896F66E';

/* Base View Permissions SQL for Store Analysis */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Store Analysis
-- Item: Permissions for vwStoreAnalysis
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [big_box_retail].[vwStoreAnalysis] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Index for Foreign Keys for Store */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Stores
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------;

/* Base View SQL for Stores */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Stores
-- Item: vwStores
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Stores
-----               SCHEMA:      big_box_retail
-----               BASE TABLE:  Store
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[vwStores]', 'V') IS NOT NULL
    DROP VIEW [big_box_retail].[vwStores];
GO

CREATE VIEW [big_box_retail].[vwStores]
AS
SELECT
    s.*,    [s].[Latitude] AS [${flyway:defaultSchema}_Latitude],
    [s].[Longitude] AS [${flyway:defaultSchema}_Longitude]
FROM
    [big_box_retail].[Store] AS s
GO
GRANT SELECT ON [big_box_retail].[vwStores] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Stores */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Stores
-- Item: Permissions for vwStores
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [big_box_retail].[vwStores] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Stores */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Stores
-- Item: spCreateStore
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR Store
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spCreateStore]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spCreateStore];
GO

CREATE PROCEDURE [big_box_retail].[spCreateStore]
    @ID uniqueidentifier = NULL,
    @Brand nvarchar(100),
    @StoreName_Clear bit = 0,
    @StoreName nvarchar(200) = NULL,
    @Address nvarchar(200),
    @City nvarchar(100),
    @State nchar(2) = NULL,
    @ZIP_Clear bit = 0,
    @ZIP nvarchar(10) = NULL,
    @County_Clear bit = 0,
    @County nvarchar(50) = NULL,
    @Latitude_Clear bit = 0,
    @Latitude decimal(9, 6) = NULL,
    @Longitude_Clear bit = 0,
    @Longitude decimal(9, 6) = NULL,
    @LocatorSource_Clear bit = 0,
    @LocatorSource nvarchar(30) = NULL,
    @MatchMethod_Clear bit = 0,
    @MatchMethod nvarchar(30) = NULL,
    @ParcelCount int = NULL,
    @Parcels_Clear bit = 0,
    @Parcels nvarchar(MAX) = NULL,
    @TotalBuildingSqFt_Clear bit = 0,
    @TotalBuildingSqFt int = NULL,
    @MaxBuildingSqFt_Clear bit = 0,
    @MaxBuildingSqFt int = NULL,
    @TotalAssessedValue_Clear bit = 0,
    @TotalAssessedValue money = NULL,
    @Tenure_Clear bit = 0,
    @Tenure nvarchar(30) = NULL,
    @OwnerName_Clear bit = 0,
    @OwnerName nvarchar(200) = NULL,
    @AppealCount int = NULL,
    @LastAppealYear_Clear bit = 0,
    @LastAppealYear smallint = NULL,
    @TaxReps_Clear bit = 0,
    @TaxReps nvarchar(300) = NULL,
    @SourceFile nvarchar(300),
    @ImportedAt datetimeoffset,
    @Acres_Clear bit = 0,
    @Acres decimal(10, 2) = NULL,
    @YearBuilt_Clear bit = 0,
    @YearBuilt int = NULL,
    @EffectiveYear_Clear bit = 0,
    @EffectiveYear int = NULL,
    @OwnerNameAssessed_Clear bit = 0,
    @OwnerNameAssessed nvarchar(200) = NULL,
    @TaxpayerName_Clear bit = 0,
    @TaxpayerName nvarchar(200) = NULL,
    @AttributionTier_Clear bit = 0,
    @AttributionTier nvarchar(20) = NULL,
    @UniformityEligible_Clear bit = 0,
    @UniformityEligible bit = NULL,
    @EconomicUnitReview_Clear bit = 0,
    @EconomicUnitReview bit = NULL,
    @SiblingVacantAcres_Clear bit = 0,
    @SiblingVacantAcres decimal(10, 2) = NULL,
    @OwnershipStructure_Clear bit = 0,
    @OwnershipStructure nvarchar(30) = NULL,
    @IsPrimaryRow_Clear bit = 0,
    @IsPrimaryRow bit = NULL,
    @DuplicateOf_Clear bit = 0,
    @DuplicateOf nvarchar(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [big_box_retail].[Store]
            (
                [ID],
                [Brand],
                [StoreName],
                [Address],
                [City],
                [State],
                [ZIP],
                [County],
                [Latitude],
                [Longitude],
                [LocatorSource],
                [MatchMethod],
                [ParcelCount],
                [Parcels],
                [TotalBuildingSqFt],
                [MaxBuildingSqFt],
                [TotalAssessedValue],
                [Tenure],
                [OwnerName],
                [AppealCount],
                [LastAppealYear],
                [TaxReps],
                [SourceFile],
                [ImportedAt],
                [Acres],
                [YearBuilt],
                [EffectiveYear],
                [OwnerNameAssessed],
                [TaxpayerName],
                [AttributionTier],
                [UniformityEligible],
                [EconomicUnitReview],
                [SiblingVacantAcres],
                [OwnershipStructure],
                [IsPrimaryRow],
                [DuplicateOf]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @Brand,
                CASE WHEN @StoreName_Clear = 1 THEN NULL ELSE ISNULL(@StoreName, NULL) END,
                @Address,
                @City,
                ISNULL(@State, 'IN'),
                CASE WHEN @ZIP_Clear = 1 THEN NULL ELSE ISNULL(@ZIP, NULL) END,
                CASE WHEN @County_Clear = 1 THEN NULL ELSE ISNULL(@County, NULL) END,
                CASE WHEN @Latitude_Clear = 1 THEN NULL ELSE ISNULL(@Latitude, NULL) END,
                CASE WHEN @Longitude_Clear = 1 THEN NULL ELSE ISNULL(@Longitude, NULL) END,
                CASE WHEN @LocatorSource_Clear = 1 THEN NULL ELSE ISNULL(@LocatorSource, NULL) END,
                CASE WHEN @MatchMethod_Clear = 1 THEN NULL ELSE ISNULL(@MatchMethod, NULL) END,
                ISNULL(@ParcelCount, 0),
                CASE WHEN @Parcels_Clear = 1 THEN NULL ELSE ISNULL(@Parcels, NULL) END,
                CASE WHEN @TotalBuildingSqFt_Clear = 1 THEN NULL ELSE ISNULL(@TotalBuildingSqFt, NULL) END,
                CASE WHEN @MaxBuildingSqFt_Clear = 1 THEN NULL ELSE ISNULL(@MaxBuildingSqFt, NULL) END,
                CASE WHEN @TotalAssessedValue_Clear = 1 THEN NULL ELSE ISNULL(@TotalAssessedValue, NULL) END,
                CASE WHEN @Tenure_Clear = 1 THEN NULL ELSE ISNULL(@Tenure, NULL) END,
                CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, NULL) END,
                ISNULL(@AppealCount, 0),
                CASE WHEN @LastAppealYear_Clear = 1 THEN NULL ELSE ISNULL(@LastAppealYear, NULL) END,
                CASE WHEN @TaxReps_Clear = 1 THEN NULL ELSE ISNULL(@TaxReps, NULL) END,
                @SourceFile,
                @ImportedAt,
                CASE WHEN @Acres_Clear = 1 THEN NULL ELSE ISNULL(@Acres, NULL) END,
                CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, NULL) END,
                CASE WHEN @EffectiveYear_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveYear, NULL) END,
                CASE WHEN @OwnerNameAssessed_Clear = 1 THEN NULL ELSE ISNULL(@OwnerNameAssessed, NULL) END,
                CASE WHEN @TaxpayerName_Clear = 1 THEN NULL ELSE ISNULL(@TaxpayerName, NULL) END,
                CASE WHEN @AttributionTier_Clear = 1 THEN NULL ELSE ISNULL(@AttributionTier, NULL) END,
                CASE WHEN @UniformityEligible_Clear = 1 THEN NULL ELSE ISNULL(@UniformityEligible, NULL) END,
                CASE WHEN @EconomicUnitReview_Clear = 1 THEN NULL ELSE ISNULL(@EconomicUnitReview, NULL) END,
                CASE WHEN @SiblingVacantAcres_Clear = 1 THEN NULL ELSE ISNULL(@SiblingVacantAcres, NULL) END,
                CASE WHEN @OwnershipStructure_Clear = 1 THEN NULL ELSE ISNULL(@OwnershipStructure, NULL) END,
                CASE WHEN @IsPrimaryRow_Clear = 1 THEN NULL ELSE ISNULL(@IsPrimaryRow, NULL) END,
                CASE WHEN @DuplicateOf_Clear = 1 THEN NULL ELSE ISNULL(@DuplicateOf, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [big_box_retail].[Store]
            (
                [Brand],
                [StoreName],
                [Address],
                [City],
                [State],
                [ZIP],
                [County],
                [Latitude],
                [Longitude],
                [LocatorSource],
                [MatchMethod],
                [ParcelCount],
                [Parcels],
                [TotalBuildingSqFt],
                [MaxBuildingSqFt],
                [TotalAssessedValue],
                [Tenure],
                [OwnerName],
                [AppealCount],
                [LastAppealYear],
                [TaxReps],
                [SourceFile],
                [ImportedAt],
                [Acres],
                [YearBuilt],
                [EffectiveYear],
                [OwnerNameAssessed],
                [TaxpayerName],
                [AttributionTier],
                [UniformityEligible],
                [EconomicUnitReview],
                [SiblingVacantAcres],
                [OwnershipStructure],
                [IsPrimaryRow],
                [DuplicateOf]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @Brand,
                CASE WHEN @StoreName_Clear = 1 THEN NULL ELSE ISNULL(@StoreName, NULL) END,
                @Address,
                @City,
                ISNULL(@State, 'IN'),
                CASE WHEN @ZIP_Clear = 1 THEN NULL ELSE ISNULL(@ZIP, NULL) END,
                CASE WHEN @County_Clear = 1 THEN NULL ELSE ISNULL(@County, NULL) END,
                CASE WHEN @Latitude_Clear = 1 THEN NULL ELSE ISNULL(@Latitude, NULL) END,
                CASE WHEN @Longitude_Clear = 1 THEN NULL ELSE ISNULL(@Longitude, NULL) END,
                CASE WHEN @LocatorSource_Clear = 1 THEN NULL ELSE ISNULL(@LocatorSource, NULL) END,
                CASE WHEN @MatchMethod_Clear = 1 THEN NULL ELSE ISNULL(@MatchMethod, NULL) END,
                ISNULL(@ParcelCount, 0),
                CASE WHEN @Parcels_Clear = 1 THEN NULL ELSE ISNULL(@Parcels, NULL) END,
                CASE WHEN @TotalBuildingSqFt_Clear = 1 THEN NULL ELSE ISNULL(@TotalBuildingSqFt, NULL) END,
                CASE WHEN @MaxBuildingSqFt_Clear = 1 THEN NULL ELSE ISNULL(@MaxBuildingSqFt, NULL) END,
                CASE WHEN @TotalAssessedValue_Clear = 1 THEN NULL ELSE ISNULL(@TotalAssessedValue, NULL) END,
                CASE WHEN @Tenure_Clear = 1 THEN NULL ELSE ISNULL(@Tenure, NULL) END,
                CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, NULL) END,
                ISNULL(@AppealCount, 0),
                CASE WHEN @LastAppealYear_Clear = 1 THEN NULL ELSE ISNULL(@LastAppealYear, NULL) END,
                CASE WHEN @TaxReps_Clear = 1 THEN NULL ELSE ISNULL(@TaxReps, NULL) END,
                @SourceFile,
                @ImportedAt,
                CASE WHEN @Acres_Clear = 1 THEN NULL ELSE ISNULL(@Acres, NULL) END,
                CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, NULL) END,
                CASE WHEN @EffectiveYear_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveYear, NULL) END,
                CASE WHEN @OwnerNameAssessed_Clear = 1 THEN NULL ELSE ISNULL(@OwnerNameAssessed, NULL) END,
                CASE WHEN @TaxpayerName_Clear = 1 THEN NULL ELSE ISNULL(@TaxpayerName, NULL) END,
                CASE WHEN @AttributionTier_Clear = 1 THEN NULL ELSE ISNULL(@AttributionTier, NULL) END,
                CASE WHEN @UniformityEligible_Clear = 1 THEN NULL ELSE ISNULL(@UniformityEligible, NULL) END,
                CASE WHEN @EconomicUnitReview_Clear = 1 THEN NULL ELSE ISNULL(@EconomicUnitReview, NULL) END,
                CASE WHEN @SiblingVacantAcres_Clear = 1 THEN NULL ELSE ISNULL(@SiblingVacantAcres, NULL) END,
                CASE WHEN @OwnershipStructure_Clear = 1 THEN NULL ELSE ISNULL(@OwnershipStructure, NULL) END,
                CASE WHEN @IsPrimaryRow_Clear = 1 THEN NULL ELSE ISNULL(@IsPrimaryRow, NULL) END,
                CASE WHEN @DuplicateOf_Clear = 1 THEN NULL ELSE ISNULL(@DuplicateOf, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [big_box_retail].[vwStores] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [big_box_retail].[spCreateStore] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Stores */

GRANT EXECUTE ON [big_box_retail].[spCreateStore] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Stores */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Stores
-- Item: spUpdateStore
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR Store
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spUpdateStore]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spUpdateStore];
GO

CREATE PROCEDURE [big_box_retail].[spUpdateStore]
    @ID uniqueidentifier,
    @Brand nvarchar(100) = NULL,
    @StoreName_Clear bit = 0,
    @StoreName nvarchar(200) = NULL,
    @Address nvarchar(200) = NULL,
    @City nvarchar(100) = NULL,
    @State nchar(2) = NULL,
    @ZIP_Clear bit = 0,
    @ZIP nvarchar(10) = NULL,
    @County_Clear bit = 0,
    @County nvarchar(50) = NULL,
    @Latitude_Clear bit = 0,
    @Latitude decimal(9, 6) = NULL,
    @Longitude_Clear bit = 0,
    @Longitude decimal(9, 6) = NULL,
    @LocatorSource_Clear bit = 0,
    @LocatorSource nvarchar(30) = NULL,
    @MatchMethod_Clear bit = 0,
    @MatchMethod nvarchar(30) = NULL,
    @ParcelCount int = NULL,
    @Parcels_Clear bit = 0,
    @Parcels nvarchar(MAX) = NULL,
    @TotalBuildingSqFt_Clear bit = 0,
    @TotalBuildingSqFt int = NULL,
    @MaxBuildingSqFt_Clear bit = 0,
    @MaxBuildingSqFt int = NULL,
    @TotalAssessedValue_Clear bit = 0,
    @TotalAssessedValue money = NULL,
    @Tenure_Clear bit = 0,
    @Tenure nvarchar(30) = NULL,
    @OwnerName_Clear bit = 0,
    @OwnerName nvarchar(200) = NULL,
    @AppealCount int = NULL,
    @LastAppealYear_Clear bit = 0,
    @LastAppealYear smallint = NULL,
    @TaxReps_Clear bit = 0,
    @TaxReps nvarchar(300) = NULL,
    @SourceFile nvarchar(300) = NULL,
    @ImportedAt datetimeoffset = NULL,
    @Acres_Clear bit = 0,
    @Acres decimal(10, 2) = NULL,
    @YearBuilt_Clear bit = 0,
    @YearBuilt int = NULL,
    @EffectiveYear_Clear bit = 0,
    @EffectiveYear int = NULL,
    @OwnerNameAssessed_Clear bit = 0,
    @OwnerNameAssessed nvarchar(200) = NULL,
    @TaxpayerName_Clear bit = 0,
    @TaxpayerName nvarchar(200) = NULL,
    @AttributionTier_Clear bit = 0,
    @AttributionTier nvarchar(20) = NULL,
    @UniformityEligible_Clear bit = 0,
    @UniformityEligible bit = NULL,
    @EconomicUnitReview_Clear bit = 0,
    @EconomicUnitReview bit = NULL,
    @SiblingVacantAcres_Clear bit = 0,
    @SiblingVacantAcres decimal(10, 2) = NULL,
    @OwnershipStructure_Clear bit = 0,
    @OwnershipStructure nvarchar(30) = NULL,
    @IsPrimaryRow_Clear bit = 0,
    @IsPrimaryRow bit = NULL,
    @DuplicateOf_Clear bit = 0,
    @DuplicateOf nvarchar(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [big_box_retail].[Store]
    SET
        [Brand] = ISNULL(@Brand, [Brand]),
        [StoreName] = CASE WHEN @StoreName_Clear = 1 THEN NULL ELSE ISNULL(@StoreName, [StoreName]) END,
        [Address] = ISNULL(@Address, [Address]),
        [City] = ISNULL(@City, [City]),
        [State] = ISNULL(@State, [State]),
        [ZIP] = CASE WHEN @ZIP_Clear = 1 THEN NULL ELSE ISNULL(@ZIP, [ZIP]) END,
        [County] = CASE WHEN @County_Clear = 1 THEN NULL ELSE ISNULL(@County, [County]) END,
        [Latitude] = CASE WHEN @Latitude_Clear = 1 THEN NULL ELSE ISNULL(@Latitude, [Latitude]) END,
        [Longitude] = CASE WHEN @Longitude_Clear = 1 THEN NULL ELSE ISNULL(@Longitude, [Longitude]) END,
        [LocatorSource] = CASE WHEN @LocatorSource_Clear = 1 THEN NULL ELSE ISNULL(@LocatorSource, [LocatorSource]) END,
        [MatchMethod] = CASE WHEN @MatchMethod_Clear = 1 THEN NULL ELSE ISNULL(@MatchMethod, [MatchMethod]) END,
        [ParcelCount] = ISNULL(@ParcelCount, [ParcelCount]),
        [Parcels] = CASE WHEN @Parcels_Clear = 1 THEN NULL ELSE ISNULL(@Parcels, [Parcels]) END,
        [TotalBuildingSqFt] = CASE WHEN @TotalBuildingSqFt_Clear = 1 THEN NULL ELSE ISNULL(@TotalBuildingSqFt, [TotalBuildingSqFt]) END,
        [MaxBuildingSqFt] = CASE WHEN @MaxBuildingSqFt_Clear = 1 THEN NULL ELSE ISNULL(@MaxBuildingSqFt, [MaxBuildingSqFt]) END,
        [TotalAssessedValue] = CASE WHEN @TotalAssessedValue_Clear = 1 THEN NULL ELSE ISNULL(@TotalAssessedValue, [TotalAssessedValue]) END,
        [Tenure] = CASE WHEN @Tenure_Clear = 1 THEN NULL ELSE ISNULL(@Tenure, [Tenure]) END,
        [OwnerName] = CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, [OwnerName]) END,
        [AppealCount] = ISNULL(@AppealCount, [AppealCount]),
        [LastAppealYear] = CASE WHEN @LastAppealYear_Clear = 1 THEN NULL ELSE ISNULL(@LastAppealYear, [LastAppealYear]) END,
        [TaxReps] = CASE WHEN @TaxReps_Clear = 1 THEN NULL ELSE ISNULL(@TaxReps, [TaxReps]) END,
        [SourceFile] = ISNULL(@SourceFile, [SourceFile]),
        [ImportedAt] = ISNULL(@ImportedAt, [ImportedAt]),
        [Acres] = CASE WHEN @Acres_Clear = 1 THEN NULL ELSE ISNULL(@Acres, [Acres]) END,
        [YearBuilt] = CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, [YearBuilt]) END,
        [EffectiveYear] = CASE WHEN @EffectiveYear_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveYear, [EffectiveYear]) END,
        [OwnerNameAssessed] = CASE WHEN @OwnerNameAssessed_Clear = 1 THEN NULL ELSE ISNULL(@OwnerNameAssessed, [OwnerNameAssessed]) END,
        [TaxpayerName] = CASE WHEN @TaxpayerName_Clear = 1 THEN NULL ELSE ISNULL(@TaxpayerName, [TaxpayerName]) END,
        [AttributionTier] = CASE WHEN @AttributionTier_Clear = 1 THEN NULL ELSE ISNULL(@AttributionTier, [AttributionTier]) END,
        [UniformityEligible] = CASE WHEN @UniformityEligible_Clear = 1 THEN NULL ELSE ISNULL(@UniformityEligible, [UniformityEligible]) END,
        [EconomicUnitReview] = CASE WHEN @EconomicUnitReview_Clear = 1 THEN NULL ELSE ISNULL(@EconomicUnitReview, [EconomicUnitReview]) END,
        [SiblingVacantAcres] = CASE WHEN @SiblingVacantAcres_Clear = 1 THEN NULL ELSE ISNULL(@SiblingVacantAcres, [SiblingVacantAcres]) END,
        [OwnershipStructure] = CASE WHEN @OwnershipStructure_Clear = 1 THEN NULL ELSE ISNULL(@OwnershipStructure, [OwnershipStructure]) END,
        [IsPrimaryRow] = CASE WHEN @IsPrimaryRow_Clear = 1 THEN NULL ELSE ISNULL(@IsPrimaryRow, [IsPrimaryRow]) END,
        [DuplicateOf] = CASE WHEN @DuplicateOf_Clear = 1 THEN NULL ELSE ISNULL(@DuplicateOf, [DuplicateOf]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [big_box_retail].[vwStores] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [big_box_retail].[vwStores]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [big_box_retail].[spUpdateStore] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the Store table
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[trgUpdateStore]', 'TR') IS NOT NULL
    DROP TRIGGER [big_box_retail].[trgUpdateStore];
GO
CREATE TRIGGER [big_box_retail].trgUpdateStore
ON [big_box_retail].[Store]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [big_box_retail].[Store]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [big_box_retail].[Store] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Stores */

GRANT EXECUTE ON [big_box_retail].[spUpdateStore] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Stores */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Stores
-- Item: spDeleteStore
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR Store
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spDeleteStore]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spDeleteStore];
GO

CREATE PROCEDURE [big_box_retail].[spDeleteStore]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [big_box_retail].[Store]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [big_box_retail].[spDeleteStore] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Stores */

GRANT EXECUTE ON [big_box_retail].[spDeleteStore] TO [cdp_Developer], [cdp_Integration];

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '6F39A407-417A-43C0-9A3A-0970021C0312'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '92968C6A-323F-4B27-BED8-617928565A29'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '6F39A407-417A-43C0-9A3A-0970021C0312'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '92968C6A-323F-4B27-BED8-617928565A29'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 40 fields */

-- UPDATE Entity Field Category Info Stores.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E2514348-2208-45B6-B131-C58E590029A9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.Brand 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BF5F4130-6681-4D61-B1C7-E60C6C8163DD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.StoreName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6806E7EF-36A0-418A-AE77-30B9C8D016D5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.Address 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoAddress',
   CodeType = NULL
WHERE 
   ID = '8E4FAF84-0193-4A1A-BD84-CFD23166D25D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.City 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoCity',
   CodeType = NULL
WHERE 
   ID = '419AB9BC-176A-47AC-8B21-AA1D0ED2F252' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.State 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoStateProvince',
   CodeType = NULL
WHERE 
   ID = 'C2C1C206-7D8A-4576-949D-04C437961283' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.ZIP 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoPostalCode',
   CodeType = NULL
WHERE 
   ID = '1D7B7956-D6B9-45F6-9DF5-77F21642A930' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.County 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3F39D6D5-8A05-47C6-8BDA-177838BC3992' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.Latitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoLatitude',
   CodeType = NULL
WHERE 
   ID = 'F3436826-5A7D-4B38-918A-D8B34B816FE9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.Longitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoLongitude',
   CodeType = NULL
WHERE 
   ID = '29FDDF2E-33E5-484D-B4FA-7B7D5517A141' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.LocatorSource 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '11CC3D83-0A9F-4C5A-91E6-61B726FB0E42' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.MatchMethod 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0CACF088-AAF6-486E-B7DE-C1BD6353B1B0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.ParcelCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '31EE6924-3E68-495C-85A1-CC50F04329B2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.Parcels 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DAE58029-0747-4775-A6CB-117164E654D1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.TotalBuildingSqFt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Total Building Square Feet',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5BA83891-F091-4DA5-8049-CDAE355E6E2B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.MaxBuildingSqFt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Max Building Square Feet',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '886C326D-24AE-4FF5-A148-F48B1C67F759' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.TotalAssessedValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '47D5FC3A-CCF3-455C-A3AB-57F40AF4C7DC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.Acres 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5743DE80-E504-464F-B64F-8BABD0FC7F7C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.SiblingVacantAcres 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '05F300BA-5286-465D-814B-7AC98E36F40F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.Tenure 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '28A90937-213B-40DD-9A54-A8591DA2E148' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.OwnerName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6F39A407-417A-43C0-9A3A-0970021C0312' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.OwnerNameAssessed 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Owner Name Assessed',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'EC64F7B3-5392-4BF6-9170-EE235ACBB46F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.TaxpayerName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '92968C6A-323F-4B27-BED8-617928565A29' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.AttributionTier 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8F169CE2-9B7A-44C8-89C5-339774284A76' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.OwnershipStructure 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Ownership Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '65E279B9-5ADB-429F-A1B3-78E6B9636D9E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.AppealCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7E98B857-D01B-47F1-A6B1-21066634A1CC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.LastAppealYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '759AE164-DCA1-49FF-908C-64D0B789A40E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.TaxReps 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0269BAED-3B32-43E8-8F30-C0809C2457D6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.YearBuilt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A0EAB4ED-0043-4DF4-82BA-3E9855D6309D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.EffectiveYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '35F26467-069E-44CC-A192-B6A8531570C1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.UniformityEligible 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4635FD8E-6F43-48A7-9F88-F9F76EC7A06B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.EconomicUnitReview 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Economic Unit Review',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DD23F41E-D0A8-4A62-8919-20FA329963E1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.IsPrimaryRow 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '20241F1D-6325-4B91-87BF-845B319C2DE6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.DuplicateOf 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C21921F1-8B4A-4D9B-B46D-14ED2133DA6D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.SourceFile 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '933EE62E-92A1-4344-82D8-2C5CE8500853' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.ImportedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7DB2753F-568A-4A2E-A150-8FFFEB6A4B6D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5D2920E5-AAA0-4660-993A-1F1CDF73D326' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5F862A2A-9200-416E-A1F8-C65213EC9F1D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.${flyway:defaultSchema}_Latitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Latitude (System)',
   ExtendedType = 'GeoLatitude',
   CodeType = NULL
WHERE 
   ID = '3C8FBAA8-754D-4A67-A382-A6267FEF2A03' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.${flyway:defaultSchema}_Longitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Longitude (System)',
   ExtendedType = 'GeoLongitude',
   CodeType = NULL
WHERE 
   ID = '269B4D6D-E9EE-444E-8E3F-A70CD5B3E809' AND AutoUpdateCategory = 1;

