/* SQL generated to create new entity Valuation Comps */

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
         '20711874-0b68-4c10-ae79-77b6a5479b87',
         'Valuation Comps',
         NULL,
         'One row per sales comparable considered for a ValuationAnalysis subject (OPP-17 Stage 6). Each comp is adjusted to the subject on size (economies of scale), effective age, grade, and time-to-lien-date; caps net +/-25% / gross 50% (beyond -> DropReason). The median SubjectIndicatedValue over the selected cluster is the subject market-value (sales) indication; a P25-group fallback is used where < 3 comps survive. Built by scripts/build-valuation-comps.js.',
         NULL,
         'ValuationComp',
         'vwValuationComps',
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

/* SQL generated to add new entity Valuation Comps to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '20711874-0b68-4c10-ae79-77b6a5479b87', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Valuation Comps for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('20711874-0b68-4c10-ae79-77b6a5479b87', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Valuation Comps for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('20711874-0b68-4c10-ae79-77b6a5479b87', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Valuation Comps for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('20711874-0b68-4c10-ae79-77b6a5479b87', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to drop default existing default constraints in entity indiana_tax.ValuationComp */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'ValuationComp'
AND c.name = '__mj_CreatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[ValuationComp] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_CreatedAt in entity indiana_tax.ValuationComp */
ALTER TABLE [indiana_tax].[ValuationComp] ADD CONSTRAINT [DF_indiana_tax_ValuationComp___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.ValuationComp */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'ValuationComp'
AND c.name = '__mj_UpdatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[ValuationComp] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_UpdatedAt in entity indiana_tax.ValuationComp */
ALTER TABLE [indiana_tax].[ValuationComp] ADD CONSTRAINT [DF_indiana_tax_ValuationComp___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];

/* SQL text to insert 26 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd6ab5b51-b0a3-433c-b722-77a45ac72f29' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'ID')) BEGIN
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
            'd6ab5b51-b0a3-433c-b722-77a45ac72f29',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4ff09f47-8992-46a2-a069-0ac24d744e3d' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'ValuationAnalysisID')) BEGIN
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
            '4ff09f47-8992-46a2-a069-0ac24d744e3d',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100002,
            'ValuationAnalysisID',
            'Valuation Analysis ID',
            NULL,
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
            '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8caac3bc-b6f3-409f-9080-f913eb27e0ca' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'SaleTransactionID')) BEGIN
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
            '8caac3bc-b6f3-409f-9080-f913eb27e0ca',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100003,
            'SaleTransactionID',
            'Sale Transaction ID',
            NULL,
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
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '18e71b8a-2525-4077-b53c-d7f0e8ed541e' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'SourceDocumentID')) BEGIN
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
            '18e71b8a-2525-4077-b53c-d7f0e8ed541e',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100004,
            'SourceDocumentID',
            'Source Document ID',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'fd3019aa-e43d-444d-a632-e23de2052318' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'UnitOfComparison')) BEGIN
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
            'fd3019aa-e43d-444d-a632-e23de2052318',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100005,
            'UnitOfComparison',
            'Unit Of Comparison',
            NULL,
            'nvarchar',
            20,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '153bedcd-e9e9-4996-b41e-0132b6a77007' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'CompAddress')) BEGIN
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
            '153bedcd-e9e9-4996-b41e-0132b6a77007',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100006,
            'CompAddress',
            'Comp Address',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '47f3806d-e830-4dda-ab7f-211dee473879' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'CompSubmarket')) BEGIN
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
            '47f3806d-e830-4dda-ab7f-211dee473879',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100007,
            'CompSubmarket',
            'Comp Submarket',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c3a98fa0-18ce-4959-a7af-d555b80d6436' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'SaleDate')) BEGIN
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
            'c3a98fa0-18ce-4959-a7af-d555b80d6436',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100008,
            'SaleDate',
            'Sale Date',
            NULL,
            'date',
            3,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c2d940f1-210b-4ae2-b306-541c4b249e2f' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'SalePrice')) BEGIN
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
            'c2d940f1-210b-4ae2-b306-541c4b249e2f',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100009,
            'SalePrice',
            'Sale Price',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '215a44c8-0749-43f6-bcdb-334b07f74679' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'CompDenominator')) BEGIN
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
            '215a44c8-0749-43f6-bcdb-334b07f74679',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100010,
            'CompDenominator',
            'Comp Denominator',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4c0df175-cd48-46c0-8def-ad8114f3cd4c' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'CompYearBuilt')) BEGIN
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
            '4c0df175-cd48-46c0-8def-ad8114f3cd4c',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100011,
            'CompYearBuilt',
            'Comp Year Built',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ba7026ec-a871-4ff8-8f33-452889442b84' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'CompGradeOrdinal')) BEGIN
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
            'ba7026ec-a871-4ff8-8f33-452889442b84',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100012,
            'CompGradeOrdinal',
            'Comp Grade Ordinal',
            NULL,
            'decimal',
            5,
            4,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd727d706-8126-4e4b-b6f5-17162d86b438' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'RawPerUnit')) BEGIN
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
            'd727d706-8126-4e4b-b6f5-17162d86b438',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100013,
            'RawPerUnit',
            'Raw Per Unit',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '87ebe606-b1fa-4d4f-825d-ad092e661fe0' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'SizeAdjPct')) BEGIN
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
            '87ebe606-b1fa-4d4f-825d-ad092e661fe0',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100014,
            'SizeAdjPct',
            'Size Adj Pct',
            'Signed size adjustment (economies of scale): +0.10 x ln(compDenominator / subjectDenominator), clamped +/-15%. Positive raises the comp $/unit toward a smaller subject.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '630d61cd-2f07-4e33-a100-d5231d9d971b' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'AgeAdjPct')) BEGIN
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
            '630d61cd-2f07-4e33-a100-d5231d9d971b',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100015,
            'AgeAdjPct',
            'Age Adj Pct',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c08964ad-ece9-473e-9191-24a308f09a31' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'GradeAdjPct')) BEGIN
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
            'c08964ad-ece9-473e-9191-24a308f09a31',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100016,
            'GradeAdjPct',
            'Grade Adj Pct',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9f0116d7-2388-4f1e-aff8-42dc2cd22ecd' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'TimeAdjPct')) BEGIN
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
            '9f0116d7-2388-4f1e-aff8-42dc2cd22ecd',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100017,
            'TimeAdjPct',
            'Time Adj Pct',
            'Signed time adjustment: annual CRE appreciation (3%) x years from sale date to the 1/1/2026 lien date, clamped [-5%, +30%].',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1cc7b3e1-7cfb-4886-821b-36d4bee9217a' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'NetAdjPct')) BEGIN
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
            '1cc7b3e1-7cfb-4886-821b-36d4bee9217a',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100018,
            'NetAdjPct',
            'Net Adj Pct',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bfb33692-b66b-423d-b5a0-4a75c23986e5' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'GrossAdjPct')) BEGIN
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
            'bfb33692-b66b-423d-b5a0-4a75c23986e5',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100019,
            'GrossAdjPct',
            'Gross Adj Pct',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '705934a0-80c4-4ab3-8da0-ebc21c238869' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'AdjustedPerUnit')) BEGIN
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
            '705934a0-80c4-4ab3-8da0-ebc21c238869',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100020,
            'AdjustedPerUnit',
            'Adjusted Per Unit',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0efc1f04-7a6b-4a0c-9c71-65d0f902b61f' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'SubjectIndicatedValue')) BEGIN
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
            '0efc1f04-7a6b-4a0c-9c71-65d0f902b61f',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100021,
            'SubjectIndicatedValue',
            'Subject Indicated Value',
            'AdjustedPerUnit x the subject''s denominator (SF or units) -- this comp''s indication of the subject''s total value.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3b1849fb-093a-4071-ae6c-ae2056dceb3b' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'SimilarityRank')) BEGIN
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
            '3b1849fb-093a-4071-ae6c-ae2056dceb3b',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100022,
            'SimilarityRank',
            'Similarity Rank',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5559569c-4a03-4c87-9129-4e795bad7d92' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'IsSelected')) BEGIN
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
            '5559569c-4a03-4c87-9129-4e795bad7d92',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100023,
            'IsSelected',
            'Is Selected',
            NULL,
            'bit',
            1,
            1,
            0,
            0,
            '(0)',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '51e432aa-1bf7-4cd4-901d-26b4cbafe118' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'DropReason')) BEGIN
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
            '51e432aa-1bf7-4cd4-901d-26b4cbafe118',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100024,
            'DropReason',
            'Drop Reason',
            NULL,
            'nvarchar',
            80,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4e51c046-e41d-453c-8cf0-fa41d1b70cc6' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = '__mj_CreatedAt')) BEGIN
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
            '4e51c046-e41d-453c-8cf0-fa41d1b70cc6',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100025,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9a2cbbdb-3237-4216-afe9-29cc50071367' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = '__mj_UpdatedAt')) BEGIN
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
            '9a2cbbdb-3237-4216-afe9-29cc50071367',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100026,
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

/* SQL text to insert entity field value with ID 81324c9b-4a27-4c2d-84aa-0e2f4373c912 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('81324c9b-4a27-4c2d-84aa-0e2f4373c912', 'FD3019AA-E43D-444D-A632-E23DE2052318', 1, '$/SF', '$/SF', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID e9718891-5054-4cf3-aaa9-ac4d442d4c92 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('e9718891-5054-4cf3-aaa9-ac4d442d4c92', 'FD3019AA-E43D-444D-A632-E23DE2052318', 2, '$/unit', '$/unit', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID FD3019AA-E43D-444D-A632-E23DE2052318 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='FD3019AA-E43D-444D-A632-E23DE2052318';


/* Create Entity Relationship: Source Documents -> Valuation Comps (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'a5d9e340-fba6-4eee-a965-ebc7487f2f90'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('a5d9e340-fba6-4eee-a965-ebc7487f2f90', '30AF9254-9D7A-442A-A064-0B4448E21AB1', '20711874-0B68-4C10-AE79-77B6A5479B87', 'SourceDocumentID', 'One To Many', 1, 1, 23, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Sale Transactions -> Valuation Comps (One To Many via SaleTransactionID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '958a6719-4b12-4ac5-835f-c10960a69a25'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('958a6719-4b12-4ac5-835f-c10960a69a25', 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', '20711874-0B68-4C10-AE79-77B6A5479B87', 'SaleTransactionID', 'One To Many', 1, 1, 1, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Valuation Analysis -> Valuation Comps (One To Many via ValuationAnalysisID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'd3e63732-6005-4f81-9e88-be1d9726be00'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('d3e63732-6005-4f81-9e88-be1d9726be00', '0D7C5F78-5879-430B-8D8F-F12FAB81DBC2', '20711874-0B68-4C10-AE79-77B6A5479B87', 'ValuationAnalysisID', 'One To Many', 1, 1, 1, GETUTCDATE(), GETUTCDATE())
   END;

/* Index for Foreign Keys for ValuationComp */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Valuation Comps
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ValuationAnalysisID in table ValuationComp
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ValuationComp_ValuationAnalysisID' 
    AND object_id = OBJECT_ID('[indiana_tax].[ValuationComp]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ValuationComp_ValuationAnalysisID ON [indiana_tax].[ValuationComp] ([ValuationAnalysisID]);

-- Index for foreign key SaleTransactionID in table ValuationComp
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ValuationComp_SaleTransactionID' 
    AND object_id = OBJECT_ID('[indiana_tax].[ValuationComp]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ValuationComp_SaleTransactionID ON [indiana_tax].[ValuationComp] ([SaleTransactionID]);

-- Index for foreign key SourceDocumentID in table ValuationComp
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ValuationComp_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[ValuationComp]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ValuationComp_SourceDocumentID ON [indiana_tax].[ValuationComp] ([SourceDocumentID]);

/* SQL text to update entity field related entity name field map for entity field ID 8CAAC3BC-B6F3-409F-9080-F913EB27E0CA */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='8CAAC3BC-B6F3-409F-9080-F913EB27E0CA', @RelatedEntityNameFieldMap='SaleTransaction';

/* Base View SQL for Valuation Comps */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Valuation Comps
-- Item: vwValuationComps
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Valuation Comps
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  ValuationComp
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwValuationComps]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwValuationComps];
GO

CREATE VIEW [indiana_tax].[vwValuationComps]
AS
SELECT
    v.*,
    indianataxSaleTransaction_SaleTransactionID.[SitusAddress] AS [SaleTransaction]
FROM
    [indiana_tax].[ValuationComp] AS v
LEFT OUTER JOIN
    [indiana_tax].[SaleTransaction] AS indianataxSaleTransaction_SaleTransactionID
  ON
    [v].[SaleTransactionID] = indianataxSaleTransaction_SaleTransactionID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwValuationComps] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Valuation Comps */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Valuation Comps
-- Item: Permissions for vwValuationComps
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwValuationComps] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Valuation Comps */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Valuation Comps
-- Item: spCreateValuationComp
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR ValuationComp
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateValuationComp]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateValuationComp];
GO

CREATE PROCEDURE [indiana_tax].[spCreateValuationComp]
    @ID uniqueidentifier = NULL,
    @ValuationAnalysisID uniqueidentifier,
    @SaleTransactionID_Clear bit = 0,
    @SaleTransactionID uniqueidentifier = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @UnitOfComparison nvarchar(10),
    @CompAddress_Clear bit = 0,
    @CompAddress nvarchar(300) = NULL,
    @CompSubmarket_Clear bit = 0,
    @CompSubmarket nvarchar(80) = NULL,
    @SaleDate_Clear bit = 0,
    @SaleDate date = NULL,
    @SalePrice_Clear bit = 0,
    @SalePrice decimal(14, 2) = NULL,
    @CompDenominator_Clear bit = 0,
    @CompDenominator decimal(14, 2) = NULL,
    @CompYearBuilt_Clear bit = 0,
    @CompYearBuilt smallint = NULL,
    @CompGradeOrdinal_Clear bit = 0,
    @CompGradeOrdinal decimal(4, 2) = NULL,
    @RawPerUnit_Clear bit = 0,
    @RawPerUnit decimal(14, 2) = NULL,
    @SizeAdjPct_Clear bit = 0,
    @SizeAdjPct decimal(6, 4) = NULL,
    @AgeAdjPct_Clear bit = 0,
    @AgeAdjPct decimal(6, 4) = NULL,
    @GradeAdjPct_Clear bit = 0,
    @GradeAdjPct decimal(6, 4) = NULL,
    @TimeAdjPct_Clear bit = 0,
    @TimeAdjPct decimal(6, 4) = NULL,
    @NetAdjPct_Clear bit = 0,
    @NetAdjPct decimal(6, 4) = NULL,
    @GrossAdjPct_Clear bit = 0,
    @GrossAdjPct decimal(6, 4) = NULL,
    @AdjustedPerUnit_Clear bit = 0,
    @AdjustedPerUnit decimal(14, 2) = NULL,
    @SubjectIndicatedValue_Clear bit = 0,
    @SubjectIndicatedValue decimal(14, 2) = NULL,
    @SimilarityRank_Clear bit = 0,
    @SimilarityRank int = NULL,
    @IsSelected bit = NULL,
    @DropReason_Clear bit = 0,
    @DropReason nvarchar(40) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[ValuationComp]
            (
                [ID],
                [ValuationAnalysisID],
                [SaleTransactionID],
                [SourceDocumentID],
                [UnitOfComparison],
                [CompAddress],
                [CompSubmarket],
                [SaleDate],
                [SalePrice],
                [CompDenominator],
                [CompYearBuilt],
                [CompGradeOrdinal],
                [RawPerUnit],
                [SizeAdjPct],
                [AgeAdjPct],
                [GradeAdjPct],
                [TimeAdjPct],
                [NetAdjPct],
                [GrossAdjPct],
                [AdjustedPerUnit],
                [SubjectIndicatedValue],
                [SimilarityRank],
                [IsSelected],
                [DropReason]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ValuationAnalysisID,
                CASE WHEN @SaleTransactionID_Clear = 1 THEN NULL ELSE ISNULL(@SaleTransactionID, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                @UnitOfComparison,
                CASE WHEN @CompAddress_Clear = 1 THEN NULL ELSE ISNULL(@CompAddress, NULL) END,
                CASE WHEN @CompSubmarket_Clear = 1 THEN NULL ELSE ISNULL(@CompSubmarket, NULL) END,
                CASE WHEN @SaleDate_Clear = 1 THEN NULL ELSE ISNULL(@SaleDate, NULL) END,
                CASE WHEN @SalePrice_Clear = 1 THEN NULL ELSE ISNULL(@SalePrice, NULL) END,
                CASE WHEN @CompDenominator_Clear = 1 THEN NULL ELSE ISNULL(@CompDenominator, NULL) END,
                CASE WHEN @CompYearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@CompYearBuilt, NULL) END,
                CASE WHEN @CompGradeOrdinal_Clear = 1 THEN NULL ELSE ISNULL(@CompGradeOrdinal, NULL) END,
                CASE WHEN @RawPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@RawPerUnit, NULL) END,
                CASE WHEN @SizeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@SizeAdjPct, NULL) END,
                CASE WHEN @AgeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@AgeAdjPct, NULL) END,
                CASE WHEN @GradeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@GradeAdjPct, NULL) END,
                CASE WHEN @TimeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@TimeAdjPct, NULL) END,
                CASE WHEN @NetAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@NetAdjPct, NULL) END,
                CASE WHEN @GrossAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@GrossAdjPct, NULL) END,
                CASE WHEN @AdjustedPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AdjustedPerUnit, NULL) END,
                CASE WHEN @SubjectIndicatedValue_Clear = 1 THEN NULL ELSE ISNULL(@SubjectIndicatedValue, NULL) END,
                CASE WHEN @SimilarityRank_Clear = 1 THEN NULL ELSE ISNULL(@SimilarityRank, NULL) END,
                ISNULL(@IsSelected, 0),
                CASE WHEN @DropReason_Clear = 1 THEN NULL ELSE ISNULL(@DropReason, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[ValuationComp]
            (
                [ValuationAnalysisID],
                [SaleTransactionID],
                [SourceDocumentID],
                [UnitOfComparison],
                [CompAddress],
                [CompSubmarket],
                [SaleDate],
                [SalePrice],
                [CompDenominator],
                [CompYearBuilt],
                [CompGradeOrdinal],
                [RawPerUnit],
                [SizeAdjPct],
                [AgeAdjPct],
                [GradeAdjPct],
                [TimeAdjPct],
                [NetAdjPct],
                [GrossAdjPct],
                [AdjustedPerUnit],
                [SubjectIndicatedValue],
                [SimilarityRank],
                [IsSelected],
                [DropReason]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ValuationAnalysisID,
                CASE WHEN @SaleTransactionID_Clear = 1 THEN NULL ELSE ISNULL(@SaleTransactionID, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                @UnitOfComparison,
                CASE WHEN @CompAddress_Clear = 1 THEN NULL ELSE ISNULL(@CompAddress, NULL) END,
                CASE WHEN @CompSubmarket_Clear = 1 THEN NULL ELSE ISNULL(@CompSubmarket, NULL) END,
                CASE WHEN @SaleDate_Clear = 1 THEN NULL ELSE ISNULL(@SaleDate, NULL) END,
                CASE WHEN @SalePrice_Clear = 1 THEN NULL ELSE ISNULL(@SalePrice, NULL) END,
                CASE WHEN @CompDenominator_Clear = 1 THEN NULL ELSE ISNULL(@CompDenominator, NULL) END,
                CASE WHEN @CompYearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@CompYearBuilt, NULL) END,
                CASE WHEN @CompGradeOrdinal_Clear = 1 THEN NULL ELSE ISNULL(@CompGradeOrdinal, NULL) END,
                CASE WHEN @RawPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@RawPerUnit, NULL) END,
                CASE WHEN @SizeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@SizeAdjPct, NULL) END,
                CASE WHEN @AgeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@AgeAdjPct, NULL) END,
                CASE WHEN @GradeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@GradeAdjPct, NULL) END,
                CASE WHEN @TimeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@TimeAdjPct, NULL) END,
                CASE WHEN @NetAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@NetAdjPct, NULL) END,
                CASE WHEN @GrossAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@GrossAdjPct, NULL) END,
                CASE WHEN @AdjustedPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AdjustedPerUnit, NULL) END,
                CASE WHEN @SubjectIndicatedValue_Clear = 1 THEN NULL ELSE ISNULL(@SubjectIndicatedValue, NULL) END,
                CASE WHEN @SimilarityRank_Clear = 1 THEN NULL ELSE ISNULL(@SimilarityRank, NULL) END,
                ISNULL(@IsSelected, 0),
                CASE WHEN @DropReason_Clear = 1 THEN NULL ELSE ISNULL(@DropReason, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwValuationComps] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateValuationComp] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Valuation Comps */

GRANT EXECUTE ON [indiana_tax].[spCreateValuationComp] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Valuation Comps */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Valuation Comps
-- Item: spUpdateValuationComp
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR ValuationComp
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateValuationComp]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateValuationComp];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateValuationComp]
    @ID uniqueidentifier,
    @ValuationAnalysisID uniqueidentifier = NULL,
    @SaleTransactionID_Clear bit = 0,
    @SaleTransactionID uniqueidentifier = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @UnitOfComparison nvarchar(10) = NULL,
    @CompAddress_Clear bit = 0,
    @CompAddress nvarchar(300) = NULL,
    @CompSubmarket_Clear bit = 0,
    @CompSubmarket nvarchar(80) = NULL,
    @SaleDate_Clear bit = 0,
    @SaleDate date = NULL,
    @SalePrice_Clear bit = 0,
    @SalePrice decimal(14, 2) = NULL,
    @CompDenominator_Clear bit = 0,
    @CompDenominator decimal(14, 2) = NULL,
    @CompYearBuilt_Clear bit = 0,
    @CompYearBuilt smallint = NULL,
    @CompGradeOrdinal_Clear bit = 0,
    @CompGradeOrdinal decimal(4, 2) = NULL,
    @RawPerUnit_Clear bit = 0,
    @RawPerUnit decimal(14, 2) = NULL,
    @SizeAdjPct_Clear bit = 0,
    @SizeAdjPct decimal(6, 4) = NULL,
    @AgeAdjPct_Clear bit = 0,
    @AgeAdjPct decimal(6, 4) = NULL,
    @GradeAdjPct_Clear bit = 0,
    @GradeAdjPct decimal(6, 4) = NULL,
    @TimeAdjPct_Clear bit = 0,
    @TimeAdjPct decimal(6, 4) = NULL,
    @NetAdjPct_Clear bit = 0,
    @NetAdjPct decimal(6, 4) = NULL,
    @GrossAdjPct_Clear bit = 0,
    @GrossAdjPct decimal(6, 4) = NULL,
    @AdjustedPerUnit_Clear bit = 0,
    @AdjustedPerUnit decimal(14, 2) = NULL,
    @SubjectIndicatedValue_Clear bit = 0,
    @SubjectIndicatedValue decimal(14, 2) = NULL,
    @SimilarityRank_Clear bit = 0,
    @SimilarityRank int = NULL,
    @IsSelected bit = NULL,
    @DropReason_Clear bit = 0,
    @DropReason nvarchar(40) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ValuationComp]
    SET
        [ValuationAnalysisID] = ISNULL(@ValuationAnalysisID, [ValuationAnalysisID]),
        [SaleTransactionID] = CASE WHEN @SaleTransactionID_Clear = 1 THEN NULL ELSE ISNULL(@SaleTransactionID, [SaleTransactionID]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END,
        [UnitOfComparison] = ISNULL(@UnitOfComparison, [UnitOfComparison]),
        [CompAddress] = CASE WHEN @CompAddress_Clear = 1 THEN NULL ELSE ISNULL(@CompAddress, [CompAddress]) END,
        [CompSubmarket] = CASE WHEN @CompSubmarket_Clear = 1 THEN NULL ELSE ISNULL(@CompSubmarket, [CompSubmarket]) END,
        [SaleDate] = CASE WHEN @SaleDate_Clear = 1 THEN NULL ELSE ISNULL(@SaleDate, [SaleDate]) END,
        [SalePrice] = CASE WHEN @SalePrice_Clear = 1 THEN NULL ELSE ISNULL(@SalePrice, [SalePrice]) END,
        [CompDenominator] = CASE WHEN @CompDenominator_Clear = 1 THEN NULL ELSE ISNULL(@CompDenominator, [CompDenominator]) END,
        [CompYearBuilt] = CASE WHEN @CompYearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@CompYearBuilt, [CompYearBuilt]) END,
        [CompGradeOrdinal] = CASE WHEN @CompGradeOrdinal_Clear = 1 THEN NULL ELSE ISNULL(@CompGradeOrdinal, [CompGradeOrdinal]) END,
        [RawPerUnit] = CASE WHEN @RawPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@RawPerUnit, [RawPerUnit]) END,
        [SizeAdjPct] = CASE WHEN @SizeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@SizeAdjPct, [SizeAdjPct]) END,
        [AgeAdjPct] = CASE WHEN @AgeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@AgeAdjPct, [AgeAdjPct]) END,
        [GradeAdjPct] = CASE WHEN @GradeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@GradeAdjPct, [GradeAdjPct]) END,
        [TimeAdjPct] = CASE WHEN @TimeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@TimeAdjPct, [TimeAdjPct]) END,
        [NetAdjPct] = CASE WHEN @NetAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@NetAdjPct, [NetAdjPct]) END,
        [GrossAdjPct] = CASE WHEN @GrossAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@GrossAdjPct, [GrossAdjPct]) END,
        [AdjustedPerUnit] = CASE WHEN @AdjustedPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AdjustedPerUnit, [AdjustedPerUnit]) END,
        [SubjectIndicatedValue] = CASE WHEN @SubjectIndicatedValue_Clear = 1 THEN NULL ELSE ISNULL(@SubjectIndicatedValue, [SubjectIndicatedValue]) END,
        [SimilarityRank] = CASE WHEN @SimilarityRank_Clear = 1 THEN NULL ELSE ISNULL(@SimilarityRank, [SimilarityRank]) END,
        [IsSelected] = ISNULL(@IsSelected, [IsSelected]),
        [DropReason] = CASE WHEN @DropReason_Clear = 1 THEN NULL ELSE ISNULL(@DropReason, [DropReason]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwValuationComps] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwValuationComps]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateValuationComp] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the ValuationComp table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateValuationComp]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateValuationComp];
GO
CREATE TRIGGER [indiana_tax].trgUpdateValuationComp
ON [indiana_tax].[ValuationComp]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ValuationComp]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[ValuationComp] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Valuation Comps */

GRANT EXECUTE ON [indiana_tax].[spUpdateValuationComp] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Valuation Comps */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Valuation Comps
-- Item: spDeleteValuationComp
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR ValuationComp
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteValuationComp]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteValuationComp];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteValuationComp]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[ValuationComp]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteValuationComp] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Valuation Comps */

GRANT EXECUTE ON [indiana_tax].[spDeleteValuationComp] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 1 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'da0c9331-a37c-4e47-8081-1382bbd3d419' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = 'SaleTransaction')) BEGIN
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
            'da0c9331-a37c-4e47-8081-1382bbd3d419',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100053,
            'SaleTransaction',
            'Sale Transaction',
            NULL,
            'nvarchar',
            400,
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

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = '153BEDCD-E9E9-4996-B41E-0132B6A77007'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '153BEDCD-E9E9-4996-B41E-0132B6A77007'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'C3A98FA0-18CE-4959-A7AF-D555B80D6436'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'C2D940F1-210B-4AE2-B306-541C4B249E2F'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '705934A0-80C4-4AB3-8DA0-EBC21C238869'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '0EFC1F04-7A6B-4A0C-9C71-65D0F902B61F'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '5559569C-4A03-4C87-9129-4E795BAD7D92'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '153BEDCD-E9E9-4996-B41E-0132B6A77007'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '47F3806D-E830-4DDA-AB7F-211DEE473879'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '47F3806D-E830-4DDA-AB7F-211DEE473879'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 27 fields */

-- UPDATE Entity Field Category Info Valuation Comps.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D6AB5B51-B0A3-433C-B722-77A45AC72F29' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.ValuationAnalysisID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'Valuation Analysis',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4FF09F47-8992-46A2-A069-0AC24D744E3D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.SaleTransactionID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'Sale Transaction',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8CAAC3BC-B6F3-409F-9080-F913EB27E0CA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '18E71B8A-2525-4077-B53C-D7F0E8ED541E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.CompAddress 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Comparable Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Comparable Address',
   ExtendedType = 'GeoAddress',
   CodeType = NULL
WHERE 
   ID = '153BEDCD-E9E9-4996-B41E-0132B6A77007' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.CompSubmarket 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Comparable Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Comparable Submarket',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '47F3806D-E830-4DDA-AB7F-211DEE473879' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.UnitOfComparison 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Comparable Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Unit of Comparison',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FD3019AA-E43D-444D-A632-E23DE2052318' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.SaleDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Sale Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C3A98FA0-18CE-4959-A7AF-D555B80D6436' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.SalePrice 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Sale Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C2D940F1-210B-4AE2-B306-541C4B249E2F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.CompDenominator 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Comparable Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Comparable Denominator',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '215A44C8-0749-43F6-BCDB-334B07F74679' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.CompYearBuilt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Comparable Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Year Built',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4C0DF175-CD48-46C0-8DEF-AD8114F3CD4C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.CompGradeOrdinal 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Comparable Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Grade',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BA7026EC-A871-4FF8-8F33-452889442B84' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.RawPerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Sale Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Raw Price Per Unit',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D727D706-8126-4E4B-B6F5-17162D86B438' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.SizeAdjPct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Adjustment Factors',
   GeneratedFormSection = 'Category',
   DisplayName = 'Size Adjustment %',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '87EBE606-B1FA-4D4F-825D-AD092E661FE0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.AgeAdjPct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Adjustment Factors',
   GeneratedFormSection = 'Category',
   DisplayName = 'Age Adjustment %',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '630D61CD-2F07-4E33-A100-D5231D9D971B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.GradeAdjPct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Adjustment Factors',
   GeneratedFormSection = 'Category',
   DisplayName = 'Grade Adjustment %',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C08964AD-ECE9-473E-9191-24A308F09A31' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.TimeAdjPct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Adjustment Factors',
   GeneratedFormSection = 'Category',
   DisplayName = 'Time Adjustment %',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9F0116D7-2388-4F1E-AFF8-42DC2CD22ECD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.NetAdjPct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Adjustment Results',
   GeneratedFormSection = 'Category',
   DisplayName = 'Net Adjustment %',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1CC7B3E1-7CFB-4886-821B-36D4BEE9217A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.GrossAdjPct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Adjustment Results',
   GeneratedFormSection = 'Category',
   DisplayName = 'Gross Adjustment %',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BFB33692-B66B-423D-B5A0-4A75C23986E5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.AdjustedPerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Adjustment Results',
   GeneratedFormSection = 'Category',
   DisplayName = 'Adjusted Price Per Unit',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '705934A0-80C4-4AB3-8DA0-EBC21C238869' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.SubjectIndicatedValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Results',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0EFC1F04-7A6B-4A0C-9C71-65D0F902B61F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.SimilarityRank 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Selection Criteria',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3B1849FB-093A-4071-AE6C-AE2056DCEB3B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.IsSelected 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Selection Criteria',
   GeneratedFormSection = 'Category',
   DisplayName = 'Selected',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5559569C-4A03-4C87-9129-4E795BAD7D92' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.DropReason 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Selection Criteria',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '51E432AA-1BF7-4CD4-901D-26B4CBAFE118' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.SaleTransaction 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Reference',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DA0C9331-A37C-4E47-8081-1382BBD3D419' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4E51C046-E41D-453C-8CF0-FA41D1B70CC6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Valuation Comps.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9A2CBBDB-3237-4216-AFE9-29CC50071367' AND AutoUpdateCategory = 1;

/* Set SupportsGeoCoding = true for Valuation Comps */

            UPDATE [${flyway:defaultSchema}].[Entity]
            SET [SupportsGeoCoding] = 1
            WHERE [ID] = '20711874-0B68-4C10-AE79-77B6A5479B87' AND [AutoUpdateSupportsGeoCoding] = 1;

/* Set entity icon to fa fa-chart-line */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-chart-line', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '20711874-0B68-4C10-AE79-77B6A5479B87';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('a98d5fdf-a449-481c-abc3-d8819ae04617', '20711874-0B68-4C10-AE79-77B6A5479B87', 'FieldCategoryInfo', '{"Valuation Reference":{"icon":"fa fa-link","description":"Foreign key references to parent valuation analysis and supporting documents"},"Comparable Property Details":{"icon":"fa fa-home","description":"Physical characteristics and specifications of the comparable property"},"Sale Information":{"icon":"fa fa-handshake","description":"Original sale transaction data for the comparable property"},"Adjustment Factors":{"icon":"fa fa-sliders-h","description":"Individual adjustment percentages for size, age, grade, and time to subject"},"Adjustment Results":{"icon":"fa fa-calculator","description":"Combined adjustment results and final adjusted price per unit"},"Valuation Results":{"icon":"fa fa-dollar-sign","description":"Final valuation indication from this comparable"},"Selection Criteria":{"icon":"fa fa-filter","description":"Ranking, selection status, and exclusion criteria for comp cluster filtering"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('1ede0c31-3f08-493c-af54-08fd8209ba71', '20711874-0B68-4C10-AE79-77B6A5479B87', 'FieldCategoryIcons', '{"Valuation Reference":"fa fa-link","Comparable Property Details":"fa fa-home","Sale Information":"fa fa-handshake","Adjustment Factors":"fa fa-sliders-h","Adjustment Results":"fa fa-calculator","Valuation Results":"fa fa-dollar-sign","Selection Criteria":"fa fa-filter","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=false for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 0, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '20711874-0B68-4C10-AE79-77B6A5479B87';

/* Index for Foreign Keys for ValuationComp */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Valuation Comps
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ValuationAnalysisID in table ValuationComp
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ValuationComp_ValuationAnalysisID' 
    AND object_id = OBJECT_ID('[indiana_tax].[ValuationComp]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ValuationComp_ValuationAnalysisID ON [indiana_tax].[ValuationComp] ([ValuationAnalysisID]);

-- Index for foreign key SaleTransactionID in table ValuationComp
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ValuationComp_SaleTransactionID' 
    AND object_id = OBJECT_ID('[indiana_tax].[ValuationComp]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ValuationComp_SaleTransactionID ON [indiana_tax].[ValuationComp] ([SaleTransactionID]);

-- Index for foreign key SourceDocumentID in table ValuationComp
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ValuationComp_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[ValuationComp]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ValuationComp_SourceDocumentID ON [indiana_tax].[ValuationComp] ([SourceDocumentID]);

/* Base View SQL for Valuation Comps */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Valuation Comps
-- Item: vwValuationComps
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Valuation Comps
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  ValuationComp
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwValuationComps]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwValuationComps];
GO

CREATE VIEW [indiana_tax].[vwValuationComps]
AS
SELECT
    v.*,
    indianataxSaleTransaction_SaleTransactionID.[SitusAddress] AS [SaleTransaction],
    ${flyway:defaultSchema}_rgc.[Latitude] AS [${flyway:defaultSchema}_Latitude],
    ${flyway:defaultSchema}_rgc.[Longitude] AS [${flyway:defaultSchema}_Longitude]
FROM
    [indiana_tax].[ValuationComp] AS v
LEFT OUTER JOIN
    [indiana_tax].[SaleTransaction] AS indianataxSaleTransaction_SaleTransactionID
  ON
    [v].[SaleTransactionID] = indianataxSaleTransaction_SaleTransactionID.[ID]
LEFT OUTER JOIN
    [${flyway:defaultSchema}].[vwRecordGeoCodes] AS ${flyway:defaultSchema}_rgc
  ON
    ${flyway:defaultSchema}_rgc.[EntityID] = '20711874-0B68-4C10-AE79-77B6A5479B87'
    AND ${flyway:defaultSchema}_rgc.[RecordID] = CAST([v].[ID] AS NVARCHAR(450))
    AND ${flyway:defaultSchema}_rgc.[LocationType] = 'Primary'
GO
GRANT SELECT ON [indiana_tax].[vwValuationComps] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Valuation Comps */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Valuation Comps
-- Item: Permissions for vwValuationComps
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwValuationComps] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Valuation Comps */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Valuation Comps
-- Item: spCreateValuationComp
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR ValuationComp
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateValuationComp]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateValuationComp];
GO

CREATE PROCEDURE [indiana_tax].[spCreateValuationComp]
    @ID uniqueidentifier = NULL,
    @ValuationAnalysisID uniqueidentifier,
    @SaleTransactionID_Clear bit = 0,
    @SaleTransactionID uniqueidentifier = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @UnitOfComparison nvarchar(10),
    @CompAddress_Clear bit = 0,
    @CompAddress nvarchar(300) = NULL,
    @CompSubmarket_Clear bit = 0,
    @CompSubmarket nvarchar(80) = NULL,
    @SaleDate_Clear bit = 0,
    @SaleDate date = NULL,
    @SalePrice_Clear bit = 0,
    @SalePrice decimal(14, 2) = NULL,
    @CompDenominator_Clear bit = 0,
    @CompDenominator decimal(14, 2) = NULL,
    @CompYearBuilt_Clear bit = 0,
    @CompYearBuilt smallint = NULL,
    @CompGradeOrdinal_Clear bit = 0,
    @CompGradeOrdinal decimal(4, 2) = NULL,
    @RawPerUnit_Clear bit = 0,
    @RawPerUnit decimal(14, 2) = NULL,
    @SizeAdjPct_Clear bit = 0,
    @SizeAdjPct decimal(6, 4) = NULL,
    @AgeAdjPct_Clear bit = 0,
    @AgeAdjPct decimal(6, 4) = NULL,
    @GradeAdjPct_Clear bit = 0,
    @GradeAdjPct decimal(6, 4) = NULL,
    @TimeAdjPct_Clear bit = 0,
    @TimeAdjPct decimal(6, 4) = NULL,
    @NetAdjPct_Clear bit = 0,
    @NetAdjPct decimal(6, 4) = NULL,
    @GrossAdjPct_Clear bit = 0,
    @GrossAdjPct decimal(6, 4) = NULL,
    @AdjustedPerUnit_Clear bit = 0,
    @AdjustedPerUnit decimal(14, 2) = NULL,
    @SubjectIndicatedValue_Clear bit = 0,
    @SubjectIndicatedValue decimal(14, 2) = NULL,
    @SimilarityRank_Clear bit = 0,
    @SimilarityRank int = NULL,
    @IsSelected bit = NULL,
    @DropReason_Clear bit = 0,
    @DropReason nvarchar(40) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[ValuationComp]
            (
                [ID],
                [ValuationAnalysisID],
                [SaleTransactionID],
                [SourceDocumentID],
                [UnitOfComparison],
                [CompAddress],
                [CompSubmarket],
                [SaleDate],
                [SalePrice],
                [CompDenominator],
                [CompYearBuilt],
                [CompGradeOrdinal],
                [RawPerUnit],
                [SizeAdjPct],
                [AgeAdjPct],
                [GradeAdjPct],
                [TimeAdjPct],
                [NetAdjPct],
                [GrossAdjPct],
                [AdjustedPerUnit],
                [SubjectIndicatedValue],
                [SimilarityRank],
                [IsSelected],
                [DropReason]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ValuationAnalysisID,
                CASE WHEN @SaleTransactionID_Clear = 1 THEN NULL ELSE ISNULL(@SaleTransactionID, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                @UnitOfComparison,
                CASE WHEN @CompAddress_Clear = 1 THEN NULL ELSE ISNULL(@CompAddress, NULL) END,
                CASE WHEN @CompSubmarket_Clear = 1 THEN NULL ELSE ISNULL(@CompSubmarket, NULL) END,
                CASE WHEN @SaleDate_Clear = 1 THEN NULL ELSE ISNULL(@SaleDate, NULL) END,
                CASE WHEN @SalePrice_Clear = 1 THEN NULL ELSE ISNULL(@SalePrice, NULL) END,
                CASE WHEN @CompDenominator_Clear = 1 THEN NULL ELSE ISNULL(@CompDenominator, NULL) END,
                CASE WHEN @CompYearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@CompYearBuilt, NULL) END,
                CASE WHEN @CompGradeOrdinal_Clear = 1 THEN NULL ELSE ISNULL(@CompGradeOrdinal, NULL) END,
                CASE WHEN @RawPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@RawPerUnit, NULL) END,
                CASE WHEN @SizeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@SizeAdjPct, NULL) END,
                CASE WHEN @AgeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@AgeAdjPct, NULL) END,
                CASE WHEN @GradeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@GradeAdjPct, NULL) END,
                CASE WHEN @TimeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@TimeAdjPct, NULL) END,
                CASE WHEN @NetAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@NetAdjPct, NULL) END,
                CASE WHEN @GrossAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@GrossAdjPct, NULL) END,
                CASE WHEN @AdjustedPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AdjustedPerUnit, NULL) END,
                CASE WHEN @SubjectIndicatedValue_Clear = 1 THEN NULL ELSE ISNULL(@SubjectIndicatedValue, NULL) END,
                CASE WHEN @SimilarityRank_Clear = 1 THEN NULL ELSE ISNULL(@SimilarityRank, NULL) END,
                ISNULL(@IsSelected, 0),
                CASE WHEN @DropReason_Clear = 1 THEN NULL ELSE ISNULL(@DropReason, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[ValuationComp]
            (
                [ValuationAnalysisID],
                [SaleTransactionID],
                [SourceDocumentID],
                [UnitOfComparison],
                [CompAddress],
                [CompSubmarket],
                [SaleDate],
                [SalePrice],
                [CompDenominator],
                [CompYearBuilt],
                [CompGradeOrdinal],
                [RawPerUnit],
                [SizeAdjPct],
                [AgeAdjPct],
                [GradeAdjPct],
                [TimeAdjPct],
                [NetAdjPct],
                [GrossAdjPct],
                [AdjustedPerUnit],
                [SubjectIndicatedValue],
                [SimilarityRank],
                [IsSelected],
                [DropReason]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ValuationAnalysisID,
                CASE WHEN @SaleTransactionID_Clear = 1 THEN NULL ELSE ISNULL(@SaleTransactionID, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                @UnitOfComparison,
                CASE WHEN @CompAddress_Clear = 1 THEN NULL ELSE ISNULL(@CompAddress, NULL) END,
                CASE WHEN @CompSubmarket_Clear = 1 THEN NULL ELSE ISNULL(@CompSubmarket, NULL) END,
                CASE WHEN @SaleDate_Clear = 1 THEN NULL ELSE ISNULL(@SaleDate, NULL) END,
                CASE WHEN @SalePrice_Clear = 1 THEN NULL ELSE ISNULL(@SalePrice, NULL) END,
                CASE WHEN @CompDenominator_Clear = 1 THEN NULL ELSE ISNULL(@CompDenominator, NULL) END,
                CASE WHEN @CompYearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@CompYearBuilt, NULL) END,
                CASE WHEN @CompGradeOrdinal_Clear = 1 THEN NULL ELSE ISNULL(@CompGradeOrdinal, NULL) END,
                CASE WHEN @RawPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@RawPerUnit, NULL) END,
                CASE WHEN @SizeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@SizeAdjPct, NULL) END,
                CASE WHEN @AgeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@AgeAdjPct, NULL) END,
                CASE WHEN @GradeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@GradeAdjPct, NULL) END,
                CASE WHEN @TimeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@TimeAdjPct, NULL) END,
                CASE WHEN @NetAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@NetAdjPct, NULL) END,
                CASE WHEN @GrossAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@GrossAdjPct, NULL) END,
                CASE WHEN @AdjustedPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AdjustedPerUnit, NULL) END,
                CASE WHEN @SubjectIndicatedValue_Clear = 1 THEN NULL ELSE ISNULL(@SubjectIndicatedValue, NULL) END,
                CASE WHEN @SimilarityRank_Clear = 1 THEN NULL ELSE ISNULL(@SimilarityRank, NULL) END,
                ISNULL(@IsSelected, 0),
                CASE WHEN @DropReason_Clear = 1 THEN NULL ELSE ISNULL(@DropReason, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwValuationComps] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateValuationComp] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Valuation Comps */

GRANT EXECUTE ON [indiana_tax].[spCreateValuationComp] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Valuation Comps */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Valuation Comps
-- Item: spUpdateValuationComp
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR ValuationComp
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateValuationComp]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateValuationComp];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateValuationComp]
    @ID uniqueidentifier,
    @ValuationAnalysisID uniqueidentifier = NULL,
    @SaleTransactionID_Clear bit = 0,
    @SaleTransactionID uniqueidentifier = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @UnitOfComparison nvarchar(10) = NULL,
    @CompAddress_Clear bit = 0,
    @CompAddress nvarchar(300) = NULL,
    @CompSubmarket_Clear bit = 0,
    @CompSubmarket nvarchar(80) = NULL,
    @SaleDate_Clear bit = 0,
    @SaleDate date = NULL,
    @SalePrice_Clear bit = 0,
    @SalePrice decimal(14, 2) = NULL,
    @CompDenominator_Clear bit = 0,
    @CompDenominator decimal(14, 2) = NULL,
    @CompYearBuilt_Clear bit = 0,
    @CompYearBuilt smallint = NULL,
    @CompGradeOrdinal_Clear bit = 0,
    @CompGradeOrdinal decimal(4, 2) = NULL,
    @RawPerUnit_Clear bit = 0,
    @RawPerUnit decimal(14, 2) = NULL,
    @SizeAdjPct_Clear bit = 0,
    @SizeAdjPct decimal(6, 4) = NULL,
    @AgeAdjPct_Clear bit = 0,
    @AgeAdjPct decimal(6, 4) = NULL,
    @GradeAdjPct_Clear bit = 0,
    @GradeAdjPct decimal(6, 4) = NULL,
    @TimeAdjPct_Clear bit = 0,
    @TimeAdjPct decimal(6, 4) = NULL,
    @NetAdjPct_Clear bit = 0,
    @NetAdjPct decimal(6, 4) = NULL,
    @GrossAdjPct_Clear bit = 0,
    @GrossAdjPct decimal(6, 4) = NULL,
    @AdjustedPerUnit_Clear bit = 0,
    @AdjustedPerUnit decimal(14, 2) = NULL,
    @SubjectIndicatedValue_Clear bit = 0,
    @SubjectIndicatedValue decimal(14, 2) = NULL,
    @SimilarityRank_Clear bit = 0,
    @SimilarityRank int = NULL,
    @IsSelected bit = NULL,
    @DropReason_Clear bit = 0,
    @DropReason nvarchar(40) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ValuationComp]
    SET
        [ValuationAnalysisID] = ISNULL(@ValuationAnalysisID, [ValuationAnalysisID]),
        [SaleTransactionID] = CASE WHEN @SaleTransactionID_Clear = 1 THEN NULL ELSE ISNULL(@SaleTransactionID, [SaleTransactionID]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END,
        [UnitOfComparison] = ISNULL(@UnitOfComparison, [UnitOfComparison]),
        [CompAddress] = CASE WHEN @CompAddress_Clear = 1 THEN NULL ELSE ISNULL(@CompAddress, [CompAddress]) END,
        [CompSubmarket] = CASE WHEN @CompSubmarket_Clear = 1 THEN NULL ELSE ISNULL(@CompSubmarket, [CompSubmarket]) END,
        [SaleDate] = CASE WHEN @SaleDate_Clear = 1 THEN NULL ELSE ISNULL(@SaleDate, [SaleDate]) END,
        [SalePrice] = CASE WHEN @SalePrice_Clear = 1 THEN NULL ELSE ISNULL(@SalePrice, [SalePrice]) END,
        [CompDenominator] = CASE WHEN @CompDenominator_Clear = 1 THEN NULL ELSE ISNULL(@CompDenominator, [CompDenominator]) END,
        [CompYearBuilt] = CASE WHEN @CompYearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@CompYearBuilt, [CompYearBuilt]) END,
        [CompGradeOrdinal] = CASE WHEN @CompGradeOrdinal_Clear = 1 THEN NULL ELSE ISNULL(@CompGradeOrdinal, [CompGradeOrdinal]) END,
        [RawPerUnit] = CASE WHEN @RawPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@RawPerUnit, [RawPerUnit]) END,
        [SizeAdjPct] = CASE WHEN @SizeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@SizeAdjPct, [SizeAdjPct]) END,
        [AgeAdjPct] = CASE WHEN @AgeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@AgeAdjPct, [AgeAdjPct]) END,
        [GradeAdjPct] = CASE WHEN @GradeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@GradeAdjPct, [GradeAdjPct]) END,
        [TimeAdjPct] = CASE WHEN @TimeAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@TimeAdjPct, [TimeAdjPct]) END,
        [NetAdjPct] = CASE WHEN @NetAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@NetAdjPct, [NetAdjPct]) END,
        [GrossAdjPct] = CASE WHEN @GrossAdjPct_Clear = 1 THEN NULL ELSE ISNULL(@GrossAdjPct, [GrossAdjPct]) END,
        [AdjustedPerUnit] = CASE WHEN @AdjustedPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AdjustedPerUnit, [AdjustedPerUnit]) END,
        [SubjectIndicatedValue] = CASE WHEN @SubjectIndicatedValue_Clear = 1 THEN NULL ELSE ISNULL(@SubjectIndicatedValue, [SubjectIndicatedValue]) END,
        [SimilarityRank] = CASE WHEN @SimilarityRank_Clear = 1 THEN NULL ELSE ISNULL(@SimilarityRank, [SimilarityRank]) END,
        [IsSelected] = ISNULL(@IsSelected, [IsSelected]),
        [DropReason] = CASE WHEN @DropReason_Clear = 1 THEN NULL ELSE ISNULL(@DropReason, [DropReason]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwValuationComps] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwValuationComps]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateValuationComp] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the ValuationComp table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateValuationComp]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateValuationComp];
GO
CREATE TRIGGER [indiana_tax].trgUpdateValuationComp
ON [indiana_tax].[ValuationComp]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ValuationComp]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[ValuationComp] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Valuation Comps */

GRANT EXECUTE ON [indiana_tax].[spUpdateValuationComp] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Valuation Comps */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Valuation Comps
-- Item: spDeleteValuationComp
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR ValuationComp
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteValuationComp]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteValuationComp];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteValuationComp]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[ValuationComp]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteValuationComp] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Valuation Comps */

GRANT EXECUTE ON [indiana_tax].[spDeleteValuationComp] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2e8d11c0-fab4-4b52-a671-7194f225b9fc' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = '${flyway:defaultSchema}_Latitude')) BEGIN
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
            '2e8d11c0-fab4-4b52-a671-7194f225b9fc',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100055,
            '${flyway:defaultSchema}_Latitude',
            'Mj Latitude',
            NULL,
            'decimal',
            9,
            10,
            6,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '21670779-2303-4ecd-b1e4-0ec1e9d6fb04' OR (EntityID = '20711874-0B68-4C10-AE79-77B6A5479B87' AND Name = '${flyway:defaultSchema}_Longitude')) BEGIN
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
            '21670779-2303-4ecd-b1e4-0ec1e9d6fb04',
            '20711874-0B68-4C10-AE79-77B6A5479B87', -- Entity: Valuation Comps
            100056,
            '${flyway:defaultSchema}_Longitude',
            'Mj Longitude',
            NULL,
            'decimal',
            9,
            10,
            6,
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

/* Set ExtendedType=GeoLatitude on virtual geo fields */
UPDATE [${flyway:defaultSchema}].[EntityField] SET [ExtendedType] = 'GeoLatitude' WHERE [Name] = '${flyway:defaultSchema}_Latitude' AND [ExtendedType] IS NULL AND [EntityID] IN ('20711874-0B68-4C10-AE79-77B6A5479B87');

/* Set ExtendedType=GeoLongitude on virtual geo fields */
UPDATE [${flyway:defaultSchema}].[EntityField] SET [ExtendedType] = 'GeoLongitude' WHERE [Name] = '${flyway:defaultSchema}_Longitude' AND [ExtendedType] IS NULL AND [EntityID] IN ('20711874-0B68-4C10-AE79-77B6A5479B87');

