/* SQL generated to create new entity Valuation Analysis */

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
         '0d7c5f78-5879-430b-8d8f-f12fab81dbc2',
         'Valuation Analysis',
         NULL,
         'The per-parcel, per-year valuation workup: an indicated value under each approach, a reconciled Target Value, and a "should this be appealed?" recommendation with an estimated tax saving. Appeal-screening output, NOT a USPAP appraisal. Design: Indiana_Tax_Expert/docs/proposals/valuation-target-value.md.',
         NULL,
         'ValuationAnalysis',
         'vwValuationAnalysis',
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

/* SQL generated to add new entity Valuation Analysis to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '0d7c5f78-5879-430b-8d8f-f12fab81dbc2', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Valuation Analysis for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('0d7c5f78-5879-430b-8d8f-f12fab81dbc2', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Valuation Analysis for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('0d7c5f78-5879-430b-8d8f-f12fab81dbc2', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Valuation Analysis for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('0d7c5f78-5879-430b-8d8f-f12fab81dbc2', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to drop default existing default constraints in entity indiana_tax.ValuationAnalysis */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'ValuationAnalysis'
AND c.name = '__mj_CreatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[ValuationAnalysis] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_CreatedAt in entity indiana_tax.ValuationAnalysis */
ALTER TABLE [indiana_tax].[ValuationAnalysis] ADD CONSTRAINT [DF_indiana_tax_ValuationAnalysis___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.ValuationAnalysis */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'ValuationAnalysis'
AND c.name = '__mj_UpdatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[ValuationAnalysis] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_UpdatedAt in entity indiana_tax.ValuationAnalysis */
ALTER TABLE [indiana_tax].[ValuationAnalysis] ADD CONSTRAINT [DF_indiana_tax_ValuationAnalysis___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];

/* SQL text to insert 28 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a4f89579-9c5d-4299-be80-461b0fa0567e' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'ID')) BEGIN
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
            'a4f89579-9c5d-4299-be80-461b0fa0567e',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0d3636a7-29bd-4291-90fa-794655259007' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'ParcelID')) BEGIN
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
            '0d3636a7-29bd-4291-90fa-794655259007',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100002,
            'ParcelID',
            'Parcel ID',
            'The parcel analysed.',
            'uniqueidentifier',
            16,
            0,
            0,
            0,
            NULL,
            0,
            1,
            0,
            0,
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB',
            'ID',
            0,
            0,
            1,
            0,
            0,
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c5e04979-8603-427b-b416-6c28b4181769' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'AssessmentYear')) BEGIN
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
            'c5e04979-8603-427b-b416-6c28b4181769',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100003,
            'AssessmentYear',
            'Assessment Year',
            'The assessment year the analysis is for.',
            'smallint',
            2,
            5,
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
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6709fea2-d97a-4b93-a713-5081531f003a' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'MethodologyVersion')) BEGIN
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
            '6709fea2-d97a-4b93-a713-5081531f003a',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100004,
            'MethodologyVersion',
            'Methodology Version',
            'Version tag for the methodology that produced this row (e.g. "sales-p25-2026-08-30"). Lets a re-run replace its own rows without touching an earlier method''s.',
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
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b3e36416-2ea0-4983-80b3-84acbfea08e6' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'PropertyTypeGroup')) BEGIN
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
            'b3e36416-2ea0-4983-80b3-84acbfea08e6',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100005,
            'PropertyTypeGroup',
            'Property Type Group',
            'Rolled-up property category used for comp grouping.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cce3b93e-e3cd-4d5a-b01a-9369d6a09dc7' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'CurrentTotalAV')) BEGIN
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
            'cce3b93e-e3cd-4d5a-b01a-9369d6a09dc7',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100006,
            'CurrentTotalAV',
            'Current Total AV',
            'The county''s current total assessed value the target is measured against.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '732d14e3-66f8-4b1c-9192-8e7f244756b5' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'SalesIndicatedValue')) BEGIN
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
            '732d14e3-66f8-4b1c-9192-8e7f244756b5',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100007,
            'SalesIndicatedValue',
            'Sales Indicated Value',
            'Value indicated by the sales comparison approach.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'dad7aab5-0fea-4e75-98f1-7233e7fd9084' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'SalesMethodNote')) BEGIN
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
            'dad7aab5-0fea-4e75-98f1-7233e7fd9084',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100008,
            'SalesMethodNote',
            'Sales Method Note',
            'How the sales indication was derived (comp pool, unit metric, the point statistic used).',
            'nvarchar',
            800,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '06ea9213-07d3-491d-8a71-44a4bd1fd02b' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'IncomeIndicatedValue')) BEGIN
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
            '06ea9213-07d3-491d-8a71-44a4bd1fd02b',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100009,
            'IncomeIndicatedValue',
            'Income Indicated Value',
            'Value indicated by the income capitalization approach (not yet populated).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'afc29e1b-310b-44d0-a251-997bbbd4c8d5' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'IncomeMethodNote')) BEGIN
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
            'afc29e1b-310b-44d0-a251-997bbbd4c8d5',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100010,
            'IncomeMethodNote',
            'Income Method Note',
            'How the income indication was derived.',
            'nvarchar',
            800,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '99298c1d-467c-4cb2-9b10-f5a80ef5c2c3' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'CostProxyValue')) BEGIN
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
            '99298c1d-467c-4cb2-9b10-f5a80ef5c2c3',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100011,
            'CostProxyValue',
            'Cost Proxy Value',
            'The county''s own mass-appraisal cost figure, surfaced as a proxy / sanity anchor ONLY -- the DLGF cost tables cannot be relied on by either party in a subjective valuation argument. Not yet populated.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4b8bfde8-fe8e-4189-bc82-d17ea61f4718' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'CostProxyNote')) BEGIN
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
            '4b8bfde8-fe8e-4189-bc82-d17ea61f4718',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100012,
            'CostProxyNote',
            'Cost Proxy Note',
            'Note on the cost proxy, including the caveat above.',
            'nvarchar',
            800,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9979c8dd-b926-4145-92ac-6ea9d7a025e4' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'ReconciledTargetValue')) BEGIN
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
            '9979c8dd-b926-4145-92ac-6ea9d7a025e4',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100013,
            'ReconciledTargetValue',
            'Reconciled Target Value',
            'The reconciled opinion of value -- the number an appeal would argue for.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9988a776-b996-4fcd-b2c2-7d58794c6dfa' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'TargetValuePerUnit')) BEGIN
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
            '9988a776-b996-4fcd-b2c2-7d58794c6dfa',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100014,
            'TargetValuePerUnit',
            'Target Value Per Unit',
            'ReconciledTargetValue / unit count.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2d3129e2-8f27-4719-a410-297f642cff6d' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'TargetValuePerSqFt')) BEGIN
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
            '2d3129e2-8f27-4719-a410-297f642cff6d',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100015,
            'TargetValuePerSqFt',
            'Target Value Per Sq Ft',
            'ReconciledTargetValue / building sq ft.',
            'decimal',
            9,
            12,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '73f32088-8651-4810-ac54-5041fdc153df' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'ControllingApproach')) BEGIN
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
            '73f32088-8651-4810-ac54-5041fdc153df',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100016,
            'ControllingApproach',
            'Controlling Approach',
            'Which approach controlled the reconciliation: Sales / Income / CostProxy / Blended / None.',
            'nvarchar',
            32,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5f32abd3-cfad-4e04-a48b-8cdc9a9a1983' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'ReconciliationRationale')) BEGIN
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
            '5f32abd3-cfad-4e04-a48b-8cdc9a9a1983',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100017,
            'ReconciliationRationale',
            'Reconciliation Rationale',
            'Narrative: why these approaches, why this weighting, why this point in the range.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '65e6be00-2b45-4bbc-9d32-a6ad133c5671' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'MaterialityPct')) BEGIN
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
            '65e6be00-2b45-4bbc-9d32-a6ad133c5671',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100018,
            'MaterialityPct',
            'Materiality Pct',
            '(CurrentTotalAV - ReconciledTargetValue) / CurrentTotalAV -- how far below the assessment the target sits.',
            'decimal',
            5,
            7,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '53fc048c-2578-4324-a5ec-271d6c17cc33' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'MaterialityThreshold')) BEGIN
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
            '53fc048c-2578-4324-a5ec-271d6c17cc33',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100019,
            'MaterialityThreshold',
            'Materiality Threshold',
            'The reduction fraction below which an appeal is not worth pursuing (default 5%).',
            'decimal',
            5,
            7,
            4,
            0,
            '(0.05)',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '78795150-451d-41ad-aedf-da092b51c382' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'AppliedTaxRate')) BEGIN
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
            '78795150-451d-41ad-aedf-da092b51c382',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100020,
            'AppliedTaxRate',
            'Applied Tax Rate',
            'The tax rate applied to convert an AV reduction into a dollar saving (from CountyAssessorRecord.TaxRate as a percent, or a default). ',
            'decimal',
            5,
            8,
            6,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '588ea5c8-30e6-437e-b752-562684c2feaa' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'EstimatedTaxSavings')) BEGIN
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
            '588ea5c8-30e6-437e-b752-562684c2feaa',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100021,
            'EstimatedTaxSavings',
            'Estimated Tax Savings',
            '(CurrentTotalAV - ReconciledTargetValue) x AppliedTaxRate -- the estimated annual tax saving if the target is achieved.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f6e4e880-4fdd-4934-b120-a8c2ba134f94' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'Recommendation')) BEGIN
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
            'f6e4e880-4fdd-4934-b120-a8c2ba134f94',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100022,
            'Recommendation',
            'Recommendation',
            'Appeal / No Appeal / Monitor. "Monitor" = a signal exists but the comp support is thin or the indication is implausibly far from the AV (needs a human look).',
            'nvarchar',
            24,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b79c2866-a40e-4977-87b7-adc99f35382f' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'ConfidenceTier')) BEGIN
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
            'b79c2866-a40e-4977-87b7-adc99f35382f',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100023,
            'ConfidenceTier',
            'Confidence Tier',
            'High / Medium / Low. High requires a solid comp cluster, a PRC-sourced size, and an indication within a sane band of the AV.',
            'nvarchar',
            16,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3f3d461a-e44e-43b3-ae83-8c38c86c6127' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'CompCount')) BEGIN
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
            '3f3d461a-e44e-43b3-ae83-8c38c86c6127',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100024,
            'CompCount',
            'Comp Count',
            'Number of comparable sales behind the sales indication.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a676e00f-ad76-4afd-8fe8-6d0d1770183f' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'AnalystNote')) BEGIN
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
            'a676e00f-ad76-4afd-8fe8-6d0d1770183f',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100025,
            'AnalystNote',
            'Analyst Note',
            'Free-text analyst / agent notes.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '33db98f2-8795-4f6a-8c36-e464caef81db' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'GeneratedAt')) BEGIN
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
            '33db98f2-8795-4f6a-8c36-e464caef81db',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100026,
            'GeneratedAt',
            'Generated At',
            'When this analysis row was generated.',
            'datetimeoffset',
            10,
            34,
            7,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4357278f-dcd2-4946-b6a8-8d9cfa66d125' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = '__mj_CreatedAt')) BEGIN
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
            '4357278f-dcd2-4946-b6a8-8d9cfa66d125',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100027,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bc9f1509-a742-419a-8ec7-e97f774a559b' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = '__mj_UpdatedAt')) BEGIN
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
            'bc9f1509-a742-419a-8ec7-e97f774a559b',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100028,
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

/* SQL text to insert entity field value with ID 08c601c6-d889-4eae-9918-9e575bfddfc1 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('08c601c6-d889-4eae-9918-9e575bfddfc1', '73F32088-8651-4810-AC54-5041FDC153DF', 1, 'Blended', 'Blended', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 2a86b253-34bb-4986-a46a-396e8f2eab17 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('2a86b253-34bb-4986-a46a-396e8f2eab17', '73F32088-8651-4810-AC54-5041FDC153DF', 2, 'CostProxy', 'CostProxy', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 016ef6ea-b2ce-4394-8964-3d680e868241 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('016ef6ea-b2ce-4394-8964-3d680e868241', '73F32088-8651-4810-AC54-5041FDC153DF', 3, 'Income', 'Income', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID b15b883c-9ff1-424c-ac44-6bb142a1848c */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('b15b883c-9ff1-424c-ac44-6bb142a1848c', '73F32088-8651-4810-AC54-5041FDC153DF', 4, 'None', 'None', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 89c04b9f-391b-4469-912c-6722fa9d590c */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('89c04b9f-391b-4469-912c-6722fa9d590c', '73F32088-8651-4810-AC54-5041FDC153DF', 5, 'Sales', 'Sales', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 73F32088-8651-4810-AC54-5041FDC153DF */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='73F32088-8651-4810-AC54-5041FDC153DF';

/* SQL text to insert entity field value with ID b7471003-2d97-451a-855b-5b289eefa33b */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('b7471003-2d97-451a-855b-5b289eefa33b', 'F6E4E880-4FDD-4934-B120-A8C2BA134F94', 1, 'Appeal', 'Appeal', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID f5ae976f-f9bb-45e9-9ee1-fd0c2899a5c3 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('f5ae976f-f9bb-45e9-9ee1-fd0c2899a5c3', 'F6E4E880-4FDD-4934-B120-A8C2BA134F94', 2, 'Monitor', 'Monitor', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID ab3f686a-ffbb-4d8f-ab6b-fa42eeb588d8 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('ab3f686a-ffbb-4d8f-ab6b-fa42eeb588d8', 'F6E4E880-4FDD-4934-B120-A8C2BA134F94', 3, 'No Appeal', 'No Appeal', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID F6E4E880-4FDD-4934-B120-A8C2BA134F94 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='F6E4E880-4FDD-4934-B120-A8C2BA134F94';

/* SQL text to insert entity field value with ID a83f9c7f-ae89-4242-a1e0-69f40984de0c */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('a83f9c7f-ae89-4242-a1e0-69f40984de0c', 'B79C2866-A40E-4977-87B7-ADC99F35382F', 1, 'High', 'High', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID a3d4d2e4-3672-4887-a49b-ad380774aaf3 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('a3d4d2e4-3672-4887-a49b-ad380774aaf3', 'B79C2866-A40E-4977-87B7-ADC99F35382F', 2, 'Low', 'Low', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 3725a134-1215-4453-b51f-b93f14b87cc9 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('3725a134-1215-4453-b51f-b93f14b87cc9', 'B79C2866-A40E-4977-87B7-ADC99F35382F', 3, 'Medium', 'Medium', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID B79C2866-A40E-4977-87B7-ADC99F35382F */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='B79C2866-A40E-4977-87B7-ADC99F35382F';


/* Create Entity Relationship: Parcels -> Valuation Analysis (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '76434cfa-e613-4861-be89-5feec7450195'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('76434cfa-e613-4861-be89-5feec7450195', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', 'ParcelID', 'One To Many', 1, 1, 11, GETUTCDATE(), GETUTCDATE())
   END;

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

/* SQL text to update entity field related entity name field map for entity field ID 0D3636A7-29BD-4291-90FA-794655259007 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='0D3636A7-29BD-4291-90FA-794655259007', @RelatedEntityNameFieldMap='Parcel';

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
    @GeneratedAt datetimeoffset = NULL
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
                [GeneratedAt]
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
                CASE WHEN @GeneratedAt_Clear = 1 THEN NULL ELSE ISNULL(@GeneratedAt, NULL) END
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
                [GeneratedAt]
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
                CASE WHEN @GeneratedAt_Clear = 1 THEN NULL ELSE ISNULL(@GeneratedAt, NULL) END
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
    @GeneratedAt datetimeoffset = NULL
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
        [GeneratedAt] = CASE WHEN @GeneratedAt_Clear = 1 THEN NULL ELSE ISNULL(@GeneratedAt, [GeneratedAt]) END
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

/* SQL text to insert 1 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '58c21a21-6a7f-4f78-97b4-f2f5fceb967a' OR (EntityID = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2' AND Name = 'Parcel')) BEGIN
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
            '58c21a21-6a7f-4f78-97b4-f2f5fceb967a',
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', -- Entity: Valuation Analysis
            100057,
            'Parcel',
            'Parcel',
            NULL,
            'nvarchar',
            60,
            0,
            0,
            0,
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

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '0D3636A7-29BD-4291-90FA-794655259007'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'C5E04979-8603-427B-B416-6C28B4181769'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'CCE3B93E-E3CD-4D5A-B01A-9369D6A09DC7'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '9979C8DD-B926-4145-92AC-6EA9D7A025E4'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '588EA5C8-30E6-437E-B752-562684C2FEAA'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'F6E4E880-4FDD-4934-B120-A8C2BA134F94'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'B79C2866-A40E-4977-87B7-ADC99F35382F'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '73F32088-8651-4810-AC54-5041FDC153DF'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'F6E4E880-4FDD-4934-B120-A8C2BA134F94'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '0D3636A7-29BD-4291-90FA-794655259007'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = 'F6E4E880-4FDD-4934-B120-A8C2BA134F94'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '73F32088-8651-4810-AC54-5041FDC153DF'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 29 fields */

-- UPDATE Entity Field Category Info Valuation Analysis.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A4F89579-9C5D-4299-BE80-461B0FA0567E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Subject',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0D3636A7-29BD-4291-90FA-794655259007' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Subject',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C5E04979-8603-427B-B416-6C28B4181769' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.MethodologyVersion 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Subject',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6709FEA2-D97A-4B93-A713-5081531F003A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.PropertyTypeGroup 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Subject',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B3E36416-2EA0-4983-80B3-84ACBFEA08E6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.CurrentTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Current Assessment',
   GeneratedFormSection = 'Category',
   DisplayName = 'Current Total Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CCE3B93E-E3CD-4D5A-B01A-9369D6A09DC7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.SalesIndicatedValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Approaches',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '732D14E3-66F8-4B1C-9192-8E7F244756B5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.SalesMethodNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Approaches',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DAD7AAB5-0FEA-4E75-98F1-7233E7FD9084' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.IncomeIndicatedValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Approaches',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '06EA9213-07D3-491D-8A71-44A4BD1FD02B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.IncomeMethodNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Approaches',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AFC29E1B-310B-44D0-A251-997BBBD4C8D5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.CostProxyValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Approaches',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '99298C1D-467C-4CB2-9B10-F5A80EF5C2C3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.CostProxyNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Approaches',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4B8BFDE8-FE8E-4189-BC82-D17EA61F4718' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.ReconciledTargetValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Reconciliation and Target',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9979C8DD-B926-4145-92AC-6EA9D7A025E4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.TargetValuePerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Reconciliation and Target',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9988A776-B996-4FCD-B2C2-7D58794C6DFA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.TargetValuePerSqFt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Reconciliation and Target',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2D3129E2-8F27-4719-A410-297F642CFF6D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.ControllingApproach 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Reconciliation and Target',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '73F32088-8651-4810-AC54-5041FDC153DF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.ReconciliationRationale 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Reconciliation and Target',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5F32ABD3-CFAD-4E04-A48B-8CDC9A9A1983' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.MaterialityPct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Materiality Percentage',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '65E6BE00-2B45-4BBC-9D32-A6AD133C5671' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.MaterialityThreshold 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '53FC048C-2578-4324-A5EC-271D6C17CC33' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.AppliedTaxRate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '78795150-451D-41AD-AEDF-DA092B51C382' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.EstimatedTaxSavings 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '588EA5C8-30E6-437E-B752-562684C2FEAA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.Recommendation 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F6E4E880-4FDD-4934-B120-A8C2BA134F94' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.ConfidenceTier 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B79C2866-A40E-4977-87B7-ADC99F35382F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.CompCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Comparable Count',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3F3D461A-E44E-43B3-AE83-8C38C86C6127' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.AnalystNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A676E00F-AD76-4AFD-8FE8-6D0D1770183F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.GeneratedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '33DB98F2-8795-4F6A-8C36-E464CAEF81DB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4357278F-DCD2-4946-B6A8-8D9CFA66D125' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BC9F1509-A742-419A-8EC7-E97F774A559B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Analysis.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Subject',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Reference',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '58C21A21-6A7F-4F78-97B4-F2F5FCEB967A' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-chart-line */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-chart-line', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('6562327c-8e51-4593-92a3-0682b5c22d0e', '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', 'FieldCategoryInfo', '{"Valuation Subject":{"icon":"fa fa-home","description":"Property and year being analyzed, including parcel identification and methodology version"},"Current Assessment":{"icon":"fa fa-file-invoice","description":"Current assessed value baseline for measuring potential appeal reduction"},"Valuation Approaches":{"icon":"fa fa-calculator","description":"Indications from sales comparison, income capitalization, and cost approaches with supporting documentation"},"Reconciliation and Target":{"icon":"fa fa-balance-scale","description":"Final reconciled target value, unit/area metrics, controlling approach, and reconciliation narrative"},"Appeal Analysis":{"icon":"fa fa-gavel","description":"Appeal screening output including materiality, estimated tax savings, recommendation, confidence level, and analyst notes"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields for record lifecycle"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('21d69a26-4aa2-479f-bd11-3b3b5c0cd65b', '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', 'FieldCategoryIcons', '{"Valuation Subject":"fa fa-home","Current Assessment":"fa fa-file-invoice","Valuation Approaches":"fa fa-calculator","Reconciliation and Target":"fa fa-balance-scale","Appeal Analysis":"fa fa-gavel","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2';

