/* SQL generated to create new entity Sale Transactions */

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
         'a4bc54c2-af4c-44b4-b7f2-39e480ba5485',
         'Sale Transactions',
         NULL,
         'One observed real-estate sale -- the sales-comparison comp pool. Subject sales and off-portfolio comps both live here (ParcelID nullable). Populated from data already loaded (CountyAssessorSaleHistory + CoStarProperty), no new acquisition. Design: Indiana_Tax_Expert/docs/proposals/valuation-target-value.md.',
         NULL,
         'SaleTransaction',
         'vwSaleTransactions',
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

/* SQL generated to add new entity Sale Transactions to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', 'a4bc54c2-af4c-44b4-b7f2-39e480ba5485', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Sale Transactions for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('a4bc54c2-af4c-44b4-b7f2-39e480ba5485', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Sale Transactions for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('a4bc54c2-af4c-44b4-b7f2-39e480ba5485', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Sale Transactions for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('a4bc54c2-af4c-44b4-b7f2-39e480ba5485', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.SaleTransaction */
ALTER TABLE [indiana_tax].[SaleTransaction] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.SaleTransaction */
UPDATE [indiana_tax].[SaleTransaction] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.SaleTransaction */
ALTER TABLE [indiana_tax].[SaleTransaction] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.SaleTransaction */
ALTER TABLE [indiana_tax].[SaleTransaction] ADD CONSTRAINT [DF_indiana_tax_SaleTransaction___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.SaleTransaction */
ALTER TABLE [indiana_tax].[SaleTransaction] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.SaleTransaction */
UPDATE [indiana_tax].[SaleTransaction] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.SaleTransaction */
ALTER TABLE [indiana_tax].[SaleTransaction] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.SaleTransaction */
ALTER TABLE [indiana_tax].[SaleTransaction] ADD CONSTRAINT [DF_indiana_tax_SaleTransaction___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 30 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5214e384-99c0-4387-b896-3bbe2b36d4f5' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'ID')) BEGIN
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
            '5214e384-99c0-4387-b896-3bbe2b36d4f5',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9e530a3e-9d96-40ca-a606-bcb2082667fe' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'Source')) BEGIN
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
            '9e530a3e-9d96-40ca-a606-bcb2082667fe',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100002,
            'Source',
            'Source',
            'Where this observation came from: MarionPRC (the PRC "Transfer of Ownership" section, via CountyAssessorSaleHistory), CoStar, SalesDisclosure, Recorder, or Manual.',
            'nvarchar',
            40,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6ec18d31-4c48-4c0a-987d-1b115c18313f' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'SourceDocumentID')) BEGIN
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
            '6ec18d31-4c48-4c0a-987d-1b115c18313f',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100003,
            'SourceDocumentID',
            'Source Document ID',
            'The SourceDocument this sale was read from (e.g. the parcel''s PRC). NULL for a manually-entered comp.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '77c90347-f090-40f8-b074-f766a8dfbd8c' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'ParcelID')) BEGIN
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
            '77c90347-f090-40f8-b074-f766a8dfbd8c',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100004,
            'ParcelID',
            'Parcel ID',
            'The Parcel that transacted, when it is one of the project''s parcels. NULL for an off-portfolio comp (address/attributes still recorded).',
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
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '59789d1d-97c9-42e9-8be2-70b936bc27e5' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'CountyNumber')) BEGIN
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
            '59789d1d-97c9-42e9-8be2-70b936bc27e5',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100005,
            'CountyNumber',
            'County Number',
            'Indiana county number of the property that sold.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7dccd10e-f51e-4086-b680-7a1712303817' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'SitusAddress')) BEGIN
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
            '7dccd10e-f51e-4086-b680-7a1712303817',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100006,
            'SitusAddress',
            'Situs Address',
            'Street address of the property that sold, as recorded at load time.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '25e64b45-6f9b-4fe9-afff-e5223277914d' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'City')) BEGIN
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
            '25e64b45-6f9b-4fe9-afff-e5223277914d',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100007,
            'City',
            'City',
            'City of the property that sold.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1012ccb9-6f3a-416a-a0d1-cf957ca48bfd' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'Submarket')) BEGIN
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
            '1012ccb9-6f3a-416a-a0d1-cf957ca48bfd',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100008,
            'Submarket',
            'Submarket',
            'Submarket label (from CoStar where available) -- used to group/adjust comps by location.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7895b1d9-df3a-445c-931d-5c9699871a05' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'PropertyClassCode')) BEGIN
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
            '7895b1d9-df3a-445c-931d-5c9699871a05',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100009,
            'PropertyClassCode',
            'Property Class Code',
            'The assessor property class code as of load (e.g. "447", "350", "400") -- the primary comp-grouping key.',
            'nvarchar',
            20,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '906a4d33-759a-4c4e-a042-a72c5186f2ce' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'PropertyTypeGroup')) BEGIN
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
            '906a4d33-759a-4c4e-a042-a72c5186f2ce',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100010,
            'PropertyTypeGroup',
            'Property Type Group',
            'Rolled-up category derived from PropertyClassCode: Retail, Office, Industrial, Multifamily, Land, Special, or Other. Coarser grouping for comp selection when the exact class pool is thin.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b6c19e00-19cf-47e6-bb13-b631df3cffde' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'SaleDate')) BEGIN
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
            'b6c19e00-19cf-47e6-bb13-b631df3cffde',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100011,
            'SaleDate',
            'Sale Date',
            'Date of the sale.',
            'date',
            3,
            10,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'faa95978-33d7-4a5b-9cfa-197d5d95ec08' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'SalePrice')) BEGIN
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
            'faa95978-33d7-4a5b-9cfa-197d5d95ec08',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100012,
            'SalePrice',
            'Sale Price',
            'Recorded sale price.',
            'decimal',
            9,
            14,
            2,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c780f843-1bf9-4eb8-bccc-57595fa3bd34' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'Grantor')) BEGIN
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
            'c780f843-1bf9-4eb8-bccc-57595fa3bd34',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100013,
            'Grantor',
            'Grantor',
            'Seller. The PRC transfer section records the grantor only.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8620912c-2f00-41c1-bb5a-30ec5ad0323b' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'Grantee')) BEGIN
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
            '8620912c-2f00-41c1-bb5a-30ec5ad0323b',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100014,
            'Grantee',
            'Grantee',
            'Buyer, when available (CoStar / recorder). NULL from PRC transfer data.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2004c63a-1927-4294-86bf-cab856fafed2' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'DeedOrSaleType')) BEGIN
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
            '2004c63a-1927-4294-86bf-cab856fafed2',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100015,
            'DeedOrSaleType',
            'Deed Or Sale Type',
            'The county''s sale-type label ("Straight" / "Sale" / "Split" in Marion) or deed type (warranty / quitclaim ...).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '420cf861-c698-4d4d-a270-898ecbc3fdd5' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'CountyValidForTrending')) BEGIN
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
            '420cf861-c698-4d4d-a270-898ecbc3fdd5',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100016,
            'CountyValidForTrending',
            'County Valid For Trending',
            'The county''s own valid/invalid designation for this sale, recorded VERBATIM as metadata. It reflects the county''s ratio-study / trending methodology (DLGF rules), NOT whether the sale is a good comparable for a subjective valuation argument -- many county-"invalid" sales are legitimate market evidence. DO NOT gate comp selection on this column.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '54091325-8f36-4a63-a23f-4da5c86d33a2' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'CountyValidityNote')) BEGIN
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
            '54091325-8f36-4a63-a23f-4da5c86d33a2',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100017,
            'CountyValidityNote',
            'County Validity Note',
            'Any note the county attached to its validity determination.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4e65cd84-e4b4-485d-9a2e-7acebe3ab03b' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'IsArmsLength')) BEGIN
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
            '4e65cd84-e4b4-485d-9a2e-7acebe3ab03b',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100018,
            'IsArmsLength',
            'Is Arms Length',
            'A separate, analyst-owned judgement about whether this transaction is usable as market evidence for an analysis. Starts NULL (unassessed); set deliberately during comp review with the reasoning in VerificationNote. NOT copied from CountyValidForTrending.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c0b85706-7dc3-4c40-8f09-6426b3ca7341' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'VerificationNote')) BEGIN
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
            'c0b85706-7dc3-4c40-8f09-6426b3ca7341',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100019,
            'VerificationNote',
            'Verification Note',
            'Free text: why this sale was verified in or excluded as market evidence (conditions of sale, related parties, personal property included, portfolio allocation, etc.).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8e57dcc6-dfb3-4879-95cd-732392b41d6b' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'BuildingSqFt')) BEGIN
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
            '8e57dcc6-dfb3-4879-95cd-732392b41d6b',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100020,
            'BuildingSqFt',
            'Building Sq Ft',
            'Building area (sq ft) as of load -- from the PRC (SqFtSource = PropertyRecordCard) or CoStar RBA. Stored, not looked up live, so a comp stays reproducible.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6bb5005d-f3d6-4839-92d8-17df6e8b8277' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'UnitCount')) BEGIN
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
            '6bb5005d-f3d6-4839-92d8-17df6e8b8277',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100021,
            'UnitCount',
            'Unit Count',
            'Unit count (multifamily) as of load, where known.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ffb307ec-aa53-4e55-9795-205a7e2124d7' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'Acres')) BEGIN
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
            'ffb307ec-aa53-4e55-9795-205a7e2124d7',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100022,
            'Acres',
            'Acres',
            'Land area (acres) as of load.',
            'decimal',
            9,
            10,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e5d0cfc5-a822-43fd-84aa-c3608f921946' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'YearBuilt')) BEGIN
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
            'e5d0cfc5-a822-43fd-84aa-c3608f921946',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100023,
            'YearBuilt',
            'Year Built',
            'Year built as of load.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a19b219c-d64f-42f6-a704-0bd19a8f83fb' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'ConditionGrade')) BEGIN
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
            'a19b219c-d64f-42f6-a704-0bd19a8f83fb',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100024,
            'ConditionGrade',
            'Condition Grade',
            'Condition / grade descriptor as of load, where known.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '12ee98b6-fd2b-4782-a846-54af3f2cd390' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'PricePerSqFt')) BEGIN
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
            '12ee98b6-fd2b-4782-a846-54af3f2cd390',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100025,
            'PricePerSqFt',
            'Price Per Sq Ft',
            'SalePrice / BuildingSqFt, computed at load. NULL when BuildingSqFt is unknown.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3bcbe1ce-5d00-49a2-a170-1cec52d9c72a' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'PricePerUnit')) BEGIN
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
            '3bcbe1ce-5d00-49a2-a170-1cec52d9c72a',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100026,
            'PricePerUnit',
            'Price Per Unit',
            'SalePrice / UnitCount, computed at load. NULL when UnitCount is unknown.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0e2ff6bb-673e-490e-bc79-03d4d4b9ffb1' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'PricePerAcre')) BEGIN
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
            '0e2ff6bb-673e-490e-bc79-03d4d4b9ffb1',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100027,
            'PricePerAcre',
            'Price Per Acre',
            'SalePrice / Acres, computed at load. NULL when Acres is unknown.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '01109d71-7b3a-47d9-9fdb-823156274f50' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'Notes')) BEGIN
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
            '01109d71-7b3a-47d9-9fdb-823156274f50',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100028,
            'Notes',
            'Notes',
            'Free-text notes about this transaction.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '406ce4f1-1206-4d76-a9a9-6a88a239d4b5' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = '__mj_CreatedAt')) BEGIN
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
            '406ce4f1-1206-4d76-a9a9-6a88a239d4b5',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100029,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4e96f195-4db3-466e-af78-a59b7036e9c5' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = '__mj_UpdatedAt')) BEGIN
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
            '4e96f195-4db3-466e-af78-a59b7036e9c5',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100030,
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

/* SQL text to insert entity field value with ID aba91550-e915-47d1-8c3c-89222eef73e4 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('aba91550-e915-47d1-8c3c-89222eef73e4', '9E530A3E-9D96-40CA-A606-BCB2082667FE', 1, 'CoStar', 'CoStar', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID ec1285e5-d363-4cb6-a42e-37582276f9dd */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('ec1285e5-d363-4cb6-a42e-37582276f9dd', '9E530A3E-9D96-40CA-A606-BCB2082667FE', 2, 'Manual', 'Manual', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 34392414-7b3f-475e-84bb-33bb29e08359 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('34392414-7b3f-475e-84bb-33bb29e08359', '9E530A3E-9D96-40CA-A606-BCB2082667FE', 3, 'MarionPRC', 'MarionPRC', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID e7eb3c7b-8908-48bc-93e5-82528f46d152 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('e7eb3c7b-8908-48bc-93e5-82528f46d152', '9E530A3E-9D96-40CA-A606-BCB2082667FE', 4, 'Recorder', 'Recorder', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 8b673ff0-ee8e-4ea4-a399-a89f2feb3d31 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('8b673ff0-ee8e-4ea4-a399-a89f2feb3d31', '9E530A3E-9D96-40CA-A606-BCB2082667FE', 5, 'SalesDisclosure', 'SalesDisclosure', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 9E530A3E-9D96-40CA-A606-BCB2082667FE */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='9E530A3E-9D96-40CA-A606-BCB2082667FE';

/* SQL text to insert entity field value with ID 3370ac2a-972f-4ed4-9f4a-d22df120b2d2 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('3370ac2a-972f-4ed4-9f4a-d22df120b2d2', '906A4D33-759A-4C4E-A042-A72C5186F2CE', 1, 'Industrial', 'Industrial', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 40c87d61-a329-494d-919e-573080c61eaa */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('40c87d61-a329-494d-919e-573080c61eaa', '906A4D33-759A-4C4E-A042-A72C5186F2CE', 2, 'Land', 'Land', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID e683e94c-2b76-4cf8-a897-aa059effaa9f */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('e683e94c-2b76-4cf8-a897-aa059effaa9f', '906A4D33-759A-4C4E-A042-A72C5186F2CE', 3, 'Multifamily', 'Multifamily', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID b4e1981b-4df5-43db-b575-5f7ff8d84fd9 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('b4e1981b-4df5-43db-b575-5f7ff8d84fd9', '906A4D33-759A-4C4E-A042-A72C5186F2CE', 4, 'Office', 'Office', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID f7e3fb07-0f23-4c53-b027-2f4247050f18 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('f7e3fb07-0f23-4c53-b027-2f4247050f18', '906A4D33-759A-4C4E-A042-A72C5186F2CE', 5, 'Other', 'Other', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 320d51cc-7d16-4b03-93d6-1dd79266c34f */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('320d51cc-7d16-4b03-93d6-1dd79266c34f', '906A4D33-759A-4C4E-A042-A72C5186F2CE', 6, 'Retail', 'Retail', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 36ef4cc9-17e4-40f7-8625-7859b2889d84 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('36ef4cc9-17e4-40f7-8625-7859b2889d84', '906A4D33-759A-4C4E-A042-A72C5186F2CE', 7, 'Special', 'Special', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 906A4D33-759A-4C4E-A042-A72C5186F2CE */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='906A4D33-759A-4C4E-A042-A72C5186F2CE';


/* Create Entity Relationship: Source Documents -> Sale Transactions (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '15a64852-17b3-40e5-ba45-40206026039f'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('15a64852-17b3-40e5-ba45-40206026039f', '30AF9254-9D7A-442A-A064-0B4448E21AB1', 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', 'SourceDocumentID', 'One To Many', 1, 1, 15, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Parcels -> Sale Transactions (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '344da236-8201-4ef3-b30f-3bf76441f69e'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('344da236-8201-4ef3-b30f-3bf76441f69e', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', 'ParcelID', 'One To Many', 1, 1, 10, GETUTCDATE(), GETUTCDATE())
   END;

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

/* SQL text to update entity field related entity name field map for entity field ID 77C90347-F090-40F8-B074-F766A8DFBD8C */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='77C90347-F090-40F8-B074-F766A8DFBD8C', @RelatedEntityNameFieldMap='Parcel';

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
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel]
FROM
    [indiana_tax].[SaleTransaction] AS s
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [s].[ParcelID] = indianataxParcel_ParcelID.[ID]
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
    @Notes nvarchar(MAX) = NULL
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
                [Notes]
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
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END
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
                [Notes]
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
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END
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
    @Notes nvarchar(MAX) = NULL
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
        [Notes] = CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, [Notes]) END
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

/* SQL text to insert 1 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c26bdd32-145e-4084-a8c9-c7dcd7decde2' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'Parcel')) BEGIN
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
            'c26bdd32-145e-4084-a8c9-c7dcd7decde2',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100061,
            'Parcel',
            'Parcel',
            NULL,
            'nvarchar',
            60,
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
               WHERE ID = '7DCCD10E-F51E-4086-B680-7A1712303817'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '9E530A3E-9D96-40CA-A606-BCB2082667FE'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '7DCCD10E-F51E-4086-B680-7A1712303817'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '25E64B45-6F9B-4FE9-AFFF-E5223277914D'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '906A4D33-759A-4C4E-A042-A72C5186F2CE'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'B6C19E00-19CF-47E6-BB13-B631DF3CFFDE'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'FAA95978-33D7-4A5B-9CFA-197D5D95EC08'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '7DCCD10E-F51E-4086-B680-7A1712303817'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '25E64B45-6F9B-4FE9-AFFF-E5223277914D'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '1012CCB9-6F3A-416A-A0D1-CF957CA48BFD'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '7895B1D9-DF3A-445C-931D-5C9699871A05'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '906A4D33-759A-4C4E-A042-A72C5186F2CE'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'C780F843-1BF9-4EB8-BCCC-57595FA3BD34'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '8620912C-2F00-41C1-BB5A-30EC5AD0323B'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '25E64B45-6F9B-4FE9-AFFF-E5223277914D'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '1012CCB9-6F3A-416A-A0D1-CF957CA48BFD'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '7895B1D9-DF3A-445C-931D-5C9699871A05'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '906A4D33-759A-4C4E-A042-A72C5186F2CE'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 31 fields */

-- UPDATE Entity Field Category Info Sale Transactions.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5214E384-99C0-4387-B896-3BBE2B36D4F5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Source 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transaction Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9E530A3E-9D96-40CA-A606-BCB2082667FE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transaction Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6EC18D31-4C48-4C0A-987D-1B115C18313F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transaction Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '77C90347-F090-40F8-B074-F766A8DFBD8C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.SaleDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transaction Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B6C19E00-19CF-47E6-BB13-B631DF3CFFDE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.SalePrice 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transaction Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FAA95978-33D7-4A5B-9CFA-197D5D95EC08' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.DeedOrSaleType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transaction Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Deed or Sale Type',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2004C63A-1927-4294-86BF-CAB856FAFED2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Grantor 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transaction Parties',
   GeneratedFormSection = 'Category',
   DisplayName = 'Grantor (Seller)',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C780F843-1BF9-4EB8-BCCC-57595FA3BD34' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Grantee 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transaction Parties',
   GeneratedFormSection = 'Category',
   DisplayName = 'Grantee (Buyer)',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8620912C-2F00-41C1-BB5A-30EC5AD0323B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.CountyNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Location',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '59789D1D-97C9-42E9-8BE2-70B936BC27E5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.SitusAddress 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Location',
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoAddress',
   CodeType = NULL
WHERE 
   ID = '7DCCD10E-F51E-4086-B680-7A1712303817' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.City 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Location',
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoCity',
   CodeType = NULL
WHERE 
   ID = '25E64B45-6F9B-4FE9-AFFF-E5223277914D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Submarket 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Location',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1012CCB9-6F3A-416A-A0D1-CF957CA48BFD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.PropertyClassCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Classification',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = '7895B1D9-DF3A-445C-931D-5C9699871A05' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.PropertyTypeGroup 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Classification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '906A4D33-759A-4C4E-A042-A72C5186F2CE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.BuildingSqFt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Building Square Feet',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8E57DCC6-DFB3-4879-95CD-732392B41D6B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.UnitCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6BB5005D-F3D6-4839-92D8-17DF6E8B8277' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Acres 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FFB307EC-AA53-4E55-9795-205A7E2124D7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.YearBuilt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E5D0CFC5-A822-43FD-84AA-C3608F921946' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.ConditionGrade 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A19B219C-D64F-42F6-A704-0BD19A8F83FB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.PricePerSqFt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Price Per Square Foot',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '12EE98B6-FD2B-4782-A846-54AF3F2CD390' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.PricePerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Metrics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3BCBE1CE-5D00-49A2-A170-1CEC52D9C72A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.PricePerAcre 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Metrics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0E2FF6BB-673E-490E-BC79-03D4D4B9FFB1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.CountyValidForTrending 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Validation and Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '420CF861-C698-4D4D-A270-898ECBC3FDD5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.CountyValidityNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Validation and Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '54091325-8F36-4A63-A23F-4DA5C86D33A2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.IsArmsLength 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Validation and Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4E65CD84-E4B4-485D-9A2E-7ACEBE3AB03B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.VerificationNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Validation and Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C0B85706-7DC3-4C40-8F09-6426B3CA7341' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Notes 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Validation and Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '01109D71-7B3A-47D9-9FDB-823156274F50' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '406CE4F1-1206-4D76-A9A9-6A88A239D4B5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4E96F195-4DB3-466E-AF78-A59B7036E9C5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Reference',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C26BDD32-145E-4084-A8C9-C7DCD7DECDE2' AND AutoUpdateCategory = 1;

/* Set SupportsGeoCoding = true for Sale Transactions */

            UPDATE [${flyway:defaultSchema}].[Entity]
            SET [SupportsGeoCoding] = 1
            WHERE [ID] = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND [AutoUpdateSupportsGeoCoding] = 1;

/* Set entity icon to fa fa-home */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-home', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('22bcf12a-1f1f-468a-9035-dc536043d7e3', 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', 'FieldCategoryInfo', '{"Transaction Details":{"icon":"fa fa-handshake","description":"Core sale transaction information including date, price, source, and transaction type"},"Transaction Parties":{"icon":"fa fa-users","description":"Seller and buyer parties involved in the sale"},"Property Location":{"icon":"fa fa-map-marker-alt","description":"Geographic location details and submarket classification of the sold property"},"Property Classification":{"icon":"fa fa-tag","description":"Property class code and type category for comparable grouping"},"Property Characteristics":{"icon":"fa fa-ruler-combined","description":"Physical attributes of the property including size, units, age, and condition"},"Valuation Metrics":{"icon":"fa fa-chart-line","description":"Normalized price metrics for market comparison analysis"},"Validation and Analysis":{"icon":"fa fa-check-circle","description":"Quality assessment, validity determination, and analyst notes for comp validation"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('942b3f0f-c4dd-4936-8b06-703b9f7a74e5', 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', 'FieldCategoryIcons', '{"Transaction Details":"fa fa-handshake","Transaction Parties":"fa fa-users","Property Location":"fa fa-map-marker-alt","Property Classification":"fa fa-tag","Property Characteristics":"fa fa-ruler-combined","Valuation Metrics":"fa fa-chart-line","Validation and Analysis":"fa fa-check-circle","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485';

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
    @Notes nvarchar(MAX) = NULL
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
                [Notes]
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
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END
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
                [Notes]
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
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END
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
    @Notes nvarchar(MAX) = NULL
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
        [Notes] = CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, [Notes]) END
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

/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '87cedf5e-5c21-45fa-b0ae-2a8782156eec' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = '${flyway:defaultSchema}_Latitude')) BEGIN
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
            '87cedf5e-5c21-45fa-b0ae-2a8782156eec',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100063,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ef9027f9-471b-43ea-a13f-f0c23ba40f7e' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = '${flyway:defaultSchema}_Longitude')) BEGIN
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
            'ef9027f9-471b-43ea-a13f-f0c23ba40f7e',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100064,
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
UPDATE [${flyway:defaultSchema}].[EntityField] SET [ExtendedType] = 'GeoLatitude' WHERE [Name] = '${flyway:defaultSchema}_Latitude' AND [ExtendedType] IS NULL AND [EntityID] IN ('A4BC54C2-AF4C-44B4-B7F2-39E480BA5485');

/* Set ExtendedType=GeoLongitude on virtual geo fields */
UPDATE [${flyway:defaultSchema}].[EntityField] SET [ExtendedType] = 'GeoLongitude' WHERE [Name] = '${flyway:defaultSchema}_Longitude' AND [ExtendedType] IS NULL AND [EntityID] IN ('A4BC54C2-AF4C-44B4-B7F2-39E480BA5485');

