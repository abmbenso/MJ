/* SQL text to insert 3 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '79a1beaf-cb02-4d70-8b92-b6d09c244094' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'LowestSupportedValue')) BEGIN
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
            '79a1beaf-cb02-4d70-8b92-b6d09c244094',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100061,
            'LowestSupportedValue',
            'Lowest Supported Value',
            'The aggressive floor -- MIN of the approach indications (Sales / Income / CostProxy) that fall within the sanity band [0.5, 1.2] x current AV. The lowest credible opinion of value.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '15fa1232-63ad-4e58-8f31-05edc41b2e04' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'SupportingApproachCount')) BEGIN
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
            '15fa1232-63ad-4e58-8f31-05edc41b2e04',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100062,
            'SupportingApproachCount',
            'Supporting Approach Count',
            'How many approaches independently indicate a value below the current AV (and in band). >= 2 means redundant support for a reduction -- the recommended ask is then pitched at the higher of the low values.',
            'tinyint',
            1,
            3,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8716c875-98e5-4169-affa-6f5193bd4346' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'MaxEstimatedTaxSavings')) BEGIN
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
            '8716c875-98e5-4169-affa-6f5193bd4346',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100063,
            'MaxEstimatedTaxSavings',
            'Max Estimated Tax Savings',
            'Estimated annual tax saving if LowestSupportedValue is achieved. EstimatedTaxSavings is the saving at the recommended ask (ReconciledTargetValue); this is the saving at the floor.',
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

/* SQL text to delete entity field value ID 08C601C6-D889-4EAE-9918-9E575BFDDFC1 */
DELETE FROM [${flyway:defaultSchema}].[EntityFieldValue] WHERE ID='08C601C6-D889-4EAE-9918-9E575BFDDFC1';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=1 WHERE ID='2A86B253-34BB-4986-A46A-396E8F2EAB17';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=2 WHERE ID='016EF6EA-B2CE-4394-8964-3D680E868241';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=3 WHERE ID='B15B883C-9FF1-424C-AC44-6BB142A1848C';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=4 WHERE ID='89C04B9F-391B-4469-912C-6722FA9D590C';

/* Index for Foreign Keys for ValuationAnalysis */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Valuation Analysis
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table ValuationAnalysis
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ValuationAnalysis_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[ValuationAnalysis]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ValuationAnalysis_ParcelID ON [indiana_tax].[ValuationAnalysis] ([ParcelID]);

/* Base View SQL for Valuation Analysis */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Valuation Analysis
-- Item: vwValuationAnalysis
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Valuation Analysis
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  ValuationAnalysis
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwValuationAnalysis]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwValuationAnalysis];
GO

CREATE VIEW [indiana_tax].[vwValuationAnalysis]
AS
SELECT
    v.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel]
FROM
    [indiana_tax].[ValuationAnalysis] AS v
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [v].[ParcelID] = indianataxParcel_ParcelID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwValuationAnalysis] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Valuation Analysis */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Valuation Analysis
-- Item: Permissions for vwValuationAnalysis
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwValuationAnalysis] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Valuation Analysis */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Valuation Analysis
-- Item: spCreateValuationAnalysis
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR ValuationAnalysis
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateValuationAnalysis]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateValuationAnalysis];
GO

CREATE PROCEDURE [indiana_tax].[spCreateValuationAnalysis]
    @ID uniqueidentifier = NULL,
    @ParcelID uniqueidentifier,
    @AssessmentYear smallint,
    @MethodologyVersion nvarchar(30),
    @PropertyTypeGroup_Clear bit = 0,
    @PropertyTypeGroup nvarchar(30) = NULL,
    @CurrentTotalAV_Clear bit = 0,
    @CurrentTotalAV decimal(14, 2) = NULL,
    @SalesIndicatedValue_Clear bit = 0,
    @SalesIndicatedValue decimal(14, 2) = NULL,
    @SalesMethodNote_Clear bit = 0,
    @SalesMethodNote nvarchar(400) = NULL,
    @IncomeIndicatedValue_Clear bit = 0,
    @IncomeIndicatedValue decimal(14, 2) = NULL,
    @IncomeMethodNote_Clear bit = 0,
    @IncomeMethodNote nvarchar(400) = NULL,
    @CostProxyValue_Clear bit = 0,
    @CostProxyValue decimal(14, 2) = NULL,
    @CostProxyNote_Clear bit = 0,
    @CostProxyNote nvarchar(400) = NULL,
    @ReconciledTargetValue_Clear bit = 0,
    @ReconciledTargetValue decimal(14, 2) = NULL,
    @TargetValuePerUnit_Clear bit = 0,
    @TargetValuePerUnit decimal(14, 2) = NULL,
    @TargetValuePerSqFt_Clear bit = 0,
    @TargetValuePerSqFt decimal(12, 2) = NULL,
    @ControllingApproach_Clear bit = 0,
    @ControllingApproach nvarchar(16) = NULL,
    @ReconciliationRationale_Clear bit = 0,
    @ReconciliationRationale nvarchar(MAX) = NULL,
    @MaterialityPct_Clear bit = 0,
    @MaterialityPct decimal(7, 4) = NULL,
    @MaterialityThreshold decimal(7, 4) = NULL,
    @AppliedTaxRate_Clear bit = 0,
    @AppliedTaxRate decimal(8, 6) = NULL,
    @EstimatedTaxSavings_Clear bit = 0,
    @EstimatedTaxSavings decimal(14, 2) = NULL,
    @Recommendation_Clear bit = 0,
    @Recommendation nvarchar(12) = NULL,
    @ConfidenceTier_Clear bit = 0,
    @ConfidenceTier nvarchar(8) = NULL,
    @CompCount_Clear bit = 0,
    @CompCount int = NULL,
    @AnalystNote_Clear bit = 0,
    @AnalystNote nvarchar(MAX) = NULL,
    @GeneratedAt_Clear bit = 0,
    @GeneratedAt datetimeoffset = NULL,
    @LowestSupportedValue_Clear bit = 0,
    @LowestSupportedValue decimal(14, 2) = NULL,
    @SupportingApproachCount_Clear bit = 0,
    @SupportingApproachCount tinyint = NULL,
    @MaxEstimatedTaxSavings_Clear bit = 0,
    @MaxEstimatedTaxSavings decimal(14, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[ValuationAnalysis]
            (
                [ID],
                [ParcelID],
                [AssessmentYear],
                [MethodologyVersion],
                [PropertyTypeGroup],
                [CurrentTotalAV],
                [SalesIndicatedValue],
                [SalesMethodNote],
                [IncomeIndicatedValue],
                [IncomeMethodNote],
                [CostProxyValue],
                [CostProxyNote],
                [ReconciledTargetValue],
                [TargetValuePerUnit],
                [TargetValuePerSqFt],
                [ControllingApproach],
                [ReconciliationRationale],
                [MaterialityPct],
                [MaterialityThreshold],
                [AppliedTaxRate],
                [EstimatedTaxSavings],
                [Recommendation],
                [ConfidenceTier],
                [CompCount],
                [AnalystNote],
                [GeneratedAt],
                [LowestSupportedValue],
                [SupportingApproachCount],
                [MaxEstimatedTaxSavings]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ParcelID,
                @AssessmentYear,
                @MethodologyVersion,
                CASE WHEN @PropertyTypeGroup_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeGroup, NULL) END,
                CASE WHEN @CurrentTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@CurrentTotalAV, NULL) END,
                CASE WHEN @SalesIndicatedValue_Clear = 1 THEN NULL ELSE ISNULL(@SalesIndicatedValue, NULL) END,
                CASE WHEN @SalesMethodNote_Clear = 1 THEN NULL ELSE ISNULL(@SalesMethodNote, NULL) END,
                CASE WHEN @IncomeIndicatedValue_Clear = 1 THEN NULL ELSE ISNULL(@IncomeIndicatedValue, NULL) END,
                CASE WHEN @IncomeMethodNote_Clear = 1 THEN NULL ELSE ISNULL(@IncomeMethodNote, NULL) END,
                CASE WHEN @CostProxyValue_Clear = 1 THEN NULL ELSE ISNULL(@CostProxyValue, NULL) END,
                CASE WHEN @CostProxyNote_Clear = 1 THEN NULL ELSE ISNULL(@CostProxyNote, NULL) END,
                CASE WHEN @ReconciledTargetValue_Clear = 1 THEN NULL ELSE ISNULL(@ReconciledTargetValue, NULL) END,
                CASE WHEN @TargetValuePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@TargetValuePerUnit, NULL) END,
                CASE WHEN @TargetValuePerSqFt_Clear = 1 THEN NULL ELSE ISNULL(@TargetValuePerSqFt, NULL) END,
                CASE WHEN @ControllingApproach_Clear = 1 THEN NULL ELSE ISNULL(@ControllingApproach, NULL) END,
                CASE WHEN @ReconciliationRationale_Clear = 1 THEN NULL ELSE ISNULL(@ReconciliationRationale, NULL) END,
                CASE WHEN @MaterialityPct_Clear = 1 THEN NULL ELSE ISNULL(@MaterialityPct, NULL) END,
                ISNULL(@MaterialityThreshold, 0.05),
                CASE WHEN @AppliedTaxRate_Clear = 1 THEN NULL ELSE ISNULL(@AppliedTaxRate, NULL) END,
                CASE WHEN @EstimatedTaxSavings_Clear = 1 THEN NULL ELSE ISNULL(@EstimatedTaxSavings, NULL) END,
                CASE WHEN @Recommendation_Clear = 1 THEN NULL ELSE ISNULL(@Recommendation, NULL) END,
                CASE WHEN @ConfidenceTier_Clear = 1 THEN NULL ELSE ISNULL(@ConfidenceTier, NULL) END,
                CASE WHEN @CompCount_Clear = 1 THEN NULL ELSE ISNULL(@CompCount, NULL) END,
                CASE WHEN @AnalystNote_Clear = 1 THEN NULL ELSE ISNULL(@AnalystNote, NULL) END,
                CASE WHEN @GeneratedAt_Clear = 1 THEN NULL ELSE ISNULL(@GeneratedAt, NULL) END,
                CASE WHEN @LowestSupportedValue_Clear = 1 THEN NULL ELSE ISNULL(@LowestSupportedValue, NULL) END,
                CASE WHEN @SupportingApproachCount_Clear = 1 THEN NULL ELSE ISNULL(@SupportingApproachCount, NULL) END,
                CASE WHEN @MaxEstimatedTaxSavings_Clear = 1 THEN NULL ELSE ISNULL(@MaxEstimatedTaxSavings, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[ValuationAnalysis]
            (
                [ParcelID],
                [AssessmentYear],
                [MethodologyVersion],
                [PropertyTypeGroup],
                [CurrentTotalAV],
                [SalesIndicatedValue],
                [SalesMethodNote],
                [IncomeIndicatedValue],
                [IncomeMethodNote],
                [CostProxyValue],
                [CostProxyNote],
                [ReconciledTargetValue],
                [TargetValuePerUnit],
                [TargetValuePerSqFt],
                [ControllingApproach],
                [ReconciliationRationale],
                [MaterialityPct],
                [MaterialityThreshold],
                [AppliedTaxRate],
                [EstimatedTaxSavings],
                [Recommendation],
                [ConfidenceTier],
                [CompCount],
                [AnalystNote],
                [GeneratedAt],
                [LowestSupportedValue],
                [SupportingApproachCount],
                [MaxEstimatedTaxSavings]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                @AssessmentYear,
                @MethodologyVersion,
                CASE WHEN @PropertyTypeGroup_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeGroup, NULL) END,
                CASE WHEN @CurrentTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@CurrentTotalAV, NULL) END,
                CASE WHEN @SalesIndicatedValue_Clear = 1 THEN NULL ELSE ISNULL(@SalesIndicatedValue, NULL) END,
                CASE WHEN @SalesMethodNote_Clear = 1 THEN NULL ELSE ISNULL(@SalesMethodNote, NULL) END,
                CASE WHEN @IncomeIndicatedValue_Clear = 1 THEN NULL ELSE ISNULL(@IncomeIndicatedValue, NULL) END,
                CASE WHEN @IncomeMethodNote_Clear = 1 THEN NULL ELSE ISNULL(@IncomeMethodNote, NULL) END,
                CASE WHEN @CostProxyValue_Clear = 1 THEN NULL ELSE ISNULL(@CostProxyValue, NULL) END,
                CASE WHEN @CostProxyNote_Clear = 1 THEN NULL ELSE ISNULL(@CostProxyNote, NULL) END,
                CASE WHEN @ReconciledTargetValue_Clear = 1 THEN NULL ELSE ISNULL(@ReconciledTargetValue, NULL) END,
                CASE WHEN @TargetValuePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@TargetValuePerUnit, NULL) END,
                CASE WHEN @TargetValuePerSqFt_Clear = 1 THEN NULL ELSE ISNULL(@TargetValuePerSqFt, NULL) END,
                CASE WHEN @ControllingApproach_Clear = 1 THEN NULL ELSE ISNULL(@ControllingApproach, NULL) END,
                CASE WHEN @ReconciliationRationale_Clear = 1 THEN NULL ELSE ISNULL(@ReconciliationRationale, NULL) END,
                CASE WHEN @MaterialityPct_Clear = 1 THEN NULL ELSE ISNULL(@MaterialityPct, NULL) END,
                ISNULL(@MaterialityThreshold, 0.05),
                CASE WHEN @AppliedTaxRate_Clear = 1 THEN NULL ELSE ISNULL(@AppliedTaxRate, NULL) END,
                CASE WHEN @EstimatedTaxSavings_Clear = 1 THEN NULL ELSE ISNULL(@EstimatedTaxSavings, NULL) END,
                CASE WHEN @Recommendation_Clear = 1 THEN NULL ELSE ISNULL(@Recommendation, NULL) END,
                CASE WHEN @ConfidenceTier_Clear = 1 THEN NULL ELSE ISNULL(@ConfidenceTier, NULL) END,
                CASE WHEN @CompCount_Clear = 1 THEN NULL ELSE ISNULL(@CompCount, NULL) END,
                CASE WHEN @AnalystNote_Clear = 1 THEN NULL ELSE ISNULL(@AnalystNote, NULL) END,
                CASE WHEN @GeneratedAt_Clear = 1 THEN NULL ELSE ISNULL(@GeneratedAt, NULL) END,
                CASE WHEN @LowestSupportedValue_Clear = 1 THEN NULL ELSE ISNULL(@LowestSupportedValue, NULL) END,
                CASE WHEN @SupportingApproachCount_Clear = 1 THEN NULL ELSE ISNULL(@SupportingApproachCount, NULL) END,
                CASE WHEN @MaxEstimatedTaxSavings_Clear = 1 THEN NULL ELSE ISNULL(@MaxEstimatedTaxSavings, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwValuationAnalysis] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateValuationAnalysis] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Valuation Analysis */

GRANT EXECUTE ON [indiana_tax].[spCreateValuationAnalysis] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Valuation Analysis */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Valuation Analysis
-- Item: spUpdateValuationAnalysis
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR ValuationAnalysis
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateValuationAnalysis]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateValuationAnalysis];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateValuationAnalysis]
    @ID uniqueidentifier,
    @ParcelID uniqueidentifier = NULL,
    @AssessmentYear smallint = NULL,
    @MethodologyVersion nvarchar(30) = NULL,
    @PropertyTypeGroup_Clear bit = 0,
    @PropertyTypeGroup nvarchar(30) = NULL,
    @CurrentTotalAV_Clear bit = 0,
    @CurrentTotalAV decimal(14, 2) = NULL,
    @SalesIndicatedValue_Clear bit = 0,
    @SalesIndicatedValue decimal(14, 2) = NULL,
    @SalesMethodNote_Clear bit = 0,
    @SalesMethodNote nvarchar(400) = NULL,
    @IncomeIndicatedValue_Clear bit = 0,
    @IncomeIndicatedValue decimal(14, 2) = NULL,
    @IncomeMethodNote_Clear bit = 0,
    @IncomeMethodNote nvarchar(400) = NULL,
    @CostProxyValue_Clear bit = 0,
    @CostProxyValue decimal(14, 2) = NULL,
    @CostProxyNote_Clear bit = 0,
    @CostProxyNote nvarchar(400) = NULL,
    @ReconciledTargetValue_Clear bit = 0,
    @ReconciledTargetValue decimal(14, 2) = NULL,
    @TargetValuePerUnit_Clear bit = 0,
    @TargetValuePerUnit decimal(14, 2) = NULL,
    @TargetValuePerSqFt_Clear bit = 0,
    @TargetValuePerSqFt decimal(12, 2) = NULL,
    @ControllingApproach_Clear bit = 0,
    @ControllingApproach nvarchar(16) = NULL,
    @ReconciliationRationale_Clear bit = 0,
    @ReconciliationRationale nvarchar(MAX) = NULL,
    @MaterialityPct_Clear bit = 0,
    @MaterialityPct decimal(7, 4) = NULL,
    @MaterialityThreshold decimal(7, 4) = NULL,
    @AppliedTaxRate_Clear bit = 0,
    @AppliedTaxRate decimal(8, 6) = NULL,
    @EstimatedTaxSavings_Clear bit = 0,
    @EstimatedTaxSavings decimal(14, 2) = NULL,
    @Recommendation_Clear bit = 0,
    @Recommendation nvarchar(12) = NULL,
    @ConfidenceTier_Clear bit = 0,
    @ConfidenceTier nvarchar(8) = NULL,
    @CompCount_Clear bit = 0,
    @CompCount int = NULL,
    @AnalystNote_Clear bit = 0,
    @AnalystNote nvarchar(MAX) = NULL,
    @GeneratedAt_Clear bit = 0,
    @GeneratedAt datetimeoffset = NULL,
    @LowestSupportedValue_Clear bit = 0,
    @LowestSupportedValue decimal(14, 2) = NULL,
    @SupportingApproachCount_Clear bit = 0,
    @SupportingApproachCount tinyint = NULL,
    @MaxEstimatedTaxSavings_Clear bit = 0,
    @MaxEstimatedTaxSavings decimal(14, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ValuationAnalysis]
    SET
        [ParcelID] = ISNULL(@ParcelID, [ParcelID]),
        [AssessmentYear] = ISNULL(@AssessmentYear, [AssessmentYear]),
        [MethodologyVersion] = ISNULL(@MethodologyVersion, [MethodologyVersion]),
        [PropertyTypeGroup] = CASE WHEN @PropertyTypeGroup_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeGroup, [PropertyTypeGroup]) END,
        [CurrentTotalAV] = CASE WHEN @CurrentTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@CurrentTotalAV, [CurrentTotalAV]) END,
        [SalesIndicatedValue] = CASE WHEN @SalesIndicatedValue_Clear = 1 THEN NULL ELSE ISNULL(@SalesIndicatedValue, [SalesIndicatedValue]) END,
        [SalesMethodNote] = CASE WHEN @SalesMethodNote_Clear = 1 THEN NULL ELSE ISNULL(@SalesMethodNote, [SalesMethodNote]) END,
        [IncomeIndicatedValue] = CASE WHEN @IncomeIndicatedValue_Clear = 1 THEN NULL ELSE ISNULL(@IncomeIndicatedValue, [IncomeIndicatedValue]) END,
        [IncomeMethodNote] = CASE WHEN @IncomeMethodNote_Clear = 1 THEN NULL ELSE ISNULL(@IncomeMethodNote, [IncomeMethodNote]) END,
        [CostProxyValue] = CASE WHEN @CostProxyValue_Clear = 1 THEN NULL ELSE ISNULL(@CostProxyValue, [CostProxyValue]) END,
        [CostProxyNote] = CASE WHEN @CostProxyNote_Clear = 1 THEN NULL ELSE ISNULL(@CostProxyNote, [CostProxyNote]) END,
        [ReconciledTargetValue] = CASE WHEN @ReconciledTargetValue_Clear = 1 THEN NULL ELSE ISNULL(@ReconciledTargetValue, [ReconciledTargetValue]) END,
        [TargetValuePerUnit] = CASE WHEN @TargetValuePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@TargetValuePerUnit, [TargetValuePerUnit]) END,
        [TargetValuePerSqFt] = CASE WHEN @TargetValuePerSqFt_Clear = 1 THEN NULL ELSE ISNULL(@TargetValuePerSqFt, [TargetValuePerSqFt]) END,
        [ControllingApproach] = CASE WHEN @ControllingApproach_Clear = 1 THEN NULL ELSE ISNULL(@ControllingApproach, [ControllingApproach]) END,
        [ReconciliationRationale] = CASE WHEN @ReconciliationRationale_Clear = 1 THEN NULL ELSE ISNULL(@ReconciliationRationale, [ReconciliationRationale]) END,
        [MaterialityPct] = CASE WHEN @MaterialityPct_Clear = 1 THEN NULL ELSE ISNULL(@MaterialityPct, [MaterialityPct]) END,
        [MaterialityThreshold] = ISNULL(@MaterialityThreshold, [MaterialityThreshold]),
        [AppliedTaxRate] = CASE WHEN @AppliedTaxRate_Clear = 1 THEN NULL ELSE ISNULL(@AppliedTaxRate, [AppliedTaxRate]) END,
        [EstimatedTaxSavings] = CASE WHEN @EstimatedTaxSavings_Clear = 1 THEN NULL ELSE ISNULL(@EstimatedTaxSavings, [EstimatedTaxSavings]) END,
        [Recommendation] = CASE WHEN @Recommendation_Clear = 1 THEN NULL ELSE ISNULL(@Recommendation, [Recommendation]) END,
        [ConfidenceTier] = CASE WHEN @ConfidenceTier_Clear = 1 THEN NULL ELSE ISNULL(@ConfidenceTier, [ConfidenceTier]) END,
        [CompCount] = CASE WHEN @CompCount_Clear = 1 THEN NULL ELSE ISNULL(@CompCount, [CompCount]) END,
        [AnalystNote] = CASE WHEN @AnalystNote_Clear = 1 THEN NULL ELSE ISNULL(@AnalystNote, [AnalystNote]) END,
        [GeneratedAt] = CASE WHEN @GeneratedAt_Clear = 1 THEN NULL ELSE ISNULL(@GeneratedAt, [GeneratedAt]) END,
        [LowestSupportedValue] = CASE WHEN @LowestSupportedValue_Clear = 1 THEN NULL ELSE ISNULL(@LowestSupportedValue, [LowestSupportedValue]) END,
        [SupportingApproachCount] = CASE WHEN @SupportingApproachCount_Clear = 1 THEN NULL ELSE ISNULL(@SupportingApproachCount, [SupportingApproachCount]) END,
        [MaxEstimatedTaxSavings] = CASE WHEN @MaxEstimatedTaxSavings_Clear = 1 THEN NULL ELSE ISNULL(@MaxEstimatedTaxSavings, [MaxEstimatedTaxSavings]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwValuationAnalysis] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwValuationAnalysis]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateValuationAnalysis] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the ValuationAnalysis table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateValuationAnalysis]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateValuationAnalysis];
GO
CREATE TRIGGER [indiana_tax].trgUpdateValuationAnalysis
ON [indiana_tax].[ValuationAnalysis]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ValuationAnalysis]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[ValuationAnalysis] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Valuation Analysis */

GRANT EXECUTE ON [indiana_tax].[spUpdateValuationAnalysis] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Valuation Analysis */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Valuation Analysis
-- Item: spDeleteValuationAnalysis
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR ValuationAnalysis
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteValuationAnalysis]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteValuationAnalysis];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteValuationAnalysis]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[ValuationAnalysis]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteValuationAnalysis] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Valuation Analysis */

GRANT EXECUTE ON [indiana_tax].[spDeleteValuationAnalysis] TO [cdp_Developer], [cdp_Integration];

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '58C21A21-6A7F-4F78-97B4-F2F5FCEB967A'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '6709FEA2-D97A-4B93-A713-5081531F003A'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'B3E36416-2EA0-4983-80B3-84ACBFEA08E6'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '58C21A21-6A7F-4F78-97B4-F2F5FCEB967A'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '58C21A21-6A7F-4F78-97B4-F2F5FCEB967A'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '6709FEA2-D97A-4B93-A713-5081531F003A'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'B3E36416-2EA0-4983-80B3-84ACBFEA08E6'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 32 fields */

-- UPDATE Entity Field Category Info Valuation Analysis.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A4F89579-9C5D-4299-BE80-461B0FA0567E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel ID',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0D3636A7-29BD-4291-90FA-794655259007' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C5E04979-8603-427B-B416-6C28B4181769' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.MethodologyVersion 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6709FEA2-D97A-4B93-A713-5081531F003A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.PropertyTypeGroup 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B3E36416-2EA0-4983-80B3-84ACBFEA08E6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '58C21A21-6A7F-4F78-97B4-F2F5FCEB967A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.CurrentTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CCE3B93E-E3CD-4D5A-B01A-9369D6A09DC7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.SalesIndicatedValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '732D14E3-66F8-4B1C-9192-8E7F244756B5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.SalesMethodNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DAD7AAB5-0FEA-4E75-98F1-7233E7FD9084' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.IncomeIndicatedValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '06EA9213-07D3-491D-8A71-44A4BD1FD02B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.IncomeMethodNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AFC29E1B-310B-44D0-A251-997BBBD4C8D5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.CostProxyValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '99298C1D-467C-4CB2-9B10-F5A80EF5C2C3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.CostProxyNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4B8BFDE8-FE8E-4189-BC82-D17EA61F4718' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.ReconciledTargetValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9979C8DD-B926-4145-92AC-6EA9D7A025E4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.TargetValuePerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9988A776-B996-4FCD-B2C2-7D58794C6DFA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.TargetValuePerSqFt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Target Value Per Square Foot',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2D3129E2-8F27-4719-A410-297F642CFF6D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.ControllingApproach 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '73F32088-8651-4810-AC54-5041FDC153DF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.ReconciliationRationale 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5F32ABD3-CFAD-4E04-A48B-8CDC9A9A1983' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.LowestSupportedValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Reconciliation and Target',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '79A1BEAF-CB02-4D70-8B92-B6D09C244094' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.SupportingApproachCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Reconciliation and Target',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '15FA1232-63AD-4E58-8F31-05EDC41B2E04' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.MaterialityPct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '65E6BE00-2B45-4BBC-9D32-A6AD133C5671' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.MaterialityThreshold 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '53FC048C-2578-4324-A5EC-271D6C17CC33' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.AppliedTaxRate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '78795150-451D-41AD-AEDF-DA092B51C382' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.EstimatedTaxSavings 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '588EA5C8-30E6-437E-B752-562684C2FEAA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.MaxEstimatedTaxSavings 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8716C875-98E5-4169-AFFA-6F5193BD4346' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.Recommendation 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F6E4E880-4FDD-4934-B120-A8C2BA134F94' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.ConfidenceTier 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B79C2866-A40E-4977-87B7-ADC99F35382F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.CompCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3F3D461A-E44E-43B3-AE83-8C38C86C6127' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.AnalystNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A676E00F-AD76-4AFD-8FE8-6D0D1770183F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.GeneratedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '33DB98F2-8795-4F6A-8C36-E464CAEF81DB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4357278F-DCD2-4946-B6A8-8D9CFA66D125' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BC9F1509-A742-419A-8EC7-E97F774A559B' AND AutoUpdateCategory = 1;

