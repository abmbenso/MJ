/* SQL generated to create new entity Document Catalogs */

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
         '8ad647a6-9ca6-436e-af63-1d47c222ae4d',
         'Document Catalogs',
         NULL,
         'One row per document discovered while scanning a SourceRegistry entry, whether or not it was fully ingested. This is the overall inventory of everything reviewed and considered — a document evaluated and excluded (e.g. a budget memo, not property-tax related) gets a row here same as one that was pulled in; SourceDocumentID links to the real stored document only once ingested.',
         NULL,
         'DocumentCatalog',
         'vwDocumentCatalogs',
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

/* SQL generated to add new entity Document Catalogs to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '8ad647a6-9ca6-436e-af63-1d47c222ae4d', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Document Catalogs for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('8ad647a6-9ca6-436e-af63-1d47c222ae4d', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Document Catalogs for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('8ad647a6-9ca6-436e-af63-1d47c222ae4d', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Document Catalogs for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('8ad647a6-9ca6-436e-af63-1d47c222ae4d', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity Source Registries */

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
         '530ea6c4-17bb-4e66-b392-e5eb61f34589',
         'Source Registries',
         NULL,
         'A source we monitor for property-tax documents — a DLGF page, the IBTR site, a statewide dataset, a county FOIA feed. This is the "what exists and are we watching it" inventory; individual documents found by scanning a source are DocumentCatalog rows.',
         NULL,
         'SourceRegistry',
         'vwSourceRegistries',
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

/* SQL generated to add new entity Source Registries to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '530ea6c4-17bb-4e66-b392-e5eb61f34589', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Source Registries for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('530ea6c4-17bb-4e66-b392-e5eb61f34589', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Source Registries for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('530ea6c4-17bb-4e66-b392-e5eb61f34589', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Source Registries for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('530ea6c4-17bb-4e66-b392-e5eb61f34589', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.DocumentCatalog */
ALTER TABLE [indiana_tax].[DocumentCatalog] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.DocumentCatalog */
UPDATE [indiana_tax].[DocumentCatalog] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.DocumentCatalog */
ALTER TABLE [indiana_tax].[DocumentCatalog] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.DocumentCatalog */
ALTER TABLE [indiana_tax].[DocumentCatalog] ADD CONSTRAINT [DF_indiana_tax_DocumentCatalog___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.DocumentCatalog */
ALTER TABLE [indiana_tax].[DocumentCatalog] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.DocumentCatalog */
UPDATE [indiana_tax].[DocumentCatalog] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.DocumentCatalog */
ALTER TABLE [indiana_tax].[DocumentCatalog] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.DocumentCatalog */
ALTER TABLE [indiana_tax].[DocumentCatalog] ADD CONSTRAINT [DF_indiana_tax_DocumentCatalog___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.SourceRegistry */
ALTER TABLE [indiana_tax].[SourceRegistry] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.SourceRegistry */
UPDATE [indiana_tax].[SourceRegistry] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.SourceRegistry */
ALTER TABLE [indiana_tax].[SourceRegistry] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.SourceRegistry */
ALTER TABLE [indiana_tax].[SourceRegistry] ADD CONSTRAINT [DF_indiana_tax_SourceRegistry___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.SourceRegistry */
ALTER TABLE [indiana_tax].[SourceRegistry] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.SourceRegistry */
UPDATE [indiana_tax].[SourceRegistry] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.SourceRegistry */
ALTER TABLE [indiana_tax].[SourceRegistry] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.SourceRegistry */
ALTER TABLE [indiana_tax].[SourceRegistry] ADD CONSTRAINT [DF_indiana_tax_SourceRegistry___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 26 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c21d1e7b-b513-44c2-bcbf-701c38ba98be' OR (EntityID = '30AF9254-9D7A-442A-A064-0B4448E21AB1' AND Name = 'DocumentDate')) BEGIN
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
            'c21d1e7b-b513-44c2-bcbf-701c38ba98be',
            '30AF9254-9D7A-442A-A064-0B4448E21AB1', -- Entity: Source Documents
            100023,
            'DocumentDate',
            'Document Date',
            'The date the document itself is dated/effective (a memo''s issue date, a decision''s date) — distinct from RetrievedAt, which is when WE fetched it. NULL where the document has no single clear date (e.g. a multi-year-cycle reference text).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '70dbf777-774a-4a88-887d-06241a497ccc' OR (EntityID = '30AF9254-9D7A-442A-A064-0B4448E21AB1' AND Name = 'LastVerifiedAt')) BEGIN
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
            '70dbf777-774a-4a88-887d-06241a497ccc',
            '30AF9254-9D7A-442A-A064-0B4448E21AB1', -- Entity: Source Documents
            100024,
            'LastVerifiedAt',
            'Last Verified At',
            'The last time this exact document was re-checked, whether or not the content had changed (RetrievedAt only updates on a real change). Updated on every scan so "checked recently, unchanged" is distinguishable from "not looked at in months."',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c49d5ee2-7dd6-4f16-af92-f2a4f23aee2a' OR (EntityID = '8AD647A6-9CA6-436E-AF63-1D47C222AE4D' AND Name = 'ID')) BEGIN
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
            'c49d5ee2-7dd6-4f16-af92-f2a4f23aee2a',
            '8AD647A6-9CA6-436E-AF63-1D47C222AE4D', -- Entity: Document Catalogs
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a3be82f5-f0a3-4e26-ae37-a8af90cbd332' OR (EntityID = '8AD647A6-9CA6-436E-AF63-1D47C222AE4D' AND Name = 'SourceRegistryID')) BEGIN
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
            'a3be82f5-f0a3-4e26-ae37-a8af90cbd332',
            '8AD647A6-9CA6-436E-AF63-1D47C222AE4D', -- Entity: Document Catalogs
            100002,
            'SourceRegistryID',
            'Source Registry ID',
            'Which source this document was discovered on.',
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
            '530EA6C4-17BB-4E66-B392-E5EB61F34589',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9f611066-0a8d-4597-9d62-3d8ee59c1713' OR (EntityID = '8AD647A6-9CA6-436E-AF63-1D47C222AE4D' AND Name = 'URL')) BEGIN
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
            '9f611066-0a8d-4597-9d62-3d8ee59c1713',
            '8AD647A6-9CA6-436E-AF63-1D47C222AE4D', -- Entity: Document Catalogs
            100003,
            'URL',
            'URL',
            'The document''s URL (or local file path for non-web sources). Unique — the catalog''s identity key for a document.',
            'nvarchar',
            2000,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4920dc8b-e6c2-452d-93d2-b33e4fdc8d2a' OR (EntityID = '8AD647A6-9CA6-436E-AF63-1D47C222AE4D' AND Name = 'Title')) BEGIN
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
            '4920dc8b-e6c2-452d-93d2-b33e4fdc8d2a',
            '8AD647A6-9CA6-436E-AF63-1D47C222AE4D', -- Entity: Document Catalogs
            100004,
            'Title',
            'Title',
            'Title/description as it appeared on the source page at discovery time.',
            'nvarchar',
            1000,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd797648e-8e8b-4eb7-8856-99a55e9e538a' OR (EntityID = '8AD647A6-9CA6-436E-AF63-1D47C222AE4D' AND Name = 'DiscoveredAt')) BEGIN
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
            'd797648e-8e8b-4eb7-8856-99a55e9e538a',
            '8AD647A6-9CA6-436E-AF63-1D47C222AE4D', -- Entity: Document Catalogs
            100005,
            'DiscoveredAt',
            'Discovered At',
            'When we first became aware of this document (found it listed on the source), independent of whether/when it was ingested.',
            'datetimeoffset',
            10,
            34,
            7,
            0,
            'sysdatetimeoffset()',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a41f11c9-9ce4-4ba9-ba2a-d442e9ca1e20' OR (EntityID = '8AD647A6-9CA6-436E-AF63-1D47C222AE4D' AND Name = 'DocumentDate')) BEGIN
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
            'a41f11c9-9ce4-4ba9-ba2a-d442e9ca1e20',
            '8AD647A6-9CA6-436E-AF63-1D47C222AE4D', -- Entity: Document Catalogs
            100006,
            'DocumentDate',
            'Document Date',
            'The date the document itself is dated/effective, as best determined at cataloging time (e.g. a memo''s stated issue date on the index page).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1a115604-fdf3-416d-86ce-8a6c3f298893' OR (EntityID = '8AD647A6-9CA6-436E-AF63-1D47C222AE4D' AND Name = 'IsPropertyTaxRelevant')) BEGIN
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
            '1a115604-fdf3-416d-86ce-8a6c3f298893',
            '8AD647A6-9CA6-436E-AF63-1D47C222AE4D', -- Entity: Document Catalogs
            100007,
            'IsPropertyTaxRelevant',
            'Is Property Tax Relevant',
            'Whether this document is relevant to real property taxation. NULL = not yet evaluated; 1/0 = evaluated and included/excluded.',
            'bit',
            1,
            1,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '216b464d-36ab-4f09-a7e9-3233ab718741' OR (EntityID = '8AD647A6-9CA6-436E-AF63-1D47C222AE4D' AND Name = 'RelevanceNotes')) BEGIN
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
            '216b464d-36ab-4f09-a7e9-3233ab718741',
            '8AD647A6-9CA6-436E-AF63-1D47C222AE4D', -- Entity: Document Catalogs
            100008,
            'RelevanceNotes',
            'Relevance Notes',
            'Why this document was included or excluded — e.g. "personal property, not real property" or "budget/TIF matter, out of scope".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9b9a8221-1889-4895-a31a-b5afec0a4b4d' OR (EntityID = '8AD647A6-9CA6-436E-AF63-1D47C222AE4D' AND Name = 'SourceDocumentID')) BEGIN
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
            '9b9a8221-1889-4895-a31a-b5afec0a4b4d',
            '8AD647A6-9CA6-436E-AF63-1D47C222AE4D', -- Entity: Document Catalogs
            100009,
            'SourceDocumentID',
            'Source Document ID',
            'The SourceDocument this catalog entry resolved to, once actually fetched and stored. NULL until ingested (or permanently, if excluded).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7101bd0c-2337-42eb-81e6-29b0810e7465' OR (EntityID = '8AD647A6-9CA6-436E-AF63-1D47C222AE4D' AND Name = '__mj_CreatedAt')) BEGIN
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
            '7101bd0c-2337-42eb-81e6-29b0810e7465',
            '8AD647A6-9CA6-436E-AF63-1D47C222AE4D', -- Entity: Document Catalogs
            100010,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '782d5b12-997c-4dcd-ae7d-22104c5e2687' OR (EntityID = '8AD647A6-9CA6-436E-AF63-1D47C222AE4D' AND Name = '__mj_UpdatedAt')) BEGIN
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
            '782d5b12-997c-4dcd-ae7d-22104c5e2687',
            '8AD647A6-9CA6-436E-AF63-1D47C222AE4D', -- Entity: Document Catalogs
            100011,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'dd099ebc-75d7-40d3-b85c-739f6676f8b0' OR (EntityID = 'DC7A676A-E173-4F7C-9C40-6C73FF567005' AND Name = 'AssessmentYearsInvolved')) BEGIN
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
            'dd099ebc-75d7-40d3-b85c-739f6676f8b0',
            'DC7A676A-E173-4F7C-9C40-6C73FF567005', -- Entity: Board Decisions
            100021,
            'AssessmentYearsInvolved',
            'Assessment Years Involved',
            'Free-text assessment year(s) this decision concerns, e.g. "2019, 2020, 2021" — a single IBTR case can span multiple years and even multiple parcels, so this isn''t normalized to a single year column.',
            'nvarchar',
            400,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '741f5d6f-1e21-4553-88f9-3e6b167db921' OR (EntityID = '530EA6C4-17BB-4E66-B392-E5EB61F34589' AND Name = 'ID')) BEGIN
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
            '741f5d6f-1e21-4553-88f9-3e6b167db921',
            '530EA6C4-17BB-4E66-B392-E5EB61F34589', -- Entity: Source Registries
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4e72a197-410e-4712-8fbf-37bcef4388e2' OR (EntityID = '530EA6C4-17BB-4E66-B392-E5EB61F34589' AND Name = 'Name')) BEGIN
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
            '4e72a197-410e-4712-8fbf-37bcef4388e2',
            '530EA6C4-17BB-4E66-B392-E5EB61F34589', -- Entity: Source Registries
            100002,
            'Name',
            'Name',
            'Human-readable name for the source (unique), e.g. "DLGF Memos — 2026" or "IBTR Board Decisions".',
            'nvarchar',
            400,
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
            1,
            1,
            0,
            1,
            0,
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '902b619d-2de7-4326-9cd4-7be9697e2df2' OR (EntityID = '530EA6C4-17BB-4E66-B392-E5EB61F34589' AND Name = 'SourceType')) BEGIN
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
            '902b619d-2de7-4326-9cd4-7be9697e2df2',
            '530EA6C4-17BB-4E66-B392-E5EB61F34589', -- Entity: Source Registries
            100003,
            'SourceType',
            'Source Type',
            'What kind of source this is — drives which ingestion code path applies (a statewide geodatabase pull, a website to crawl, a local file set, etc.).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c605d31c-9d86-4d62-8a43-3557aadceddb' OR (EntityID = '530EA6C4-17BB-4E66-B392-E5EB61F34589' AND Name = 'RootURL')) BEGIN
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
            'c605d31c-9d86-4d62-8a43-3557aadceddb',
            '530EA6C4-17BB-4E66-B392-E5EB61F34589', -- Entity: Source Registries
            100004,
            'RootURL',
            'Root URL',
            'The base page/URL this registry entry monitors, if web-based. NULL for non-web sources (e.g. a locally-sourced dataset).',
            'nvarchar',
            2000,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '337f64ca-4407-4444-afb8-48c47c5c8a10' OR (EntityID = '530EA6C4-17BB-4E66-B392-E5EB61F34589' AND Name = 'IsPropertyTaxRelevant')) BEGIN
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
            '337f64ca-4407-4444-afb8-48c47c5c8a10',
            '530EA6C4-17BB-4E66-B392-E5EB61F34589', -- Entity: Source Registries
            100005,
            'IsPropertyTaxRelevant',
            'Is Property Tax Relevant',
            'Whether this source itself is in scope for real property taxation. A source can be evaluated and marked 0 (e.g. DLGF Gateway — local government budget/TIF/debt data) so the decision to exclude it is recorded, not just absent.',
            'bit',
            1,
            1,
            0,
            0,
            '(1)',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '69e0f0d0-efda-4b18-85fb-6b916310c8f4' OR (EntityID = '530EA6C4-17BB-4E66-B392-E5EB61F34589' AND Name = 'ScanFrequency')) BEGIN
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
            '69e0f0d0-efda-4b18-85fb-6b916310c8f4',
            '530EA6C4-17BB-4E66-B392-E5EB61F34589', -- Entity: Source Registries
            100006,
            'ScanFrequency',
            'Scan Frequency',
            'How often this source should be re-scanned for new/updated documents: Monthly, Quarterly, Annual, OneTime (already fully captured, e.g. a fixed historical dataset), or AdHoc (rescanned manually as needed).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3e1936ac-1a68-46e5-9aee-3cc9551d2dea' OR (EntityID = '530EA6C4-17BB-4E66-B392-E5EB61F34589' AND Name = 'LastScannedAt')) BEGIN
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
            '3e1936ac-1a68-46e5-9aee-3cc9551d2dea',
            '530EA6C4-17BB-4E66-B392-E5EB61F34589', -- Entity: Source Registries
            100007,
            'LastScannedAt',
            'Last Scanned At',
            'The last time this source was actually scanned for updates, regardless of whether anything new was found. This is the "last date researched" for the source as a whole.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'beb9d5be-b1e2-4216-aa0c-c74e6f4850e4' OR (EntityID = '530EA6C4-17BB-4E66-B392-E5EB61F34589' AND Name = 'NextScanDueAt')) BEGIN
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
            'beb9d5be-b1e2-4216-aa0c-c74e6f4850e4',
            '530EA6C4-17BB-4E66-B392-E5EB61F34589', -- Entity: Source Registries
            100008,
            'NextScanDueAt',
            'Next Scan Due At',
            'When this source is next due for a scan, computed from LastScannedAt + ScanFrequency. Drives a "what needs attention" view without recomputing on every query.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '116d8533-213e-4503-a76a-1e45cf415d8d' OR (EntityID = '530EA6C4-17BB-4E66-B392-E5EB61F34589' AND Name = 'LastScanNotes')) BEGIN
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
            '116d8533-213e-4503-a76a-1e45cf415d8d',
            '530EA6C4-17BB-4E66-B392-E5EB61F34589', -- Entity: Source Registries
            100009,
            'LastScanNotes',
            'Last Scan Notes',
            'Free-text outcome of the most recent scan — e.g. "3 new memos found", "no changes", or an error if the source was unreachable.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e8fc550a-c91f-4b18-b300-f7f4287ccc5c' OR (EntityID = '530EA6C4-17BB-4E66-B392-E5EB61F34589' AND Name = 'Notes')) BEGIN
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
            'e8fc550a-c91f-4b18-b300-f7f4287ccc5c',
            '530EA6C4-17BB-4E66-B392-E5EB61F34589', -- Entity: Source Registries
            100010,
            'Notes',
            'Notes',
            'General notes about this source — why it is or isn''t in scope, quirks of its structure, etc.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b374b32f-6650-4f4b-a441-be1eb00d8076' OR (EntityID = '530EA6C4-17BB-4E66-B392-E5EB61F34589' AND Name = '__mj_CreatedAt')) BEGIN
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
            'b374b32f-6650-4f4b-a441-be1eb00d8076',
            '530EA6C4-17BB-4E66-B392-E5EB61F34589', -- Entity: Source Registries
            100011,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cf48e64d-834a-4b5f-ae21-60dd9c48cdf7' OR (EntityID = '530EA6C4-17BB-4E66-B392-E5EB61F34589' AND Name = '__mj_UpdatedAt')) BEGIN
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
            'cf48e64d-834a-4b5f-ae21-60dd9c48cdf7',
            '530EA6C4-17BB-4E66-B392-E5EB61F34589', -- Entity: Source Registries
            100012,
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

/* SQL text to insert entity field value with ID fe32cf06-e869-4202-8642-77bc3e1d3551 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('fe32cf06-e869-4202-8642-77bc3e1d3551', '902B619D-2DE7-4326-9CD4-7BE9697E2DF2', 1, 'CountyDataset', 'CountyDataset', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID fc6137ba-003b-4f43-b981-41b3b35abfe4 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('fc6137ba-003b-4f43-b981-41b3b35abfe4', '902B619D-2DE7-4326-9CD4-7BE9697E2DF2', 2, 'DLGF_Website', 'DLGF_Website', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 4b83ee5b-2af4-4ce9-b26b-93574c9cb8f0 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('4b83ee5b-2af4-4ce9-b26b-93574c9cb8f0', '902B619D-2DE7-4326-9CD4-7BE9697E2DF2', 3, 'IBTR_Website', 'IBTR_Website', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 600899f5-a583-490e-be9c-d9f2ea85bf4f */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('600899f5-a583-490e-be9c-d9f2ea85bf4f', '902B619D-2DE7-4326-9CD4-7BE9697E2DF2', 4, 'IndianaCode_Website', 'IndianaCode_Website', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 897d238a-5015-42ee-a017-9e23082d64e7 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('897d238a-5015-42ee-a017-9e23082d64e7', '902B619D-2DE7-4326-9CD4-7BE9697E2DF2', 5, 'LocalFile', 'LocalFile', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 8969d42d-4fca-4ed5-9e97-b27e5f773550 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('8969d42d-4fca-4ed5-9e97-b27e5f773550', '902B619D-2DE7-4326-9CD4-7BE9697E2DF2', 6, 'Other', 'Other', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 8cac8c40-1bbc-4afa-8164-52e810789deb */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('8cac8c40-1bbc-4afa-8164-52e810789deb', '902B619D-2DE7-4326-9CD4-7BE9697E2DF2', 7, 'StatewideDataset', 'StatewideDataset', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 902B619D-2DE7-4326-9CD4-7BE9697E2DF2 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='902B619D-2DE7-4326-9CD4-7BE9697E2DF2';

/* SQL text to insert entity field value with ID 663047c8-b351-41a9-a1d9-d24072670a7c */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('663047c8-b351-41a9-a1d9-d24072670a7c', '69E0F0D0-EFDA-4B18-85FB-6B916310C8F4', 1, 'AdHoc', 'AdHoc', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 2965e7f1-c9bf-4d7f-8551-ad28d8ed11b7 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('2965e7f1-c9bf-4d7f-8551-ad28d8ed11b7', '69E0F0D0-EFDA-4B18-85FB-6B916310C8F4', 2, 'Annual', 'Annual', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 775d6fc1-78de-4014-aa86-07b650db7f5a */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('775d6fc1-78de-4014-aa86-07b650db7f5a', '69E0F0D0-EFDA-4B18-85FB-6B916310C8F4', 3, 'Monthly', 'Monthly', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 2cd5e1ff-64b8-4ba6-99de-716327c98f74 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('2cd5e1ff-64b8-4ba6-99de-716327c98f74', '69E0F0D0-EFDA-4B18-85FB-6B916310C8F4', 4, 'OneTime', 'OneTime', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 750282d5-ec58-41db-b0ce-ff384d9a7048 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('750282d5-ec58-41db-b0ce-ff384d9a7048', '69E0F0D0-EFDA-4B18-85FB-6B916310C8F4', 5, 'Quarterly', 'Quarterly', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 69E0F0D0-EFDA-4B18-85FB-6B916310C8F4 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='69E0F0D0-EFDA-4B18-85FB-6B916310C8F4';

/* SQL text to insert entity field value with ID 50199183-966d-48ec-9c44-af20be0ece7f */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('50199183-966d-48ec-9c44-af20be0ece7f', '87A89E7B-9AF6-4231-B9BC-CED6EFAB3A89', 3, 'Memo', 'Memo', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID b035527c-561f-4884-8c1f-943ecbd7d1ee */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('b035527c-561f-4884-8c1f-943ecbd7d1ee', '87A89E7B-9AF6-4231-B9BC-CED6EFAB3A89', 7, 'Regulation', 'Regulation', GETUTCDATE(), GETUTCDATE());

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=4 WHERE ID='300F56F6-E740-41FB-B6D9-DAC6EB6961AC';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=5 WHERE ID='FB69C6AE-C7D3-4222-9525-C82784868686';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=6 WHERE ID='665D9FB7-5DDD-4DB1-816C-5A9043FA286F';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=8 WHERE ID='906F415E-A30F-4349-81BE-C9D85C14A5FD';


/* Create Entity Relationship: Source Documents -> Document Catalogs (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'b2d1e18e-e637-480e-8d36-1c91aa7667ad'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('b2d1e18e-e637-480e-8d36-1c91aa7667ad', '30AF9254-9D7A-442A-A064-0B4448E21AB1', '8AD647A6-9CA6-436E-AF63-1D47C222AE4D', 'SourceDocumentID', 'One To Many', 1, 1, 4, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Source Registries -> Document Catalogs (One To Many via SourceRegistryID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '20f38604-0e35-4172-a1c4-c18395a6aed1'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('20f38604-0e35-4172-a1c4-c18395a6aed1', '530EA6C4-17BB-4E66-B392-E5EB61F34589', '8AD647A6-9CA6-436E-AF63-1D47C222AE4D', 'SourceRegistryID', 'One To Many', 1, 1, 1, GETUTCDATE(), GETUTCDATE())
   END;

/* Index for Foreign Keys for BoardDecision */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Board Decisions
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table BoardDecision
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_BoardDecision_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[BoardDecision]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_BoardDecision_ParcelID ON [indiana_tax].[BoardDecision] ([ParcelID]);

-- Index for foreign key SourceDocumentID in table BoardDecision
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_BoardDecision_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[BoardDecision]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_BoardDecision_SourceDocumentID ON [indiana_tax].[BoardDecision] ([SourceDocumentID]);

/* Index for Foreign Keys for DocumentCatalog */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Document Catalogs
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key SourceRegistryID in table DocumentCatalog
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_DocumentCatalog_SourceRegistryID' 
    AND object_id = OBJECT_ID('[indiana_tax].[DocumentCatalog]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_DocumentCatalog_SourceRegistryID ON [indiana_tax].[DocumentCatalog] ([SourceRegistryID]);

-- Index for foreign key SourceDocumentID in table DocumentCatalog
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_DocumentCatalog_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[DocumentCatalog]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_DocumentCatalog_SourceDocumentID ON [indiana_tax].[DocumentCatalog] ([SourceDocumentID]);

/* SQL text to update entity field related entity name field map for entity field ID A3BE82F5-F0A3-4E26-AE37-A8AF90CBD332 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='A3BE82F5-F0A3-4E26-AE37-A8AF90CBD332', @RelatedEntityNameFieldMap='SourceRegistry';

/* Base View SQL for Board Decisions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Board Decisions
-- Item: vwBoardDecisions
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Board Decisions
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  BoardDecision
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwBoardDecisions]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwBoardDecisions];
GO

CREATE VIEW [indiana_tax].[vwBoardDecisions]
AS
SELECT
    b.*
FROM
    [indiana_tax].[BoardDecision] AS b
GO
GRANT SELECT ON [indiana_tax].[vwBoardDecisions] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Board Decisions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Board Decisions
-- Item: Permissions for vwBoardDecisions
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwBoardDecisions] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Board Decisions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Board Decisions
-- Item: spCreateBoardDecision
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR BoardDecision
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateBoardDecision]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateBoardDecision];
GO

CREATE PROCEDURE [indiana_tax].[spCreateBoardDecision]
    @ID uniqueidentifier = NULL,
    @CaseNumber nvarchar(50),
    @PetitionerName_Clear bit = 0,
    @PetitionerName nvarchar(300) = NULL,
    @CountyNumber_Clear bit = 0,
    @CountyNumber smallint = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @DecisionDate_Clear bit = 0,
    @DecisionDate date = NULL,
    @Summary_Clear bit = 0,
    @Summary nvarchar(MAX) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @AssessmentYearsInvolved_Clear bit = 0,
    @AssessmentYearsInvolved nvarchar(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[BoardDecision]
            (
                [ID],
                [CaseNumber],
                [PetitionerName],
                [CountyNumber],
                [ParcelID],
                [DecisionDate],
                [Summary],
                [SourceDocumentID],
                [AssessmentYearsInvolved]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @CaseNumber,
                CASE WHEN @PetitionerName_Clear = 1 THEN NULL ELSE ISNULL(@PetitionerName, NULL) END,
                CASE WHEN @CountyNumber_Clear = 1 THEN NULL ELSE ISNULL(@CountyNumber, NULL) END,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @DecisionDate_Clear = 1 THEN NULL ELSE ISNULL(@DecisionDate, NULL) END,
                CASE WHEN @Summary_Clear = 1 THEN NULL ELSE ISNULL(@Summary, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @AssessmentYearsInvolved_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYearsInvolved, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[BoardDecision]
            (
                [CaseNumber],
                [PetitionerName],
                [CountyNumber],
                [ParcelID],
                [DecisionDate],
                [Summary],
                [SourceDocumentID],
                [AssessmentYearsInvolved]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @CaseNumber,
                CASE WHEN @PetitionerName_Clear = 1 THEN NULL ELSE ISNULL(@PetitionerName, NULL) END,
                CASE WHEN @CountyNumber_Clear = 1 THEN NULL ELSE ISNULL(@CountyNumber, NULL) END,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @DecisionDate_Clear = 1 THEN NULL ELSE ISNULL(@DecisionDate, NULL) END,
                CASE WHEN @Summary_Clear = 1 THEN NULL ELSE ISNULL(@Summary, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @AssessmentYearsInvolved_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYearsInvolved, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwBoardDecisions] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateBoardDecision] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Board Decisions */

GRANT EXECUTE ON [indiana_tax].[spCreateBoardDecision] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Board Decisions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Board Decisions
-- Item: spUpdateBoardDecision
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR BoardDecision
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateBoardDecision]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateBoardDecision];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateBoardDecision]
    @ID uniqueidentifier,
    @CaseNumber nvarchar(50) = NULL,
    @PetitionerName_Clear bit = 0,
    @PetitionerName nvarchar(300) = NULL,
    @CountyNumber_Clear bit = 0,
    @CountyNumber smallint = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @DecisionDate_Clear bit = 0,
    @DecisionDate date = NULL,
    @Summary_Clear bit = 0,
    @Summary nvarchar(MAX) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @AssessmentYearsInvolved_Clear bit = 0,
    @AssessmentYearsInvolved nvarchar(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[BoardDecision]
    SET
        [CaseNumber] = ISNULL(@CaseNumber, [CaseNumber]),
        [PetitionerName] = CASE WHEN @PetitionerName_Clear = 1 THEN NULL ELSE ISNULL(@PetitionerName, [PetitionerName]) END,
        [CountyNumber] = CASE WHEN @CountyNumber_Clear = 1 THEN NULL ELSE ISNULL(@CountyNumber, [CountyNumber]) END,
        [ParcelID] = CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, [ParcelID]) END,
        [DecisionDate] = CASE WHEN @DecisionDate_Clear = 1 THEN NULL ELSE ISNULL(@DecisionDate, [DecisionDate]) END,
        [Summary] = CASE WHEN @Summary_Clear = 1 THEN NULL ELSE ISNULL(@Summary, [Summary]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END,
        [AssessmentYearsInvolved] = CASE WHEN @AssessmentYearsInvolved_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYearsInvolved, [AssessmentYearsInvolved]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwBoardDecisions] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwBoardDecisions]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateBoardDecision] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the BoardDecision table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateBoardDecision]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateBoardDecision];
GO
CREATE TRIGGER [indiana_tax].trgUpdateBoardDecision
ON [indiana_tax].[BoardDecision]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[BoardDecision]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[BoardDecision] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Board Decisions */

GRANT EXECUTE ON [indiana_tax].[spUpdateBoardDecision] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Board Decisions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Board Decisions
-- Item: spDeleteBoardDecision
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR BoardDecision
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteBoardDecision]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteBoardDecision];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteBoardDecision]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[BoardDecision]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteBoardDecision] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Board Decisions */

GRANT EXECUTE ON [indiana_tax].[spDeleteBoardDecision] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for Document Catalogs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Document Catalogs
-- Item: vwDocumentCatalogs
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Document Catalogs
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  DocumentCatalog
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwDocumentCatalogs]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwDocumentCatalogs];
GO

CREATE VIEW [indiana_tax].[vwDocumentCatalogs]
AS
SELECT
    d.*,
    indianataxSourceRegistry_SourceRegistryID.[Name] AS [SourceRegistry]
FROM
    [indiana_tax].[DocumentCatalog] AS d
INNER JOIN
    [indiana_tax].[SourceRegistry] AS indianataxSourceRegistry_SourceRegistryID
  ON
    [d].[SourceRegistryID] = indianataxSourceRegistry_SourceRegistryID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwDocumentCatalogs] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Document Catalogs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Document Catalogs
-- Item: Permissions for vwDocumentCatalogs
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwDocumentCatalogs] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Document Catalogs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Document Catalogs
-- Item: spCreateDocumentCatalog
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR DocumentCatalog
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateDocumentCatalog]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateDocumentCatalog];
GO

CREATE PROCEDURE [indiana_tax].[spCreateDocumentCatalog]
    @ID uniqueidentifier = NULL,
    @SourceRegistryID uniqueidentifier,
    @URL nvarchar(1000),
    @Title_Clear bit = 0,
    @Title nvarchar(500) = NULL,
    @DiscoveredAt datetimeoffset = NULL,
    @DocumentDate_Clear bit = 0,
    @DocumentDate date = NULL,
    @IsPropertyTaxRelevant_Clear bit = 0,
    @IsPropertyTaxRelevant bit = NULL,
    @RelevanceNotes_Clear bit = 0,
    @RelevanceNotes nvarchar(MAX) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[DocumentCatalog]
            (
                [ID],
                [SourceRegistryID],
                [URL],
                [Title],
                [DiscoveredAt],
                [DocumentDate],
                [IsPropertyTaxRelevant],
                [RelevanceNotes],
                [SourceDocumentID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @SourceRegistryID,
                @URL,
                CASE WHEN @Title_Clear = 1 THEN NULL ELSE ISNULL(@Title, NULL) END,
                ISNULL(@DiscoveredAt, sysdatetimeoffset()),
                CASE WHEN @DocumentDate_Clear = 1 THEN NULL ELSE ISNULL(@DocumentDate, NULL) END,
                CASE WHEN @IsPropertyTaxRelevant_Clear = 1 THEN NULL ELSE ISNULL(@IsPropertyTaxRelevant, NULL) END,
                CASE WHEN @RelevanceNotes_Clear = 1 THEN NULL ELSE ISNULL(@RelevanceNotes, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[DocumentCatalog]
            (
                [SourceRegistryID],
                [URL],
                [Title],
                [DiscoveredAt],
                [DocumentDate],
                [IsPropertyTaxRelevant],
                [RelevanceNotes],
                [SourceDocumentID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @SourceRegistryID,
                @URL,
                CASE WHEN @Title_Clear = 1 THEN NULL ELSE ISNULL(@Title, NULL) END,
                ISNULL(@DiscoveredAt, sysdatetimeoffset()),
                CASE WHEN @DocumentDate_Clear = 1 THEN NULL ELSE ISNULL(@DocumentDate, NULL) END,
                CASE WHEN @IsPropertyTaxRelevant_Clear = 1 THEN NULL ELSE ISNULL(@IsPropertyTaxRelevant, NULL) END,
                CASE WHEN @RelevanceNotes_Clear = 1 THEN NULL ELSE ISNULL(@RelevanceNotes, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwDocumentCatalogs] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateDocumentCatalog] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Document Catalogs */

GRANT EXECUTE ON [indiana_tax].[spCreateDocumentCatalog] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Document Catalogs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Document Catalogs
-- Item: spUpdateDocumentCatalog
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR DocumentCatalog
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateDocumentCatalog]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateDocumentCatalog];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateDocumentCatalog]
    @ID uniqueidentifier,
    @SourceRegistryID uniqueidentifier = NULL,
    @URL nvarchar(1000) = NULL,
    @Title_Clear bit = 0,
    @Title nvarchar(500) = NULL,
    @DiscoveredAt datetimeoffset = NULL,
    @DocumentDate_Clear bit = 0,
    @DocumentDate date = NULL,
    @IsPropertyTaxRelevant_Clear bit = 0,
    @IsPropertyTaxRelevant bit = NULL,
    @RelevanceNotes_Clear bit = 0,
    @RelevanceNotes nvarchar(MAX) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[DocumentCatalog]
    SET
        [SourceRegistryID] = ISNULL(@SourceRegistryID, [SourceRegistryID]),
        [URL] = ISNULL(@URL, [URL]),
        [Title] = CASE WHEN @Title_Clear = 1 THEN NULL ELSE ISNULL(@Title, [Title]) END,
        [DiscoveredAt] = ISNULL(@DiscoveredAt, [DiscoveredAt]),
        [DocumentDate] = CASE WHEN @DocumentDate_Clear = 1 THEN NULL ELSE ISNULL(@DocumentDate, [DocumentDate]) END,
        [IsPropertyTaxRelevant] = CASE WHEN @IsPropertyTaxRelevant_Clear = 1 THEN NULL ELSE ISNULL(@IsPropertyTaxRelevant, [IsPropertyTaxRelevant]) END,
        [RelevanceNotes] = CASE WHEN @RelevanceNotes_Clear = 1 THEN NULL ELSE ISNULL(@RelevanceNotes, [RelevanceNotes]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwDocumentCatalogs] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwDocumentCatalogs]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateDocumentCatalog] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the DocumentCatalog table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateDocumentCatalog]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateDocumentCatalog];
GO
CREATE TRIGGER [indiana_tax].trgUpdateDocumentCatalog
ON [indiana_tax].[DocumentCatalog]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[DocumentCatalog]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[DocumentCatalog] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Document Catalogs */

GRANT EXECUTE ON [indiana_tax].[spUpdateDocumentCatalog] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Document Catalogs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Document Catalogs
-- Item: spDeleteDocumentCatalog
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR DocumentCatalog
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteDocumentCatalog]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteDocumentCatalog];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteDocumentCatalog]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[DocumentCatalog]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteDocumentCatalog] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Document Catalogs */

GRANT EXECUTE ON [indiana_tax].[spDeleteDocumentCatalog] TO [cdp_Developer], [cdp_Integration];

/* Index for Foreign Keys for SourceDocument */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Source Documents
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------;

/* Index for Foreign Keys for SourceRegistry */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Source Registries
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------;

/* Base View SQL for Source Documents */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Source Documents
-- Item: vwSourceDocuments
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Source Documents
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  SourceDocument
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwSourceDocuments]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwSourceDocuments];
GO

CREATE VIEW [indiana_tax].[vwSourceDocuments]
AS
SELECT
    s.*
FROM
    [indiana_tax].[SourceDocument] AS s
GO
GRANT SELECT ON [indiana_tax].[vwSourceDocuments] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Source Documents */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Source Documents
-- Item: Permissions for vwSourceDocuments
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwSourceDocuments] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Source Documents */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Source Documents
-- Item: spCreateSourceDocument
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR SourceDocument
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateSourceDocument]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateSourceDocument];
GO

CREATE PROCEDURE [indiana_tax].[spCreateSourceDocument]
    @ID uniqueidentifier = NULL,
    @DocumentType nvarchar(30),
    @Title nvarchar(500),
    @SourceURL_Clear bit = 0,
    @SourceURL nvarchar(1000) = NULL,
    @RetrievedAt_Clear bit = 0,
    @RetrievedAt datetimeoffset = NULL,
    @ContentHash_Clear bit = 0,
    @ContentHash char(64) = NULL,
    @RawFilePath_Clear bit = 0,
    @RawFilePath nvarchar(1000) = NULL,
    @ExtractedText_Clear bit = 0,
    @ExtractedText nvarchar(MAX) = NULL,
    @ExtractionNotes_Clear bit = 0,
    @ExtractionNotes nvarchar(MAX) = NULL,
    @DocumentDate_Clear bit = 0,
    @DocumentDate date = NULL,
    @LastVerifiedAt_Clear bit = 0,
    @LastVerifiedAt datetimeoffset = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[SourceDocument]
            (
                [ID],
                [DocumentType],
                [Title],
                [SourceURL],
                [RetrievedAt],
                [ContentHash],
                [RawFilePath],
                [ExtractedText],
                [ExtractionNotes],
                [DocumentDate],
                [LastVerifiedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @DocumentType,
                @Title,
                CASE WHEN @SourceURL_Clear = 1 THEN NULL ELSE ISNULL(@SourceURL, NULL) END,
                CASE WHEN @RetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@RetrievedAt, NULL) END,
                CASE WHEN @ContentHash_Clear = 1 THEN NULL ELSE ISNULL(@ContentHash, NULL) END,
                CASE WHEN @RawFilePath_Clear = 1 THEN NULL ELSE ISNULL(@RawFilePath, NULL) END,
                CASE WHEN @ExtractedText_Clear = 1 THEN NULL ELSE ISNULL(@ExtractedText, NULL) END,
                CASE WHEN @ExtractionNotes_Clear = 1 THEN NULL ELSE ISNULL(@ExtractionNotes, NULL) END,
                CASE WHEN @DocumentDate_Clear = 1 THEN NULL ELSE ISNULL(@DocumentDate, NULL) END,
                CASE WHEN @LastVerifiedAt_Clear = 1 THEN NULL ELSE ISNULL(@LastVerifiedAt, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[SourceDocument]
            (
                [DocumentType],
                [Title],
                [SourceURL],
                [RetrievedAt],
                [ContentHash],
                [RawFilePath],
                [ExtractedText],
                [ExtractionNotes],
                [DocumentDate],
                [LastVerifiedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @DocumentType,
                @Title,
                CASE WHEN @SourceURL_Clear = 1 THEN NULL ELSE ISNULL(@SourceURL, NULL) END,
                CASE WHEN @RetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@RetrievedAt, NULL) END,
                CASE WHEN @ContentHash_Clear = 1 THEN NULL ELSE ISNULL(@ContentHash, NULL) END,
                CASE WHEN @RawFilePath_Clear = 1 THEN NULL ELSE ISNULL(@RawFilePath, NULL) END,
                CASE WHEN @ExtractedText_Clear = 1 THEN NULL ELSE ISNULL(@ExtractedText, NULL) END,
                CASE WHEN @ExtractionNotes_Clear = 1 THEN NULL ELSE ISNULL(@ExtractionNotes, NULL) END,
                CASE WHEN @DocumentDate_Clear = 1 THEN NULL ELSE ISNULL(@DocumentDate, NULL) END,
                CASE WHEN @LastVerifiedAt_Clear = 1 THEN NULL ELSE ISNULL(@LastVerifiedAt, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwSourceDocuments] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateSourceDocument] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Source Documents */

GRANT EXECUTE ON [indiana_tax].[spCreateSourceDocument] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Source Documents */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Source Documents
-- Item: spUpdateSourceDocument
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR SourceDocument
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateSourceDocument]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateSourceDocument];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateSourceDocument]
    @ID uniqueidentifier,
    @DocumentType nvarchar(30) = NULL,
    @Title nvarchar(500) = NULL,
    @SourceURL_Clear bit = 0,
    @SourceURL nvarchar(1000) = NULL,
    @RetrievedAt_Clear bit = 0,
    @RetrievedAt datetimeoffset = NULL,
    @ContentHash_Clear bit = 0,
    @ContentHash char(64) = NULL,
    @RawFilePath_Clear bit = 0,
    @RawFilePath nvarchar(1000) = NULL,
    @ExtractedText_Clear bit = 0,
    @ExtractedText nvarchar(MAX) = NULL,
    @ExtractionNotes_Clear bit = 0,
    @ExtractionNotes nvarchar(MAX) = NULL,
    @DocumentDate_Clear bit = 0,
    @DocumentDate date = NULL,
    @LastVerifiedAt_Clear bit = 0,
    @LastVerifiedAt datetimeoffset = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[SourceDocument]
    SET
        [DocumentType] = ISNULL(@DocumentType, [DocumentType]),
        [Title] = ISNULL(@Title, [Title]),
        [SourceURL] = CASE WHEN @SourceURL_Clear = 1 THEN NULL ELSE ISNULL(@SourceURL, [SourceURL]) END,
        [RetrievedAt] = CASE WHEN @RetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@RetrievedAt, [RetrievedAt]) END,
        [ContentHash] = CASE WHEN @ContentHash_Clear = 1 THEN NULL ELSE ISNULL(@ContentHash, [ContentHash]) END,
        [RawFilePath] = CASE WHEN @RawFilePath_Clear = 1 THEN NULL ELSE ISNULL(@RawFilePath, [RawFilePath]) END,
        [ExtractedText] = CASE WHEN @ExtractedText_Clear = 1 THEN NULL ELSE ISNULL(@ExtractedText, [ExtractedText]) END,
        [ExtractionNotes] = CASE WHEN @ExtractionNotes_Clear = 1 THEN NULL ELSE ISNULL(@ExtractionNotes, [ExtractionNotes]) END,
        [DocumentDate] = CASE WHEN @DocumentDate_Clear = 1 THEN NULL ELSE ISNULL(@DocumentDate, [DocumentDate]) END,
        [LastVerifiedAt] = CASE WHEN @LastVerifiedAt_Clear = 1 THEN NULL ELSE ISNULL(@LastVerifiedAt, [LastVerifiedAt]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwSourceDocuments] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwSourceDocuments]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateSourceDocument] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the SourceDocument table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateSourceDocument]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateSourceDocument];
GO
CREATE TRIGGER [indiana_tax].trgUpdateSourceDocument
ON [indiana_tax].[SourceDocument]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[SourceDocument]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[SourceDocument] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Source Documents */

GRANT EXECUTE ON [indiana_tax].[spUpdateSourceDocument] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for Source Registries */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Source Registries
-- Item: vwSourceRegistries
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Source Registries
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  SourceRegistry
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwSourceRegistries]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwSourceRegistries];
GO

CREATE VIEW [indiana_tax].[vwSourceRegistries]
AS
SELECT
    s.*
FROM
    [indiana_tax].[SourceRegistry] AS s
GO
GRANT SELECT ON [indiana_tax].[vwSourceRegistries] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Source Registries */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Source Registries
-- Item: Permissions for vwSourceRegistries
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwSourceRegistries] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Source Registries */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Source Registries
-- Item: spCreateSourceRegistry
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR SourceRegistry
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateSourceRegistry]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateSourceRegistry];
GO

CREATE PROCEDURE [indiana_tax].[spCreateSourceRegistry]
    @ID uniqueidentifier = NULL,
    @Name nvarchar(200),
    @SourceType nvarchar(30),
    @RootURL_Clear bit = 0,
    @RootURL nvarchar(1000) = NULL,
    @IsPropertyTaxRelevant bit = NULL,
    @ScanFrequency_Clear bit = 0,
    @ScanFrequency nvarchar(20) = NULL,
    @LastScannedAt_Clear bit = 0,
    @LastScannedAt datetimeoffset = NULL,
    @NextScanDueAt_Clear bit = 0,
    @NextScanDueAt datetimeoffset = NULL,
    @LastScanNotes_Clear bit = 0,
    @LastScanNotes nvarchar(MAX) = NULL,
    @Notes_Clear bit = 0,
    @Notes nvarchar(MAX) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[SourceRegistry]
            (
                [ID],
                [Name],
                [SourceType],
                [RootURL],
                [IsPropertyTaxRelevant],
                [ScanFrequency],
                [LastScannedAt],
                [NextScanDueAt],
                [LastScanNotes],
                [Notes]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @Name,
                @SourceType,
                CASE WHEN @RootURL_Clear = 1 THEN NULL ELSE ISNULL(@RootURL, NULL) END,
                ISNULL(@IsPropertyTaxRelevant, 1),
                CASE WHEN @ScanFrequency_Clear = 1 THEN NULL ELSE ISNULL(@ScanFrequency, NULL) END,
                CASE WHEN @LastScannedAt_Clear = 1 THEN NULL ELSE ISNULL(@LastScannedAt, NULL) END,
                CASE WHEN @NextScanDueAt_Clear = 1 THEN NULL ELSE ISNULL(@NextScanDueAt, NULL) END,
                CASE WHEN @LastScanNotes_Clear = 1 THEN NULL ELSE ISNULL(@LastScanNotes, NULL) END,
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[SourceRegistry]
            (
                [Name],
                [SourceType],
                [RootURL],
                [IsPropertyTaxRelevant],
                [ScanFrequency],
                [LastScannedAt],
                [NextScanDueAt],
                [LastScanNotes],
                [Notes]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @Name,
                @SourceType,
                CASE WHEN @RootURL_Clear = 1 THEN NULL ELSE ISNULL(@RootURL, NULL) END,
                ISNULL(@IsPropertyTaxRelevant, 1),
                CASE WHEN @ScanFrequency_Clear = 1 THEN NULL ELSE ISNULL(@ScanFrequency, NULL) END,
                CASE WHEN @LastScannedAt_Clear = 1 THEN NULL ELSE ISNULL(@LastScannedAt, NULL) END,
                CASE WHEN @NextScanDueAt_Clear = 1 THEN NULL ELSE ISNULL(@NextScanDueAt, NULL) END,
                CASE WHEN @LastScanNotes_Clear = 1 THEN NULL ELSE ISNULL(@LastScanNotes, NULL) END,
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwSourceRegistries] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateSourceRegistry] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Source Registries */

GRANT EXECUTE ON [indiana_tax].[spCreateSourceRegistry] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Source Registries */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Source Registries
-- Item: spUpdateSourceRegistry
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR SourceRegistry
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateSourceRegistry]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateSourceRegistry];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateSourceRegistry]
    @ID uniqueidentifier,
    @Name nvarchar(200) = NULL,
    @SourceType nvarchar(30) = NULL,
    @RootURL_Clear bit = 0,
    @RootURL nvarchar(1000) = NULL,
    @IsPropertyTaxRelevant bit = NULL,
    @ScanFrequency_Clear bit = 0,
    @ScanFrequency nvarchar(20) = NULL,
    @LastScannedAt_Clear bit = 0,
    @LastScannedAt datetimeoffset = NULL,
    @NextScanDueAt_Clear bit = 0,
    @NextScanDueAt datetimeoffset = NULL,
    @LastScanNotes_Clear bit = 0,
    @LastScanNotes nvarchar(MAX) = NULL,
    @Notes_Clear bit = 0,
    @Notes nvarchar(MAX) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[SourceRegistry]
    SET
        [Name] = ISNULL(@Name, [Name]),
        [SourceType] = ISNULL(@SourceType, [SourceType]),
        [RootURL] = CASE WHEN @RootURL_Clear = 1 THEN NULL ELSE ISNULL(@RootURL, [RootURL]) END,
        [IsPropertyTaxRelevant] = ISNULL(@IsPropertyTaxRelevant, [IsPropertyTaxRelevant]),
        [ScanFrequency] = CASE WHEN @ScanFrequency_Clear = 1 THEN NULL ELSE ISNULL(@ScanFrequency, [ScanFrequency]) END,
        [LastScannedAt] = CASE WHEN @LastScannedAt_Clear = 1 THEN NULL ELSE ISNULL(@LastScannedAt, [LastScannedAt]) END,
        [NextScanDueAt] = CASE WHEN @NextScanDueAt_Clear = 1 THEN NULL ELSE ISNULL(@NextScanDueAt, [NextScanDueAt]) END,
        [LastScanNotes] = CASE WHEN @LastScanNotes_Clear = 1 THEN NULL ELSE ISNULL(@LastScanNotes, [LastScanNotes]) END,
        [Notes] = CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, [Notes]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwSourceRegistries] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwSourceRegistries]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateSourceRegistry] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the SourceRegistry table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateSourceRegistry]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateSourceRegistry];
GO
CREATE TRIGGER [indiana_tax].trgUpdateSourceRegistry
ON [indiana_tax].[SourceRegistry]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[SourceRegistry]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[SourceRegistry] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Source Registries */

GRANT EXECUTE ON [indiana_tax].[spUpdateSourceRegistry] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Source Documents */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Source Documents
-- Item: spDeleteSourceDocument
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR SourceDocument
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteSourceDocument]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteSourceDocument];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteSourceDocument]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[SourceDocument]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteSourceDocument] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Source Documents */

GRANT EXECUTE ON [indiana_tax].[spDeleteSourceDocument] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Source Registries */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Source Registries
-- Item: spDeleteSourceRegistry
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR SourceRegistry
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteSourceRegistry]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteSourceRegistry];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteSourceRegistry]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[SourceRegistry]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteSourceRegistry] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Source Registries */

GRANT EXECUTE ON [indiana_tax].[spDeleteSourceRegistry] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 1 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e756d1b5-2d02-4d98-8925-5d2ef1a807f8' OR (EntityID = '8AD647A6-9CA6-436E-AF63-1D47C222AE4D' AND Name = 'SourceRegistry')) BEGIN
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
            'e756d1b5-2d02-4d98-8925-5d2ef1a807f8',
            '8AD647A6-9CA6-436E-AF63-1D47C222AE4D', -- Entity: Document Catalogs
            100023,
            'SourceRegistry',
            'Source Registry',
            NULL,
            'nvarchar',
            400,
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

