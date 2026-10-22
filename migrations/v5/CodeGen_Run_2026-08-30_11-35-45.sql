/* SQL generated to create new entity Market Assumptions */

      INSERT INTO [${flyway:defaultSchema}].[Entity] (
         [ID],
         [Name],
         [DisplayName],
         [Description],
         [NameSuffix],
         [BaseTable],
         [BaseView],
         [SchemaName],
         [IncludeInAPI],
         [AllowUserSearchAPI],
         [AllowCaching]
         , [TrackRecordChanges]
         , [AuditRecordAccess]
         , [AuditViewRuns]
         , [AllowAllRowsAPI]
         , [AllowCreateAPI]
         , [AllowUpdateAPI]
         , [AllowDeleteAPI]
         , [UserViewMaxRows]
         , [__mj_CreatedAt]
         , [__mj_UpdatedAt]
      )
      VALUES (
         'd24577d1-f390-46d0-ad7e-dff1462a78de',
         'Market Assumptions',
         NULL,
         'A market parameter used by the income approach: a capitalization rate, an implied NOI per SqFt / per Unit, a vacancy rate, an expense ratio, or a market rent per SqFt / per Unit. One row per (type, property-type group, submarket?, period, method).',
         NULL,
         'MarketAssumption',
         'vwMarketAssumptions',
         'indiana_tax',
         1,
         1,
         0
         , 1
         , 0
         , 0
         , 0
         , 1
         , 1
         , 1
         , 1000
         , GETUTCDATE()
         , GETUTCDATE()
      );

/* SQL generated to add new entity Market Assumptions to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', 'd24577d1-f390-46d0-ad7e-dff1462a78de', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Market Assumptions for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('d24577d1-f390-46d0-ad7e-dff1462a78de', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Market Assumptions for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('d24577d1-f390-46d0-ad7e-dff1462a78de', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Market Assumptions for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('d24577d1-f390-46d0-ad7e-dff1462a78de', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to drop default existing default constraints in entity indiana_tax.MarketAssumption */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'MarketAssumption'
AND c.name = '__mj_CreatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[MarketAssumption] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_CreatedAt in entity indiana_tax.MarketAssumption */
ALTER TABLE [indiana_tax].[MarketAssumption] ADD CONSTRAINT [DF_indiana_tax_MarketAssumption___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.MarketAssumption */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'MarketAssumption'
AND c.name = '__mj_UpdatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[MarketAssumption] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_UpdatedAt in entity indiana_tax.MarketAssumption */
ALTER TABLE [indiana_tax].[MarketAssumption] ADD CONSTRAINT [DF_indiana_tax_MarketAssumption___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];

/* SQL text to insert 17 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0365a64d-56d0-41a0-b10b-b4993e11512e' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'CapRateAtSale')) BEGIN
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
            '0365a64d-56d0-41a0-b10b-b4993e11512e',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100074,
            'CapRateAtSale',
            'Cap Rate At Sale',
            'The overall (going-in) capitalization rate reported for this transaction, as a DECIMAL FRACTION (0.0650 = 6.50%). From the CoStar "Actual Cap Rate" field; NULL when not reported (the majority of sales).',
            'decimal',
            5,
            6,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '69b9d37d-024c-4123-851f-bca4943432fb' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'ImpliedNOIAtSale')) BEGIN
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
            '69b9d37d-024c-4123-851f-bca4943432fb',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100075,
            'ImpliedNOIAtSale',
            'Implied NOI At Sale',
            'SalePrice x CapRateAtSale -- the market net operating income implied by the price and the reported cap rate. Computed at load. Used to derive NOI/SqFt and NOI/Unit comps for the income approach (CoStar reports no direct NOI).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '10f92a1e-0998-4887-b196-4d651734bb22' OR (EntityID = 'D24577D1-F390-46D0-AD7E-DFF1462A78DE' AND Name = 'ID')) BEGIN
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
            '10f92a1e-0998-4887-b196-4d651734bb22',
            'D24577D1-F390-46D0-AD7E-DFF1462A78DE', -- Entity: Market Assumptions
            100001,
            'ID',
            'ID',
            NULL,
            'uniqueidentifier',
            16,
            0,
            0,
            0,
            'newsequentialid()',
            0,
            0,
            0,
            0,
            NULL,
            NULL,
            0,
            1,
            0,
            0,
            1,
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'baf90908-cf33-496c-a638-265fba89b271' OR (EntityID = 'D24577D1-F390-46D0-AD7E-DFF1462A78DE' AND Name = 'AssumptionType')) BEGIN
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
            'baf90908-cf33-496c-a638-265fba89b271',
            'D24577D1-F390-46D0-AD7E-DFF1462A78DE', -- Entity: Market Assumptions
            100002,
            'AssumptionType',
            'Assumption Type',
            'Which parameter this row states: CapRate / NOIPerSqFt / NOIPerUnit / Vacancy / ExpenseRatio / MarketRentPerSqFt / MarketRentPerUnit. Rates (CapRate/Vacancy/ExpenseRatio) are decimal fractions; the others are dollars.',
            'nvarchar',
            48,
            0,
            0,
            0,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd4d806e5-a53e-4e31-b07b-0638a0511e17' OR (EntityID = 'D24577D1-F390-46D0-AD7E-DFF1462A78DE' AND Name = 'PropertyTypeGroup')) BEGIN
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
            'd4d806e5-a53e-4e31-b07b-0638a0511e17',
            'D24577D1-F390-46D0-AD7E-DFF1462A78DE', -- Entity: Market Assumptions
            100003,
            'PropertyTypeGroup',
            'Property Type Group',
            'The property-type group this parameter applies to (Retail/Office/Industrial/Multifamily/Land/Special/Other), or ''All''.',
            'nvarchar',
            60,
            0,
            0,
            0,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '02a0f066-3a1c-468a-bc88-7322bbbc8ce5' OR (EntityID = 'D24577D1-F390-46D0-AD7E-DFF1462A78DE' AND Name = 'Submarket')) BEGIN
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
            '02a0f066-3a1c-468a-bc88-7322bbbc8ce5',
            'D24577D1-F390-46D0-AD7E-DFF1462A78DE', -- Entity: Market Assumptions
            100004,
            'Submarket',
            'Submarket',
            'Submarket the parameter is specific to; NULL = countywide.',
            'nvarchar',
            160,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '38fc2606-0d9b-4729-863b-02625e9b5107' OR (EntityID = 'D24577D1-F390-46D0-AD7E-DFF1462A78DE' AND Name = 'PeriodYear')) BEGIN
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
            '38fc2606-0d9b-4729-863b-02625e9b5107',
            'D24577D1-F390-46D0-AD7E-DFF1462A78DE', -- Entity: Market Assumptions
            100005,
            'PeriodYear',
            'Period Year',
            'The year the parameter represents (e.g. the assessment/valuation year, or the year the extracted sales cluster around). NULL if PeriodLabel carries the period instead.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e82f07fc-6c80-451f-8735-35dfaf0c8bd6' OR (EntityID = 'D24577D1-F390-46D0-AD7E-DFF1462A78DE' AND Name = 'PeriodLabel')) BEGIN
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
            'e82f07fc-6c80-451f-8735-35dfaf0c8bd6',
            'D24577D1-F390-46D0-AD7E-DFF1462A78DE', -- Entity: Market Assumptions
            100006,
            'PeriodLabel',
            'Period Label',
            'Free-text period when a single year does not fit (e.g. "2023-2025", "Q1 2024").',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '63d77822-2589-45e9-ad69-728cb0b91909' OR (EntityID = 'D24577D1-F390-46D0-AD7E-DFF1462A78DE' AND Name = 'Value')) BEGIN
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
            '63d77822-2589-45e9-ad69-728cb0b91909',
            'D24577D1-F390-46D0-AD7E-DFF1462A78DE', -- Entity: Market Assumptions
            100007,
            'Value',
            'Value',
            'The concluded / central value (median for a SalesExtraction row). Decimal fraction for rate types, dollars otherwise.',
            'decimal',
            9,
            14,
            4,
            0,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8eee7e28-950f-48ca-9299-f80b8a82712d' OR (EntityID = 'D24577D1-F390-46D0-AD7E-DFF1462A78DE' AND Name = 'LowValue')) BEGIN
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
            '8eee7e28-950f-48ca-9299-f80b8a82712d',
            'D24577D1-F390-46D0-AD7E-DFF1462A78DE', -- Entity: Market Assumptions
            100008,
            'LowValue',
            'Low Value',
            'Low end of the supported range (e.g. 25th percentile of the extracted sample).',
            'decimal',
            9,
            14,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0fd650f4-3acc-4e02-9805-3902e510bf31' OR (EntityID = 'D24577D1-F390-46D0-AD7E-DFF1462A78DE' AND Name = 'HighValue')) BEGIN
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
            '0fd650f4-3acc-4e02-9805-3902e510bf31',
            'D24577D1-F390-46D0-AD7E-DFF1462A78DE', -- Entity: Market Assumptions
            100009,
            'HighValue',
            'High Value',
            'High end of the supported range (e.g. 75th percentile).',
            'decimal',
            9,
            14,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2f2ddf6f-0941-4f62-927b-b88f43315459' OR (EntityID = 'D24577D1-F390-46D0-AD7E-DFF1462A78DE' AND Name = 'SampleSize')) BEGIN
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
            '2f2ddf6f-0941-4f62-927b-b88f43315459',
            'D24577D1-F390-46D0-AD7E-DFF1462A78DE', -- Entity: Market Assumptions
            100010,
            'SampleSize',
            'Sample Size',
            'Number of observations behind a SalesExtraction row.',
            'int',
            4,
            10,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8ab10e9f-66b5-47cd-a9b5-af126899bc5a' OR (EntityID = 'D24577D1-F390-46D0-AD7E-DFF1462A78DE' AND Name = 'Method')) BEGIN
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
            '8ab10e9f-66b5-47cd-a9b5-af126899bc5a',
            'D24577D1-F390-46D0-AD7E-DFF1462A78DE', -- Entity: Market Assumptions
            100011,
            'Method',
            'Method',
            'How the value was derived: SalesExtraction (from CapRateAtSale / ImpliedNOIAtSale on indiana_tax.SaleTransaction), BrokerSurvey (RealtyRates / PwC / CBRE etc.), BandOfInvestment (mortgage-equity build-up), or Manual.',
            'nvarchar',
            48,
            0,
            0,
            0,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ea590877-a224-46fa-a21f-10a7e105b28b' OR (EntityID = 'D24577D1-F390-46D0-AD7E-DFF1462A78DE' AND Name = 'SourceNote')) BEGIN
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
            'ea590877-a224-46fa-a21f-10a7e105b28b',
            'D24577D1-F390-46D0-AD7E-DFF1462A78DE', -- Entity: Market Assumptions
            100012,
            'SourceNote',
            'Source Note',
            'Citation / provenance for a non-extracted row (survey name, issue date, page).',
            'nvarchar',
            600,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2d7e63e9-5f20-4ebb-86fc-061779e20a7c' OR (EntityID = 'D24577D1-F390-46D0-AD7E-DFF1462A78DE' AND Name = 'Notes')) BEGIN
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
            '2d7e63e9-5f20-4ebb-86fc-061779e20a7c',
            'D24577D1-F390-46D0-AD7E-DFF1462A78DE', -- Entity: Market Assumptions
            100013,
            'Notes',
            'Notes',
            'Free-text notes.',
            'nvarchar',
            -1,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '19c6616c-2f37-4034-bb9e-0a64e71cb66a' OR (EntityID = 'D24577D1-F390-46D0-AD7E-DFF1462A78DE' AND Name = '__mj_CreatedAt')) BEGIN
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
            '19c6616c-2f37-4034-bb9e-0a64e71cb66a',
            'D24577D1-F390-46D0-AD7E-DFF1462A78DE', -- Entity: Market Assumptions
            100014,
            '__mj_CreatedAt',
            'Created At',
            NULL,
            'datetimeoffset',
            10,
            34,
            7,
            0,
            'getutcdate()',
            0,
            0,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2df75ed2-6bf4-4e39-b732-50e6846fc175' OR (EntityID = 'D24577D1-F390-46D0-AD7E-DFF1462A78DE' AND Name = '__mj_UpdatedAt')) BEGIN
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
            '2df75ed2-6bf4-4e39-b732-50e6846fc175',
            'D24577D1-F390-46D0-AD7E-DFF1462A78DE', -- Entity: Market Assumptions
            100015,
            '__mj_UpdatedAt',
            'Updated At',
            NULL,
            'datetimeoffset',
            10,
            34,
            7,
            0,
            'getutcdate()',
            0,
            0,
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

/* SQL text to insert entity field value with ID 0cf68702-1a21-43db-ad23-d9cf399e5bb4 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('0cf68702-1a21-43db-ad23-d9cf399e5bb4', 'BAF90908-CF33-496C-A638-265FBA89B271', 1, 'CapRate', 'CapRate', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 64d1f856-3c29-4b18-aabf-493bc5799636 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('64d1f856-3c29-4b18-aabf-493bc5799636', 'BAF90908-CF33-496C-A638-265FBA89B271', 2, 'ExpenseRatio', 'ExpenseRatio', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 5502f84c-7cac-48c8-a083-5ab99f70bb0f */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('5502f84c-7cac-48c8-a083-5ab99f70bb0f', 'BAF90908-CF33-496C-A638-265FBA89B271', 3, 'MarketRentPerSqFt', 'MarketRentPerSqFt', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 06ed9493-60e1-4ca1-97a3-e45715b0ff02 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('06ed9493-60e1-4ca1-97a3-e45715b0ff02', 'BAF90908-CF33-496C-A638-265FBA89B271', 4, 'MarketRentPerUnit', 'MarketRentPerUnit', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID bde46035-9924-4306-b553-457fda0a0b78 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('bde46035-9924-4306-b553-457fda0a0b78', 'BAF90908-CF33-496C-A638-265FBA89B271', 5, 'NOIPerSqFt', 'NOIPerSqFt', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 6b3842e0-a799-4dab-b47e-f7d8a5ad90d9 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('6b3842e0-a799-4dab-b47e-f7d8a5ad90d9', 'BAF90908-CF33-496C-A638-265FBA89B271', 6, 'NOIPerUnit', 'NOIPerUnit', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID d62806ab-7949-4cd0-bb07-248f6634f5cc */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('d62806ab-7949-4cd0-bb07-248f6634f5cc', 'BAF90908-CF33-496C-A638-265FBA89B271', 7, 'Vacancy', 'Vacancy', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID BAF90908-CF33-496C-A638-265FBA89B271 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='BAF90908-CF33-496C-A638-265FBA89B271';

/* SQL text to insert entity field value with ID 90c94f7d-0e25-4007-9c40-2f9f62acae67 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('90c94f7d-0e25-4007-9c40-2f9f62acae67', 'D4D806E5-A53E-4E31-B07B-0638A0511E17', 1, 'All', 'All', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID ba029d31-de08-482c-8c13-239352c3d1ad */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('ba029d31-de08-482c-8c13-239352c3d1ad', 'D4D806E5-A53E-4E31-B07B-0638A0511E17', 2, 'Industrial', 'Industrial', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 8a75b438-3a5a-4421-bc4b-b933438236d9 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('8a75b438-3a5a-4421-bc4b-b933438236d9', 'D4D806E5-A53E-4E31-B07B-0638A0511E17', 3, 'Land', 'Land', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 170a5623-6abe-4418-ab58-eb1f22b6cbb8 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('170a5623-6abe-4418-ab58-eb1f22b6cbb8', 'D4D806E5-A53E-4E31-B07B-0638A0511E17', 4, 'Multifamily', 'Multifamily', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID ea59fa3f-7dee-4f5e-8c70-411164011e03 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('ea59fa3f-7dee-4f5e-8c70-411164011e03', 'D4D806E5-A53E-4E31-B07B-0638A0511E17', 5, 'Office', 'Office', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 1d38aa27-0890-4501-a1ba-b9f9ed5a1aee */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('1d38aa27-0890-4501-a1ba-b9f9ed5a1aee', 'D4D806E5-A53E-4E31-B07B-0638A0511E17', 6, 'Other', 'Other', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 2d72c35a-9a92-4f75-a86f-0a39e73c1867 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('2d72c35a-9a92-4f75-a86f-0a39e73c1867', 'D4D806E5-A53E-4E31-B07B-0638A0511E17', 7, 'Retail', 'Retail', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 8fd6f2f8-779d-4bd0-b57e-d42654719f84 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('8fd6f2f8-779d-4bd0-b57e-d42654719f84', 'D4D806E5-A53E-4E31-B07B-0638A0511E17', 8, 'Special', 'Special', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID D4D806E5-A53E-4E31-B07B-0638A0511E17 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='D4D806E5-A53E-4E31-B07B-0638A0511E17';

/* SQL text to insert entity field value with ID f9b25473-e6e0-4c17-9193-f298d7ba9a4f */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('f9b25473-e6e0-4c17-9193-f298d7ba9a4f', '8AB10E9F-66B5-47CD-A9B5-AF126899BC5A', 1, 'BandOfInvestment', 'BandOfInvestment', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 5b1dc870-e177-4e21-b096-b9dd4cada7e0 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('5b1dc870-e177-4e21-b096-b9dd4cada7e0', '8AB10E9F-66B5-47CD-A9B5-AF126899BC5A', 2, 'BrokerSurvey', 'BrokerSurvey', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 99b5c120-ee9c-48c9-b2d0-b7ee06da9cfe */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('99b5c120-ee9c-48c9-b2d0-b7ee06da9cfe', '8AB10E9F-66B5-47CD-A9B5-AF126899BC5A', 3, 'Manual', 'Manual', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 40f03f3e-de08-4cad-83b3-b406d0363ec3 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('40f03f3e-de08-4cad-83b3-b406d0363ec3', '8AB10E9F-66B5-47CD-A9B5-AF126899BC5A', 4, 'SalesExtraction', 'SalesExtraction', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 8AB10E9F-66B5-47CD-A9B5-AF126899BC5A */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='8AB10E9F-66B5-47CD-A9B5-AF126899BC5A';

/* Index for Foreign Keys for MarketAssumption */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Market Assumptions
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------;

/* Base View SQL for Market Assumptions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Market Assumptions
-- Item: vwMarketAssumptions
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Market Assumptions
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  MarketAssumption
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwMarketAssumptions]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwMarketAssumptions];
GO

CREATE VIEW [indiana_tax].[vwMarketAssumptions]
AS
SELECT
    m.*
FROM
    [indiana_tax].[MarketAssumption] AS m
GO
GRANT SELECT ON [indiana_tax].[vwMarketAssumptions] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Market Assumptions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Market Assumptions
-- Item: Permissions for vwMarketAssumptions
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwMarketAssumptions] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Market Assumptions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Market Assumptions
-- Item: spCreateMarketAssumption
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR MarketAssumption
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateMarketAssumption]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateMarketAssumption];
GO

CREATE PROCEDURE [indiana_tax].[spCreateMarketAssumption]
    @ID uniqueidentifier = NULL,
    @AssumptionType nvarchar(24),
    @PropertyTypeGroup nvarchar(30),
    @Submarket_Clear bit = 0,
    @Submarket nvarchar(80) = NULL,
    @PeriodYear_Clear bit = 0,
    @PeriodYear smallint = NULL,
    @PeriodLabel_Clear bit = 0,
    @PeriodLabel nvarchar(30) = NULL,
    @Value decimal(14, 4),
    @LowValue_Clear bit = 0,
    @LowValue decimal(14, 4) = NULL,
    @HighValue_Clear bit = 0,
    @HighValue decimal(14, 4) = NULL,
    @SampleSize_Clear bit = 0,
    @SampleSize int = NULL,
    @Method nvarchar(24),
    @SourceNote_Clear bit = 0,
    @SourceNote nvarchar(300) = NULL,
    @Notes_Clear bit = 0,
    @Notes nvarchar(MAX) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[MarketAssumption]
            (
                [ID],
                [AssumptionType],
                [PropertyTypeGroup],
                [Submarket],
                [PeriodYear],
                [PeriodLabel],
                [Value],
                [LowValue],
                [HighValue],
                [SampleSize],
                [Method],
                [SourceNote],
                [Notes]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @AssumptionType,
                @PropertyTypeGroup,
                CASE WHEN @Submarket_Clear = 1 THEN NULL ELSE ISNULL(@Submarket, NULL) END,
                CASE WHEN @PeriodYear_Clear = 1 THEN NULL ELSE ISNULL(@PeriodYear, NULL) END,
                CASE WHEN @PeriodLabel_Clear = 1 THEN NULL ELSE ISNULL(@PeriodLabel, NULL) END,
                @Value,
                CASE WHEN @LowValue_Clear = 1 THEN NULL ELSE ISNULL(@LowValue, NULL) END,
                CASE WHEN @HighValue_Clear = 1 THEN NULL ELSE ISNULL(@HighValue, NULL) END,
                CASE WHEN @SampleSize_Clear = 1 THEN NULL ELSE ISNULL(@SampleSize, NULL) END,
                @Method,
                CASE WHEN @SourceNote_Clear = 1 THEN NULL ELSE ISNULL(@SourceNote, NULL) END,
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[MarketAssumption]
            (
                [AssumptionType],
                [PropertyTypeGroup],
                [Submarket],
                [PeriodYear],
                [PeriodLabel],
                [Value],
                [LowValue],
                [HighValue],
                [SampleSize],
                [Method],
                [SourceNote],
                [Notes]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @AssumptionType,
                @PropertyTypeGroup,
                CASE WHEN @Submarket_Clear = 1 THEN NULL ELSE ISNULL(@Submarket, NULL) END,
                CASE WHEN @PeriodYear_Clear = 1 THEN NULL ELSE ISNULL(@PeriodYear, NULL) END,
                CASE WHEN @PeriodLabel_Clear = 1 THEN NULL ELSE ISNULL(@PeriodLabel, NULL) END,
                @Value,
                CASE WHEN @LowValue_Clear = 1 THEN NULL ELSE ISNULL(@LowValue, NULL) END,
                CASE WHEN @HighValue_Clear = 1 THEN NULL ELSE ISNULL(@HighValue, NULL) END,
                CASE WHEN @SampleSize_Clear = 1 THEN NULL ELSE ISNULL(@SampleSize, NULL) END,
                @Method,
                CASE WHEN @SourceNote_Clear = 1 THEN NULL ELSE ISNULL(@SourceNote, NULL) END,
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwMarketAssumptions] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateMarketAssumption] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Market Assumptions */

GRANT EXECUTE ON [indiana_tax].[spCreateMarketAssumption] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Market Assumptions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Market Assumptions
-- Item: spUpdateMarketAssumption
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR MarketAssumption
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateMarketAssumption]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateMarketAssumption];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateMarketAssumption]
    @ID uniqueidentifier,
    @AssumptionType nvarchar(24) = NULL,
    @PropertyTypeGroup nvarchar(30) = NULL,
    @Submarket_Clear bit = 0,
    @Submarket nvarchar(80) = NULL,
    @PeriodYear_Clear bit = 0,
    @PeriodYear smallint = NULL,
    @PeriodLabel_Clear bit = 0,
    @PeriodLabel nvarchar(30) = NULL,
    @Value decimal(14, 4) = NULL,
    @LowValue_Clear bit = 0,
    @LowValue decimal(14, 4) = NULL,
    @HighValue_Clear bit = 0,
    @HighValue decimal(14, 4) = NULL,
    @SampleSize_Clear bit = 0,
    @SampleSize int = NULL,
    @Method nvarchar(24) = NULL,
    @SourceNote_Clear bit = 0,
    @SourceNote nvarchar(300) = NULL,
    @Notes_Clear bit = 0,
    @Notes nvarchar(MAX) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[MarketAssumption]
    SET
        [AssumptionType] = ISNULL(@AssumptionType, [AssumptionType]),
        [PropertyTypeGroup] = ISNULL(@PropertyTypeGroup, [PropertyTypeGroup]),
        [Submarket] = CASE WHEN @Submarket_Clear = 1 THEN NULL ELSE ISNULL(@Submarket, [Submarket]) END,
        [PeriodYear] = CASE WHEN @PeriodYear_Clear = 1 THEN NULL ELSE ISNULL(@PeriodYear, [PeriodYear]) END,
        [PeriodLabel] = CASE WHEN @PeriodLabel_Clear = 1 THEN NULL ELSE ISNULL(@PeriodLabel, [PeriodLabel]) END,
        [Value] = ISNULL(@Value, [Value]),
        [LowValue] = CASE WHEN @LowValue_Clear = 1 THEN NULL ELSE ISNULL(@LowValue, [LowValue]) END,
        [HighValue] = CASE WHEN @HighValue_Clear = 1 THEN NULL ELSE ISNULL(@HighValue, [HighValue]) END,
        [SampleSize] = CASE WHEN @SampleSize_Clear = 1 THEN NULL ELSE ISNULL(@SampleSize, [SampleSize]) END,
        [Method] = ISNULL(@Method, [Method]),
        [SourceNote] = CASE WHEN @SourceNote_Clear = 1 THEN NULL ELSE ISNULL(@SourceNote, [SourceNote]) END,
        [Notes] = CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, [Notes]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwMarketAssumptions] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwMarketAssumptions]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateMarketAssumption] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the MarketAssumption table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateMarketAssumption]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateMarketAssumption];
GO
CREATE TRIGGER [indiana_tax].trgUpdateMarketAssumption
ON [indiana_tax].[MarketAssumption]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[MarketAssumption]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[MarketAssumption] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Market Assumptions */

GRANT EXECUTE ON [indiana_tax].[spUpdateMarketAssumption] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Market Assumptions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Market Assumptions
-- Item: spDeleteMarketAssumption
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR MarketAssumption
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteMarketAssumption]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteMarketAssumption];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteMarketAssumption]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[MarketAssumption]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteMarketAssumption] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Market Assumptions */

GRANT EXECUTE ON [indiana_tax].[spDeleteMarketAssumption] TO [cdp_Developer], [cdp_Integration];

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
    @SaleToAssessedRatio decimal(9, 4) = NULL,
    @CapRateAtSale_Clear bit = 0,
    @CapRateAtSale decimal(6, 4) = NULL,
    @ImpliedNOIAtSale_Clear bit = 0,
    @ImpliedNOIAtSale decimal(14, 2) = NULL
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
                [SaleToAssessedRatio],
                [CapRateAtSale],
                [ImpliedNOIAtSale]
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
                CASE WHEN @SaleToAssessedRatio_Clear = 1 THEN NULL ELSE ISNULL(@SaleToAssessedRatio, NULL) END,
                CASE WHEN @CapRateAtSale_Clear = 1 THEN NULL ELSE ISNULL(@CapRateAtSale, NULL) END,
                CASE WHEN @ImpliedNOIAtSale_Clear = 1 THEN NULL ELSE ISNULL(@ImpliedNOIAtSale, NULL) END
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
                [SaleToAssessedRatio],
                [CapRateAtSale],
                [ImpliedNOIAtSale]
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
                CASE WHEN @SaleToAssessedRatio_Clear = 1 THEN NULL ELSE ISNULL(@SaleToAssessedRatio, NULL) END,
                CASE WHEN @CapRateAtSale_Clear = 1 THEN NULL ELSE ISNULL(@CapRateAtSale, NULL) END,
                CASE WHEN @ImpliedNOIAtSale_Clear = 1 THEN NULL ELSE ISNULL(@ImpliedNOIAtSale, NULL) END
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
    @SaleToAssessedRatio decimal(9, 4) = NULL,
    @CapRateAtSale_Clear bit = 0,
    @CapRateAtSale decimal(6, 4) = NULL,
    @ImpliedNOIAtSale_Clear bit = 0,
    @ImpliedNOIAtSale decimal(14, 2) = NULL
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
        [SaleToAssessedRatio] = CASE WHEN @SaleToAssessedRatio_Clear = 1 THEN NULL ELSE ISNULL(@SaleToAssessedRatio, [SaleToAssessedRatio]) END,
        [CapRateAtSale] = CASE WHEN @CapRateAtSale_Clear = 1 THEN NULL ELSE ISNULL(@CapRateAtSale, [CapRateAtSale]) END,
        [ImpliedNOIAtSale] = CASE WHEN @ImpliedNOIAtSale_Clear = 1 THEN NULL ELSE ISNULL(@ImpliedNOIAtSale, [ImpliedNOIAtSale]) END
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
               SET IsNameField = 1
               WHERE ID = 'BAF90908-CF33-496C-A638-265FBA89B271'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'BAF90908-CF33-496C-A638-265FBA89B271'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'D4D806E5-A53E-4E31-B07B-0638A0511E17'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '02A0F066-3A1C-468A-BC88-7322BBBC8CE5'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '38FC2606-0D9B-4729-863B-02625E9B5107'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'E82F07FC-6C80-451F-8735-35DFAF0C8BD6'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '63D77822-2589-45E9-AD69-728CB0B91909'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '8AB10E9F-66B5-47CD-A9B5-AF126899BC5A'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'BAF90908-CF33-496C-A638-265FBA89B271'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'D4D806E5-A53E-4E31-B07B-0638A0511E17'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '02A0F066-3A1C-468A-BC88-7322BBBC8CE5'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '8AB10E9F-66B5-47CD-A9B5-AF126899BC5A'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'BAF90908-CF33-496C-A638-265FBA89B271'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'D4D806E5-A53E-4E31-B07B-0638A0511E17'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '8AB10E9F-66B5-47CD-A9B5-AF126899BC5A'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '4E65CD84-E4B4-485D-9A2E-7ACEBE3AB03B'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '7895B1D9-DF3A-445C-931D-5C9699871A05'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 15 fields */

-- UPDATE Entity Field Category Info Market Assumptions.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '10F92A1E-0998-4887-B196-4D651734BB22' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Market Assumptions.AssumptionType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assumption Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BAF90908-CF33-496C-A638-265FBA89B271' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Market Assumptions.PropertyTypeGroup 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assumption Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D4D806E5-A53E-4E31-B07B-0638A0511E17' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Market Assumptions.Submarket 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assumption Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '02A0F066-3A1C-468A-BC88-7322BBBC8CE5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Market Assumptions.PeriodYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Time Period',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '38FC2606-0D9B-4729-863B-02625E9B5107' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Market Assumptions.PeriodLabel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Time Period',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E82F07FC-6C80-451F-8735-35DFAF0C8BD6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Market Assumptions.Value 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assumption Values',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '63D77822-2589-45E9-AD69-728CB0B91909' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Market Assumptions.LowValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assumption Values',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8EEE7E28-950F-48CA-9299-F80B8A82712D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Market Assumptions.HighValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assumption Values',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0FD650F4-3ACC-4E02-9805-3902E510BF31' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Market Assumptions.SampleSize 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assumption Values',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2F2DDF6F-0941-4F62-927B-B88F43315459' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Market Assumptions.Method 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source and Derivation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8AB10E9F-66B5-47CD-A9B5-AF126899BC5A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Market Assumptions.SourceNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source and Derivation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'EA590877-A224-46FA-A21F-10A7E105B28B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Market Assumptions.Notes 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source and Derivation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2D7E63E9-5F20-4EBB-86FC-061779E20A7C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Market Assumptions.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '19C6616C-2F37-4034-BB9E-0A64E71CB66A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Market Assumptions.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2DF75ED2-6BF4-4E39-B732-50E6846FC175' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-chart-line */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-chart-line', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = 'D24577D1-F390-46D0-AD7E-DFF1462A78DE';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('911a625c-fee8-4c15-a9fc-c5ac50271330', 'D24577D1-F390-46D0-AD7E-DFF1462A78DE', 'FieldCategoryInfo', '{"Assumption Details":{"icon":"fa fa-cog","description":"Core market assumption identification including type, property group, and geographic scope"},"Time Period":{"icon":"fa fa-calendar","description":"Period specification for when this market assumption applies"},"Assumption Values":{"icon":"fa fa-chart-bar","description":"Central value and range endpoints with sample size supporting the assumption"},"Source and Derivation":{"icon":"fa fa-file-alt","description":"Method of derivation, source citations, and explanatory notes"},"System Metadata":{"icon":"fa fa-database","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('1e525d56-7760-48b3-a418-ac92ccfc75bf', 'D24577D1-F390-46D0-AD7E-DFF1462A78DE', 'FieldCategoryIcons', '{"Assumption Details":"fa fa-cog","Time Period":"fa fa-calendar","Assumption Values":"fa fa-chart-bar","Source and Derivation":"fa fa-file-alt","System Metadata":"fa fa-database"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = 'D24577D1-F390-46D0-AD7E-DFF1462A78DE';

/* Set categories for 39 fields */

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

-- UPDATE Entity Field Category Info Sale Transactions.TransactionKind 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '022D5736-0DB1-43E5-BF7A-6A47C3B70EC7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.DeedOrSaleType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2004C63A-1927-4294-86BF-CAB856FAFED2' AND AutoUpdateCategory = 1;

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
   DisplayName = 'Grantor',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C780F843-1BF9-4EB8-BCCC-57595FA3BD34' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Grantee 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Grantee',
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
   DisplayName = 'County Valid For Trending',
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

-- UPDATE Entity Field Category Info Sale Transactions.Notes 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '01109D71-7B3A-47D9-9FDB-823156274F50' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.AssessedValueAtSale 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Assessed Value At Sale',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DAFF00B3-8A1E-4709-AC16-4919B1838780' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.AssessedYearAtSale 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Assessed Year At Sale',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '631189B8-F099-4A74-BADB-7C5504D006A9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.SaleToAssessedRatio 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Sale To Assessed Ratio',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B57C5BBC-73ED-46C3-815A-C2DCAF397542' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.CapRateAtSale 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment and Income Approach',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0365A64D-56D0-41A0-B10B-B4993E11512E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.ImpliedNOIAtSale 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment and Income Approach',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '69B9D37D-024C-4123-851F-BCA4943432FB' AND AutoUpdateCategory = 1;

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
   DisplayName = 'Parcel Reference',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C26BDD32-145E-4084-A8C9-C7DCD7DECDE2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.${flyway:defaultSchema}_Latitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoLatitude',
   CodeType = NULL
WHERE 
   ID = '87CEDF5E-5C21-45FA-B0AE-2A8782156EEC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.${flyway:defaultSchema}_Longitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoLongitude',
   CodeType = NULL
WHERE 
   ID = 'EF9027F9-471B-43EA-A13F-F0C23BA40F7E' AND AutoUpdateCategory = 1;

/* Update FieldCategoryInfo setting for entity */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Assessment and Income Approach":{"icon":"fa fa-chart-line","description":"Market-to-assessment ratios and income-approach capitalization data used for valuation analysis"}}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND [Name] = 'FieldCategoryInfo';

/* Update FieldCategoryIcons setting (legacy) */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Assessment and Income Approach":"fa fa-chart-line"}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND [Name] = 'FieldCategoryIcons';

