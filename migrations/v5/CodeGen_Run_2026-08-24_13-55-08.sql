/* SQL generated to create new entity Document Acquisitions */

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
         '4a73e7da-d19d-4311-8cbc-b67c06e9fa96',
         'Document Acquisitions',
         NULL,
         'The mechanical, high-volume, per-subject fetch-with-retry acquisition tracker: one row per (Parcel, DocumentType) being fetched from a source that requires HTTP retries and can fail. Tracks attempt count, last error, retry timing, and escalation to human review after repeated failure -- the "what has been / needs to be researched, when, was it successful, and until it is" ledger. Distinct from SourceRegistry/DocumentCatalog (editorial discovery of unstructured documents) and ResearchTask (deliberately deferred research decisions).',
         NULL,
         'DocumentAcquisition',
         'vwDocumentAcquisitions',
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

/* SQL generated to add new entity Document Acquisitions to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '4a73e7da-d19d-4311-8cbc-b67c06e9fa96', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Document Acquisitions for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('4a73e7da-d19d-4311-8cbc-b67c06e9fa96', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Document Acquisitions for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('4a73e7da-d19d-4311-8cbc-b67c06e9fa96', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Document Acquisitions for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('4a73e7da-d19d-4311-8cbc-b67c06e9fa96', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.DocumentAcquisition */
ALTER TABLE [indiana_tax].[DocumentAcquisition] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.DocumentAcquisition */
UPDATE [indiana_tax].[DocumentAcquisition] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.DocumentAcquisition */
ALTER TABLE [indiana_tax].[DocumentAcquisition] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.DocumentAcquisition */
ALTER TABLE [indiana_tax].[DocumentAcquisition] ADD CONSTRAINT [DF_indiana_tax_DocumentAcquisition___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.DocumentAcquisition */
ALTER TABLE [indiana_tax].[DocumentAcquisition] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.DocumentAcquisition */
UPDATE [indiana_tax].[DocumentAcquisition] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.DocumentAcquisition */
ALTER TABLE [indiana_tax].[DocumentAcquisition] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.DocumentAcquisition */
ALTER TABLE [indiana_tax].[DocumentAcquisition] ADD CONSTRAINT [DF_indiana_tax_DocumentAcquisition___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 18 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '749927e1-5e73-4e7d-b11b-56e3f9622484' OR (EntityID = '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96' AND Name = 'ID')) BEGIN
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
            '749927e1-5e73-4e7d-b11b-56e3f9622484',
            '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', -- Entity: Document Acquisitions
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8a04238a-3116-4d9c-8b81-3d5ededb84e8' OR (EntityID = '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96' AND Name = 'ParcelID')) BEGIN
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
            '8a04238a-3116-4d9c-8b81-3d5ededb84e8',
            '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', -- Entity: Document Acquisitions
            100002,
            'ParcelID',
            'Parcel ID',
            'The parcel this acquisition tracks a document for.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a9afa3d5-bc3b-47d6-b35e-7e95b6b72802' OR (EntityID = '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96' AND Name = 'DocumentType')) BEGIN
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
            'a9afa3d5-bc3b-47d6-b35e-7e95b6b72802',
            '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', -- Entity: Document Acquisitions
            100003,
            'DocumentType',
            'Document Type',
            'Which document type is being fetched for this parcel -- a deliberate subset of SourceDocument.DocumentType (only the mechanically-fetched, per-parcel types: PropertyRecordCard, TaxHistoryReport). Together with ParcelID, the real uniqueness key.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'fc226e11-ed21-4cea-99ed-8b108f937236' OR (EntityID = '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96' AND Name = 'SubjectKey')) BEGIN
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
            'fc226e11-ed21-4cea-99ed-8b108f937236',
            '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', -- Entity: Document Acquisitions
            100004,
            'SubjectKey',
            'Subject Key',
            'Human-legible slug mirroring the on-disk file-naming grammar (e.g. "marion_prc_8050459_2026"), so a tracker row, a SourceDocument.RawFilePath, and a file on disk can be visually correlated. Informational/indexed only -- NOT the uniqueness key, since it legitimately changes once AssessmentYear becomes known from a successful fetch. See docs/NAMING_AND_RETENTION.md in the Indiana_Tax_Expert repo for the full grammar.',
            'nvarchar',
            300,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e2a46b2d-6090-4d04-861d-adfdf25c4884' OR (EntityID = '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96' AND Name = 'AssessmentYear')) BEGIN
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
            'e2a46b2d-6090-4d04-861d-adfdf25c4884',
            '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', -- Entity: Document Acquisitions
            100005,
            'AssessmentYear',
            'Assessment Year',
            'The assessment year of the most recently successfully fetched document for this (Parcel, DocumentType). NULL until first success -- not knowable before then, since these endpoints don''t take a year parameter; you get whichever report is currently on file.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd5782e18-8afa-451d-8dcf-cd3001d0e6c8' OR (EntityID = '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96' AND Name = 'Status')) BEGIN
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
            'd5782e18-8afa-451d-8dcf-cd3001d0e6c8',
            '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', -- Entity: Document Acquisitions
            100006,
            'Status',
            'Status',
            'InProgress (never yet resolved) / Succeeded (current SourceDocumentID is valid and current) / Failed (most recent attempt failed, eligible for retry at NextAttemptDueAt) / NeedsReview (failed AttemptCount times at or beyond the escalation ceiling -- excluded from automatic retry, needs deliberate follow-up).',
            'nvarchar',
            40,
            0,
            0,
            0,
            'InProgress',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ac9317c3-3fdc-454f-98eb-7eb10663a353' OR (EntityID = '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96' AND Name = 'AttemptCount')) BEGIN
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
            'ac9317c3-3fdc-454f-98eb-7eb10663a353',
            '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', -- Entity: Document Acquisitions
            100007,
            'AttemptCount',
            'Attempt Count',
            'Count of OUTER (script-run-level) acquisition attempts -- each of which already wraps up to 8 inner HTTP retries internally. Escalates Status to NeedsReview once this reaches 3.',
            'int',
            4,
            10,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '58945058-0003-477c-a4d9-0899f489ec3a' OR (EntityID = '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96' AND Name = 'FirstAttemptedAt')) BEGIN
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
            '58945058-0003-477c-a4d9-0899f489ec3a',
            '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', -- Entity: Document Acquisitions
            100008,
            'FirstAttemptedAt',
            'First Attempted At',
            'When this (Parcel, DocumentType) was first attempted.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cee272bf-9c78-479f-96db-e3e46f857d44' OR (EntityID = '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96' AND Name = 'LastAttemptedAt')) BEGIN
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
            'cee272bf-9c78-479f-96db-e3e46f857d44',
            '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', -- Entity: Document Acquisitions
            100009,
            'LastAttemptedAt',
            'Last Attempted At',
            'When this (Parcel, DocumentType) was most recently attempted, successful or not.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '813293dd-e2c5-4573-bd1e-87fe5902c6f1' OR (EntityID = '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96' AND Name = 'LastSucceededAt')) BEGIN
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
            '813293dd-e2c5-4573-bd1e-87fe5902c6f1',
            '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', -- Entity: Document Acquisitions
            100010,
            'LastSucceededAt',
            'Last Succeeded At',
            'When this (Parcel, DocumentType) was most recently successfully fetched and parsed. NULL if never successful.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '61bca35b-6eaf-46fe-9dbb-ca671ff39829' OR (EntityID = '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96' AND Name = 'LastErrorCode')) BEGIN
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
            '61bca35b-6eaf-46fe-9dbb-ca671ff39829',
            '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', -- Entity: Document Acquisitions
            100011,
            'LastErrorCode',
            'Last Error Code',
            'Short machine-oriented error identifier from the most recent failed attempt (e.g. "bad XRef entry", "not a PDF", "HTTP 500"). Cleared on success.',
            'nvarchar',
            200,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'acf35052-4a6b-4a47-ab9f-b0a229d33744' OR (EntityID = '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96' AND Name = 'LastErrorMessage')) BEGIN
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
            'acf35052-4a6b-4a47-ab9f-b0a229d33744',
            '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', -- Entity: Document Acquisitions
            100012,
            'LastErrorMessage',
            'Last Error Message',
            'Full error message from the most recent failed attempt. Cleared on success.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '618a8e04-6c2b-4f8f-9168-f6a71097460c' OR (EntityID = '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96' AND Name = 'NextAttemptDueAt')) BEGIN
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
            '618a8e04-6c2b-4f8f-9168-f6a71097460c',
            '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', -- Entity: Document Acquisitions
            100013,
            'NextAttemptDueAt',
            'Next Attempt Due At',
            'Earliest time a bulk fetch run should retry this (Parcel, DocumentType) again, after a failure below the escalation ceiling. NULL once Succeeded or NeedsReview (nothing more to schedule).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '99a40e14-2df9-454f-a9bb-a5804f84dc52' OR (EntityID = '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96' AND Name = 'EscalatedAt')) BEGIN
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
            '99a40e14-2df9-454f-a9bb-a5804f84dc52',
            '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', -- Entity: Document Acquisitions
            100014,
            'EscalatedAt',
            'Escalated At',
            'When Status flipped to NeedsReview (AttemptCount reached the escalation ceiling). NULL unless currently or previously escalated.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a457ff07-7b06-49bc-943c-31ed6fb0439d' OR (EntityID = '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96' AND Name = 'SourceDocumentID')) BEGIN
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
            'a457ff07-7b06-49bc-943c-31ed6fb0439d',
            '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', -- Entity: Document Acquisitions
            100015,
            'SourceDocumentID',
            'Source Document ID',
            'The SourceDocument produced by the most recent successful fetch. NULL until Succeeded at least once. Mirrors (does not replace) CountyAssessorRecord.SourceDocumentID/TaxHistorySourceDocumentID, which are set to the same value in the same transaction.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c87a04d1-43d4-4c2d-9e85-895db3cf055c' OR (EntityID = '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96' AND Name = 'Notes')) BEGIN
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
            'c87a04d1-43d4-4c2d-9e85-895db3cf055c',
            '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', -- Entity: Document Acquisitions
            100016,
            'Notes',
            'Notes',
            'Free-text notes -- e.g. a manual explanation of why a NeedsReview row was set back to Failed for another retry attempt.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cc7175dd-ca8d-4aec-9be5-f7c2138337ea' OR (EntityID = '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96' AND Name = '__mj_CreatedAt')) BEGIN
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
            'cc7175dd-ca8d-4aec-9be5-f7c2138337ea',
            '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', -- Entity: Document Acquisitions
            100017,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5e90af7a-94cb-44b6-9d4f-77dea9f79c60' OR (EntityID = '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96' AND Name = '__mj_UpdatedAt')) BEGIN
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
            '5e90af7a-94cb-44b6-9d4f-77dea9f79c60',
            '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', -- Entity: Document Acquisitions
            100018,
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

/* SQL text to insert entity field value with ID 731c9456-14f6-4f1c-927d-20a3cad75864 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('731c9456-14f6-4f1c-927d-20a3cad75864', 'A9AFA3D5-BC3B-47D6-B35E-7E95B6B72802', 1, 'PropertyRecordCard', 'PropertyRecordCard', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID bc54950f-8f93-4e57-a098-62753974f1f4 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('bc54950f-8f93-4e57-a098-62753974f1f4', 'A9AFA3D5-BC3B-47D6-B35E-7E95B6B72802', 2, 'TaxHistoryReport', 'TaxHistoryReport', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID A9AFA3D5-BC3B-47D6-B35E-7E95B6B72802 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='A9AFA3D5-BC3B-47D6-B35E-7E95B6B72802';

/* SQL text to insert entity field value with ID 1ab6adb3-dac5-4293-bf37-e47f5dbad1df */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('1ab6adb3-dac5-4293-bf37-e47f5dbad1df', 'D5782E18-8AFA-451D-8DCF-CD3001D0E6C8', 1, 'Failed', 'Failed', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 362f1065-e773-4293-93b8-ae41504a98b4 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('362f1065-e773-4293-93b8-ae41504a98b4', 'D5782E18-8AFA-451D-8DCF-CD3001D0E6C8', 2, 'InProgress', 'InProgress', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID f502fbbf-45a9-47ba-810a-572520ab6ac6 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('f502fbbf-45a9-47ba-810a-572520ab6ac6', 'D5782E18-8AFA-451D-8DCF-CD3001D0E6C8', 3, 'NeedsReview', 'NeedsReview', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID fd814d06-fd35-4932-a0cb-2a923faa8880 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('fd814d06-fd35-4932-a0cb-2a923faa8880', 'D5782E18-8AFA-451D-8DCF-CD3001D0E6C8', 4, 'Succeeded', 'Succeeded', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID D5782E18-8AFA-451D-8DCF-CD3001D0E6C8 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='D5782E18-8AFA-451D-8DCF-CD3001D0E6C8';


/* Create Entity Relationship: Source Documents -> Document Acquisitions (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'd656252e-7ecb-48ca-94b9-8920d680ec23'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('d656252e-7ecb-48ca-94b9-8920d680ec23', '30AF9254-9D7A-442A-A064-0B4448E21AB1', '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', 'SourceDocumentID', 'One To Many', 1, 1, 9, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Parcels -> Document Acquisitions (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'f0f42e5e-9a9b-4a29-b80b-5f29426aca02'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('f0f42e5e-9a9b-4a29-b80b-5f29426aca02', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', 'ParcelID', 'One To Many', 1, 1, 6, GETUTCDATE(), GETUTCDATE())
   END;

/* Index for Foreign Keys for DocumentAcquisition */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Document Acquisitions
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table DocumentAcquisition
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_DocumentAcquisition_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[DocumentAcquisition]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_DocumentAcquisition_ParcelID ON [indiana_tax].[DocumentAcquisition] ([ParcelID]);

-- Index for foreign key SourceDocumentID in table DocumentAcquisition
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_DocumentAcquisition_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[DocumentAcquisition]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_DocumentAcquisition_SourceDocumentID ON [indiana_tax].[DocumentAcquisition] ([SourceDocumentID]);

/* SQL text to update entity field related entity name field map for entity field ID 8A04238A-3116-4D9C-8B81-3D5EDEDB84E8 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='8A04238A-3116-4D9C-8B81-3D5EDEDB84E8', @RelatedEntityNameFieldMap='Parcel';

/* Base View SQL for Document Acquisitions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Document Acquisitions
-- Item: vwDocumentAcquisitions
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Document Acquisitions
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  DocumentAcquisition
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwDocumentAcquisitions]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwDocumentAcquisitions];
GO

CREATE VIEW [indiana_tax].[vwDocumentAcquisitions]
AS
SELECT
    d.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel]
FROM
    [indiana_tax].[DocumentAcquisition] AS d
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [d].[ParcelID] = indianataxParcel_ParcelID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwDocumentAcquisitions] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Document Acquisitions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Document Acquisitions
-- Item: Permissions for vwDocumentAcquisitions
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwDocumentAcquisitions] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Document Acquisitions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Document Acquisitions
-- Item: spCreateDocumentAcquisition
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR DocumentAcquisition
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateDocumentAcquisition]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateDocumentAcquisition];
GO

CREATE PROCEDURE [indiana_tax].[spCreateDocumentAcquisition]
    @ID uniqueidentifier = NULL,
    @ParcelID uniqueidentifier,
    @DocumentType nvarchar(30),
    @SubjectKey nvarchar(150),
    @AssessmentYear_Clear bit = 0,
    @AssessmentYear smallint = NULL,
    @Status nvarchar(20) = NULL,
    @AttemptCount int = NULL,
    @FirstAttemptedAt datetimeoffset = NULL,
    @LastAttemptedAt datetimeoffset = NULL,
    @LastSucceededAt_Clear bit = 0,
    @LastSucceededAt datetimeoffset = NULL,
    @LastErrorCode_Clear bit = 0,
    @LastErrorCode nvarchar(100) = NULL,
    @LastErrorMessage_Clear bit = 0,
    @LastErrorMessage nvarchar(500) = NULL,
    @NextAttemptDueAt_Clear bit = 0,
    @NextAttemptDueAt datetimeoffset = NULL,
    @EscalatedAt_Clear bit = 0,
    @EscalatedAt datetimeoffset = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @Notes_Clear bit = 0,
    @Notes nvarchar(MAX) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[DocumentAcquisition]
            (
                [ID],
                [ParcelID],
                [DocumentType],
                [SubjectKey],
                [AssessmentYear],
                [Status],
                [AttemptCount],
                [FirstAttemptedAt],
                [LastAttemptedAt],
                [LastSucceededAt],
                [LastErrorCode],
                [LastErrorMessage],
                [NextAttemptDueAt],
                [EscalatedAt],
                [SourceDocumentID],
                [Notes]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ParcelID,
                @DocumentType,
                @SubjectKey,
                CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, NULL) END,
                ISNULL(@Status, 'InProgress'),
                ISNULL(@AttemptCount, 0),
                ISNULL(@FirstAttemptedAt, sysdatetimeoffset()),
                ISNULL(@LastAttemptedAt, sysdatetimeoffset()),
                CASE WHEN @LastSucceededAt_Clear = 1 THEN NULL ELSE ISNULL(@LastSucceededAt, NULL) END,
                CASE WHEN @LastErrorCode_Clear = 1 THEN NULL ELSE ISNULL(@LastErrorCode, NULL) END,
                CASE WHEN @LastErrorMessage_Clear = 1 THEN NULL ELSE ISNULL(@LastErrorMessage, NULL) END,
                CASE WHEN @NextAttemptDueAt_Clear = 1 THEN NULL ELSE ISNULL(@NextAttemptDueAt, NULL) END,
                CASE WHEN @EscalatedAt_Clear = 1 THEN NULL ELSE ISNULL(@EscalatedAt, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[DocumentAcquisition]
            (
                [ParcelID],
                [DocumentType],
                [SubjectKey],
                [AssessmentYear],
                [Status],
                [AttemptCount],
                [FirstAttemptedAt],
                [LastAttemptedAt],
                [LastSucceededAt],
                [LastErrorCode],
                [LastErrorMessage],
                [NextAttemptDueAt],
                [EscalatedAt],
                [SourceDocumentID],
                [Notes]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                @DocumentType,
                @SubjectKey,
                CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, NULL) END,
                ISNULL(@Status, 'InProgress'),
                ISNULL(@AttemptCount, 0),
                ISNULL(@FirstAttemptedAt, sysdatetimeoffset()),
                ISNULL(@LastAttemptedAt, sysdatetimeoffset()),
                CASE WHEN @LastSucceededAt_Clear = 1 THEN NULL ELSE ISNULL(@LastSucceededAt, NULL) END,
                CASE WHEN @LastErrorCode_Clear = 1 THEN NULL ELSE ISNULL(@LastErrorCode, NULL) END,
                CASE WHEN @LastErrorMessage_Clear = 1 THEN NULL ELSE ISNULL(@LastErrorMessage, NULL) END,
                CASE WHEN @NextAttemptDueAt_Clear = 1 THEN NULL ELSE ISNULL(@NextAttemptDueAt, NULL) END,
                CASE WHEN @EscalatedAt_Clear = 1 THEN NULL ELSE ISNULL(@EscalatedAt, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwDocumentAcquisitions] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateDocumentAcquisition] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Document Acquisitions */

GRANT EXECUTE ON [indiana_tax].[spCreateDocumentAcquisition] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Document Acquisitions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Document Acquisitions
-- Item: spUpdateDocumentAcquisition
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR DocumentAcquisition
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateDocumentAcquisition]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateDocumentAcquisition];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateDocumentAcquisition]
    @ID uniqueidentifier,
    @ParcelID uniqueidentifier = NULL,
    @DocumentType nvarchar(30) = NULL,
    @SubjectKey nvarchar(150) = NULL,
    @AssessmentYear_Clear bit = 0,
    @AssessmentYear smallint = NULL,
    @Status nvarchar(20) = NULL,
    @AttemptCount int = NULL,
    @FirstAttemptedAt datetimeoffset = NULL,
    @LastAttemptedAt datetimeoffset = NULL,
    @LastSucceededAt_Clear bit = 0,
    @LastSucceededAt datetimeoffset = NULL,
    @LastErrorCode_Clear bit = 0,
    @LastErrorCode nvarchar(100) = NULL,
    @LastErrorMessage_Clear bit = 0,
    @LastErrorMessage nvarchar(500) = NULL,
    @NextAttemptDueAt_Clear bit = 0,
    @NextAttemptDueAt datetimeoffset = NULL,
    @EscalatedAt_Clear bit = 0,
    @EscalatedAt datetimeoffset = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @Notes_Clear bit = 0,
    @Notes nvarchar(MAX) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[DocumentAcquisition]
    SET
        [ParcelID] = ISNULL(@ParcelID, [ParcelID]),
        [DocumentType] = ISNULL(@DocumentType, [DocumentType]),
        [SubjectKey] = ISNULL(@SubjectKey, [SubjectKey]),
        [AssessmentYear] = CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, [AssessmentYear]) END,
        [Status] = ISNULL(@Status, [Status]),
        [AttemptCount] = ISNULL(@AttemptCount, [AttemptCount]),
        [FirstAttemptedAt] = ISNULL(@FirstAttemptedAt, [FirstAttemptedAt]),
        [LastAttemptedAt] = ISNULL(@LastAttemptedAt, [LastAttemptedAt]),
        [LastSucceededAt] = CASE WHEN @LastSucceededAt_Clear = 1 THEN NULL ELSE ISNULL(@LastSucceededAt, [LastSucceededAt]) END,
        [LastErrorCode] = CASE WHEN @LastErrorCode_Clear = 1 THEN NULL ELSE ISNULL(@LastErrorCode, [LastErrorCode]) END,
        [LastErrorMessage] = CASE WHEN @LastErrorMessage_Clear = 1 THEN NULL ELSE ISNULL(@LastErrorMessage, [LastErrorMessage]) END,
        [NextAttemptDueAt] = CASE WHEN @NextAttemptDueAt_Clear = 1 THEN NULL ELSE ISNULL(@NextAttemptDueAt, [NextAttemptDueAt]) END,
        [EscalatedAt] = CASE WHEN @EscalatedAt_Clear = 1 THEN NULL ELSE ISNULL(@EscalatedAt, [EscalatedAt]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END,
        [Notes] = CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, [Notes]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwDocumentAcquisitions] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwDocumentAcquisitions]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateDocumentAcquisition] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the DocumentAcquisition table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateDocumentAcquisition]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateDocumentAcquisition];
GO
CREATE TRIGGER [indiana_tax].trgUpdateDocumentAcquisition
ON [indiana_tax].[DocumentAcquisition]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[DocumentAcquisition]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[DocumentAcquisition] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Document Acquisitions */

GRANT EXECUTE ON [indiana_tax].[spUpdateDocumentAcquisition] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Document Acquisitions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Document Acquisitions
-- Item: spDeleteDocumentAcquisition
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR DocumentAcquisition
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteDocumentAcquisition]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteDocumentAcquisition];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteDocumentAcquisition]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[DocumentAcquisition]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteDocumentAcquisition] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Document Acquisitions */

GRANT EXECUTE ON [indiana_tax].[spDeleteDocumentAcquisition] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 1 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '75b553f3-4ad9-4dad-86ce-402d53b97b43' OR (EntityID = '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96' AND Name = 'Parcel')) BEGIN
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
            '75b553f3-4ad9-4dad-86ce-402d53b97b43',
            '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', -- Entity: Document Acquisitions
            100037,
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
               SET IsNameField = 1
               WHERE ID = 'FC226E11-ED21-4CEA-99ED-8B108F937236'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'A9AFA3D5-BC3B-47D6-B35E-7E95B6B72802'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'FC226E11-ED21-4CEA-99ED-8B108F937236'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'D5782E18-8AFA-451D-8DCF-CD3001D0E6C8'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'AC9317C3-3FDC-454F-98EB-7EB10663A353'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'CEE272BF-9C78-479F-96DB-E3E46F857D44'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '61BCA35B-6EAF-46FE-9DBB-CA671FF39829'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'A9AFA3D5-BC3B-47D6-B35E-7E95B6B72802'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'FC226E11-ED21-4CEA-99ED-8B108F937236'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'D5782E18-8AFA-451D-8DCF-CD3001D0E6C8'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '61BCA35B-6EAF-46FE-9DBB-CA671FF39829'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'FC226E11-ED21-4CEA-99ED-8B108F937236'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'A9AFA3D5-BC3B-47D6-B35E-7E95B6B72802'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = 'D5782E18-8AFA-451D-8DCF-CD3001D0E6C8'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 19 fields */

-- UPDATE Entity Field Category Info Document Acquisitions.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '749927E1-5E73-4E7D-B11B-56E3F9622484' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Document Acquisitions.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Acquisition Target',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8A04238A-3116-4D9C-8B81-3D5EDEDB84E8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Document Acquisitions.DocumentType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Acquisition Target',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A9AFA3D5-BC3B-47D6-B35E-7E95B6B72802' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Document Acquisitions.SubjectKey 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Acquisition Target',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FC226E11-ED21-4CEA-99ED-8B108F937236' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Document Acquisitions.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Acquisition Target',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E2A46B2D-6090-4D04-861D-ADFDF25C4884' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Document Acquisitions.Status 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Acquisition Status',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D5782E18-8AFA-451D-8DCF-CD3001D0E6C8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Document Acquisitions.AttemptCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Acquisition Status',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AC9317C3-3FDC-454F-98EB-7EB10663A353' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Document Acquisitions.FirstAttemptedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Acquisition Timeline',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '58945058-0003-477C-A4D9-0899F489EC3A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Document Acquisitions.LastAttemptedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Acquisition Timeline',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CEE272BF-9C78-479F-96DB-E3E46F857D44' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Document Acquisitions.LastSucceededAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Acquisition Timeline',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '813293DD-E2C5-4573-BD1E-87FE5902C6F1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Document Acquisitions.LastErrorCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Error Information',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = '61BCA35B-6EAF-46FE-9DBB-CA671FF39829' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Document Acquisitions.LastErrorMessage 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Error Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'ACF35052-4A6B-4A47-AB9F-B0A229D33744' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Document Acquisitions.NextAttemptDueAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Acquisition Timeline',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '618A8E04-6C2B-4F8F-9168-F6A71097460C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Document Acquisitions.EscalatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Acquisition Status',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '99A40E14-2DF9-454F-A9BB-A5804F84DC52' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Document Acquisitions.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Acquisition Result',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A457FF07-7B06-49BC-943C-31ED6FB0439D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Document Acquisitions.Notes 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Acquisition Result',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C87A04D1-43D4-4C2D-9E85-895DB3CF055C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Document Acquisitions.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CC7175DD-CA8D-4AEC-9BE5-F7C2138337EA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Document Acquisitions.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5E90AF7A-94CB-44B6-9D4F-77DEA9F79C60' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Document Acquisitions.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Acquisition Target',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '75B553F3-4AD9-4DAD-86CE-402D53B97B43' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-file-download */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-file-download', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('109af9ff-22b5-4282-96cd-7bf96bf66ee3', '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', 'FieldCategoryInfo', '{"Acquisition Target":{"icon":"fa fa-bullseye","description":"Identifies the parcel and document type being acquired, with subject key and assessment year metadata"},"Acquisition Status":{"icon":"fa fa-check-circle","description":"Current status of acquisition attempt, attempt count, and escalation timestamp"},"Acquisition Timeline":{"icon":"fa fa-clock","description":"Chronological record of attempt timing including first attempt, last attempt, success, and next scheduled retry"},"Error Information":{"icon":"fa fa-exclamation-circle","description":"Error details from the most recent failed acquisition attempt"},"Acquisition Result":{"icon":"fa fa-file-check","description":"Outcome of successful acquisition including source document reference and supporting notes"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('0767ae85-b4d9-4b85-ae63-d08bfca0fc4e', '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96', 'FieldCategoryIcons', '{"Acquisition Target":"fa fa-bullseye","Acquisition Status":"fa fa-check-circle","Acquisition Timeline":"fa fa-clock","Error Information":"fa fa-exclamation-circle","Acquisition Result":"fa fa-file-check","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '4A73E7DA-D19D-4311-8CBC-B67C06E9FA96';

