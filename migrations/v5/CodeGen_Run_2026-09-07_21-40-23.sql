/* SQL generated to create new entity Store Assessments */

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
         '3fd26b0d-0202-4b7a-8dca-3c21b2af9a72',
         'Store Assessments',
         NULL,
         'One row per Store per assessment year (2021-2026), holding that year''s land/improvement/total assessed value as parsed from county PRC or billing records. Populated by Task 4 from Big_Box_Retail/states/indiana/data/county-records/parsed/store-assessment-years.csv.',
         NULL,
         'StoreAssessment',
         'vwStoreAssessments',
         'big_box_retail',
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

/* SQL generated to add new entity Store Assessments to application ID: '1CA63BF6-F3ED-4B23-AD96-83B6810CBE44' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('1CA63BF6-F3ED-4B23-AD96-83B6810CBE44', '3fd26b0d-0202-4b7a-8dca-3c21b2af9a72', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '1CA63BF6-F3ED-4B23-AD96-83B6810CBE44'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Store Assessments for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('3fd26b0d-0202-4b7a-8dca-3c21b2af9a72', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Store Assessments for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('3fd26b0d-0202-4b7a-8dca-3c21b2af9a72', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Store Assessments for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('3fd26b0d-0202-4b7a-8dca-3c21b2af9a72', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity Store Taxes */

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
         'dcfc4aa0-48c2-42b3-acee-9f8c38a6a323',
         'Store Taxes',
         NULL,
         'One row per Store per pay year (2022-2026), holding that year''s installment, total tax, and rate figures as parsed from county treasurer/TAXDATA records. Populated by Task 4 from Big_Box_Retail/states/indiana/data/county-records/parsed/store-tax-years.csv.',
         NULL,
         'StoreTax',
         'vwStoreTaxes',
         'big_box_retail',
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

/* SQL generated to add new entity Store Taxes to application ID: '1CA63BF6-F3ED-4B23-AD96-83B6810CBE44' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('1CA63BF6-F3ED-4B23-AD96-83B6810CBE44', 'dcfc4aa0-48c2-42b3-acee-9f8c38a6a323', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '1CA63BF6-F3ED-4B23-AD96-83B6810CBE44'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Store Taxes for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('dcfc4aa0-48c2-42b3-acee-9f8c38a6a323', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Store Taxes for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('dcfc4aa0-48c2-42b3-acee-9f8c38a6a323', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Store Taxes for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('dcfc4aa0-48c2-42b3-acee-9f8c38a6a323', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity big_box_retail.StoreAssessment */
ALTER TABLE [big_box_retail].[StoreAssessment] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity big_box_retail.StoreAssessment */
UPDATE [big_box_retail].[StoreAssessment] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity big_box_retail.StoreAssessment */
ALTER TABLE [big_box_retail].[StoreAssessment] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity big_box_retail.StoreAssessment */
ALTER TABLE [big_box_retail].[StoreAssessment] ADD CONSTRAINT [DF_big_box_retail_StoreAssessment___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity big_box_retail.StoreAssessment */
ALTER TABLE [big_box_retail].[StoreAssessment] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity big_box_retail.StoreAssessment */
UPDATE [big_box_retail].[StoreAssessment] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity big_box_retail.StoreAssessment */
ALTER TABLE [big_box_retail].[StoreAssessment] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity big_box_retail.StoreAssessment */
ALTER TABLE [big_box_retail].[StoreAssessment] ADD CONSTRAINT [DF_big_box_retail_StoreAssessment___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to add special date field __mj_CreatedAt to entity big_box_retail.StoreTax */
ALTER TABLE [big_box_retail].[StoreTax] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity big_box_retail.StoreTax */
UPDATE [big_box_retail].[StoreTax] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity big_box_retail.StoreTax */
ALTER TABLE [big_box_retail].[StoreTax] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity big_box_retail.StoreTax */
ALTER TABLE [big_box_retail].[StoreTax] ADD CONSTRAINT [DF_big_box_retail_StoreTax___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity big_box_retail.StoreTax */
ALTER TABLE [big_box_retail].[StoreTax] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity big_box_retail.StoreTax */
UPDATE [big_box_retail].[StoreTax] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity big_box_retail.StoreTax */
ALTER TABLE [big_box_retail].[StoreTax] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity big_box_retail.StoreTax */
ALTER TABLE [big_box_retail].[StoreTax] ADD CONSTRAINT [DF_big_box_retail_StoreTax___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 41 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ac438f3a-896a-49ba-a5ed-3bce722eec0c' OR (EntityID = '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7' AND Name = 'StatutoryGroup')) BEGIN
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
            'ac438f3a-896a-49ba-a5ed-3bce722eec0c',
            '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7', -- Entity: Property Class Maps
            100013,
            'StatutoryGroup',
            'Statutory Group',
            'DLGF statutory class for this property class code, from the code''s leading digit per the Property Tax Management System Code List Manual (Code List 1): 100s Agricultural, 200s Mineral, 300s Industrial, 400s Commercial, 500s Residential, 600s/700s Exempt, 800s Utility. This is the statewide-roll taxonomy and the frame DLGF''s own ratio study is published in. Distinct from TypeGroup, which is the valuation taxonomy used to build comparable pools for C&I appeal work -- see docs/proposals/property-class-map-statewide.md. Use StatutoryGroup for statewide/roll reporting and TypeGroup for comp selection; never substitute one for the other.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5743de80-e504-464f-b64f-8babd0fc7f7c' OR (EntityID = '264D8245-EDFE-4635-8E69-2FA450171711' AND Name = 'Acres')) BEGIN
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
            '5743de80-e504-464f-b64f-8babd0fc7f7c',
            '264D8245-EDFE-4635-8E69-2FA450171711', -- Entity: Stores
            100067,
            'Acres',
            'Acres',
            'Deeded acreage for the store site, first available of PRC, county API, treasurer record, DLGF crosswalk.',
            'decimal',
            9,
            10,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a0eab4ed-0043-4df4-82ba-3e9855d6309d' OR (EntityID = '264D8245-EDFE-4635-8E69-2FA450171711' AND Name = 'YearBuilt')) BEGIN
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
            'a0eab4ed-0043-4df4-82ba-3e9855d6309d',
            '264D8245-EDFE-4635-8E69-2FA450171711', -- Entity: Stores
            100068,
            'YearBuilt',
            'Year Built',
            'Year the primary improvement was originally constructed, per county assessment record.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '35f26467-069e-44cc-a192-b6a8531570c1' OR (EntityID = '264D8245-EDFE-4635-8E69-2FA450171711' AND Name = 'EffectiveYear')) BEGIN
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
            '35f26467-069e-44cc-a192-b6a8531570c1',
            '264D8245-EDFE-4635-8E69-2FA450171711', -- Entity: Stores
            100069,
            'EffectiveYear',
            'Effective Year',
            'Effective year used by the assessor for depreciation/condition purposes, distinct from actual YearBuilt when the improvement has been substantially renovated.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ec64f7b3-5392-4bf6-9170-ee235acbb46f' OR (EntityID = '264D8245-EDFE-4635-8E69-2FA450171711' AND Name = 'OwnerNameAssessed')) BEGIN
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
            'ec64f7b3-5392-4bf6-9170-ee235acbb46f',
            '264D8245-EDFE-4635-8E69-2FA450171711', -- Entity: Stores
            100070,
            'OwnerNameAssessed',
            'Owner Name Assessed',
            'Name of the party the county assessment record shows as owner, which may differ from TaxpayerName (e.g. a captive real estate subsidiary vs. the operating retailer).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '92968c6a-323f-4b27-bed8-617928565a29' OR (EntityID = '264D8245-EDFE-4635-8E69-2FA450171711' AND Name = 'TaxpayerName')) BEGIN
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
            '92968c6a-323f-4b27-bed8-617928565a29',
            '264D8245-EDFE-4635-8E69-2FA450171711', -- Entity: Stores
            100071,
            'TaxpayerName',
            'Taxpayer Name',
            'Name the tax bill/treasurer record lists as the taxpayer of record for this parcel.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8f169ce2-9b7a-44c8-89c5-339774284a76' OR (EntityID = '264D8245-EDFE-4635-8E69-2FA450171711' AND Name = 'AttributionTier')) BEGIN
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
            '8f169ce2-9b7a-44c8-89c5-339774284a76',
            '264D8245-EDFE-4635-8E69-2FA450171711', -- Entity: Stores
            100072,
            'AttributionTier',
            'Attribution Tier',
            'Confidence tier of the owner/taxpayer attribution for this store, assigned by the county-record parsing pipeline (e.g. confirmed, probable, unconfirmed).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4635fd8e-6f43-48a7-9f88-f9f76ec7a06b' OR (EntityID = '264D8245-EDFE-4635-8E69-2FA450171711' AND Name = 'UniformityEligible')) BEGIN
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
            '4635fd8e-6f43-48a7-9f88-f9f76ec7a06b',
            '264D8245-EDFE-4635-8E69-2FA450171711', -- Entity: Stores
            100073,
            'UniformityEligible',
            'Uniformity Eligible',
            'True when this store has a sufficient comparable pool to support a uniformity/equity appeal analysis, per the pipeline''s eligibility screen.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'dd23f41e-d0a8-4a62-8919-20fa329963e1' OR (EntityID = '264D8245-EDFE-4635-8E69-2FA450171711' AND Name = 'EconomicUnitReview')) BEGIN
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
            'dd23f41e-d0a8-4a62-8919-20fa329963e1',
            '264D8245-EDFE-4635-8E69-2FA450171711', -- Entity: Stores
            100074,
            'EconomicUnitReview',
            'Economic Unit Review',
            'True when this store''s parcel(s) require manual economic-unit review (e.g. shared parking, cross-easements, or split-parcel improvements) before its assessment figures can be trusted standalone.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '05f300ba-5286-465d-814b-7ac98e36f40f' OR (EntityID = '264D8245-EDFE-4635-8E69-2FA450171711' AND Name = 'SiblingVacantAcres')) BEGIN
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
            '05f300ba-5286-465d-814b-7ac98e36f40f',
            '264D8245-EDFE-4635-8E69-2FA450171711', -- Entity: Stores
            100075,
            'SiblingVacantAcres',
            'Sibling Vacant Acres',
            'Acreage of any vacant sibling parcel(s) associated with this store site (e.g. an outparcel or excess land parcel under common ownership), tracked separately from the store''s own Acres.',
            'decimal',
            9,
            10,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'adfdc447-34e2-43e5-8f8f-00fc61e0013d' OR (EntityID = '264D8245-EDFE-4635-8E69-2FA450171711' AND Name = 'OccupancySignal')) BEGIN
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
            'adfdc447-34e2-43e5-8f8f-00fc61e0013d',
            '264D8245-EDFE-4635-8E69-2FA450171711', -- Entity: Stores
            100076,
            'OccupancySignal',
            'Occupancy Signal',
            'Signal of whether the site currently appears occupied/operating vs. vacant/dark, derived by the parsing pipeline from available county and locator signals (e.g. occupied, dark, unknown).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '20241f1d-6325-4b91-87bf-845b319c2de6' OR (EntityID = '264D8245-EDFE-4635-8E69-2FA450171711' AND Name = 'IsPrimaryRow')) BEGIN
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
            '20241f1d-6325-4b91-87bf-845b319c2de6',
            '264D8245-EDFE-4635-8E69-2FA450171711', -- Entity: Stores
            100077,
            'IsPrimaryRow',
            'Is Primary Row',
            'True when this row is the primary, de-duplicated row for its store; false/null for rows superseded by a better-attributed duplicate. vwStoreAnalysis filters to IsPrimaryRow = 1 so a store with multiple roster rows (e.g. from re-runs of the matching pipeline) is not double-counted.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c21921f1-8b4a-4d9b-b46d-14ed2133da6d' OR (EntityID = '264D8245-EDFE-4635-8E69-2FA450171711' AND Name = 'DuplicateOf')) BEGIN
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
            'c21921f1-8b4a-4d9b-b46d-14ed2133da6d',
            '264D8245-EDFE-4635-8E69-2FA450171711', -- Entity: Stores
            100078,
            'DuplicateOf',
            'Duplicate Of',
            'Identifies the primary Store row this row duplicates, when IsPrimaryRow is false (e.g. by that row''s ID or a stable natural key), for traceability of the dedup decision.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '67d0da29-2fa0-404e-b2ee-1308ba9b9aab' OR (EntityID = '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72' AND Name = 'ID')) BEGIN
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
            '67d0da29-2fa0-404e-b2ee-1308ba9b9aab',
            '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72', -- Entity: Store Assessments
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd7ed3ee1-fbb9-4747-bba7-3d4bae5f3d15' OR (EntityID = '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72' AND Name = 'StoreID')) BEGIN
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
            'd7ed3ee1-fbb9-4747-bba7-3d4bae5f3d15',
            '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72', -- Entity: Store Assessments
            100002,
            'StoreID',
            'Store ID',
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
            '264D8245-EDFE-4635-8E69-2FA450171711',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '253fad98-cae1-4854-bfa7-79bc0422c71b' OR (EntityID = '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72' AND Name = 'AssessmentYear')) BEGIN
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
            '253fad98-cae1-4854-bfa7-79bc0422c71b',
            '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72', -- Entity: Store Assessments
            100003,
            'AssessmentYear',
            'Assessment Year',
            'The assessment year this row''s AV figures apply to.',
            'int',
            4,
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
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ff6c84b5-414f-4997-8d5b-b14a5e7edec6' OR (EntityID = '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72' AND Name = 'LandAV')) BEGIN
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
            'ff6c84b5-414f-4997-8d5b-b14a5e7edec6',
            '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72', -- Entity: Store Assessments
            100004,
            'LandAV',
            'Land AV',
            'Assessed value of the land component for this assessment year.',
            'money',
            8,
            19,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8fb9d241-914a-44f9-a7f7-1016e1d54ca9' OR (EntityID = '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72' AND Name = 'ImprovementAV')) BEGIN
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
            '8fb9d241-914a-44f9-a7f7-1016e1d54ca9',
            '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72', -- Entity: Store Assessments
            100005,
            'ImprovementAV',
            'Improvement AV',
            'Assessed value of the improvement component for this assessment year.',
            'money',
            8,
            19,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '17cd3ed8-df22-4f26-a948-4e8fe326e680' OR (EntityID = '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72' AND Name = 'TotalAV')) BEGIN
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
            '17cd3ed8-df22-4f26-a948-4e8fe326e680',
            '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72', -- Entity: Store Assessments
            100006,
            'TotalAV',
            'Total AV',
            'Total assessed value (land + improvement) for this assessment year, as reported by Source. Not guaranteed to equal LandAV + ImprovementAV when the source only publishes a total.',
            'money',
            8,
            19,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '94c16843-ac84-4bf7-96e0-9a668d7d5e2a' OR (EntityID = '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72' AND Name = 'Source')) BEGIN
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
            '94c16843-ac84-4bf7-96e0-9a668d7d5e2a',
            '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72', -- Entity: Store Assessments
            100007,
            'Source',
            'Source',
            'Which upstream record type this year''s figures were parsed from (e.g. a PRC, a county assessor API, or -- for 2021-2022 -- TAXDATA''s billing AV, a related but not identical measure to a PRC-derived assessed value).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '940d96e7-8e9c-439e-93b6-533d3e04c07f' OR (EntityID = '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72' AND Name = 'ParcelsCovered')) BEGIN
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
            '940d96e7-8e9c-439e-93b6-533d3e04c07f',
            '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72', -- Entity: Store Assessments
            100008,
            'ParcelsCovered',
            'Parcels Covered',
            'Number of this store''s parcels for which this year''s AV was actually found/parsed.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bfa8619d-58c5-40f2-884c-9d691a6f51c8' OR (EntityID = '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72' AND Name = 'ParcelsTotal')) BEGIN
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
            'bfa8619d-58c5-40f2-884c-9d691a6f51c8',
            '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72', -- Entity: Store Assessments
            100009,
            'ParcelsTotal',
            'Parcels Total',
            'Total number of parcels belonging to this store, for comparison against ParcelsCovered.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'fcacb05c-775c-4559-9098-4d64421f0cfa' OR (EntityID = '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72' AND Name = 'IsComplete')) BEGIN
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
            'fcacb05c-775c-4559-9098-4d64421f0cfa',
            '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72', -- Entity: Store Assessments
            100010,
            'IsComplete',
            'Is Complete',
            'True when ParcelsCovered = ParcelsTotal for this year -- i.e. every one of the store''s parcels has a value for this year, so a per-year total or ratio built from it is not silently understated by a missing parcel. vwStoreAnalysis gates every AVPerSF ratio on this flag.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cc7fb787-2f33-469e-ab8f-da11c4121e0b' OR (EntityID = '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72' AND Name = '__mj_CreatedAt')) BEGIN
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
            'cc7fb787-2f33-469e-ab8f-da11c4121e0b',
            '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72', -- Entity: Store Assessments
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '67eaf2e1-b75a-4544-ba3c-07b709a0cb00' OR (EntityID = '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72' AND Name = '__mj_UpdatedAt')) BEGIN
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
            '67eaf2e1-b75a-4544-ba3c-07b709a0cb00',
            '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72', -- Entity: Store Assessments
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '41723718-0734-4d1b-aa2d-2bb4b39cd03d' OR (EntityID = 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323' AND Name = 'ID')) BEGIN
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
            '41723718-0734-4d1b-aa2d-2bb4b39cd03d',
            'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323', -- Entity: Store Taxes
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4f189bfa-dde0-4ae2-bf41-6f217008ad09' OR (EntityID = 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323' AND Name = 'StoreID')) BEGIN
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
            '4f189bfa-dde0-4ae2-bf41-6f217008ad09',
            'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323', -- Entity: Store Taxes
            100002,
            'StoreID',
            'Store ID',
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
            '264D8245-EDFE-4635-8E69-2FA450171711',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'acd32cc0-abe5-4c17-af0b-63686b7a0a3f' OR (EntityID = 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323' AND Name = 'PayYear')) BEGIN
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
            'acd32cc0-abe5-4c17-af0b-63686b7a0a3f',
            'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323', -- Entity: Store Taxes
            100003,
            'PayYear',
            'Pay Year',
            'The calendar year in which this row''s tax installments are billed/paid (Indiana taxes are billed in arrears -- PayYear N bills AssessmentYear N-1''s value).',
            'int',
            4,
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
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4ff069fb-6997-4ce3-b088-d10ce6860702' OR (EntityID = 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323' AND Name = 'AssessmentYear')) BEGIN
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
            '4ff069fb-6997-4ce3-b088-d10ce6860702',
            'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323', -- Entity: Store Taxes
            100004,
            'AssessmentYear',
            'Assessment Year',
            'The assessment year this tax bill is based on, when known from the source record.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '917b76ea-fcb1-46bb-b0f4-e409d6de7ace' OR (EntityID = 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323' AND Name = 'SpringInstallment')) BEGIN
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
            '917b76ea-fcb1-46bb-b0f4-e409d6de7ace',
            'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323', -- Entity: Store Taxes
            100005,
            'SpringInstallment',
            'Spring Installment',
            'Spring installment amount billed for this pay year.',
            'money',
            8,
            19,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f8fff3a7-b045-4636-a498-0eae688370e8' OR (EntityID = 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323' AND Name = 'FallInstallment')) BEGIN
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
            'f8fff3a7-b045-4636-a498-0eae688370e8',
            'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323', -- Entity: Store Taxes
            100006,
            'FallInstallment',
            'Fall Installment',
            'Fall installment amount billed for this pay year.',
            'money',
            8,
            19,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8baab736-727c-44e2-8306-6cfd2d5dc585' OR (EntityID = 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323' AND Name = 'AnnualTax')) BEGIN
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
            '8baab736-727c-44e2-8306-6cfd2d5dc585',
            'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323', -- Entity: Store Taxes
            100007,
            'AnnualTax',
            'Annual Tax',
            'Total tax billed for this pay year (typically SpringInstallment + FallInstallment, as reported by Source).',
            'money',
            8,
            19,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '26f5e1a0-ca06-4b30-8bc7-c6b481dbe3a2' OR (EntityID = 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323' AND Name = 'TaxRate')) BEGIN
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
            '26f5e1a0-ca06-4b30-8bc7-c6b481dbe3a2',
            'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323', -- Entity: Store Taxes
            100008,
            'TaxRate',
            'Tax Rate',
            'Effective tax rate applied for this pay year, as reported by Source (dollars of tax per $100 of net assessed value, or the source''s equivalent).',
            'decimal',
            9,
            12,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2daec501-524f-4930-8604-74cd23d6c1b9' OR (EntityID = 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323' AND Name = 'GrossTaxDue')) BEGIN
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
            '2daec501-524f-4930-8604-74cd23d6c1b9',
            'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323', -- Entity: Store Taxes
            100009,
            'GrossTaxDue',
            'Gross Tax Due',
            'Gross tax due for this pay year before credits/deductions, as reported by Source.',
            'money',
            8,
            19,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1bdbe0f4-6e72-4150-bdef-1a61b37ba3af' OR (EntityID = 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323' AND Name = 'NetAV')) BEGIN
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
            '1bdbe0f4-6e72-4150-bdef-1a61b37ba3af',
            'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323', -- Entity: Store Taxes
            100010,
            'NetAV',
            'Net AV',
            'Net assessed value (after exemptions/deductions) used to compute this pay year''s tax bill, as reported by Source.',
            'money',
            8,
            19,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6fed4e94-cc6b-476c-b028-3e4071fae95f' OR (EntityID = 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323' AND Name = 'Source')) BEGIN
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
            '6fed4e94-cc6b-476c-b028-3e4071fae95f',
            'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323', -- Entity: Store Taxes
            100011,
            'Source',
            'Source',
            'Which upstream record type this pay year''s figures were parsed from (e.g. county treasurer record or TAXDATA billing extract).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '46d42492-c11f-4329-95c0-c66237af8304' OR (EntityID = 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323' AND Name = 'ParcelsCovered')) BEGIN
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
            '46d42492-c11f-4329-95c0-c66237af8304',
            'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323', -- Entity: Store Taxes
            100012,
            'ParcelsCovered',
            'Parcels Covered',
            'Number of this store''s parcels for which this pay year''s tax was actually found/parsed.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a13ec0b0-fff1-4576-9ba3-344e615f2067' OR (EntityID = 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323' AND Name = 'ParcelsTotal')) BEGIN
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
            'a13ec0b0-fff1-4576-9ba3-344e615f2067',
            'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323', -- Entity: Store Taxes
            100013,
            'ParcelsTotal',
            'Parcels Total',
            'Total number of parcels belonging to this store, for comparison against ParcelsCovered.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f794cfac-ac02-4544-8656-e6639aea42d0' OR (EntityID = 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323' AND Name = 'IsComplete')) BEGIN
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
            'f794cfac-ac02-4544-8656-e6639aea42d0',
            'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323', -- Entity: Store Taxes
            100014,
            'IsComplete',
            'Is Complete',
            'True when ParcelsCovered = ParcelsTotal for this pay year -- i.e. every one of the store''s parcels has a value for this year, so a per-year total or ratio built from it is not silently understated by a missing parcel. vwStoreAnalysis gates every TaxPerSF ratio on this flag.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2253dce6-3a14-499c-96a1-8c05d7f9a43e' OR (EntityID = 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323' AND Name = '__mj_CreatedAt')) BEGIN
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
            '2253dce6-3a14-499c-96a1-8c05d7f9a43e',
            'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323', -- Entity: Store Taxes
            100015,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'caab27eb-31b2-421b-97e4-ebcc1abffc10' OR (EntityID = 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323' AND Name = '__mj_UpdatedAt')) BEGIN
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
            'caab27eb-31b2-421b-97e4-ebcc1abffc10',
            'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323', -- Entity: Store Taxes
            100016,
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

/* SQL text to insert entity field value with ID 924371b9-afe9-46ca-a2f3-b904883e0476 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('924371b9-afe9-46ca-a2f3-b904883e0476', 'AC438F3A-896A-49BA-A5ED-3BCE722EEC0C', 1, 'Agricultural', 'Agricultural', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 9c3d8223-cbb5-458f-93dd-37357d882629 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('9c3d8223-cbb5-458f-93dd-37357d882629', 'AC438F3A-896A-49BA-A5ED-3BCE722EEC0C', 2, 'Commercial', 'Commercial', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 3ca92a75-9860-495c-8938-bd426b282bdc */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('3ca92a75-9860-495c-8938-bd426b282bdc', 'AC438F3A-896A-49BA-A5ED-3BCE722EEC0C', 3, 'Exempt', 'Exempt', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID cf40cc50-0c01-4e79-a87f-6ffde5ebd1bd */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('cf40cc50-0c01-4e79-a87f-6ffde5ebd1bd', 'AC438F3A-896A-49BA-A5ED-3BCE722EEC0C', 4, 'Industrial', 'Industrial', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 522f52db-c227-4945-946d-9d01d8309d9b */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('522f52db-c227-4945-946d-9d01d8309d9b', 'AC438F3A-896A-49BA-A5ED-3BCE722EEC0C', 5, 'Mineral', 'Mineral', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 8da7f6d1-bcdb-4e05-bd07-5588452db9c2 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('8da7f6d1-bcdb-4e05-bd07-5588452db9c2', 'AC438F3A-896A-49BA-A5ED-3BCE722EEC0C', 6, 'Residential', 'Residential', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID b6461319-7b43-44cc-a35c-f26b1e95263a */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('b6461319-7b43-44cc-a35c-f26b1e95263a', 'AC438F3A-896A-49BA-A5ED-3BCE722EEC0C', 7, 'Utility', 'Utility', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID AC438F3A-896A-49BA-A5ED-3BCE722EEC0C */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='AC438F3A-896A-49BA-A5ED-3BCE722EEC0C';


/* Create Entity Relationship: Stores -> Store Assessments (One To Many via StoreID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '62e4fa40-48dc-47f9-be10-4dc391047047'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('62e4fa40-48dc-47f9-be10-4dc391047047', '264D8245-EDFE-4635-8E69-2FA450171711', '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72', 'StoreID', 'One To Many', 1, 1, 1, GETUTCDATE(), GETUTCDATE())
   END;
                    
/* Create Entity Relationship: Stores -> Store Taxes (One To Many via StoreID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '87e6b269-f415-4931-8a01-efe39b3aa642'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('87e6b269-f415-4931-8a01-efe39b3aa642', '264D8245-EDFE-4635-8E69-2FA450171711', 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323', 'StoreID', 'One To Many', 1, 1, 2, GETUTCDATE(), GETUTCDATE())
   END;

/* Index for Foreign Keys for PropertyClassMap */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Property Class Maps
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------;

/* Base View SQL for Property Class Maps */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Property Class Maps
-- Item: vwPropertyClassMaps
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Property Class Maps
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  PropertyClassMap
-----               PRIMARY KEY: Code
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwPropertyClassMaps]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwPropertyClassMaps];
GO

CREATE VIEW [indiana_tax].[vwPropertyClassMaps]
AS
SELECT
    p.*
FROM
    [indiana_tax].[PropertyClassMap] AS p
GO
GRANT SELECT ON [indiana_tax].[vwPropertyClassMaps] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Property Class Maps */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Property Class Maps
-- Item: Permissions for vwPropertyClassMaps
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwPropertyClassMaps] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Property Class Maps */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Property Class Maps
-- Item: spCreatePropertyClassMap
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR PropertyClassMap
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreatePropertyClassMap]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreatePropertyClassMap];
GO

CREATE PROCEDURE [indiana_tax].[spCreatePropertyClassMap]
    @Code char(3) = NULL,
    @Label nvarchar(120),
    @TypeGroup nvarchar(20),
    @Notes_Clear bit = 0,
    @Notes nvarchar(400) = NULL,
    @StatutoryGroup_Clear bit = 0,
    @StatutoryGroup nvarchar(20) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    INSERT INTO
    [indiana_tax].[PropertyClassMap]
        (
            [Label],
                [TypeGroup],
                [Notes],
                [StatutoryGroup],
                [Code]
        )
    VALUES
        (
            @Label,
                @TypeGroup,
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END,
                CASE WHEN @StatutoryGroup_Clear = 1 THEN NULL ELSE ISNULL(@StatutoryGroup, NULL) END,
                @Code
        )
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwPropertyClassMaps] WHERE [Code] = @Code
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreatePropertyClassMap] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Property Class Maps */

GRANT EXECUTE ON [indiana_tax].[spCreatePropertyClassMap] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Property Class Maps */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Property Class Maps
-- Item: spUpdatePropertyClassMap
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR PropertyClassMap
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdatePropertyClassMap]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdatePropertyClassMap];
GO

CREATE PROCEDURE [indiana_tax].[spUpdatePropertyClassMap]
    @Code char(3),
    @Label nvarchar(120) = NULL,
    @TypeGroup nvarchar(20) = NULL,
    @Notes_Clear bit = 0,
    @Notes nvarchar(400) = NULL,
    @StatutoryGroup_Clear bit = 0,
    @StatutoryGroup nvarchar(20) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[PropertyClassMap]
    SET
        [Label] = ISNULL(@Label, [Label]),
        [TypeGroup] = ISNULL(@TypeGroup, [TypeGroup]),
        [Notes] = CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, [Notes]) END,
        [StatutoryGroup] = CASE WHEN @StatutoryGroup_Clear = 1 THEN NULL ELSE ISNULL(@StatutoryGroup, [StatutoryGroup]) END
    WHERE
        [Code] = @Code

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwPropertyClassMaps] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwPropertyClassMaps]
                                    WHERE
                                        [Code] = @Code
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdatePropertyClassMap] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the PropertyClassMap table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdatePropertyClassMap]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdatePropertyClassMap];
GO
CREATE TRIGGER [indiana_tax].trgUpdatePropertyClassMap
ON [indiana_tax].[PropertyClassMap]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[PropertyClassMap]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[PropertyClassMap] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[Code] = I.[Code];
END;
GO

/* spUpdate Permissions for Property Class Maps */

GRANT EXECUTE ON [indiana_tax].[spUpdatePropertyClassMap] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Property Class Maps */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Property Class Maps
-- Item: spDeletePropertyClassMap
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR PropertyClassMap
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeletePropertyClassMap]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeletePropertyClassMap];
GO

CREATE PROCEDURE [indiana_tax].[spDeletePropertyClassMap]
    @Code char(3)
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[PropertyClassMap]
    WHERE
        [Code] = @Code


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [Code] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @Code AS [Code] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeletePropertyClassMap] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Property Class Maps */

GRANT EXECUTE ON [indiana_tax].[spDeletePropertyClassMap] TO [cdp_Developer], [cdp_Integration];

/* Index for Foreign Keys for StoreAssessment */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Store Assessments
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key StoreID in table StoreAssessment
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_StoreAssessment_StoreID' 
    AND object_id = OBJECT_ID('[big_box_retail].[StoreAssessment]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_StoreAssessment_StoreID ON [big_box_retail].[StoreAssessment] ([StoreID]);

/* SQL text to update entity field related entity name field map for entity field ID D7ED3EE1-FBB9-4747-BBA7-3D4BAE5F3D15 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='D7ED3EE1-FBB9-4747-BBA7-3D4BAE5F3D15', @RelatedEntityNameFieldMap='Store';

/* Index for Foreign Keys for StoreTax */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Store Taxes
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key StoreID in table StoreTax
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_StoreTax_StoreID' 
    AND object_id = OBJECT_ID('[big_box_retail].[StoreTax]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_StoreTax_StoreID ON [big_box_retail].[StoreTax] ([StoreID]);

/* SQL text to update entity field related entity name field map for entity field ID 4F189BFA-DDE0-4AE2-BF41-6F217008AD09 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='4F189BFA-DDE0-4AE2-BF41-6F217008AD09', @RelatedEntityNameFieldMap='Store';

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
    @OccupancySignal_Clear bit = 0,
    @OccupancySignal nvarchar(30) = NULL,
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
                [OccupancySignal],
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
                CASE WHEN @OccupancySignal_Clear = 1 THEN NULL ELSE ISNULL(@OccupancySignal, NULL) END,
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
                [OccupancySignal],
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
                CASE WHEN @OccupancySignal_Clear = 1 THEN NULL ELSE ISNULL(@OccupancySignal, NULL) END,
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
    @OccupancySignal_Clear bit = 0,
    @OccupancySignal nvarchar(30) = NULL,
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
        [OccupancySignal] = CASE WHEN @OccupancySignal_Clear = 1 THEN NULL ELSE ISNULL(@OccupancySignal, [OccupancySignal]) END,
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

/* Base View SQL for Store Assessments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Store Assessments
-- Item: vwStoreAssessments
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Store Assessments
-----               SCHEMA:      big_box_retail
-----               BASE TABLE:  StoreAssessment
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[vwStoreAssessments]', 'V') IS NOT NULL
    DROP VIEW [big_box_retail].[vwStoreAssessments];
GO

CREATE VIEW [big_box_retail].[vwStoreAssessments]
AS
SELECT
    s.*,
    bigboxretailStore_StoreID.[Brand] AS [Store]
FROM
    [big_box_retail].[StoreAssessment] AS s
INNER JOIN
    [big_box_retail].[Store] AS bigboxretailStore_StoreID
  ON
    [s].[StoreID] = bigboxretailStore_StoreID.[ID]
GO
GRANT SELECT ON [big_box_retail].[vwStoreAssessments] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Store Assessments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Store Assessments
-- Item: Permissions for vwStoreAssessments
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [big_box_retail].[vwStoreAssessments] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Store Assessments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Store Assessments
-- Item: spCreateStoreAssessment
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR StoreAssessment
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spCreateStoreAssessment]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spCreateStoreAssessment];
GO

CREATE PROCEDURE [big_box_retail].[spCreateStoreAssessment]
    @ID uniqueidentifier = NULL,
    @StoreID uniqueidentifier,
    @AssessmentYear int,
    @LandAV_Clear bit = 0,
    @LandAV money = NULL,
    @ImprovementAV_Clear bit = 0,
    @ImprovementAV money = NULL,
    @TotalAV_Clear bit = 0,
    @TotalAV money = NULL,
    @Source_Clear bit = 0,
    @Source nvarchar(100) = NULL,
    @ParcelsCovered_Clear bit = 0,
    @ParcelsCovered int = NULL,
    @ParcelsTotal_Clear bit = 0,
    @ParcelsTotal int = NULL,
    @IsComplete bit = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [big_box_retail].[StoreAssessment]
            (
                [ID],
                [StoreID],
                [AssessmentYear],
                [LandAV],
                [ImprovementAV],
                [TotalAV],
                [Source],
                [ParcelsCovered],
                [ParcelsTotal],
                [IsComplete]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @StoreID,
                @AssessmentYear,
                CASE WHEN @LandAV_Clear = 1 THEN NULL ELSE ISNULL(@LandAV, NULL) END,
                CASE WHEN @ImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementAV, NULL) END,
                CASE WHEN @TotalAV_Clear = 1 THEN NULL ELSE ISNULL(@TotalAV, NULL) END,
                CASE WHEN @Source_Clear = 1 THEN NULL ELSE ISNULL(@Source, NULL) END,
                CASE WHEN @ParcelsCovered_Clear = 1 THEN NULL ELSE ISNULL(@ParcelsCovered, NULL) END,
                CASE WHEN @ParcelsTotal_Clear = 1 THEN NULL ELSE ISNULL(@ParcelsTotal, NULL) END,
                ISNULL(@IsComplete, 0)
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [big_box_retail].[StoreAssessment]
            (
                [StoreID],
                [AssessmentYear],
                [LandAV],
                [ImprovementAV],
                [TotalAV],
                [Source],
                [ParcelsCovered],
                [ParcelsTotal],
                [IsComplete]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @StoreID,
                @AssessmentYear,
                CASE WHEN @LandAV_Clear = 1 THEN NULL ELSE ISNULL(@LandAV, NULL) END,
                CASE WHEN @ImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementAV, NULL) END,
                CASE WHEN @TotalAV_Clear = 1 THEN NULL ELSE ISNULL(@TotalAV, NULL) END,
                CASE WHEN @Source_Clear = 1 THEN NULL ELSE ISNULL(@Source, NULL) END,
                CASE WHEN @ParcelsCovered_Clear = 1 THEN NULL ELSE ISNULL(@ParcelsCovered, NULL) END,
                CASE WHEN @ParcelsTotal_Clear = 1 THEN NULL ELSE ISNULL(@ParcelsTotal, NULL) END,
                ISNULL(@IsComplete, 0)
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [big_box_retail].[vwStoreAssessments] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [big_box_retail].[spCreateStoreAssessment] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Store Assessments */

GRANT EXECUTE ON [big_box_retail].[spCreateStoreAssessment] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Store Assessments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Store Assessments
-- Item: spUpdateStoreAssessment
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR StoreAssessment
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spUpdateStoreAssessment]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spUpdateStoreAssessment];
GO

CREATE PROCEDURE [big_box_retail].[spUpdateStoreAssessment]
    @ID uniqueidentifier,
    @StoreID uniqueidentifier = NULL,
    @AssessmentYear int = NULL,
    @LandAV_Clear bit = 0,
    @LandAV money = NULL,
    @ImprovementAV_Clear bit = 0,
    @ImprovementAV money = NULL,
    @TotalAV_Clear bit = 0,
    @TotalAV money = NULL,
    @Source_Clear bit = 0,
    @Source nvarchar(100) = NULL,
    @ParcelsCovered_Clear bit = 0,
    @ParcelsCovered int = NULL,
    @ParcelsTotal_Clear bit = 0,
    @ParcelsTotal int = NULL,
    @IsComplete bit = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [big_box_retail].[StoreAssessment]
    SET
        [StoreID] = ISNULL(@StoreID, [StoreID]),
        [AssessmentYear] = ISNULL(@AssessmentYear, [AssessmentYear]),
        [LandAV] = CASE WHEN @LandAV_Clear = 1 THEN NULL ELSE ISNULL(@LandAV, [LandAV]) END,
        [ImprovementAV] = CASE WHEN @ImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementAV, [ImprovementAV]) END,
        [TotalAV] = CASE WHEN @TotalAV_Clear = 1 THEN NULL ELSE ISNULL(@TotalAV, [TotalAV]) END,
        [Source] = CASE WHEN @Source_Clear = 1 THEN NULL ELSE ISNULL(@Source, [Source]) END,
        [ParcelsCovered] = CASE WHEN @ParcelsCovered_Clear = 1 THEN NULL ELSE ISNULL(@ParcelsCovered, [ParcelsCovered]) END,
        [ParcelsTotal] = CASE WHEN @ParcelsTotal_Clear = 1 THEN NULL ELSE ISNULL(@ParcelsTotal, [ParcelsTotal]) END,
        [IsComplete] = ISNULL(@IsComplete, [IsComplete])
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [big_box_retail].[vwStoreAssessments] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [big_box_retail].[vwStoreAssessments]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [big_box_retail].[spUpdateStoreAssessment] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the StoreAssessment table
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[trgUpdateStoreAssessment]', 'TR') IS NOT NULL
    DROP TRIGGER [big_box_retail].[trgUpdateStoreAssessment];
GO
CREATE TRIGGER [big_box_retail].trgUpdateStoreAssessment
ON [big_box_retail].[StoreAssessment]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [big_box_retail].[StoreAssessment]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [big_box_retail].[StoreAssessment] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Store Assessments */

GRANT EXECUTE ON [big_box_retail].[spUpdateStoreAssessment] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Store Assessments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Store Assessments
-- Item: spDeleteStoreAssessment
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR StoreAssessment
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spDeleteStoreAssessment]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spDeleteStoreAssessment];
GO

CREATE PROCEDURE [big_box_retail].[spDeleteStoreAssessment]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [big_box_retail].[StoreAssessment]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [big_box_retail].[spDeleteStoreAssessment] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Store Assessments */

GRANT EXECUTE ON [big_box_retail].[spDeleteStoreAssessment] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for Store Taxes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Store Taxes
-- Item: vwStoreTaxes
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Store Taxes
-----               SCHEMA:      big_box_retail
-----               BASE TABLE:  StoreTax
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[vwStoreTaxes]', 'V') IS NOT NULL
    DROP VIEW [big_box_retail].[vwStoreTaxes];
GO

CREATE VIEW [big_box_retail].[vwStoreTaxes]
AS
SELECT
    s.*,
    bigboxretailStore_StoreID.[Brand] AS [Store]
FROM
    [big_box_retail].[StoreTax] AS s
INNER JOIN
    [big_box_retail].[Store] AS bigboxretailStore_StoreID
  ON
    [s].[StoreID] = bigboxretailStore_StoreID.[ID]
GO
GRANT SELECT ON [big_box_retail].[vwStoreTaxes] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Store Taxes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Store Taxes
-- Item: Permissions for vwStoreTaxes
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [big_box_retail].[vwStoreTaxes] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Store Taxes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Store Taxes
-- Item: spCreateStoreTax
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR StoreTax
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spCreateStoreTax]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spCreateStoreTax];
GO

CREATE PROCEDURE [big_box_retail].[spCreateStoreTax]
    @ID uniqueidentifier = NULL,
    @StoreID uniqueidentifier,
    @PayYear int,
    @AssessmentYear_Clear bit = 0,
    @AssessmentYear int = NULL,
    @SpringInstallment_Clear bit = 0,
    @SpringInstallment money = NULL,
    @FallInstallment_Clear bit = 0,
    @FallInstallment money = NULL,
    @AnnualTax_Clear bit = 0,
    @AnnualTax money = NULL,
    @TaxRate_Clear bit = 0,
    @TaxRate decimal(12, 7) = NULL,
    @GrossTaxDue_Clear bit = 0,
    @GrossTaxDue money = NULL,
    @NetAV_Clear bit = 0,
    @NetAV money = NULL,
    @Source_Clear bit = 0,
    @Source nvarchar(100) = NULL,
    @ParcelsCovered_Clear bit = 0,
    @ParcelsCovered int = NULL,
    @ParcelsTotal_Clear bit = 0,
    @ParcelsTotal int = NULL,
    @IsComplete bit = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [big_box_retail].[StoreTax]
            (
                [ID],
                [StoreID],
                [PayYear],
                [AssessmentYear],
                [SpringInstallment],
                [FallInstallment],
                [AnnualTax],
                [TaxRate],
                [GrossTaxDue],
                [NetAV],
                [Source],
                [ParcelsCovered],
                [ParcelsTotal],
                [IsComplete]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @StoreID,
                @PayYear,
                CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, NULL) END,
                CASE WHEN @SpringInstallment_Clear = 1 THEN NULL ELSE ISNULL(@SpringInstallment, NULL) END,
                CASE WHEN @FallInstallment_Clear = 1 THEN NULL ELSE ISNULL(@FallInstallment, NULL) END,
                CASE WHEN @AnnualTax_Clear = 1 THEN NULL ELSE ISNULL(@AnnualTax, NULL) END,
                CASE WHEN @TaxRate_Clear = 1 THEN NULL ELSE ISNULL(@TaxRate, NULL) END,
                CASE WHEN @GrossTaxDue_Clear = 1 THEN NULL ELSE ISNULL(@GrossTaxDue, NULL) END,
                CASE WHEN @NetAV_Clear = 1 THEN NULL ELSE ISNULL(@NetAV, NULL) END,
                CASE WHEN @Source_Clear = 1 THEN NULL ELSE ISNULL(@Source, NULL) END,
                CASE WHEN @ParcelsCovered_Clear = 1 THEN NULL ELSE ISNULL(@ParcelsCovered, NULL) END,
                CASE WHEN @ParcelsTotal_Clear = 1 THEN NULL ELSE ISNULL(@ParcelsTotal, NULL) END,
                ISNULL(@IsComplete, 0)
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [big_box_retail].[StoreTax]
            (
                [StoreID],
                [PayYear],
                [AssessmentYear],
                [SpringInstallment],
                [FallInstallment],
                [AnnualTax],
                [TaxRate],
                [GrossTaxDue],
                [NetAV],
                [Source],
                [ParcelsCovered],
                [ParcelsTotal],
                [IsComplete]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @StoreID,
                @PayYear,
                CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, NULL) END,
                CASE WHEN @SpringInstallment_Clear = 1 THEN NULL ELSE ISNULL(@SpringInstallment, NULL) END,
                CASE WHEN @FallInstallment_Clear = 1 THEN NULL ELSE ISNULL(@FallInstallment, NULL) END,
                CASE WHEN @AnnualTax_Clear = 1 THEN NULL ELSE ISNULL(@AnnualTax, NULL) END,
                CASE WHEN @TaxRate_Clear = 1 THEN NULL ELSE ISNULL(@TaxRate, NULL) END,
                CASE WHEN @GrossTaxDue_Clear = 1 THEN NULL ELSE ISNULL(@GrossTaxDue, NULL) END,
                CASE WHEN @NetAV_Clear = 1 THEN NULL ELSE ISNULL(@NetAV, NULL) END,
                CASE WHEN @Source_Clear = 1 THEN NULL ELSE ISNULL(@Source, NULL) END,
                CASE WHEN @ParcelsCovered_Clear = 1 THEN NULL ELSE ISNULL(@ParcelsCovered, NULL) END,
                CASE WHEN @ParcelsTotal_Clear = 1 THEN NULL ELSE ISNULL(@ParcelsTotal, NULL) END,
                ISNULL(@IsComplete, 0)
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [big_box_retail].[vwStoreTaxes] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [big_box_retail].[spCreateStoreTax] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Store Taxes */

GRANT EXECUTE ON [big_box_retail].[spCreateStoreTax] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Store Taxes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Store Taxes
-- Item: spUpdateStoreTax
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR StoreTax
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spUpdateStoreTax]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spUpdateStoreTax];
GO

CREATE PROCEDURE [big_box_retail].[spUpdateStoreTax]
    @ID uniqueidentifier,
    @StoreID uniqueidentifier = NULL,
    @PayYear int = NULL,
    @AssessmentYear_Clear bit = 0,
    @AssessmentYear int = NULL,
    @SpringInstallment_Clear bit = 0,
    @SpringInstallment money = NULL,
    @FallInstallment_Clear bit = 0,
    @FallInstallment money = NULL,
    @AnnualTax_Clear bit = 0,
    @AnnualTax money = NULL,
    @TaxRate_Clear bit = 0,
    @TaxRate decimal(12, 7) = NULL,
    @GrossTaxDue_Clear bit = 0,
    @GrossTaxDue money = NULL,
    @NetAV_Clear bit = 0,
    @NetAV money = NULL,
    @Source_Clear bit = 0,
    @Source nvarchar(100) = NULL,
    @ParcelsCovered_Clear bit = 0,
    @ParcelsCovered int = NULL,
    @ParcelsTotal_Clear bit = 0,
    @ParcelsTotal int = NULL,
    @IsComplete bit = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [big_box_retail].[StoreTax]
    SET
        [StoreID] = ISNULL(@StoreID, [StoreID]),
        [PayYear] = ISNULL(@PayYear, [PayYear]),
        [AssessmentYear] = CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, [AssessmentYear]) END,
        [SpringInstallment] = CASE WHEN @SpringInstallment_Clear = 1 THEN NULL ELSE ISNULL(@SpringInstallment, [SpringInstallment]) END,
        [FallInstallment] = CASE WHEN @FallInstallment_Clear = 1 THEN NULL ELSE ISNULL(@FallInstallment, [FallInstallment]) END,
        [AnnualTax] = CASE WHEN @AnnualTax_Clear = 1 THEN NULL ELSE ISNULL(@AnnualTax, [AnnualTax]) END,
        [TaxRate] = CASE WHEN @TaxRate_Clear = 1 THEN NULL ELSE ISNULL(@TaxRate, [TaxRate]) END,
        [GrossTaxDue] = CASE WHEN @GrossTaxDue_Clear = 1 THEN NULL ELSE ISNULL(@GrossTaxDue, [GrossTaxDue]) END,
        [NetAV] = CASE WHEN @NetAV_Clear = 1 THEN NULL ELSE ISNULL(@NetAV, [NetAV]) END,
        [Source] = CASE WHEN @Source_Clear = 1 THEN NULL ELSE ISNULL(@Source, [Source]) END,
        [ParcelsCovered] = CASE WHEN @ParcelsCovered_Clear = 1 THEN NULL ELSE ISNULL(@ParcelsCovered, [ParcelsCovered]) END,
        [ParcelsTotal] = CASE WHEN @ParcelsTotal_Clear = 1 THEN NULL ELSE ISNULL(@ParcelsTotal, [ParcelsTotal]) END,
        [IsComplete] = ISNULL(@IsComplete, [IsComplete])
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [big_box_retail].[vwStoreTaxes] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [big_box_retail].[vwStoreTaxes]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [big_box_retail].[spUpdateStoreTax] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the StoreTax table
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[trgUpdateStoreTax]', 'TR') IS NOT NULL
    DROP TRIGGER [big_box_retail].[trgUpdateStoreTax];
GO
CREATE TRIGGER [big_box_retail].trgUpdateStoreTax
ON [big_box_retail].[StoreTax]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [big_box_retail].[StoreTax]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [big_box_retail].[StoreTax] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Store Taxes */

GRANT EXECUTE ON [big_box_retail].[spUpdateStoreTax] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Store Taxes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Store Taxes
-- Item: spDeleteStoreTax
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR StoreTax
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spDeleteStoreTax]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spDeleteStoreTax];
GO

CREATE PROCEDURE [big_box_retail].[spDeleteStoreTax]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [big_box_retail].[StoreTax]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [big_box_retail].[spDeleteStoreTax] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Store Taxes */

GRANT EXECUTE ON [big_box_retail].[spDeleteStoreTax] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'acab804d-6227-4c6d-936d-b799ae0391b8' OR (EntityID = '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72' AND Name = 'Store')) BEGIN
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
            'acab804d-6227-4c6d-936d-b799ae0391b8',
            '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72', -- Entity: Store Assessments
            100025,
            'Store',
            'Store',
            NULL,
            'nvarchar',
            200,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd627cf65-3c45-457e-8140-e7c60f5280dc' OR (EntityID = 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323' AND Name = 'Store')) BEGIN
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
            'd627cf65-3c45-457e-8140-e7c60f5280dc',
            'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323', -- Entity: Store Taxes
            100033,
            'Store',
            'Store',
            NULL,
            'nvarchar',
            200,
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
               WHERE ID = 'ACD32CC0-ABE5-4C17-AF0B-63686B7A0A3F'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '8BAAB736-727C-44E2-8306-6CFD2D5DC585'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '26F5E1A0-CA06-4B30-8BC7-C6B481DBE3A2'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '6FED4E94-CC6B-476C-B028-3E4071FAE95F'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'F794CFAC-AC02-4544-8656-E6639AEA42D0'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '6FED4E94-CC6B-476C-B028-3E4071FAE95F'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = 'ACD32CC0-ABE5-4C17-AF0B-63686B7A0A3F'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'AC438F3A-896A-49BA-A5ED-3BCE722EEC0C'
               AND AutoUpdateDefaultInView = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '1D7B7956-D6B9-45F6-9DF5-77F21642A930'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '1D7B7956-D6B9-45F6-9DF5-77F21642A930'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '8E4FAF84-0193-4A1A-BD84-CFD23166D25D'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '1D7B7956-D6B9-45F6-9DF5-77F21642A930'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '253FAD98-CAE1-4854-BFA7-79BC0422C71B'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'FF6C84B5-414F-4997-8D5B-B14A5E7EDEC6'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '8FB9D241-914A-44F9-A7F7-1016E1D54CA9'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '17CD3ED8-DF22-4F26-A948-4E8FE326E680'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '94C16843-AC84-4BF7-96E0-9A668D7D5E2A'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'FCACB05C-775C-4559-9098-4D64421F0CFA'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '94C16843-AC84-4BF7-96E0-9A668D7D5E2A'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '253FAD98-CAE1-4854-BFA7-79BC0422C71B'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '94C16843-AC84-4BF7-96E0-9A668D7D5E2A'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 7 fields */

-- UPDATE Entity Field Category Info Property Class Maps.Code 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Code',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '2AEECD94-94DF-4C77-A76F-FD3C2A0FC6CB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Property Class Maps.Label 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Label',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '791B9F6C-394F-4B4A-9EBB-CC2940A6A475' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Property Class Maps.TypeGroup 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Type Group',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'ED3B6738-A2F9-45FF-BCD8-7E38FA8F3087' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Property Class Maps.StatutoryGroup 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Classification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AC438F3A-896A-49BA-A5ED-3BCE722EEC0C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Property Class Maps.Notes 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Notes',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AC64E549-DD64-4E68-893F-379FED7B5265' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Property Class Maps.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3B6A09FD-88D6-4446-BA3D-BE08EBC99AB6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Property Class Maps.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CFA88732-3789-4CD5-BAF4-68063BEEFAC7' AND AutoUpdateCategory = 1;

/* Set categories for 13 fields */

-- UPDATE Entity Field Category Info Store Assessments.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '67D0DA29-2FA0-404E-B2EE-1308BA9B9AAB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Assessments.StoreID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'Store',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D7ED3EE1-FBB9-4747-BBA7-3D4BAE5F3D15' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Assessments.Store 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'Store Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'ACAB804D-6227-4C6D-936D-B799AE0391B8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Assessments.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Period',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '253FAD98-CAE1-4854-BFA7-79BC0422C71B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Assessments.LandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Land Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FF6C84B5-414F-4997-8D5B-B14A5E7EDEC6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Assessments.ImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Improvement Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8FB9D241-914A-44F9-A7F7-1016E1D54CA9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Assessments.TotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Total Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '17CD3ED8-DF22-4F26-A948-4E8FE326E680' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Assessments.Source 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Source',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '94C16843-AC84-4BF7-96E0-9A668D7D5E2A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Assessments.ParcelsCovered 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Completeness',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '940D96E7-8E9C-439E-93B6-533D3E04C07F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Assessments.ParcelsTotal 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Completeness',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BFA8619D-58C5-40F2-884C-9D691A6F51C8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Assessments.IsComplete 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Completeness',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FCACB05C-775C-4559-9098-4D64421F0CFA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Assessments.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CC7FB787-2F33-469E-AB8F-DA11C4121E0B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Assessments.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '67EAF2E1-B75A-4544-BA3C-07B709A0CB00' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-building */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-building', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('8776785e-f1be-4e5d-8905-64753437c6bd', '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72', 'FieldCategoryInfo', '{"Assessment Reference":{"icon":"fa fa-link","description":"Store identification and context for the assessment record"},"Assessment Period":{"icon":"fa fa-calendar","description":"The fiscal/assessment year this record applies to"},"Assessed Values":{"icon":"fa fa-dollar-sign","description":"Land, improvement, and total assessed property values"},"Data Source":{"icon":"fa fa-database","description":"Upstream source of the assessed values (PRC, assessor API, or billing records)"},"Data Completeness":{"icon":"fa fa-check-circle","description":"Parcel coverage metrics and completeness flag for data quality assessment"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('edc74ca1-d973-4d6f-8022-1901f9bb0d93', '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72', 'FieldCategoryIcons', '{"Assessment Reference":"fa fa-link","Assessment Period":"fa fa-calendar","Assessed Values":"fa fa-dollar-sign","Data Source":"fa fa-database","Data Completeness":"fa fa-check-circle","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '3FD26B0D-0202-4B7A-8DCA-3C21B2AF9A72';

/* Set categories for 17 fields */

-- UPDATE Entity Field Category Info Store Taxes.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '41723718-0734-4D1B-AA2D-2BB4B39CD03D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Taxes.StoreID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Store and Assessment Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Store',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4F189BFA-DDE0-4AE2-BF41-6F217008AD09' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Taxes.PayYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Store and Assessment Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'ACD32CC0-ABE5-4C17-AF0B-63686B7A0A3F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Taxes.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Store and Assessment Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4FF069FB-6997-4CE3-B088-D10CE6860702' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Taxes.SpringInstallment 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Installments and Amounts',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '917B76EA-FCB1-46BB-B0F4-E409D6DE7ACE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Taxes.FallInstallment 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Installments and Amounts',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F8FFF3A7-B045-4636-A498-0EAE688370E8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Taxes.AnnualTax 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Installments and Amounts',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8BAAB736-727C-44E2-8306-6CFD2D5DC585' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Taxes.GrossTaxDue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Installments and Amounts',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2DAEC501-524F-4930-8604-74CD23D6C1B9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Taxes.TaxRate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Rates and Assessment',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '26F5E1A0-CA06-4B30-8BC7-C6B481DBE3A2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Taxes.NetAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Rates and Assessment',
   GeneratedFormSection = 'Category',
   DisplayName = 'Net Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1BDBE0F4-6E72-4150-BDEF-1A61B37BA3AF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Taxes.ParcelsCovered 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Coverage and Completeness',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '46D42492-C11F-4329-95C0-C66237AF8304' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Taxes.ParcelsTotal 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Coverage and Completeness',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A13EC0B0-FFF1-4576-9BA3-344E615F2067' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Taxes.IsComplete 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Coverage and Completeness',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F794CFAC-AC02-4544-8656-E6639AEA42D0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Taxes.Source 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Source and Tracking',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6FED4E94-CC6B-476C-B028-3E4071FAE95F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Taxes.Store 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Store and Assessment Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Store Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D627CF65-3C45-457E-8140-E7C60F5280DC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Taxes.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2253DCE6-3A14-499C-96A1-8C05D7F9A43E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Taxes.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CAAB27EB-31B2-421B-97E4-EBCC1ABFFC10' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-file-invoice-dollar */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-file-invoice-dollar', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('62285997-b3bf-4b1a-b6c8-ce9a4e7e940c', 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323', 'FieldCategoryInfo', '{"Store and Assessment Information":{"icon":"fa fa-store","description":"Store identification and the tax assessment year information"},"Tax Installments and Amounts":{"icon":"fa fa-money-bill-wave","description":"Spring and fall tax installment payments and total annual tax amounts"},"Tax Rates and Assessment":{"icon":"fa fa-percent","description":"Effective tax rate and net assessed property value used for tax calculation"},"Parcel Coverage and Completeness":{"icon":"fa fa-check-square","description":"Number of parcels covered, total parcels, and data completeness indicator"},"Data Source and Tracking":{"icon":"fa fa-database","description":"Source record type identifying where the tax data was parsed from"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('d820add5-4ede-4772-b195-5aaf009e0413', 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323', 'FieldCategoryIcons', '{"Store and Assessment Information":"fa fa-store","Tax Installments and Amounts":"fa fa-money-bill-wave","Tax Rates and Assessment":"fa fa-percent","Parcel Coverage and Completeness":"fa fa-check-square","Data Source and Tracking":"fa fa-database","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = 'DCFC4AA0-48C2-42B3-ACEE-9F8C38A6A323';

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
   DisplayName = 'Address',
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
   DisplayName = 'Total Building Square Footage',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5BA83891-F091-4DA5-8049-CDAE355E6E2B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.MaxBuildingSqFt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Max Building Square Footage',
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
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5743DE80-E504-464F-B64F-8BABD0FC7F7C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.SiblingVacantAcres 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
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
   Category = 'Ownership Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Owner Name (Assessed)',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'EC64F7B3-5392-4BF6-9170-EE235ACBB46F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.TaxpayerName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Ownership Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '92968C6A-323F-4B27-BED8-617928565A29' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.AttributionTier 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Ownership Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8F169CE2-9B7A-44C8-89C5-339774284A76' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.YearBuilt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A0EAB4ED-0043-4DF4-82BA-3E9855D6309D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.EffectiveYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '35F26467-069E-44CC-A192-B6A8531570C1' AND AutoUpdateCategory = 1;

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

-- UPDATE Entity Field Category Info Stores.UniformityEligible 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4635FD8E-6F43-48A7-9F88-F9F76EC7A06B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.EconomicUnitReview 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Economic Unit Review Required',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DD23F41E-D0A8-4A62-8919-20FA329963E1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.OccupancySignal 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'ADFDC447-34E2-43E5-8F8F-00FC61E0013D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.IsPrimaryRow 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Record Management',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '20241F1D-6325-4B91-87BF-845B319C2DE6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.DuplicateOf 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Record Management',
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
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   DisplayName = 'System Latitude',
   ExtendedType = 'GeoLatitude',
   CodeType = NULL
WHERE 
   ID = '3C8FBAA8-754D-4A67-A382-A6267FEF2A03' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Stores.${flyway:defaultSchema}_Longitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   DisplayName = 'System Longitude',
   ExtendedType = 'GeoLongitude',
   CodeType = NULL
WHERE 
   ID = '269B4D6D-E9EE-444E-8E3F-A70CD5B3E809' AND AutoUpdateCategory = 1;

/* Update FieldCategoryInfo setting for entity */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Property Characteristics":{"icon":"fa fa-building","description":"Physical property construction and improvement details including year built and effective year"},"Assessment Analysis":{"icon":"fa fa-chart-bar","description":"Assessment eligibility, economic unit review status, and current occupancy indicators"},"Record Management":{"icon":"fa fa-copy","description":"Data quality flags tracking primary records and duplicates for deduplication purposes"}}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = '264D8245-EDFE-4635-8E69-2FA450171711' AND [Name] = 'FieldCategoryInfo';

/* Update FieldCategoryIcons setting (legacy) */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Property Characteristics":"fa fa-building","Assessment Analysis":"fa fa-chart-bar","Record Management":"fa fa-copy"}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = '264D8245-EDFE-4635-8E69-2FA450171711' AND [Name] = 'FieldCategoryIcons';

