/* SQL generated to create new entity Tax History Years */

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
         '6fbc5317-f9f7-4cc7-84f5-b9a0b7185514',
         'Tax History Years',
         NULL,
         'One row per (parcel, document-position) entry from a Tax History Report''s multi-year assessment/tax-liability history -- both the current-year snapshot (ColumnOrdinal=0) and every historical column found in the "PRIOR TAX PAYMENT INFORMATION" table (ColumnOrdinal>=1, oldest columns have the highest ordinal). Stores every year the document has, not limited to any fixed lookback window -- "10 years" is a query-time convention for consumers, not a storage cutoff. GrossTax is deliberately NOT stored here -- confirmed across every document checked to exactly duplicate TaxRate under a different label, not a real dollar figure.',
         NULL,
         'TaxHistoryYear',
         'vwTaxHistoryYears',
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

/* SQL generated to add new entity Tax History Years to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '6fbc5317-f9f7-4cc7-84f5-b9a0b7185514', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Tax History Years for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('6fbc5317-f9f7-4cc7-84f5-b9a0b7185514', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Tax History Years for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('6fbc5317-f9f7-4cc7-84f5-b9a0b7185514', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Tax History Years for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('6fbc5317-f9f7-4cc7-84f5-b9a0b7185514', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.TaxHistoryYear */
ALTER TABLE [indiana_tax].[TaxHistoryYear] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.TaxHistoryYear */
UPDATE [indiana_tax].[TaxHistoryYear] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.TaxHistoryYear */
ALTER TABLE [indiana_tax].[TaxHistoryYear] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.TaxHistoryYear */
ALTER TABLE [indiana_tax].[TaxHistoryYear] ADD CONSTRAINT [DF_indiana_tax_TaxHistoryYear___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.TaxHistoryYear */
ALTER TABLE [indiana_tax].[TaxHistoryYear] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.TaxHistoryYear */
UPDATE [indiana_tax].[TaxHistoryYear] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.TaxHistoryYear */
ALTER TABLE [indiana_tax].[TaxHistoryYear] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.TaxHistoryYear */
ALTER TABLE [indiana_tax].[TaxHistoryYear] ADD CONSTRAINT [DF_indiana_tax_TaxHistoryYear___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 17 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '367e4f8d-fac9-40c3-8a46-58e8f007c2c9' OR (EntityID = '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514' AND Name = 'ID')) BEGIN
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
            '367e4f8d-fac9-40c3-8a46-58e8f007c2c9',
            '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514', -- Entity: Tax History Years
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '90642f22-4857-4238-be96-030f3f7cc0a1' OR (EntityID = '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514' AND Name = 'ParcelID')) BEGIN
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
            '90642f22-4857-4238-be96-030f3f7cc0a1',
            '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514', -- Entity: Tax History Years
            100002,
            'ParcelID',
            'Parcel ID',
            'The parcel this historical tax-year row belongs to.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '59677890-cc41-4a60-a83f-9f597723f2ff' OR (EntityID = '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514' AND Name = 'TaxHistorySourceDocumentID')) BEGIN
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
            '59677890-cc41-4a60-a83f-9f597723f2ff',
            '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514', -- Entity: Tax History Years
            100003,
            'TaxHistorySourceDocumentID',
            'Tax History Source Document ID',
            'The SourceDocument row for the Tax History Report PDF this row was parsed from.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'de339d70-c6a1-4a09-bfeb-515c21c58325' OR (EntityID = '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514' AND Name = 'TaxYear')) BEGIN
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
            'de339d70-c6a1-4a09-bfeb-515c21c58325',
            '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514', -- Entity: Tax History Years
            100004,
            'TaxYear',
            'Tax Year',
            'The tax year (payable year) this row reports on, per the document''s own "Tax Year:" header for this column. NOT unique per parcel by itself -- see ColumnOrdinal.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '28d13f2e-8de3-46b8-8b59-bc57d3a52653' OR (EntityID = '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514' AND Name = 'ColumnOrdinal')) BEGIN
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
            '28d13f2e-8de3-46b8-8b59-bc57d3a52653',
            '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514', -- Entity: Tax History Years
            100005,
            'ColumnOrdinal',
            'Column Ordinal',
            'This row''s position within the document: 0 = the current-year snapshot from the report''s first-page section, 1 = the most recent column of the "PRIOR TAX PAYMENT INFORMATION" table, increasing with age. NOT derivable from TaxYear alone -- the year 2007 genuinely appears twice (Marion County''s real 2007 statewide-reassessment-cycle transition, confirmed across every document checked) at two different ordinals; this is the real uniqueness key together with TaxYear, not a synthetic workaround.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '84324a12-77c7-4273-86f2-083151122be5' OR (EntityID = '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514' AND Name = 'LandAssessment')) BEGIN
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
            '84324a12-77c7-4273-86f2-083151122be5',
            '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514', -- Entity: Tax History Years
            100006,
            'LandAssessment',
            'Land Assessment',
            'The "Land Assessment" figure for this tax year.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'db4de7b7-b321-4ae7-86aa-9f87ec340d12' OR (EntityID = '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514' AND Name = 'Improvements')) BEGIN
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
            'db4de7b7-b321-4ae7-86aa-9f87ec340d12',
            '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514', -- Entity: Tax History Years
            100007,
            'Improvements',
            'Improvements',
            'The "Improvements" assessment figure for this tax year.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a1f7d142-8dd3-4531-a4de-f35d1ef10c17' OR (EntityID = '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514' AND Name = 'GrossAssessment')) BEGIN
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
            'a1f7d142-8dd3-4531-a4de-f35d1ef10c17',
            '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514', -- Entity: Tax History Years
            100008,
            'GrossAssessment',
            'Gross Assessment',
            'The "Gross Assessment" figure for this tax year (Land + Improvements, before deductions/exemptions).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6d5ed79c-44da-47d0-8a53-d0503889c3f2' OR (EntityID = '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514' AND Name = 'DeductionsExemptionsTotal')) BEGIN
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
            '6d5ed79c-44da-47d0-8a53-d0503889c3f2',
            '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514', -- Entity: Tax History Years
            100009,
            'DeductionsExemptionsTotal',
            'Deductions Exemptions Total',
            'The "Deductions/Exemptions" total applied for this tax year.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e7366b48-6891-444d-9764-f09efd1ff8de' OR (EntityID = '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514' AND Name = 'NetAssessment')) BEGIN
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
            'e7366b48-6891-444d-9764-f09efd1ff8de',
            '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514', -- Entity: Tax History Years
            100010,
            'NetAssessment',
            'Net Assessment',
            'The "Net Assessment" figure for this tax year (Gross Assessment less Deductions/Exemptions).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ec7fcece-c2f9-4e8f-adec-9707d979f6ee' OR (EntityID = '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514' AND Name = 'TaxRate')) BEGIN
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
            'ec7fcece-c2f9-4e8f-adec-9707d979f6ee',
            '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514', -- Entity: Tax History Years
            100011,
            'TaxRate',
            'Tax Rate',
            'The "Tax Rate" for this tax year, per $100 of assessed value.',
            'decimal',
            5,
            9,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '42d11591-d8ac-411d-9c23-85478ff943c1' OR (EntityID = '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514' AND Name = 'ReplacementCredit')) BEGIN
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
            '42d11591-d8ac-411d-9c23-85478ff943c1',
            '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514', -- Entity: Tax History Years
            100012,
            'ReplacementCredit',
            'Replacement Credit',
            'The "Replacement Credit" applied for this tax year.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ee689df3-1de7-4054-af69-47ff4aaa0ae8' OR (EntityID = '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514' AND Name = 'HomesteadCredit')) BEGIN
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
            'ee689df3-1de7-4054-af69-47ff4aaa0ae8',
            '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514', -- Entity: Tax History Years
            100013,
            'HomesteadCredit',
            'Homestead Credit',
            'The "Homestead Credit" applied for this tax year -- a single combined figure in the historical table (unlike the current-year section, which splits state/local homestead credit into separate fields).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e7b5d0dc-1c48-468f-bd57-66be230ad1d2' OR (EntityID = '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514' AND Name = 'NetAnnualTax')) BEGIN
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
            'e7b5d0dc-1c48-468f-bd57-66be230ad1d2',
            '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514', -- Entity: Tax History Years
            100014,
            'NetAnnualTax',
            'Net Annual Tax',
            'The "Net Annual Tax" liability for this tax year -- the reliable tax-liability figure for this row (see the table-level note on why GrossTax is not stored).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5a89d05d-5e6e-4184-ab66-379ce9ed411f' OR (EntityID = '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514' AND Name = 'HalfYearTax')) BEGIN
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
            '5a89d05d-5e6e-4184-ab66-379ce9ed411f',
            '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514', -- Entity: Tax History Years
            100015,
            'HalfYearTax',
            'Half Year Tax',
            'The "Half Year Tax" figure for this tax year (Net Annual Tax split across the two semi-annual installments).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '88f0b561-2486-4f57-82a8-04d7d0b2ca8d' OR (EntityID = '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514' AND Name = '__mj_CreatedAt')) BEGIN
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
            '88f0b561-2486-4f57-82a8-04d7d0b2ca8d',
            '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514', -- Entity: Tax History Years
            100016,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '646f023f-150f-4547-ab21-316a3328e86d' OR (EntityID = '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514' AND Name = '__mj_UpdatedAt')) BEGIN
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
            '646f023f-150f-4547-ab21-316a3328e86d',
            '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514', -- Entity: Tax History Years
            100017,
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


/* Create Entity Relationship: Source Documents -> Tax History Years (One To Many via TaxHistorySourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '09244cd5-3835-4d04-9f26-d3f5753cd7a2'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('09244cd5-3835-4d04-9f26-d3f5753cd7a2', '30AF9254-9D7A-442A-A064-0B4448E21AB1', '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514', 'TaxHistorySourceDocumentID', 'One To Many', 1, 1, 10, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Parcels -> Tax History Years (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'a6bcfb19-4f4a-4adc-8344-d491974b0cc2'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('a6bcfb19-4f4a-4adc-8344-d491974b0cc2', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514', 'ParcelID', 'One To Many', 1, 1, 7, GETUTCDATE(), GETUTCDATE())
   END;

/* Index for Foreign Keys for TaxHistoryYear */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Tax History Years
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table TaxHistoryYear
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_TaxHistoryYear_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[TaxHistoryYear]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_TaxHistoryYear_ParcelID ON [indiana_tax].[TaxHistoryYear] ([ParcelID]);

-- Index for foreign key TaxHistorySourceDocumentID in table TaxHistoryYear
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_TaxHistoryYear_TaxHistorySourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[TaxHistoryYear]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_TaxHistoryYear_TaxHistorySourceDocumentID ON [indiana_tax].[TaxHistoryYear] ([TaxHistorySourceDocumentID]);

/* SQL text to update entity field related entity name field map for entity field ID 90642F22-4857-4238-BE96-030F3F7CC0A1 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='90642F22-4857-4238-BE96-030F3F7CC0A1', @RelatedEntityNameFieldMap='Parcel';

/* Base View SQL for Tax History Years */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Tax History Years
-- Item: vwTaxHistoryYears
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Tax History Years
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  TaxHistoryYear
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwTaxHistoryYears]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwTaxHistoryYears];
GO

CREATE VIEW [indiana_tax].[vwTaxHistoryYears]
AS
SELECT
    t.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel]
FROM
    [indiana_tax].[TaxHistoryYear] AS t
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [t].[ParcelID] = indianataxParcel_ParcelID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwTaxHistoryYears] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Tax History Years */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Tax History Years
-- Item: Permissions for vwTaxHistoryYears
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwTaxHistoryYears] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Tax History Years */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Tax History Years
-- Item: spCreateTaxHistoryYear
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR TaxHistoryYear
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateTaxHistoryYear]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateTaxHistoryYear];
GO

CREATE PROCEDURE [indiana_tax].[spCreateTaxHistoryYear]
    @ID uniqueidentifier = NULL,
    @ParcelID uniqueidentifier,
    @TaxHistorySourceDocumentID uniqueidentifier,
    @TaxYear smallint,
    @ColumnOrdinal smallint,
    @LandAssessment_Clear bit = 0,
    @LandAssessment decimal(14, 2) = NULL,
    @Improvements_Clear bit = 0,
    @Improvements decimal(14, 2) = NULL,
    @GrossAssessment_Clear bit = 0,
    @GrossAssessment decimal(14, 2) = NULL,
    @DeductionsExemptionsTotal_Clear bit = 0,
    @DeductionsExemptionsTotal decimal(14, 2) = NULL,
    @NetAssessment_Clear bit = 0,
    @NetAssessment decimal(14, 2) = NULL,
    @TaxRate_Clear bit = 0,
    @TaxRate decimal(9, 6) = NULL,
    @ReplacementCredit_Clear bit = 0,
    @ReplacementCredit decimal(14, 2) = NULL,
    @HomesteadCredit_Clear bit = 0,
    @HomesteadCredit decimal(14, 2) = NULL,
    @NetAnnualTax_Clear bit = 0,
    @NetAnnualTax decimal(14, 2) = NULL,
    @HalfYearTax_Clear bit = 0,
    @HalfYearTax decimal(14, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[TaxHistoryYear]
            (
                [ID],
                [ParcelID],
                [TaxHistorySourceDocumentID],
                [TaxYear],
                [ColumnOrdinal],
                [LandAssessment],
                [Improvements],
                [GrossAssessment],
                [DeductionsExemptionsTotal],
                [NetAssessment],
                [TaxRate],
                [ReplacementCredit],
                [HomesteadCredit],
                [NetAnnualTax],
                [HalfYearTax]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ParcelID,
                @TaxHistorySourceDocumentID,
                @TaxYear,
                @ColumnOrdinal,
                CASE WHEN @LandAssessment_Clear = 1 THEN NULL ELSE ISNULL(@LandAssessment, NULL) END,
                CASE WHEN @Improvements_Clear = 1 THEN NULL ELSE ISNULL(@Improvements, NULL) END,
                CASE WHEN @GrossAssessment_Clear = 1 THEN NULL ELSE ISNULL(@GrossAssessment, NULL) END,
                CASE WHEN @DeductionsExemptionsTotal_Clear = 1 THEN NULL ELSE ISNULL(@DeductionsExemptionsTotal, NULL) END,
                CASE WHEN @NetAssessment_Clear = 1 THEN NULL ELSE ISNULL(@NetAssessment, NULL) END,
                CASE WHEN @TaxRate_Clear = 1 THEN NULL ELSE ISNULL(@TaxRate, NULL) END,
                CASE WHEN @ReplacementCredit_Clear = 1 THEN NULL ELSE ISNULL(@ReplacementCredit, NULL) END,
                CASE WHEN @HomesteadCredit_Clear = 1 THEN NULL ELSE ISNULL(@HomesteadCredit, NULL) END,
                CASE WHEN @NetAnnualTax_Clear = 1 THEN NULL ELSE ISNULL(@NetAnnualTax, NULL) END,
                CASE WHEN @HalfYearTax_Clear = 1 THEN NULL ELSE ISNULL(@HalfYearTax, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[TaxHistoryYear]
            (
                [ParcelID],
                [TaxHistorySourceDocumentID],
                [TaxYear],
                [ColumnOrdinal],
                [LandAssessment],
                [Improvements],
                [GrossAssessment],
                [DeductionsExemptionsTotal],
                [NetAssessment],
                [TaxRate],
                [ReplacementCredit],
                [HomesteadCredit],
                [NetAnnualTax],
                [HalfYearTax]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                @TaxHistorySourceDocumentID,
                @TaxYear,
                @ColumnOrdinal,
                CASE WHEN @LandAssessment_Clear = 1 THEN NULL ELSE ISNULL(@LandAssessment, NULL) END,
                CASE WHEN @Improvements_Clear = 1 THEN NULL ELSE ISNULL(@Improvements, NULL) END,
                CASE WHEN @GrossAssessment_Clear = 1 THEN NULL ELSE ISNULL(@GrossAssessment, NULL) END,
                CASE WHEN @DeductionsExemptionsTotal_Clear = 1 THEN NULL ELSE ISNULL(@DeductionsExemptionsTotal, NULL) END,
                CASE WHEN @NetAssessment_Clear = 1 THEN NULL ELSE ISNULL(@NetAssessment, NULL) END,
                CASE WHEN @TaxRate_Clear = 1 THEN NULL ELSE ISNULL(@TaxRate, NULL) END,
                CASE WHEN @ReplacementCredit_Clear = 1 THEN NULL ELSE ISNULL(@ReplacementCredit, NULL) END,
                CASE WHEN @HomesteadCredit_Clear = 1 THEN NULL ELSE ISNULL(@HomesteadCredit, NULL) END,
                CASE WHEN @NetAnnualTax_Clear = 1 THEN NULL ELSE ISNULL(@NetAnnualTax, NULL) END,
                CASE WHEN @HalfYearTax_Clear = 1 THEN NULL ELSE ISNULL(@HalfYearTax, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwTaxHistoryYears] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateTaxHistoryYear] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Tax History Years */

GRANT EXECUTE ON [indiana_tax].[spCreateTaxHistoryYear] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Tax History Years */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Tax History Years
-- Item: spUpdateTaxHistoryYear
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR TaxHistoryYear
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateTaxHistoryYear]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateTaxHistoryYear];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateTaxHistoryYear]
    @ID uniqueidentifier,
    @ParcelID uniqueidentifier = NULL,
    @TaxHistorySourceDocumentID uniqueidentifier = NULL,
    @TaxYear smallint = NULL,
    @ColumnOrdinal smallint = NULL,
    @LandAssessment_Clear bit = 0,
    @LandAssessment decimal(14, 2) = NULL,
    @Improvements_Clear bit = 0,
    @Improvements decimal(14, 2) = NULL,
    @GrossAssessment_Clear bit = 0,
    @GrossAssessment decimal(14, 2) = NULL,
    @DeductionsExemptionsTotal_Clear bit = 0,
    @DeductionsExemptionsTotal decimal(14, 2) = NULL,
    @NetAssessment_Clear bit = 0,
    @NetAssessment decimal(14, 2) = NULL,
    @TaxRate_Clear bit = 0,
    @TaxRate decimal(9, 6) = NULL,
    @ReplacementCredit_Clear bit = 0,
    @ReplacementCredit decimal(14, 2) = NULL,
    @HomesteadCredit_Clear bit = 0,
    @HomesteadCredit decimal(14, 2) = NULL,
    @NetAnnualTax_Clear bit = 0,
    @NetAnnualTax decimal(14, 2) = NULL,
    @HalfYearTax_Clear bit = 0,
    @HalfYearTax decimal(14, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[TaxHistoryYear]
    SET
        [ParcelID] = ISNULL(@ParcelID, [ParcelID]),
        [TaxHistorySourceDocumentID] = ISNULL(@TaxHistorySourceDocumentID, [TaxHistorySourceDocumentID]),
        [TaxYear] = ISNULL(@TaxYear, [TaxYear]),
        [ColumnOrdinal] = ISNULL(@ColumnOrdinal, [ColumnOrdinal]),
        [LandAssessment] = CASE WHEN @LandAssessment_Clear = 1 THEN NULL ELSE ISNULL(@LandAssessment, [LandAssessment]) END,
        [Improvements] = CASE WHEN @Improvements_Clear = 1 THEN NULL ELSE ISNULL(@Improvements, [Improvements]) END,
        [GrossAssessment] = CASE WHEN @GrossAssessment_Clear = 1 THEN NULL ELSE ISNULL(@GrossAssessment, [GrossAssessment]) END,
        [DeductionsExemptionsTotal] = CASE WHEN @DeductionsExemptionsTotal_Clear = 1 THEN NULL ELSE ISNULL(@DeductionsExemptionsTotal, [DeductionsExemptionsTotal]) END,
        [NetAssessment] = CASE WHEN @NetAssessment_Clear = 1 THEN NULL ELSE ISNULL(@NetAssessment, [NetAssessment]) END,
        [TaxRate] = CASE WHEN @TaxRate_Clear = 1 THEN NULL ELSE ISNULL(@TaxRate, [TaxRate]) END,
        [ReplacementCredit] = CASE WHEN @ReplacementCredit_Clear = 1 THEN NULL ELSE ISNULL(@ReplacementCredit, [ReplacementCredit]) END,
        [HomesteadCredit] = CASE WHEN @HomesteadCredit_Clear = 1 THEN NULL ELSE ISNULL(@HomesteadCredit, [HomesteadCredit]) END,
        [NetAnnualTax] = CASE WHEN @NetAnnualTax_Clear = 1 THEN NULL ELSE ISNULL(@NetAnnualTax, [NetAnnualTax]) END,
        [HalfYearTax] = CASE WHEN @HalfYearTax_Clear = 1 THEN NULL ELSE ISNULL(@HalfYearTax, [HalfYearTax]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwTaxHistoryYears] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwTaxHistoryYears]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateTaxHistoryYear] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the TaxHistoryYear table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateTaxHistoryYear]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateTaxHistoryYear];
GO
CREATE TRIGGER [indiana_tax].trgUpdateTaxHistoryYear
ON [indiana_tax].[TaxHistoryYear]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[TaxHistoryYear]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[TaxHistoryYear] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Tax History Years */

GRANT EXECUTE ON [indiana_tax].[spUpdateTaxHistoryYear] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Tax History Years */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Tax History Years
-- Item: spDeleteTaxHistoryYear
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR TaxHistoryYear
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteTaxHistoryYear]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteTaxHistoryYear];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteTaxHistoryYear]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[TaxHistoryYear]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteTaxHistoryYear] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Tax History Years */

GRANT EXECUTE ON [indiana_tax].[spDeleteTaxHistoryYear] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 1 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd99fa943-d3cb-4ee7-b3d7-21dd8ce405cb' OR (EntityID = '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514' AND Name = 'Parcel')) BEGIN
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
            'd99fa943-d3cb-4ee7-b3d7-21dd8ce405cb',
            '6FBC5317-F9F7-4CC7-84F5-B9A0B7185514', -- Entity: Tax History Years
            100035,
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

