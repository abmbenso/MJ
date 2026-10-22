/* SQL generated to create new entity County Assessor Records */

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
         '43815d48-5a63-4ff9-bc25-232dbfb790fe',
         'County Assessor Records',
         NULL,
         'A parcel''s record from its OWN county''s live assessor GIS system (not the statewide DLGF/GIO pull Assessment is built from). Currently populated for Marion County only, from its ArcGIS-hosted assessor layer, but named generically since other counties may have their own equivalent systems worth the same treatment later.',
         NULL,
         'CountyAssessorRecord',
         'vwCountyAssessorRecords',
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

/* SQL generated to add new entity County Assessor Records to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '43815d48-5a63-4ff9-bc25-232dbfb790fe', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity County Assessor Records for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('43815d48-5a63-4ff9-bc25-232dbfb790fe', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity County Assessor Records for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('43815d48-5a63-4ff9-bc25-232dbfb790fe', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity County Assessor Records for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('43815d48-5a63-4ff9-bc25-232dbfb790fe', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity County Assessor Sale Histories */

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
         '6ec9862b-f538-4e9e-9cb3-3c6a2c8c9a13',
         'County Assessor Sale Histories',
         NULL,
         'One ownership transfer/sale event from a parcel''s Property Record Card sale history table.',
         NULL,
         'CountyAssessorSaleHistory',
         'vwCountyAssessorSaleHistories',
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

/* SQL generated to add new entity County Assessor Sale Histories to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '6ec9862b-f538-4e9e-9cb3-3c6a2c8c9a13', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity County Assessor Sale Histories for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('6ec9862b-f538-4e9e-9cb3-3c6a2c8c9a13', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity County Assessor Sale Histories for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('6ec9862b-f538-4e9e-9cb3-3c6a2c8c9a13', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity County Assessor Sale Histories for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('6ec9862b-f538-4e9e-9cb3-3c6a2c8c9a13', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CountyAssessorRecord */
ALTER TABLE [indiana_tax].[CountyAssessorRecord] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CountyAssessorRecord */
UPDATE [indiana_tax].[CountyAssessorRecord] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CountyAssessorRecord */
ALTER TABLE [indiana_tax].[CountyAssessorRecord] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CountyAssessorRecord */
ALTER TABLE [indiana_tax].[CountyAssessorRecord] ADD CONSTRAINT [DF_indiana_tax_CountyAssessorRecord___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CountyAssessorRecord */
ALTER TABLE [indiana_tax].[CountyAssessorRecord] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CountyAssessorRecord */
UPDATE [indiana_tax].[CountyAssessorRecord] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CountyAssessorRecord */
ALTER TABLE [indiana_tax].[CountyAssessorRecord] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CountyAssessorRecord */
ALTER TABLE [indiana_tax].[CountyAssessorRecord] ADD CONSTRAINT [DF_indiana_tax_CountyAssessorRecord___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CountyAssessorSaleHistory */
ALTER TABLE [indiana_tax].[CountyAssessorSaleHistory] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CountyAssessorSaleHistory */
UPDATE [indiana_tax].[CountyAssessorSaleHistory] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CountyAssessorSaleHistory */
ALTER TABLE [indiana_tax].[CountyAssessorSaleHistory] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CountyAssessorSaleHistory */
ALTER TABLE [indiana_tax].[CountyAssessorSaleHistory] ADD CONSTRAINT [DF_indiana_tax_CountyAssessorSaleHistory___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CountyAssessorSaleHistory */
ALTER TABLE [indiana_tax].[CountyAssessorSaleHistory] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CountyAssessorSaleHistory */
UPDATE [indiana_tax].[CountyAssessorSaleHistory] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CountyAssessorSaleHistory */
ALTER TABLE [indiana_tax].[CountyAssessorSaleHistory] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CountyAssessorSaleHistory */
ALTER TABLE [indiana_tax].[CountyAssessorSaleHistory] ADD CONSTRAINT [DF_indiana_tax_CountyAssessorSaleHistory___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 50 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'af12952f-7b35-412c-9fe0-baa520c32fb5' OR (EntityID = '4AB7D5DF-8D95-4897-BC26-1FEA542669EF' AND Name = 'Parcel')) BEGIN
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
            'af12952f-7b35-412c-9fe0-baa520c32fb5',
            '4AB7D5DF-8D95-4897-BC26-1FEA542669EF', -- Entity: Assessments
            100027,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'dd51c417-ebbc-487c-a05b-6d2c6d00700b' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'ID')) BEGIN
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
            'dd51c417-ebbc-487c-a05b-6d2c6d00700b',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '194ef8b1-9c31-47eb-ad0a-2d3a0c37a263' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'ParcelID')) BEGIN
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
            '194ef8b1-9c31-47eb-ad0a-2d3a0c37a263',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100002,
            'ParcelID',
            'Parcel ID',
            'The parcel this record belongs to.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '23d122b6-fb91-40bc-8b0f-022a898f57a3' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'CountyNumber')) BEGIN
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
            '23d122b6-fb91-40bc-8b0f-022a898f57a3',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100003,
            'CountyNumber',
            'County Number',
            'Which county''s own system this record came from.',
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
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '57ae271b-af4b-4719-a650-d447a7e1bea7' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'OwnerName')) BEGIN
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
            '57ae271b-af4b-4719-a650-d447a7e1bea7',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100004,
            'OwnerName',
            'Owner Name',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3bac1919-5c39-4e29-9b2f-ed4fb1b880c2' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'OwnerAddress')) BEGIN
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
            '3bac1919-5c39-4e29-9b2f-ed4fb1b880c2',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100005,
            'OwnerAddress',
            'Owner Address',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '56690bb9-dacf-4a46-81af-3aa95f283e06' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'OwnerCity')) BEGIN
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
            '56690bb9-dacf-4a46-81af-3aa95f283e06',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100006,
            'OwnerCity',
            'Owner City',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '50a1eecd-d0ea-4141-9742-26944141c4c7' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'OwnerState')) BEGIN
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
            '50a1eecd-d0ea-4141-9742-26944141c4c7',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100007,
            'OwnerState',
            'Owner State',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'fd22ddbf-df66-4925-b653-21657f8ae174' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'OwnerZip')) BEGIN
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
            'fd22ddbf-df66-4925-b653-21657f8ae174',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100008,
            'OwnerZip',
            'Owner Zip',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '30e498db-fa9c-4a2d-9df8-7b64aa21aab7' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'PropertyClass')) BEGIN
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
            '30e498db-fa9c-4a2d-9df8-7b64aa21aab7',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100009,
            'PropertyClass',
            'Property Class',
            NULL,
            'nvarchar',
            64,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '53bdb1cc-5888-4353-8127-8b953d17bba7' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'PropertySubClassDescription')) BEGIN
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
            '53bdb1cc-5888-4353-8127-8b953d17bba7',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100010,
            'PropertySubClassDescription',
            'Property Sub Class Description',
            NULL,
            'nvarchar',
            128,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '89666441-c26b-41fa-b11a-0dd8b7cc6534' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'AssessedLandAV')) BEGIN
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
            '89666441-c26b-41fa-b11a-0dd8b7cc6534',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100011,
            'AssessedLandAV',
            'Assessed Land AV',
            'Assessed land value per the county''s own current system -- may be fresher than the statewide Assessment table for this parcel.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8e4b39bf-cbda-46a1-8313-3b63e405a7a5' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'AssessedImprovementAV')) BEGIN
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
            '8e4b39bf-cbda-46a1-8313-3b63e405a7a5',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100012,
            'AssessedImprovementAV',
            'Assessed Improvement AV',
            'Assessed improvement value per the county''s own current system.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b6b555df-07fe-4b07-a928-fe62a56a0da9' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'AssessedTotalAV')) BEGIN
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
            'b6b555df-07fe-4b07-a928-fe62a56a0da9',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100013,
            'AssessedTotalAV',
            'Assessed Total AV',
            'Assessed total value per the county''s own current system.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '53edf39b-ac09-436a-8019-43453ae834ad' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'CountyParcelID')) BEGIN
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
            '53edf39b-ac09-436a-8019-43453ae834ad',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100014,
            'CountyParcelID',
            'County Parcel ID',
            'The county system''s own internal parcel identifier (e.g. Marion''s CAMAPARCELID), distinct from the statewide ParcelNumber.',
            'nvarchar',
            100,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b27fe1db-4312-4f0a-a3e3-a79f05939209' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'Neighborhood')) BEGIN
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
            'b27fe1db-4312-4f0a-a3e3-a79f05939209',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100015,
            'Neighborhood',
            'Neighborhood',
            NULL,
            'nvarchar',
            64,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '93473612-8b46-4a54-996a-e263ffa61067' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'TaxDistrictID')) BEGIN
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
            '93473612-8b46-4a54-996a-e263ffa61067',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100016,
            'TaxDistrictID',
            'Tax District ID',
            NULL,
            'nvarchar',
            10,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '09b4786e-ce22-4bb6-8ac0-ba4dbb8c16a5' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'LegalDescription')) BEGIN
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
            '09b4786e-ce22-4bb6-8ac0-ba4dbb8c16a5',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100017,
            'LegalDescription',
            'Legal Description',
            NULL,
            'nvarchar',
            3000,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '536593f3-f6a8-4d91-aaa6-a3fdf6052460' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'Acreage')) BEGIN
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
            '536593f3-f6a8-4d91-aaa6-a3fdf6052460',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100018,
            'Acreage',
            'Acreage',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f60aa594-b74d-4c6a-96f9-eed47a6e13e6' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'EstimatedSqFt')) BEGIN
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
            'f60aa594-b74d-4c6a-96f9-eed47a6e13e6',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100019,
            'EstimatedSqFt',
            'Estimated Sq Ft',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e2325162-df08-46f5-b677-8c9188719c3c' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'Status')) BEGIN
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
            'e2325162-df08-46f5-b677-8c9188719c3c',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100020,
            'Status',
            'Status',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f2f8a630-5272-4053-8b7b-bd8c59ea2325' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'SourceModDate')) BEGIN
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
            'f2f8a630-5272-4053-8b7b-bd8c59ea2325',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100021,
            'SourceModDate',
            'Source Mod Date',
            'When the county''s OWN system last updated this record -- distinct from RetrievedAt, which is when WE fetched it.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9ca4bd8d-7b48-463d-895c-f6eeb8a1165d' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'RetrievedAt')) BEGIN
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
            '9ca4bd8d-7b48-463d-895c-f6eeb8a1165d',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100022,
            'RetrievedAt',
            'Retrieved At',
            'When we fetched this record.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f6cd79c7-fe9d-46b3-b8d4-9eff39c23df6' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'SourceRegistryID')) BEGIN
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
            'f6cd79c7-fe9d-46b3-b8d4-9eff39c23df6',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100023,
            'SourceRegistryID',
            'Source Registry ID',
            'The SourceRegistry entry for the county system this came from.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cfd0faf2-441d-44bd-afb2-26fae9f95dad' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'YearBuilt')) BEGIN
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
            'cfd0faf2-441d-44bd-afb2-26fae9f95dad',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100024,
            'YearBuilt',
            'Year Built',
            'Year the primary structure was built, per the county''s Tax History report.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '78c0d405-e2f3-4b36-8b4c-06b1c2bfd865' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'LastAssessmentChangeDate')) BEGIN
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
            '78c0d405-e2f3-4b36-8b4c-06b1c2bfd865',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100025,
            'LastAssessmentChangeDate',
            'Last Assessment Change Date',
            'Date of the last assessment change per the county''s system.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9b8d25ba-912a-477a-9c64-13da22293cdc' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'TaxYear')) BEGIN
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
            '9b8d25ba-912a-477a-9c64-13da22293cdc',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100026,
            'TaxYear',
            'Tax Year',
            'The tax year the tax-bill fields on this row (GrossAssessment through CurrentTaxDue) apply to.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '26c65a1b-27dd-4652-b22a-3e32c6826249' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'GrossAssessment')) BEGIN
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
            '26c65a1b-27dd-4652-b22a-3e32c6826249',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100027,
            'GrossAssessment',
            'Gross Assessment',
            'Gross assessment (land + improvements) for TaxYear, before deductions/exemptions.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a3a83d90-fc2e-4cc9-baab-13c17489c495' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'DeductionsExemptionsTotal')) BEGIN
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
            'a3a83d90-fc2e-4cc9-baab-13c17489c495',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100028,
            'DeductionsExemptionsTotal',
            'Deductions Exemptions Total',
            'Total deductions/exemptions applied for TaxYear (e.g. homestead standard deduction, supplemental).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '918d4bea-b7f0-42c9-b64b-32da83d2e136' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'NetAssessment')) BEGIN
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
            '918d4bea-b7f0-42c9-b64b-32da83d2e136',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100029,
            'NetAssessment',
            'Net Assessment',
            'Net assessment for TaxYear (gross minus deductions/exemptions) -- the actual tax base.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '10cbf6c8-92f0-451a-891d-37a31f5794b8' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'TaxRate')) BEGIN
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
            '10cbf6c8-92f0-451a-891d-37a31f5794b8',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100030,
            'TaxRate',
            'Tax Rate',
            'The tax rate applied for TaxYear, as a percentage (e.g. 2.729100 means 2.7291%).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b0785bb5-be9b-4548-976f-6e9b32f89225' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'NetAnnualTax')) BEGIN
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
            'b0785bb5-be9b-4548-976f-6e9b32f89225',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100031,
            'NetAnnualTax',
            'Net Annual Tax',
            'The actual computed net annual tax for TaxYear -- the real dollar tax amount, not just assessed value. This is data no other source in this schema provides.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3215aac4-a1ad-46f2-81a1-20fcfed3c15e' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'CurrentTaxDue')) BEGIN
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
            '3215aac4-a1ad-46f2-81a1-20fcfed3c15e',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100032,
            'CurrentTaxDue',
            'Current Tax Due',
            'Amount currently due, per the report at the time it was fetched (a snapshot, not necessarily current by the time this is read).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '06d62bbf-5e86-4997-9141-86f5005b6049' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'DeedType')) BEGIN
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
            '06d62bbf-5e86-4997-9141-86f5005b6049',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100033,
            'DeedType',
            'Deed Type',
            'Deed type for the most recent transfer (e.g. Warranty Deed), per the Tax History report.',
            'nvarchar',
            100,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b45ffeb3-ca05-4dfc-8939-9f38752c252d' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'DeedDate')) BEGIN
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
            'b45ffeb3-ca05-4dfc-8939-9f38752c252d',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100034,
            'DeedDate',
            'Deed Date',
            'Deed execution date for the most recent transfer.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8318aec7-feae-4c04-8918-30ccc433d69f' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'FileDate')) BEGIN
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
            '8318aec7-feae-4c04-8918-30ccc433d69f',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100035,
            'FileDate',
            'File Date',
            'Date the deed was filed/recorded for the most recent transfer.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '75dae713-17d4-4707-9201-2c8e4d6b6b18' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'ReportRetrievedAt')) BEGIN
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
            '75dae713-17d4-4707-9201-2c8e4d6b6b18',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100036,
            'ReportRetrievedAt',
            'Report Retrieved At',
            'When the Property Record Card / Tax History PDF reports were fetched for this parcel -- tracked separately from RetrievedAt (the GIS layer fetch) since these two sources are pulled at different times and paces (the reports have no bulk endpoint).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '348acaeb-56df-4662-808d-17e3e40eb851' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = '__mj_CreatedAt')) BEGIN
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
            '348acaeb-56df-4662-808d-17e3e40eb851',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100037,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9bbb043a-91d5-4512-9fe9-79e6baa3286d' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = '__mj_UpdatedAt')) BEGIN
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
            '9bbb043a-91d5-4512-9fe9-79e6baa3286d',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100038,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '93780e99-d427-4cb7-8edf-6d86b7d59a32' OR (EntityID = '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13' AND Name = 'ID')) BEGIN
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
            '93780e99-d427-4cb7-8edf-6d86b7d59a32',
            '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13', -- Entity: County Assessor Sale Histories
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e7531735-ff8a-4ede-8473-eedc78757539' OR (EntityID = '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13' AND Name = 'CountyAssessorRecordID')) BEGIN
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
            'e7531735-ff8a-4ede-8473-eedc78757539',
            '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13', -- Entity: County Assessor Sale Histories
            100002,
            'CountyAssessorRecordID',
            'County Assessor Record ID',
            'The parcel record this sale belongs to.',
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
            '43815D48-5A63-4FF9-BC25-232DBFB790FE',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c59515b7-83a0-4f82-af13-6b53d0d45337' OR (EntityID = '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13' AND Name = 'SaleDate')) BEGIN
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
            'c59515b7-83a0-4f82-af13-6b53d0d45337',
            '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13', -- Entity: County Assessor Sale Histories
            100003,
            'SaleDate',
            'Sale Date',
            'Date of the transfer/sale.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'dd2a9ce2-c5e9-4c25-ab7d-f6d10b541d9a' OR (EntityID = '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13' AND Name = 'GrantorName')) BEGIN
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
            'dd2a9ce2-c5e9-4c25-ab7d-f6d10b541d9a',
            '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13', -- Entity: County Assessor Sale Histories
            100004,
            'GrantorName',
            'Grantor Name',
            'Grantor (seller) of record.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6738fce9-5227-41c6-86cc-9c19c900156d' OR (EntityID = '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13' AND Name = 'IsValidSale')) BEGIN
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
            '6738fce9-5227-41c6-86cc-9c19c900156d',
            '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13', -- Entity: County Assessor Sale Histories
            100005,
            'IsValidSale',
            'Is Valid Sale',
            'Whether the county flagged this as a valid (arms-length) sale, per the source report.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'dd388901-7ac6-4fb9-a60d-3115ad167fb5' OR (EntityID = '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13' AND Name = 'SaleAmount')) BEGIN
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
            'dd388901-7ac6-4fb9-a60d-3115ad167fb5',
            '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13', -- Entity: County Assessor Sale Histories
            100006,
            'SaleAmount',
            'Sale Amount',
            'Sale/transfer amount.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f58e39ca-78fb-4033-8295-12ecff87cb29' OR (EntityID = '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13' AND Name = 'SaleType')) BEGIN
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
            'f58e39ca-78fb-4033-8295-12ecff87cb29',
            '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13', -- Entity: County Assessor Sale Histories
            100007,
            'SaleType',
            'Sale Type',
            'Transfer type as recorded, e.g. Sale, Straight (non-sale transfer such as a trust conveyance).',
            'nvarchar',
            100,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cd03e485-da74-4a61-99aa-9b63fee59dc4' OR (EntityID = '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13' AND Name = '__mj_CreatedAt')) BEGIN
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
            'cd03e485-da74-4a61-99aa-9b63fee59dc4',
            '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13', -- Entity: County Assessor Sale Histories
            100008,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '08c9eca2-e6ef-4acb-bbe7-298258d8e8ed' OR (EntityID = '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13' AND Name = '__mj_UpdatedAt')) BEGIN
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
            '08c9eca2-e6ef-4acb-bbe7-298258d8e8ed',
            '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13', -- Entity: County Assessor Sale Histories
            100009,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8819bbe0-877e-4b8e-ab36-a49fc75d6d53' OR (EntityID = 'DC7A676A-E173-4F7C-9C40-6C73FF567005' AND Name = 'Parcel')) BEGIN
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
            '8819bbe0-877e-4b8e-ab36-a49fc75d6d53',
            'DC7A676A-E173-4F7C-9C40-6C73FF567005', -- Entity: Board Decisions
            100023,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9f89642b-fb3e-4e18-967a-886b25bd41a8' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'Parcel')) BEGIN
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
            '9f89642b-fb3e-4e18-967a-886b25bd41a8',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
            100019,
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


/* Create Entity Relationship: County Assessor Records -> County Assessor Sale Histories (One To Many via CountyAssessorRecordID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '6e90893e-b138-4eed-bd50-3c30e8b1254e'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('6e90893e-b138-4eed-bd50-3c30e8b1254e', '43815D48-5A63-4FF9-BC25-232DBFB790FE', '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13', 'CountyAssessorRecordID', 'One To Many', 1, 1, 1, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Parcels -> County Assessor Records (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'a7c5d160-a84a-4188-b89b-a397990c4386'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('a7c5d160-a84a-4188-b89b-a397990c4386', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', '43815D48-5A63-4FF9-BC25-232DBFB790FE', 'ParcelID', 'One To Many', 1, 1, 4, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Source Registries -> County Assessor Records (One To Many via SourceRegistryID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'c5d48128-0f37-4aa9-b2ad-f3fc007beabd'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('c5d48128-0f37-4aa9-b2ad-f3fc007beabd', '530EA6C4-17BB-4E66-B392-E5EB61F34589', '43815D48-5A63-4FF9-BC25-232DBFB790FE', 'SourceRegistryID', 'One To Many', 1, 1, 5, GETUTCDATE(), GETUTCDATE())
   END;

/* SQL text to update entity field related entity name field map for entity field ID 31786C5B-0962-4A9E-B405-F82338563389 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='31786C5B-0962-4A9E-B405-F82338563389', @RelatedEntityNameFieldMap='AppealStage';

/* Index for Foreign Keys for Assessment */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Assessments
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table Assessment
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_Assessment_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[Assessment]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_Assessment_ParcelID ON [indiana_tax].[Assessment] ([ParcelID]);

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

/* Index for Foreign Keys for CountyAssessorRecord */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table CountyAssessorRecord
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CountyAssessorRecord_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CountyAssessorRecord]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CountyAssessorRecord_ParcelID ON [indiana_tax].[CountyAssessorRecord] ([ParcelID]);

-- Index for foreign key SourceRegistryID in table CountyAssessorRecord
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CountyAssessorRecord_SourceRegistryID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CountyAssessorRecord]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CountyAssessorRecord_SourceRegistryID ON [indiana_tax].[CountyAssessorRecord] ([SourceRegistryID]);

/* SQL text to update entity field related entity name field map for entity field ID 194EF8B1-9C31-47EB-AD0A-2D3A0C37A263 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='194EF8B1-9C31-47EB-AD0A-2D3A0C37A263', @RelatedEntityNameFieldMap='Parcel';

/* Base View SQL for Assessments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Assessments
-- Item: vwAssessments
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Assessments
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  Assessment
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwAssessments]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwAssessments];
GO

CREATE VIEW [indiana_tax].[vwAssessments]
AS
SELECT
    a.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel]
FROM
    [indiana_tax].[Assessment] AS a
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [a].[ParcelID] = indianataxParcel_ParcelID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwAssessments] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Assessments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Assessments
-- Item: Permissions for vwAssessments
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwAssessments] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Assessments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Assessments
-- Item: spCreateAssessment
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR Assessment
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateAssessment]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateAssessment];
GO

CREATE PROCEDURE [indiana_tax].[spCreateAssessment]
    @ID uniqueidentifier = NULL,
    @ParcelID uniqueidentifier,
    @AssessmentYear smallint,
    @Source nvarchar(50),
    @PropertyClassCode_Clear bit = 0,
    @PropertyClassCode nvarchar(10) = NULL,
    @OriginalLandAV_Clear bit = 0,
    @OriginalLandAV decimal(14, 2) = NULL,
    @OriginalImprovementAV_Clear bit = 0,
    @OriginalImprovementAV decimal(14, 2) = NULL,
    @OriginalTotalAV_Clear bit = 0,
    @OriginalTotalAV decimal(14, 2) = NULL,
    @PTABOALandAV_Clear bit = 0,
    @PTABOALandAV decimal(14, 2) = NULL,
    @PTABOAImprovementAV_Clear bit = 0,
    @PTABOAImprovementAV decimal(14, 2) = NULL,
    @PTABOATotalAV_Clear bit = 0,
    @PTABOATotalAV decimal(14, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[Assessment]
            (
                [ID],
                [ParcelID],
                [AssessmentYear],
                [Source],
                [PropertyClassCode],
                [OriginalLandAV],
                [OriginalImprovementAV],
                [OriginalTotalAV],
                [PTABOALandAV],
                [PTABOAImprovementAV],
                [PTABOATotalAV]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ParcelID,
                @AssessmentYear,
                @Source,
                CASE WHEN @PropertyClassCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClassCode, NULL) END,
                CASE WHEN @OriginalLandAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalLandAV, NULL) END,
                CASE WHEN @OriginalImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalImprovementAV, NULL) END,
                CASE WHEN @OriginalTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalTotalAV, NULL) END,
                CASE WHEN @PTABOALandAV_Clear = 1 THEN NULL ELSE ISNULL(@PTABOALandAV, NULL) END,
                CASE WHEN @PTABOAImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAImprovementAV, NULL) END,
                CASE WHEN @PTABOATotalAV_Clear = 1 THEN NULL ELSE ISNULL(@PTABOATotalAV, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[Assessment]
            (
                [ParcelID],
                [AssessmentYear],
                [Source],
                [PropertyClassCode],
                [OriginalLandAV],
                [OriginalImprovementAV],
                [OriginalTotalAV],
                [PTABOALandAV],
                [PTABOAImprovementAV],
                [PTABOATotalAV]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                @AssessmentYear,
                @Source,
                CASE WHEN @PropertyClassCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClassCode, NULL) END,
                CASE WHEN @OriginalLandAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalLandAV, NULL) END,
                CASE WHEN @OriginalImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalImprovementAV, NULL) END,
                CASE WHEN @OriginalTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalTotalAV, NULL) END,
                CASE WHEN @PTABOALandAV_Clear = 1 THEN NULL ELSE ISNULL(@PTABOALandAV, NULL) END,
                CASE WHEN @PTABOAImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAImprovementAV, NULL) END,
                CASE WHEN @PTABOATotalAV_Clear = 1 THEN NULL ELSE ISNULL(@PTABOATotalAV, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwAssessments] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateAssessment] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Assessments */

GRANT EXECUTE ON [indiana_tax].[spCreateAssessment] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Assessments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Assessments
-- Item: spUpdateAssessment
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR Assessment
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateAssessment]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateAssessment];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateAssessment]
    @ID uniqueidentifier,
    @ParcelID uniqueidentifier = NULL,
    @AssessmentYear smallint = NULL,
    @Source nvarchar(50) = NULL,
    @PropertyClassCode_Clear bit = 0,
    @PropertyClassCode nvarchar(10) = NULL,
    @OriginalLandAV_Clear bit = 0,
    @OriginalLandAV decimal(14, 2) = NULL,
    @OriginalImprovementAV_Clear bit = 0,
    @OriginalImprovementAV decimal(14, 2) = NULL,
    @OriginalTotalAV_Clear bit = 0,
    @OriginalTotalAV decimal(14, 2) = NULL,
    @PTABOALandAV_Clear bit = 0,
    @PTABOALandAV decimal(14, 2) = NULL,
    @PTABOAImprovementAV_Clear bit = 0,
    @PTABOAImprovementAV decimal(14, 2) = NULL,
    @PTABOATotalAV_Clear bit = 0,
    @PTABOATotalAV decimal(14, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[Assessment]
    SET
        [ParcelID] = ISNULL(@ParcelID, [ParcelID]),
        [AssessmentYear] = ISNULL(@AssessmentYear, [AssessmentYear]),
        [Source] = ISNULL(@Source, [Source]),
        [PropertyClassCode] = CASE WHEN @PropertyClassCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClassCode, [PropertyClassCode]) END,
        [OriginalLandAV] = CASE WHEN @OriginalLandAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalLandAV, [OriginalLandAV]) END,
        [OriginalImprovementAV] = CASE WHEN @OriginalImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalImprovementAV, [OriginalImprovementAV]) END,
        [OriginalTotalAV] = CASE WHEN @OriginalTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalTotalAV, [OriginalTotalAV]) END,
        [PTABOALandAV] = CASE WHEN @PTABOALandAV_Clear = 1 THEN NULL ELSE ISNULL(@PTABOALandAV, [PTABOALandAV]) END,
        [PTABOAImprovementAV] = CASE WHEN @PTABOAImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAImprovementAV, [PTABOAImprovementAV]) END,
        [PTABOATotalAV] = CASE WHEN @PTABOATotalAV_Clear = 1 THEN NULL ELSE ISNULL(@PTABOATotalAV, [PTABOATotalAV]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwAssessments] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwAssessments]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateAssessment] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the Assessment table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateAssessment]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateAssessment];
GO
CREATE TRIGGER [indiana_tax].trgUpdateAssessment
ON [indiana_tax].[Assessment]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[Assessment]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[Assessment] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Assessments */

GRANT EXECUTE ON [indiana_tax].[spUpdateAssessment] TO [cdp_Developer], [cdp_Integration];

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
    b.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel]
FROM
    [indiana_tax].[BoardDecision] AS b
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [b].[ParcelID] = indianataxParcel_ParcelID.[ID]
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

/* spDelete SQL for Assessments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Assessments
-- Item: spDeleteAssessment
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR Assessment
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteAssessment]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteAssessment];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteAssessment]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[Assessment]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteAssessment] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Assessments */

GRANT EXECUTE ON [indiana_tax].[spDeleteAssessment] TO [cdp_Developer], [cdp_Integration];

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

/* SQL text to update entity field related entity name field map for entity field ID F6CD79C7-FE9D-46B3-B8D4-9EFF39C23DF6 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='F6CD79C7-FE9D-46B3-B8D4-9EFF39C23DF6', @RelatedEntityNameFieldMap='SourceRegistry';

/* Base View SQL for Appeal Stage Statutes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Stage Statutes
-- Item: vwAppealStageStatutes
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Appeal Stage Statutes
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  AppealStageStatute
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwAppealStageStatutes]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwAppealStageStatutes];
GO

CREATE VIEW [indiana_tax].[vwAppealStageStatutes]
AS
SELECT
    a.*,
    indianataxAppealStage_AppealStageID.[StageName] AS [AppealStage]
FROM
    [indiana_tax].[AppealStageStatute] AS a
INNER JOIN
    [indiana_tax].[AppealStage] AS indianataxAppealStage_AppealStageID
  ON
    [a].[AppealStageID] = indianataxAppealStage_AppealStageID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwAppealStageStatutes] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Appeal Stage Statutes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Stage Statutes
-- Item: Permissions for vwAppealStageStatutes
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwAppealStageStatutes] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Appeal Stage Statutes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Stage Statutes
-- Item: spCreateAppealStageStatute
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR AppealStageStatute
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateAppealStageStatute]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateAppealStageStatute];
GO

CREATE PROCEDURE [indiana_tax].[spCreateAppealStageStatute]
    @ID uniqueidentifier = NULL,
    @AppealStageID uniqueidentifier,
    @StatuteSectionID_Clear bit = 0,
    @StatuteSectionID uniqueidentifier = NULL,
    @CitationText nvarchar(100),
    @SubsectionReference_Clear bit = 0,
    @SubsectionReference nvarchar(50) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[AppealStageStatute]
            (
                [ID],
                [AppealStageID],
                [StatuteSectionID],
                [CitationText],
                [SubsectionReference]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @AppealStageID,
                CASE WHEN @StatuteSectionID_Clear = 1 THEN NULL ELSE ISNULL(@StatuteSectionID, NULL) END,
                @CitationText,
                CASE WHEN @SubsectionReference_Clear = 1 THEN NULL ELSE ISNULL(@SubsectionReference, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[AppealStageStatute]
            (
                [AppealStageID],
                [StatuteSectionID],
                [CitationText],
                [SubsectionReference]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @AppealStageID,
                CASE WHEN @StatuteSectionID_Clear = 1 THEN NULL ELSE ISNULL(@StatuteSectionID, NULL) END,
                @CitationText,
                CASE WHEN @SubsectionReference_Clear = 1 THEN NULL ELSE ISNULL(@SubsectionReference, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwAppealStageStatutes] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateAppealStageStatute] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Appeal Stage Statutes */

GRANT EXECUTE ON [indiana_tax].[spCreateAppealStageStatute] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Appeal Stage Statutes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Stage Statutes
-- Item: spUpdateAppealStageStatute
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR AppealStageStatute
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateAppealStageStatute]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateAppealStageStatute];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateAppealStageStatute]
    @ID uniqueidentifier,
    @AppealStageID uniqueidentifier = NULL,
    @StatuteSectionID_Clear bit = 0,
    @StatuteSectionID uniqueidentifier = NULL,
    @CitationText nvarchar(100) = NULL,
    @SubsectionReference_Clear bit = 0,
    @SubsectionReference nvarchar(50) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealStageStatute]
    SET
        [AppealStageID] = ISNULL(@AppealStageID, [AppealStageID]),
        [StatuteSectionID] = CASE WHEN @StatuteSectionID_Clear = 1 THEN NULL ELSE ISNULL(@StatuteSectionID, [StatuteSectionID]) END,
        [CitationText] = ISNULL(@CitationText, [CitationText]),
        [SubsectionReference] = CASE WHEN @SubsectionReference_Clear = 1 THEN NULL ELSE ISNULL(@SubsectionReference, [SubsectionReference]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwAppealStageStatutes] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwAppealStageStatutes]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealStageStatute] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the AppealStageStatute table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateAppealStageStatute]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateAppealStageStatute];
GO
CREATE TRIGGER [indiana_tax].trgUpdateAppealStageStatute
ON [indiana_tax].[AppealStageStatute]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealStageStatute]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[AppealStageStatute] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Appeal Stage Statutes */

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealStageStatute] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Appeal Stage Statutes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Stage Statutes
-- Item: spDeleteAppealStageStatute
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR AppealStageStatute
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteAppealStageStatute]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteAppealStageStatute];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteAppealStageStatute]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[AppealStageStatute]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteAppealStageStatute] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Appeal Stage Statutes */

GRANT EXECUTE ON [indiana_tax].[spDeleteAppealStageStatute] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for County Assessor Records */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: vwCountyAssessorRecords
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      County Assessor Records
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  CountyAssessorRecord
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwCountyAssessorRecords]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwCountyAssessorRecords];
GO

CREATE VIEW [indiana_tax].[vwCountyAssessorRecords]
AS
SELECT
    c.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    indianataxSourceRegistry_SourceRegistryID.[Name] AS [SourceRegistry]
FROM
    [indiana_tax].[CountyAssessorRecord] AS c
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [c].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[SourceRegistry] AS indianataxSourceRegistry_SourceRegistryID
  ON
    [c].[SourceRegistryID] = indianataxSourceRegistry_SourceRegistryID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwCountyAssessorRecords] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for County Assessor Records */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: Permissions for vwCountyAssessorRecords
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwCountyAssessorRecords] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for County Assessor Records */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: spCreateCountyAssessorRecord
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR CountyAssessorRecord
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateCountyAssessorRecord]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateCountyAssessorRecord];
GO

CREATE PROCEDURE [indiana_tax].[spCreateCountyAssessorRecord]
    @ID uniqueidentifier = NULL,
    @ParcelID uniqueidentifier,
    @CountyNumber smallint,
    @OwnerName_Clear bit = 0,
    @OwnerName nvarchar(500) = NULL,
    @OwnerAddress_Clear bit = 0,
    @OwnerAddress nvarchar(200) = NULL,
    @OwnerCity_Clear bit = 0,
    @OwnerCity nvarchar(100) = NULL,
    @OwnerState_Clear bit = 0,
    @OwnerState nvarchar(10) = NULL,
    @OwnerZip_Clear bit = 0,
    @OwnerZip nvarchar(20) = NULL,
    @PropertyClass_Clear bit = 0,
    @PropertyClass nvarchar(32) = NULL,
    @PropertySubClassDescription_Clear bit = 0,
    @PropertySubClassDescription nvarchar(64) = NULL,
    @AssessedLandAV_Clear bit = 0,
    @AssessedLandAV decimal(14, 2) = NULL,
    @AssessedImprovementAV_Clear bit = 0,
    @AssessedImprovementAV decimal(14, 2) = NULL,
    @AssessedTotalAV_Clear bit = 0,
    @AssessedTotalAV decimal(14, 2) = NULL,
    @CountyParcelID_Clear bit = 0,
    @CountyParcelID nvarchar(50) = NULL,
    @Neighborhood_Clear bit = 0,
    @Neighborhood nvarchar(32) = NULL,
    @TaxDistrictID_Clear bit = 0,
    @TaxDistrictID nvarchar(5) = NULL,
    @LegalDescription_Clear bit = 0,
    @LegalDescription nvarchar(1500) = NULL,
    @Acreage_Clear bit = 0,
    @Acreage nvarchar(10) = NULL,
    @EstimatedSqFt_Clear bit = 0,
    @EstimatedSqFt int = NULL,
    @Status_Clear bit = 0,
    @Status nvarchar(8) = NULL,
    @SourceModDate_Clear bit = 0,
    @SourceModDate datetimeoffset = NULL,
    @RetrievedAt datetimeoffset = NULL,
    @SourceRegistryID_Clear bit = 0,
    @SourceRegistryID uniqueidentifier = NULL,
    @YearBuilt_Clear bit = 0,
    @YearBuilt smallint = NULL,
    @LastAssessmentChangeDate_Clear bit = 0,
    @LastAssessmentChangeDate date = NULL,
    @TaxYear_Clear bit = 0,
    @TaxYear smallint = NULL,
    @GrossAssessment_Clear bit = 0,
    @GrossAssessment decimal(14, 2) = NULL,
    @DeductionsExemptionsTotal_Clear bit = 0,
    @DeductionsExemptionsTotal decimal(14, 2) = NULL,
    @NetAssessment_Clear bit = 0,
    @NetAssessment decimal(14, 2) = NULL,
    @TaxRate_Clear bit = 0,
    @TaxRate decimal(9, 6) = NULL,
    @NetAnnualTax_Clear bit = 0,
    @NetAnnualTax decimal(14, 2) = NULL,
    @CurrentTaxDue_Clear bit = 0,
    @CurrentTaxDue decimal(14, 2) = NULL,
    @DeedType_Clear bit = 0,
    @DeedType nvarchar(50) = NULL,
    @DeedDate_Clear bit = 0,
    @DeedDate date = NULL,
    @FileDate_Clear bit = 0,
    @FileDate date = NULL,
    @ReportRetrievedAt_Clear bit = 0,
    @ReportRetrievedAt datetimeoffset = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[CountyAssessorRecord]
            (
                [ID],
                [ParcelID],
                [CountyNumber],
                [OwnerName],
                [OwnerAddress],
                [OwnerCity],
                [OwnerState],
                [OwnerZip],
                [PropertyClass],
                [PropertySubClassDescription],
                [AssessedLandAV],
                [AssessedImprovementAV],
                [AssessedTotalAV],
                [CountyParcelID],
                [Neighborhood],
                [TaxDistrictID],
                [LegalDescription],
                [Acreage],
                [EstimatedSqFt],
                [Status],
                [SourceModDate],
                [RetrievedAt],
                [SourceRegistryID],
                [YearBuilt],
                [LastAssessmentChangeDate],
                [TaxYear],
                [GrossAssessment],
                [DeductionsExemptionsTotal],
                [NetAssessment],
                [TaxRate],
                [NetAnnualTax],
                [CurrentTaxDue],
                [DeedType],
                [DeedDate],
                [FileDate],
                [ReportRetrievedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ParcelID,
                @CountyNumber,
                CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, NULL) END,
                CASE WHEN @OwnerAddress_Clear = 1 THEN NULL ELSE ISNULL(@OwnerAddress, NULL) END,
                CASE WHEN @OwnerCity_Clear = 1 THEN NULL ELSE ISNULL(@OwnerCity, NULL) END,
                CASE WHEN @OwnerState_Clear = 1 THEN NULL ELSE ISNULL(@OwnerState, NULL) END,
                CASE WHEN @OwnerZip_Clear = 1 THEN NULL ELSE ISNULL(@OwnerZip, NULL) END,
                CASE WHEN @PropertyClass_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClass, NULL) END,
                CASE WHEN @PropertySubClassDescription_Clear = 1 THEN NULL ELSE ISNULL(@PropertySubClassDescription, NULL) END,
                CASE WHEN @AssessedLandAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedLandAV, NULL) END,
                CASE WHEN @AssessedImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedImprovementAV, NULL) END,
                CASE WHEN @AssessedTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedTotalAV, NULL) END,
                CASE WHEN @CountyParcelID_Clear = 1 THEN NULL ELSE ISNULL(@CountyParcelID, NULL) END,
                CASE WHEN @Neighborhood_Clear = 1 THEN NULL ELSE ISNULL(@Neighborhood, NULL) END,
                CASE WHEN @TaxDistrictID_Clear = 1 THEN NULL ELSE ISNULL(@TaxDistrictID, NULL) END,
                CASE WHEN @LegalDescription_Clear = 1 THEN NULL ELSE ISNULL(@LegalDescription, NULL) END,
                CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, NULL) END,
                CASE WHEN @EstimatedSqFt_Clear = 1 THEN NULL ELSE ISNULL(@EstimatedSqFt, NULL) END,
                CASE WHEN @Status_Clear = 1 THEN NULL ELSE ISNULL(@Status, NULL) END,
                CASE WHEN @SourceModDate_Clear = 1 THEN NULL ELSE ISNULL(@SourceModDate, NULL) END,
                ISNULL(@RetrievedAt, sysdatetimeoffset()),
                CASE WHEN @SourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@SourceRegistryID, NULL) END,
                CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, NULL) END,
                CASE WHEN @LastAssessmentChangeDate_Clear = 1 THEN NULL ELSE ISNULL(@LastAssessmentChangeDate, NULL) END,
                CASE WHEN @TaxYear_Clear = 1 THEN NULL ELSE ISNULL(@TaxYear, NULL) END,
                CASE WHEN @GrossAssessment_Clear = 1 THEN NULL ELSE ISNULL(@GrossAssessment, NULL) END,
                CASE WHEN @DeductionsExemptionsTotal_Clear = 1 THEN NULL ELSE ISNULL(@DeductionsExemptionsTotal, NULL) END,
                CASE WHEN @NetAssessment_Clear = 1 THEN NULL ELSE ISNULL(@NetAssessment, NULL) END,
                CASE WHEN @TaxRate_Clear = 1 THEN NULL ELSE ISNULL(@TaxRate, NULL) END,
                CASE WHEN @NetAnnualTax_Clear = 1 THEN NULL ELSE ISNULL(@NetAnnualTax, NULL) END,
                CASE WHEN @CurrentTaxDue_Clear = 1 THEN NULL ELSE ISNULL(@CurrentTaxDue, NULL) END,
                CASE WHEN @DeedType_Clear = 1 THEN NULL ELSE ISNULL(@DeedType, NULL) END,
                CASE WHEN @DeedDate_Clear = 1 THEN NULL ELSE ISNULL(@DeedDate, NULL) END,
                CASE WHEN @FileDate_Clear = 1 THEN NULL ELSE ISNULL(@FileDate, NULL) END,
                CASE WHEN @ReportRetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@ReportRetrievedAt, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[CountyAssessorRecord]
            (
                [ParcelID],
                [CountyNumber],
                [OwnerName],
                [OwnerAddress],
                [OwnerCity],
                [OwnerState],
                [OwnerZip],
                [PropertyClass],
                [PropertySubClassDescription],
                [AssessedLandAV],
                [AssessedImprovementAV],
                [AssessedTotalAV],
                [CountyParcelID],
                [Neighborhood],
                [TaxDistrictID],
                [LegalDescription],
                [Acreage],
                [EstimatedSqFt],
                [Status],
                [SourceModDate],
                [RetrievedAt],
                [SourceRegistryID],
                [YearBuilt],
                [LastAssessmentChangeDate],
                [TaxYear],
                [GrossAssessment],
                [DeductionsExemptionsTotal],
                [NetAssessment],
                [TaxRate],
                [NetAnnualTax],
                [CurrentTaxDue],
                [DeedType],
                [DeedDate],
                [FileDate],
                [ReportRetrievedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                @CountyNumber,
                CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, NULL) END,
                CASE WHEN @OwnerAddress_Clear = 1 THEN NULL ELSE ISNULL(@OwnerAddress, NULL) END,
                CASE WHEN @OwnerCity_Clear = 1 THEN NULL ELSE ISNULL(@OwnerCity, NULL) END,
                CASE WHEN @OwnerState_Clear = 1 THEN NULL ELSE ISNULL(@OwnerState, NULL) END,
                CASE WHEN @OwnerZip_Clear = 1 THEN NULL ELSE ISNULL(@OwnerZip, NULL) END,
                CASE WHEN @PropertyClass_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClass, NULL) END,
                CASE WHEN @PropertySubClassDescription_Clear = 1 THEN NULL ELSE ISNULL(@PropertySubClassDescription, NULL) END,
                CASE WHEN @AssessedLandAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedLandAV, NULL) END,
                CASE WHEN @AssessedImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedImprovementAV, NULL) END,
                CASE WHEN @AssessedTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedTotalAV, NULL) END,
                CASE WHEN @CountyParcelID_Clear = 1 THEN NULL ELSE ISNULL(@CountyParcelID, NULL) END,
                CASE WHEN @Neighborhood_Clear = 1 THEN NULL ELSE ISNULL(@Neighborhood, NULL) END,
                CASE WHEN @TaxDistrictID_Clear = 1 THEN NULL ELSE ISNULL(@TaxDistrictID, NULL) END,
                CASE WHEN @LegalDescription_Clear = 1 THEN NULL ELSE ISNULL(@LegalDescription, NULL) END,
                CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, NULL) END,
                CASE WHEN @EstimatedSqFt_Clear = 1 THEN NULL ELSE ISNULL(@EstimatedSqFt, NULL) END,
                CASE WHEN @Status_Clear = 1 THEN NULL ELSE ISNULL(@Status, NULL) END,
                CASE WHEN @SourceModDate_Clear = 1 THEN NULL ELSE ISNULL(@SourceModDate, NULL) END,
                ISNULL(@RetrievedAt, sysdatetimeoffset()),
                CASE WHEN @SourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@SourceRegistryID, NULL) END,
                CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, NULL) END,
                CASE WHEN @LastAssessmentChangeDate_Clear = 1 THEN NULL ELSE ISNULL(@LastAssessmentChangeDate, NULL) END,
                CASE WHEN @TaxYear_Clear = 1 THEN NULL ELSE ISNULL(@TaxYear, NULL) END,
                CASE WHEN @GrossAssessment_Clear = 1 THEN NULL ELSE ISNULL(@GrossAssessment, NULL) END,
                CASE WHEN @DeductionsExemptionsTotal_Clear = 1 THEN NULL ELSE ISNULL(@DeductionsExemptionsTotal, NULL) END,
                CASE WHEN @NetAssessment_Clear = 1 THEN NULL ELSE ISNULL(@NetAssessment, NULL) END,
                CASE WHEN @TaxRate_Clear = 1 THEN NULL ELSE ISNULL(@TaxRate, NULL) END,
                CASE WHEN @NetAnnualTax_Clear = 1 THEN NULL ELSE ISNULL(@NetAnnualTax, NULL) END,
                CASE WHEN @CurrentTaxDue_Clear = 1 THEN NULL ELSE ISNULL(@CurrentTaxDue, NULL) END,
                CASE WHEN @DeedType_Clear = 1 THEN NULL ELSE ISNULL(@DeedType, NULL) END,
                CASE WHEN @DeedDate_Clear = 1 THEN NULL ELSE ISNULL(@DeedDate, NULL) END,
                CASE WHEN @FileDate_Clear = 1 THEN NULL ELSE ISNULL(@FileDate, NULL) END,
                CASE WHEN @ReportRetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@ReportRetrievedAt, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwCountyAssessorRecords] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for County Assessor Records */

GRANT EXECUTE ON [indiana_tax].[spCreateCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for County Assessor Records */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: spUpdateCountyAssessorRecord
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR CountyAssessorRecord
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateCountyAssessorRecord]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateCountyAssessorRecord];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateCountyAssessorRecord]
    @ID uniqueidentifier,
    @ParcelID uniqueidentifier = NULL,
    @CountyNumber smallint = NULL,
    @OwnerName_Clear bit = 0,
    @OwnerName nvarchar(500) = NULL,
    @OwnerAddress_Clear bit = 0,
    @OwnerAddress nvarchar(200) = NULL,
    @OwnerCity_Clear bit = 0,
    @OwnerCity nvarchar(100) = NULL,
    @OwnerState_Clear bit = 0,
    @OwnerState nvarchar(10) = NULL,
    @OwnerZip_Clear bit = 0,
    @OwnerZip nvarchar(20) = NULL,
    @PropertyClass_Clear bit = 0,
    @PropertyClass nvarchar(32) = NULL,
    @PropertySubClassDescription_Clear bit = 0,
    @PropertySubClassDescription nvarchar(64) = NULL,
    @AssessedLandAV_Clear bit = 0,
    @AssessedLandAV decimal(14, 2) = NULL,
    @AssessedImprovementAV_Clear bit = 0,
    @AssessedImprovementAV decimal(14, 2) = NULL,
    @AssessedTotalAV_Clear bit = 0,
    @AssessedTotalAV decimal(14, 2) = NULL,
    @CountyParcelID_Clear bit = 0,
    @CountyParcelID nvarchar(50) = NULL,
    @Neighborhood_Clear bit = 0,
    @Neighborhood nvarchar(32) = NULL,
    @TaxDistrictID_Clear bit = 0,
    @TaxDistrictID nvarchar(5) = NULL,
    @LegalDescription_Clear bit = 0,
    @LegalDescription nvarchar(1500) = NULL,
    @Acreage_Clear bit = 0,
    @Acreage nvarchar(10) = NULL,
    @EstimatedSqFt_Clear bit = 0,
    @EstimatedSqFt int = NULL,
    @Status_Clear bit = 0,
    @Status nvarchar(8) = NULL,
    @SourceModDate_Clear bit = 0,
    @SourceModDate datetimeoffset = NULL,
    @RetrievedAt datetimeoffset = NULL,
    @SourceRegistryID_Clear bit = 0,
    @SourceRegistryID uniqueidentifier = NULL,
    @YearBuilt_Clear bit = 0,
    @YearBuilt smallint = NULL,
    @LastAssessmentChangeDate_Clear bit = 0,
    @LastAssessmentChangeDate date = NULL,
    @TaxYear_Clear bit = 0,
    @TaxYear smallint = NULL,
    @GrossAssessment_Clear bit = 0,
    @GrossAssessment decimal(14, 2) = NULL,
    @DeductionsExemptionsTotal_Clear bit = 0,
    @DeductionsExemptionsTotal decimal(14, 2) = NULL,
    @NetAssessment_Clear bit = 0,
    @NetAssessment decimal(14, 2) = NULL,
    @TaxRate_Clear bit = 0,
    @TaxRate decimal(9, 6) = NULL,
    @NetAnnualTax_Clear bit = 0,
    @NetAnnualTax decimal(14, 2) = NULL,
    @CurrentTaxDue_Clear bit = 0,
    @CurrentTaxDue decimal(14, 2) = NULL,
    @DeedType_Clear bit = 0,
    @DeedType nvarchar(50) = NULL,
    @DeedDate_Clear bit = 0,
    @DeedDate date = NULL,
    @FileDate_Clear bit = 0,
    @FileDate date = NULL,
    @ReportRetrievedAt_Clear bit = 0,
    @ReportRetrievedAt datetimeoffset = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CountyAssessorRecord]
    SET
        [ParcelID] = ISNULL(@ParcelID, [ParcelID]),
        [CountyNumber] = ISNULL(@CountyNumber, [CountyNumber]),
        [OwnerName] = CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, [OwnerName]) END,
        [OwnerAddress] = CASE WHEN @OwnerAddress_Clear = 1 THEN NULL ELSE ISNULL(@OwnerAddress, [OwnerAddress]) END,
        [OwnerCity] = CASE WHEN @OwnerCity_Clear = 1 THEN NULL ELSE ISNULL(@OwnerCity, [OwnerCity]) END,
        [OwnerState] = CASE WHEN @OwnerState_Clear = 1 THEN NULL ELSE ISNULL(@OwnerState, [OwnerState]) END,
        [OwnerZip] = CASE WHEN @OwnerZip_Clear = 1 THEN NULL ELSE ISNULL(@OwnerZip, [OwnerZip]) END,
        [PropertyClass] = CASE WHEN @PropertyClass_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClass, [PropertyClass]) END,
        [PropertySubClassDescription] = CASE WHEN @PropertySubClassDescription_Clear = 1 THEN NULL ELSE ISNULL(@PropertySubClassDescription, [PropertySubClassDescription]) END,
        [AssessedLandAV] = CASE WHEN @AssessedLandAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedLandAV, [AssessedLandAV]) END,
        [AssessedImprovementAV] = CASE WHEN @AssessedImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedImprovementAV, [AssessedImprovementAV]) END,
        [AssessedTotalAV] = CASE WHEN @AssessedTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedTotalAV, [AssessedTotalAV]) END,
        [CountyParcelID] = CASE WHEN @CountyParcelID_Clear = 1 THEN NULL ELSE ISNULL(@CountyParcelID, [CountyParcelID]) END,
        [Neighborhood] = CASE WHEN @Neighborhood_Clear = 1 THEN NULL ELSE ISNULL(@Neighborhood, [Neighborhood]) END,
        [TaxDistrictID] = CASE WHEN @TaxDistrictID_Clear = 1 THEN NULL ELSE ISNULL(@TaxDistrictID, [TaxDistrictID]) END,
        [LegalDescription] = CASE WHEN @LegalDescription_Clear = 1 THEN NULL ELSE ISNULL(@LegalDescription, [LegalDescription]) END,
        [Acreage] = CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, [Acreage]) END,
        [EstimatedSqFt] = CASE WHEN @EstimatedSqFt_Clear = 1 THEN NULL ELSE ISNULL(@EstimatedSqFt, [EstimatedSqFt]) END,
        [Status] = CASE WHEN @Status_Clear = 1 THEN NULL ELSE ISNULL(@Status, [Status]) END,
        [SourceModDate] = CASE WHEN @SourceModDate_Clear = 1 THEN NULL ELSE ISNULL(@SourceModDate, [SourceModDate]) END,
        [RetrievedAt] = ISNULL(@RetrievedAt, [RetrievedAt]),
        [SourceRegistryID] = CASE WHEN @SourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@SourceRegistryID, [SourceRegistryID]) END,
        [YearBuilt] = CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, [YearBuilt]) END,
        [LastAssessmentChangeDate] = CASE WHEN @LastAssessmentChangeDate_Clear = 1 THEN NULL ELSE ISNULL(@LastAssessmentChangeDate, [LastAssessmentChangeDate]) END,
        [TaxYear] = CASE WHEN @TaxYear_Clear = 1 THEN NULL ELSE ISNULL(@TaxYear, [TaxYear]) END,
        [GrossAssessment] = CASE WHEN @GrossAssessment_Clear = 1 THEN NULL ELSE ISNULL(@GrossAssessment, [GrossAssessment]) END,
        [DeductionsExemptionsTotal] = CASE WHEN @DeductionsExemptionsTotal_Clear = 1 THEN NULL ELSE ISNULL(@DeductionsExemptionsTotal, [DeductionsExemptionsTotal]) END,
        [NetAssessment] = CASE WHEN @NetAssessment_Clear = 1 THEN NULL ELSE ISNULL(@NetAssessment, [NetAssessment]) END,
        [TaxRate] = CASE WHEN @TaxRate_Clear = 1 THEN NULL ELSE ISNULL(@TaxRate, [TaxRate]) END,
        [NetAnnualTax] = CASE WHEN @NetAnnualTax_Clear = 1 THEN NULL ELSE ISNULL(@NetAnnualTax, [NetAnnualTax]) END,
        [CurrentTaxDue] = CASE WHEN @CurrentTaxDue_Clear = 1 THEN NULL ELSE ISNULL(@CurrentTaxDue, [CurrentTaxDue]) END,
        [DeedType] = CASE WHEN @DeedType_Clear = 1 THEN NULL ELSE ISNULL(@DeedType, [DeedType]) END,
        [DeedDate] = CASE WHEN @DeedDate_Clear = 1 THEN NULL ELSE ISNULL(@DeedDate, [DeedDate]) END,
        [FileDate] = CASE WHEN @FileDate_Clear = 1 THEN NULL ELSE ISNULL(@FileDate, [FileDate]) END,
        [ReportRetrievedAt] = CASE WHEN @ReportRetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@ReportRetrievedAt, [ReportRetrievedAt]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwCountyAssessorRecords] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwCountyAssessorRecords]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the CountyAssessorRecord table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateCountyAssessorRecord]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateCountyAssessorRecord];
GO
CREATE TRIGGER [indiana_tax].trgUpdateCountyAssessorRecord
ON [indiana_tax].[CountyAssessorRecord]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CountyAssessorRecord]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[CountyAssessorRecord] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for County Assessor Records */

GRANT EXECUTE ON [indiana_tax].[spUpdateCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for County Assessor Records */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: spDeleteCountyAssessorRecord
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR CountyAssessorRecord
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteCountyAssessorRecord]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteCountyAssessorRecord];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteCountyAssessorRecord]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[CountyAssessorRecord]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for County Assessor Records */

GRANT EXECUTE ON [indiana_tax].[spDeleteCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration];

/* Index for Foreign Keys for CountyAssessorSaleHistory */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Sale Histories
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key CountyAssessorRecordID in table CountyAssessorSaleHistory
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CountyAssessorSaleHistory_CountyAssessorRecordID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CountyAssessorSaleHistory]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CountyAssessorSaleHistory_CountyAssessorRecordID ON [indiana_tax].[CountyAssessorSaleHistory] ([CountyAssessorRecordID]);

/* Base View SQL for County Assessor Sale Histories */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Sale Histories
-- Item: vwCountyAssessorSaleHistories
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      County Assessor Sale Histories
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  CountyAssessorSaleHistory
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwCountyAssessorSaleHistories]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwCountyAssessorSaleHistories];
GO

CREATE VIEW [indiana_tax].[vwCountyAssessorSaleHistories]
AS
SELECT
    c.*
FROM
    [indiana_tax].[CountyAssessorSaleHistory] AS c
GO
GRANT SELECT ON [indiana_tax].[vwCountyAssessorSaleHistories] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for County Assessor Sale Histories */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Sale Histories
-- Item: Permissions for vwCountyAssessorSaleHistories
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwCountyAssessorSaleHistories] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for County Assessor Sale Histories */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Sale Histories
-- Item: spCreateCountyAssessorSaleHistory
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR CountyAssessorSaleHistory
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateCountyAssessorSaleHistory]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateCountyAssessorSaleHistory];
GO

CREATE PROCEDURE [indiana_tax].[spCreateCountyAssessorSaleHistory]
    @ID uniqueidentifier = NULL,
    @CountyAssessorRecordID uniqueidentifier,
    @SaleDate_Clear bit = 0,
    @SaleDate date = NULL,
    @GrantorName_Clear bit = 0,
    @GrantorName nvarchar(300) = NULL,
    @IsValidSale_Clear bit = 0,
    @IsValidSale bit = NULL,
    @SaleAmount_Clear bit = 0,
    @SaleAmount decimal(14, 2) = NULL,
    @SaleType_Clear bit = 0,
    @SaleType nvarchar(50) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[CountyAssessorSaleHistory]
            (
                [ID],
                [CountyAssessorRecordID],
                [SaleDate],
                [GrantorName],
                [IsValidSale],
                [SaleAmount],
                [SaleType]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @CountyAssessorRecordID,
                CASE WHEN @SaleDate_Clear = 1 THEN NULL ELSE ISNULL(@SaleDate, NULL) END,
                CASE WHEN @GrantorName_Clear = 1 THEN NULL ELSE ISNULL(@GrantorName, NULL) END,
                CASE WHEN @IsValidSale_Clear = 1 THEN NULL ELSE ISNULL(@IsValidSale, NULL) END,
                CASE WHEN @SaleAmount_Clear = 1 THEN NULL ELSE ISNULL(@SaleAmount, NULL) END,
                CASE WHEN @SaleType_Clear = 1 THEN NULL ELSE ISNULL(@SaleType, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[CountyAssessorSaleHistory]
            (
                [CountyAssessorRecordID],
                [SaleDate],
                [GrantorName],
                [IsValidSale],
                [SaleAmount],
                [SaleType]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @CountyAssessorRecordID,
                CASE WHEN @SaleDate_Clear = 1 THEN NULL ELSE ISNULL(@SaleDate, NULL) END,
                CASE WHEN @GrantorName_Clear = 1 THEN NULL ELSE ISNULL(@GrantorName, NULL) END,
                CASE WHEN @IsValidSale_Clear = 1 THEN NULL ELSE ISNULL(@IsValidSale, NULL) END,
                CASE WHEN @SaleAmount_Clear = 1 THEN NULL ELSE ISNULL(@SaleAmount, NULL) END,
                CASE WHEN @SaleType_Clear = 1 THEN NULL ELSE ISNULL(@SaleType, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwCountyAssessorSaleHistories] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateCountyAssessorSaleHistory] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for County Assessor Sale Histories */

GRANT EXECUTE ON [indiana_tax].[spCreateCountyAssessorSaleHistory] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for County Assessor Sale Histories */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Sale Histories
-- Item: spUpdateCountyAssessorSaleHistory
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR CountyAssessorSaleHistory
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateCountyAssessorSaleHistory]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateCountyAssessorSaleHistory];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateCountyAssessorSaleHistory]
    @ID uniqueidentifier,
    @CountyAssessorRecordID uniqueidentifier = NULL,
    @SaleDate_Clear bit = 0,
    @SaleDate date = NULL,
    @GrantorName_Clear bit = 0,
    @GrantorName nvarchar(300) = NULL,
    @IsValidSale_Clear bit = 0,
    @IsValidSale bit = NULL,
    @SaleAmount_Clear bit = 0,
    @SaleAmount decimal(14, 2) = NULL,
    @SaleType_Clear bit = 0,
    @SaleType nvarchar(50) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CountyAssessorSaleHistory]
    SET
        [CountyAssessorRecordID] = ISNULL(@CountyAssessorRecordID, [CountyAssessorRecordID]),
        [SaleDate] = CASE WHEN @SaleDate_Clear = 1 THEN NULL ELSE ISNULL(@SaleDate, [SaleDate]) END,
        [GrantorName] = CASE WHEN @GrantorName_Clear = 1 THEN NULL ELSE ISNULL(@GrantorName, [GrantorName]) END,
        [IsValidSale] = CASE WHEN @IsValidSale_Clear = 1 THEN NULL ELSE ISNULL(@IsValidSale, [IsValidSale]) END,
        [SaleAmount] = CASE WHEN @SaleAmount_Clear = 1 THEN NULL ELSE ISNULL(@SaleAmount, [SaleAmount]) END,
        [SaleType] = CASE WHEN @SaleType_Clear = 1 THEN NULL ELSE ISNULL(@SaleType, [SaleType]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwCountyAssessorSaleHistories] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwCountyAssessorSaleHistories]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateCountyAssessorSaleHistory] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the CountyAssessorSaleHistory table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateCountyAssessorSaleHistory]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateCountyAssessorSaleHistory];
GO
CREATE TRIGGER [indiana_tax].trgUpdateCountyAssessorSaleHistory
ON [indiana_tax].[CountyAssessorSaleHistory]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CountyAssessorSaleHistory]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[CountyAssessorSaleHistory] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for County Assessor Sale Histories */

GRANT EXECUTE ON [indiana_tax].[spUpdateCountyAssessorSaleHistory] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for County Assessor Sale Histories */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Sale Histories
-- Item: spDeleteCountyAssessorSaleHistory
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR CountyAssessorSaleHistory
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteCountyAssessorSaleHistory]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteCountyAssessorSaleHistory];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteCountyAssessorSaleHistory]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[CountyAssessorSaleHistory]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteCountyAssessorSaleHistory] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for County Assessor Sale Histories */

GRANT EXECUTE ON [indiana_tax].[spDeleteCountyAssessorSaleHistory] TO [cdp_Developer], [cdp_Integration];

/* Index for Foreign Keys for PTABOAAppeal */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeals
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table PTABOAAppeal
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_PTABOAAppeal_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[PTABOAAppeal]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_PTABOAAppeal_ParcelID ON [indiana_tax].[PTABOAAppeal] ([ParcelID]);

-- Index for foreign key SourceDocumentID in table PTABOAAppeal
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_PTABOAAppeal_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[PTABOAAppeal]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_PTABOAAppeal_SourceDocumentID ON [indiana_tax].[PTABOAAppeal] ([SourceDocumentID]);

/* Base View SQL for PTABOA Appeals */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeals
-- Item: vwPTABOAAppeals
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      PTABOA Appeals
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  PTABOAAppeal
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwPTABOAAppeals]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwPTABOAAppeals];
GO

CREATE VIEW [indiana_tax].[vwPTABOAAppeals]
AS
SELECT
    p.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel]
FROM
    [indiana_tax].[PTABOAAppeal] AS p
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [p].[ParcelID] = indianataxParcel_ParcelID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwPTABOAAppeals] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for PTABOA Appeals */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeals
-- Item: Permissions for vwPTABOAAppeals
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwPTABOAAppeals] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for PTABOA Appeals */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeals
-- Item: spCreatePTABOAAppeal
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR PTABOAAppeal
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreatePTABOAAppeal]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreatePTABOAAppeal];
GO

CREATE PROCEDURE [indiana_tax].[spCreatePTABOAAppeal]
    @ID uniqueidentifier = NULL,
    @ParcelID uniqueidentifier,
    @AssessmentYear_Clear bit = 0,
    @AssessmentYear smallint = NULL,
    @HearingDate_Clear bit = 0,
    @HearingDate date = NULL,
    @DecisionStatus_Clear bit = 0,
    @DecisionStatus nvarchar(50) = NULL,
    @Circumstances_Clear bit = 0,
    @Circumstances nvarchar(MAX) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[PTABOAAppeal]
            (
                [ID],
                [ParcelID],
                [AssessmentYear],
                [HearingDate],
                [DecisionStatus],
                [Circumstances],
                [SourceDocumentID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ParcelID,
                CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, NULL) END,
                CASE WHEN @HearingDate_Clear = 1 THEN NULL ELSE ISNULL(@HearingDate, NULL) END,
                CASE WHEN @DecisionStatus_Clear = 1 THEN NULL ELSE ISNULL(@DecisionStatus, NULL) END,
                CASE WHEN @Circumstances_Clear = 1 THEN NULL ELSE ISNULL(@Circumstances, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[PTABOAAppeal]
            (
                [ParcelID],
                [AssessmentYear],
                [HearingDate],
                [DecisionStatus],
                [Circumstances],
                [SourceDocumentID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, NULL) END,
                CASE WHEN @HearingDate_Clear = 1 THEN NULL ELSE ISNULL(@HearingDate, NULL) END,
                CASE WHEN @DecisionStatus_Clear = 1 THEN NULL ELSE ISNULL(@DecisionStatus, NULL) END,
                CASE WHEN @Circumstances_Clear = 1 THEN NULL ELSE ISNULL(@Circumstances, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwPTABOAAppeals] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreatePTABOAAppeal] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for PTABOA Appeals */

GRANT EXECUTE ON [indiana_tax].[spCreatePTABOAAppeal] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for PTABOA Appeals */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeals
-- Item: spUpdatePTABOAAppeal
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR PTABOAAppeal
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdatePTABOAAppeal]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdatePTABOAAppeal];
GO

CREATE PROCEDURE [indiana_tax].[spUpdatePTABOAAppeal]
    @ID uniqueidentifier,
    @ParcelID uniqueidentifier = NULL,
    @AssessmentYear_Clear bit = 0,
    @AssessmentYear smallint = NULL,
    @HearingDate_Clear bit = 0,
    @HearingDate date = NULL,
    @DecisionStatus_Clear bit = 0,
    @DecisionStatus nvarchar(50) = NULL,
    @Circumstances_Clear bit = 0,
    @Circumstances nvarchar(MAX) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[PTABOAAppeal]
    SET
        [ParcelID] = ISNULL(@ParcelID, [ParcelID]),
        [AssessmentYear] = CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, [AssessmentYear]) END,
        [HearingDate] = CASE WHEN @HearingDate_Clear = 1 THEN NULL ELSE ISNULL(@HearingDate, [HearingDate]) END,
        [DecisionStatus] = CASE WHEN @DecisionStatus_Clear = 1 THEN NULL ELSE ISNULL(@DecisionStatus, [DecisionStatus]) END,
        [Circumstances] = CASE WHEN @Circumstances_Clear = 1 THEN NULL ELSE ISNULL(@Circumstances, [Circumstances]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwPTABOAAppeals] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwPTABOAAppeals]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdatePTABOAAppeal] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the PTABOAAppeal table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdatePTABOAAppeal]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdatePTABOAAppeal];
GO
CREATE TRIGGER [indiana_tax].trgUpdatePTABOAAppeal
ON [indiana_tax].[PTABOAAppeal]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[PTABOAAppeal]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[PTABOAAppeal] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for PTABOA Appeals */

GRANT EXECUTE ON [indiana_tax].[spUpdatePTABOAAppeal] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for PTABOA Appeals */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeals
-- Item: spDeletePTABOAAppeal
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR PTABOAAppeal
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeletePTABOAAppeal]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeletePTABOAAppeal];
GO

CREATE PROCEDURE [indiana_tax].[spDeletePTABOAAppeal]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[PTABOAAppeal]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeletePTABOAAppeal] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for PTABOA Appeals */

GRANT EXECUTE ON [indiana_tax].[spDeletePTABOAAppeal] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9074b95f-478b-4607-a95a-6e0e5f471604' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'Parcel')) BEGIN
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
            '9074b95f-478b-4607-a95a-6e0e5f471604',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100077,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c75dbd1b-a825-4c94-b7c2-32ed88d88e88' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'SourceRegistry')) BEGIN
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
            'c75dbd1b-a825-4c94-b7c2-32ed88d88e88',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100078,
            'SourceRegistry',
            'Source Registry',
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
               WHERE ID = 'DD2A9CE2-C5E9-4C25-AB7D-F6D10B541D9A'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'C59515B7-83A0-4F82-AF13-6B53D0D45337'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'DD2A9CE2-C5E9-4C25-AB7D-F6D10B541D9A'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '6738FCE9-5227-41C6-86CC-9C19C900156D'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'DD388901-7AC6-4FB9-A60D-3115AD167FB5'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'F58E39CA-78FB-4033-8295-12ECFF87CB29'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'DD2A9CE2-C5E9-4C25-AB7D-F6D10B541D9A'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'F58E39CA-78FB-4033-8295-12ECFF87CB29'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'DD2A9CE2-C5E9-4C25-AB7D-F6D10B541D9A'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'F58E39CA-78FB-4033-8295-12ECFF87CB29'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '8E50BFE2-BB2C-46E3-B397-B58DD7100DF3'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '1A2DB095-143A-43DF-B4A6-A393F8433519'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'E2C7328B-A782-4BCF-85FE-26DF8A07D931'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '9F89642B-FB3E-4E18-967A-886B25BD41A8'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'E2C7328B-A782-4BCF-85FE-26DF8A07D931'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '9F89642B-FB3E-4E18-967A-886B25BD41A8'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '9F89642B-FB3E-4E18-967A-886B25BD41A8'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '8E50BFE2-BB2C-46E3-B397-B58DD7100DF3'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'E2C7328B-A782-4BCF-85FE-26DF8A07D931'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = '57AE271B-AF4B-4719-A650-D447A7E1BEA7'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '57AE271B-AF4B-4719-A650-D447A7E1BEA7'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '30E498DB-FA9C-4A2D-9DF8-7B64AA21AAB7'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'B6B555DF-07FE-4B07-A928-FE62A56A0DA9'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '53EDF39B-AC09-436A-8019-43453AE834AD'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'E2325162-DF08-46F5-B677-8C9188719C3C'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '57AE271B-AF4B-4719-A650-D447A7E1BEA7'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '30E498DB-FA9C-4A2D-9DF8-7B64AA21AAB7'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '53EDF39B-AC09-436A-8019-43453AE834AD'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'B27FE1DB-4312-4F0A-A3E3-A79F05939209'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '57AE271B-AF4B-4719-A650-D447A7E1BEA7'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '53EDF39B-AC09-436A-8019-43453AE834AD'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '30E498DB-FA9C-4A2D-9DF8-7B64AA21AAB7'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'B27FE1DB-4312-4F0A-A3E3-A79F05939209'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = 'AF0AF710-B52A-46C0-AF97-0D8484386C55'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'AF0AF710-B52A-46C0-AF97-0D8484386C55'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '6339E1EB-99A3-4E96-ACA2-A4B64B0CA277'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'D5A25F02-83DA-43F3-8E0F-079B1B5842A8'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '8C2AE2CA-3459-4107-A340-D6C8989D4FCF'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '7BFDFC96-C9D8-4F94-89A5-3F6C065B74BE'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'AF0AF710-B52A-46C0-AF97-0D8484386C55'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '6339E1EB-99A3-4E96-ACA2-A4B64B0CA277'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '7BFDFC96-C9D8-4F94-89A5-3F6C065B74BE'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = 'AF0AF710-B52A-46C0-AF97-0D8484386C55'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '6339E1EB-99A3-4E96-ACA2-A4B64B0CA277'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = '1A46666D-128B-4BC1-93E1-D6202CB98FB2'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '7E8E850B-72BF-4D60-8462-779002D508C8'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '1A46666D-128B-4BC1-93E1-D6202CB98FB2'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '25A302BE-7E20-4718-913F-97C217E3783C'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'BE4304E6-4F94-451D-A3D5-4E2FAD20253C'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '1328EFFB-2C80-4993-84EE-373FAB4C41A0'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '1A46666D-128B-4BC1-93E1-D6202CB98FB2'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '25A302BE-7E20-4718-913F-97C217E3783C'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '7E8E850B-72BF-4D60-8462-779002D508C8'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '1A46666D-128B-4BC1-93E1-D6202CB98FB2'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '25A302BE-7E20-4718-913F-97C217E3783C'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 9 fields */

-- UPDATE Entity Field Category Info County Assessor Sale Histories.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '93780E99-D427-4CB7-8EDF-6D86B7D59A32' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Sale Histories.CountyAssessorRecordID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Sale Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'County Assessor Record',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E7531735-FF8A-4EDE-8473-EEDC78757539' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Sale Histories.SaleDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Sale Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C59515B7-83A0-4F82-AF13-6B53D0D45337' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Sale Histories.GrantorName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Sale Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DD2A9CE2-C5E9-4C25-AB7D-F6D10B541D9A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Sale Histories.SaleType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Sale Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F58E39CA-78FB-4033-8295-12ECFF87CB29' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Sale Histories.SaleAmount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Sale Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DD388901-7AC6-4FB9-A60D-3115AD167FB5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Sale Histories.IsValidSale 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Sale Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Valid Sale',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6738FCE9-5227-41C6-86CC-9C19C900156D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Sale Histories.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CD03E485-DA74-4A61-99AA-9B63FEE59DC4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Sale Histories.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '08C9ECA2-E6EF-4ACB-BBE7-298258D8E8ED' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-file-invoice */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-file-invoice', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('4f8f5b5a-6e9f-47bc-a30f-f74fda1557f9', '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13', 'FieldCategoryInfo', '{"Sale Details":{"icon":"fa fa-handshake","description":"Property sale and transfer information including date, parties, type, and amount"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('fb4ec099-52b2-4b5a-9911-33bf7ec87fba', '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13', 'FieldCategoryIcons', '{"Sale Details":"fa fa-handshake","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '6EC9862B-F538-4E9E-9CB3-3C6A2C8C9A13';

/* Set categories for 10 fields */

-- UPDATE Entity Field Category Info PTABOA Appeals.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9C17574E-FEC3-4CE5-B836-C6CA713F662C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '639E7CA5-E3A4-42A0-854F-1D8C14B8B0D4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Reference',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9F89642B-FB3E-4E18-967A-886B25BD41A8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8E50BFE2-BB2C-46E3-B397-B58DD7100DF3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.HearingDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1A2DB095-143A-43DF-B4A6-A393F8433519' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.DecisionStatus 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E2C7328B-A782-4BCF-85FE-26DF8A07D931' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.Circumstances 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9883E952-0B69-45E0-8A04-64CBD74C5D28' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '52BE5110-B8CE-4AEE-A5BA-F9D12A12867E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '08E23A0F-C536-4EF9-891C-C2AD4E8A28EB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B410C024-812B-4B17-B876-1EE48AD40C09' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-gavel */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-gavel', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('b6daac78-8d38-4e5c-a35f-994e0d539499', 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', 'FieldCategoryInfo', '{"Appeal Identification":{"icon":"fa fa-file-contract","description":"Core identifiers linking the appeal to the parcel being appealed"},"Appeal Details":{"icon":"fa fa-gavel","description":"Appeal information including assessment year, hearing date, status, and supporting details"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('ccab23d6-fd4c-4d32-ada7-b9d1bc03638d', 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', 'FieldCategoryIcons', '{"Appeal Identification":"fa fa-file-contract","Appeal Details":"fa fa-gavel","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set categories for 14 fields */

-- UPDATE Entity Field Category Info Assessments.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0A314C29-9B09-4EB9-9E18-23B84233C466' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Assessments.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5F02DE23-CF10-4E19-8D6A-A82A9FAC4B31' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Assessments.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7E8E850B-72BF-4D60-8462-779002D508C8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Assessments.Source 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1A46666D-128B-4BC1-93E1-D6202CB98FB2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Assessments.PropertyClassCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = '25A302BE-7E20-4718-913F-97C217E3783C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Assessments.OriginalLandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Original Assessment Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Original Land Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FF2B4F02-C4D9-44AB-B760-D9F0E2256028' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Assessments.OriginalImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Original Assessment Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Original Improvement Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4B3199DE-B8D9-4FDE-A92E-619F2542B880' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Assessments.OriginalTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Original Assessment Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Original Total Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BE4304E6-4F94-451D-A3D5-4E2FAD20253C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Assessments.PTABOALandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'PTABOA Appeal Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'PTABOA Land Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1E289D9B-C584-444D-BD26-8BAAA6DDB48E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Assessments.PTABOAImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'PTABOA Appeal Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'PTABOA Improvement Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BC9AA655-7C40-4CD9-B7F5-97127A2D8BA1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Assessments.PTABOATotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'PTABOA Appeal Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'PTABOA Total Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1328EFFB-2C80-4993-84EE-373FAB4C41A0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Assessments.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Reference',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AF12952F-7B35-412C-9FE0-BAA520C32FB5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Assessments.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BA09727C-312C-44B6-828B-EA8ABA30FE4A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Assessments.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '268F4ED1-44F5-4028-91B4-A5A907C932D0' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-file-invoice */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-file-invoice', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '4AB7D5DF-8D95-4897-BC26-1FEA542669EF';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('ccafa51b-ec1a-4a91-ba73-856c51204906', '4AB7D5DF-8D95-4897-BC26-1FEA542669EF', 'FieldCategoryInfo', '{"Assessment Identification":{"icon":"fa fa-barcode","description":"Core assessment identifiers including parcel, year, source, and property classification"},"Original Assessment Values":{"icon":"fa fa-calculator","description":"Land, improvement, and total assessed values before any PTABOA appeal"},"PTABOA Appeal Values":{"icon":"fa fa-gavel","description":"Assessed values after Property Tax Assessment Board of Appeals determination"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('6e952f18-50d1-484e-92e6-e8b8c8b77330', '4AB7D5DF-8D95-4897-BC26-1FEA542669EF', 'FieldCategoryIcons', '{"Assessment Identification":"fa fa-barcode","Original Assessment Values":"fa fa-calculator","PTABOA Appeal Values":"fa fa-gavel","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set categories for 12 fields */

-- UPDATE Entity Field Category Info Board Decisions.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Case Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B2BFACA3-BB8E-4F71-8711-49CB7DC83582' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Board Decisions.CaseNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Case Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = 'AF0AF710-B52A-46C0-AF97-0D8484386C55' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Board Decisions.PetitionerName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Case Parties',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6339E1EB-99A3-4E96-ACA2-A4B64B0CA277' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Board Decisions.CountyNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Case Location',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D5A25F02-83DA-43F3-8E0F-079B1B5842A8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Board Decisions.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Case Subject',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '926BBC95-32B8-4AF8-9FB0-EDCEF4FFAC36' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Board Decisions.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Case Subject',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Reference',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8819BBE0-877E-4B8E-AB36-A49FC75D6D53' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Board Decisions.AssessmentYearsInvolved 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Case Subject',
   GeneratedFormSection = 'Category',
   DisplayName = 'Assessment Years',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DD099EBC-75D7-40D3-B85C-739F6676F8B0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Board Decisions.DecisionDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Decision Timeline',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8C2AE2CA-3459-4107-A340-D6C8989D4FCF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Board Decisions.Summary 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Decision Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7BFDFC96-C9D8-4F94-89A5-3F6C065B74BE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Board Decisions.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Decision Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DC4D828A-10D8-4E4E-B3A5-BE4CBC75560D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Board Decisions.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4EB47EE6-13D9-4802-89BB-8BAE6887AC80' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Board Decisions.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '02E5E609-8E33-4B90-A552-1EA9C7528647' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-gavel */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-gavel', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = 'DC7A676A-E173-4F7C-9C40-6C73FF567005';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('d3fb9707-fc32-48f0-8c28-76294f4a89d7', 'DC7A676A-E173-4F7C-9C40-6C73FF567005', 'FieldCategoryInfo', '{"Case Identification":{"icon":"fa fa-bookmark","description":"Unique identifiers for the IBTR case decision record"},"Case Parties":{"icon":"fa fa-user-tie","description":"Parties involved in the appeal, primarily the petitioner"},"Case Location":{"icon":"fa fa-map-marker-alt","description":"Geographic jurisdiction where the case originated"},"Case Subject":{"icon":"fa fa-home","description":"The property parcel and tax assessment years under appeal"},"Decision Timeline":{"icon":"fa fa-calendar","description":"Dates related to the IBTR decision process"},"Decision Details":{"icon":"fa fa-file-alt","description":"Summary of the decision outcome and source documentation"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('82ee3a75-0a79-4b8a-8195-41a08c9e4170', 'DC7A676A-E173-4F7C-9C40-6C73FF567005', 'FieldCategoryIcons', '{"Case Identification":"fa fa-bookmark","Case Parties":"fa fa-user-tie","Case Location":"fa fa-map-marker-alt","Case Subject":"fa fa-home","Decision Timeline":"fa fa-calendar","Decision Details":"fa fa-file-alt","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set categories for 40 fields */

-- UPDATE Entity Field Category Info County Assessor Records.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DD51C417-EBBC-487C-A05B-6D2C6D00700B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '194EF8B1-9C31-47EB-AD0A-2D3A0C37A263' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.CountyNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '23D122B6-FB91-40BC-8B0F-022A898F57A3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.CountyParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '53EDF39B-AC09-436A-8019-43453AE834AD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.SourceRegistryID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Registry',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F6CD79C7-FE9D-46B3-B8D4-9EFF39C23DF6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.OwnerName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Owner Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '57AE271B-AF4B-4719-A650-D447A7E1BEA7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.OwnerAddress 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Owner Information',
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoAddress',
   CodeType = NULL
WHERE 
   ID = '3BAC1919-5C39-4E29-9B2F-ED4FB1B880C2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.OwnerCity 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Owner Information',
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoCity',
   CodeType = NULL
WHERE 
   ID = '56690BB9-DACF-4A46-81AF-3AA95F283E06' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.OwnerState 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Owner Information',
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoStateProvince',
   CodeType = NULL
WHERE 
   ID = '50A1EECD-D0EA-4141-9742-26944141C4C7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.OwnerZip 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Owner Information',
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoPostalCode',
   CodeType = NULL
WHERE 
   ID = 'FD22DDBF-DF66-4925-B653-21657F8AE174' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.PropertyClass 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '30E498DB-FA9C-4A2D-9DF8-7B64AA21AAB7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.PropertySubClassDescription 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '53BDB1CC-5888-4353-8127-8B953D17BBA7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.Neighborhood 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B27FE1DB-4312-4F0A-A3E3-A79F05939209' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.LegalDescription 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '09B4786E-CE22-4BB6-8AC0-BA4DBB8C16A5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.Acreage 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '536593F3-F6A8-4D91-AAA6-A3FDF6052460' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.EstimatedSqFt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Estimated Square Feet',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F60AA594-B74D-4C6A-96F9-EED47A6E13E6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.YearBuilt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CFD0FAF2-441D-44BD-AFB2-26FAE9F95DAD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.TaxDistrictID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '93473612-8B46-4A54-996A-E263FFA61067' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.Status 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E2325162-DF08-46F5-B677-8C9188719C3C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.AssessedLandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Assessed Land Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '89666441-C26B-41FA-B11A-0DD8B7CC6534' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.AssessedImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Assessed Improvement Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8E4B39BF-CBDA-46A1-8313-3B63E405A7A5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.AssessedTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Assessed Total Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B6B555DF-07FE-4B07-A928-FE62A56A0DA9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.GrossAssessment 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Calculation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '26C65A1B-27DD-4652-B22A-3E32C6826249' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.DeductionsExemptionsTotal 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Calculation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Deductions & Exemptions Total',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A3A83D90-FC2E-4CC9-BAAB-13C17489C495' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.NetAssessment 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Calculation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '918D4BEA-B7F0-42C9-B64B-32DA83D2E136' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.TaxRate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Calculation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '10CBF6C8-92F0-451A-891D-37A31F5794B8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.NetAnnualTax 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Calculation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B0785BB5-BE9B-4548-976F-6E9B32F89225' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.CurrentTaxDue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Calculation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3215AAC4-A1AD-46F2-81A1-20FCFED3C15E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.TaxYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Calculation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9B8D25BA-912A-477A-9C64-13DA22293CDC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.DeedType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Deed Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '06D62BBF-5E86-4997-9141-86F5005B6049' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.DeedDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Deed Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B45FFEB3-CA05-4DFC-8939-9F38752C252D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.FileDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Deed Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8318AEC7-FEAE-4C04-8918-30CCC433D69F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.LastAssessmentChangeDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Timeline',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '78C0D405-E2F3-4B36-8B4C-06B1C2BFD865' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.SourceModDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Timeline',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Modified Date',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F2F8A630-5272-4053-8B7B-BD8C59EA2325' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.RetrievedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Timeline',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9CA4BD8D-7B48-463D-895C-F6EEB8A1165D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.ReportRetrievedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Timeline',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '75DAE713-17D4-4707-9201-2C8E4D6B6B18' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9074B95F-478B-4607-A95A-6E0E5F471604' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.SourceRegistry 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C75DBD1B-A825-4C94-B7C2-32ED88D88E88' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '348ACAEB-56DF-4662-808D-17E3E40EB851' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9BBB043A-91D5-4512-9FE9-79E6BAA3286D' AND AutoUpdateCategory = 1;

/* Set SupportsGeoCoding = true for County Assessor Records */

            UPDATE [${flyway:defaultSchema}].[Entity]
            SET [SupportsGeoCoding] = 1
            WHERE [ID] = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND [AutoUpdateSupportsGeoCoding] = 1;

/* Set entity icon to fa fa-map */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-map', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '43815D48-5A63-4FF9-BC25-232DBFB790FE';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('1826a736-81a1-4983-8525-4c6a71c0b48a', '43815D48-5A63-4FF9-BC25-232DBFB790FE', 'FieldCategoryInfo', '{"Parcel Identification":{"icon":"fa fa-id-card","description":"Identifiers linking this assessment record to the parcel and county source system"},"Owner Information":{"icon":"fa fa-user","description":"Property owner''s name and mailing address information"},"Property Details":{"icon":"fa fa-home","description":"Physical property characteristics including class, description, neighborhood, size, and status"},"Assessment Values":{"icon":"fa fa-dollar-sign","description":"Land, improvement, and total assessed values from the county''s current system"},"Tax Calculation":{"icon":"fa fa-calculator","description":"Tax year, assessments, deductions, rates, and amounts due for property taxation"},"Deed Information":{"icon":"fa fa-file-contract","description":"Most recent property transfer deed details including type, dates, and filing information"},"Assessment Timeline":{"icon":"fa fa-calendar","description":"Dates tracking when assessments changed and when data was retrieved from source systems"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit, entity references, and technical tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('af0fd1b8-fb76-4062-a26b-91afb20486fb', '43815D48-5A63-4FF9-BC25-232DBFB790FE', 'FieldCategoryIcons', '{"Parcel Identification":"fa fa-id-card","Owner Information":"fa fa-user","Property Details":"fa fa-home","Assessment Values":"fa fa-dollar-sign","Tax Calculation":"fa fa-calculator","Deed Information":"fa fa-file-contract","Assessment Timeline":"fa fa-calendar","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '43815D48-5A63-4FF9-BC25-232DBFB790FE';

/* Index for Foreign Keys for CountyAssessorRecord */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table CountyAssessorRecord
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CountyAssessorRecord_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CountyAssessorRecord]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CountyAssessorRecord_ParcelID ON [indiana_tax].[CountyAssessorRecord] ([ParcelID]);

-- Index for foreign key SourceRegistryID in table CountyAssessorRecord
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CountyAssessorRecord_SourceRegistryID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CountyAssessorRecord]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CountyAssessorRecord_SourceRegistryID ON [indiana_tax].[CountyAssessorRecord] ([SourceRegistryID]);

/* Base View SQL for County Assessor Records */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: vwCountyAssessorRecords
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      County Assessor Records
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  CountyAssessorRecord
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwCountyAssessorRecords]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwCountyAssessorRecords];
GO

CREATE VIEW [indiana_tax].[vwCountyAssessorRecords]
AS
SELECT
    c.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    indianataxSourceRegistry_SourceRegistryID.[Name] AS [SourceRegistry],
    ${flyway:defaultSchema}_rgc.[Latitude] AS [${flyway:defaultSchema}_Latitude],
    ${flyway:defaultSchema}_rgc.[Longitude] AS [${flyway:defaultSchema}_Longitude]
FROM
    [indiana_tax].[CountyAssessorRecord] AS c
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [c].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[SourceRegistry] AS indianataxSourceRegistry_SourceRegistryID
  ON
    [c].[SourceRegistryID] = indianataxSourceRegistry_SourceRegistryID.[ID]
LEFT OUTER JOIN
    [${flyway:defaultSchema}].[vwRecordGeoCodes] AS ${flyway:defaultSchema}_rgc
  ON
    ${flyway:defaultSchema}_rgc.[EntityID] = '43815D48-5A63-4FF9-BC25-232DBFB790FE'
    AND ${flyway:defaultSchema}_rgc.[RecordID] = CAST([c].[ID] AS NVARCHAR(450))
    AND ${flyway:defaultSchema}_rgc.[LocationType] = 'Primary'
GO
GRANT SELECT ON [indiana_tax].[vwCountyAssessorRecords] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for County Assessor Records */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: Permissions for vwCountyAssessorRecords
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwCountyAssessorRecords] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for County Assessor Records */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: spCreateCountyAssessorRecord
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR CountyAssessorRecord
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateCountyAssessorRecord]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateCountyAssessorRecord];
GO

CREATE PROCEDURE [indiana_tax].[spCreateCountyAssessorRecord]
    @ID uniqueidentifier = NULL,
    @ParcelID uniqueidentifier,
    @CountyNumber smallint,
    @OwnerName_Clear bit = 0,
    @OwnerName nvarchar(500) = NULL,
    @OwnerAddress_Clear bit = 0,
    @OwnerAddress nvarchar(200) = NULL,
    @OwnerCity_Clear bit = 0,
    @OwnerCity nvarchar(100) = NULL,
    @OwnerState_Clear bit = 0,
    @OwnerState nvarchar(10) = NULL,
    @OwnerZip_Clear bit = 0,
    @OwnerZip nvarchar(20) = NULL,
    @PropertyClass_Clear bit = 0,
    @PropertyClass nvarchar(32) = NULL,
    @PropertySubClassDescription_Clear bit = 0,
    @PropertySubClassDescription nvarchar(64) = NULL,
    @AssessedLandAV_Clear bit = 0,
    @AssessedLandAV decimal(14, 2) = NULL,
    @AssessedImprovementAV_Clear bit = 0,
    @AssessedImprovementAV decimal(14, 2) = NULL,
    @AssessedTotalAV_Clear bit = 0,
    @AssessedTotalAV decimal(14, 2) = NULL,
    @CountyParcelID_Clear bit = 0,
    @CountyParcelID nvarchar(50) = NULL,
    @Neighborhood_Clear bit = 0,
    @Neighborhood nvarchar(32) = NULL,
    @TaxDistrictID_Clear bit = 0,
    @TaxDistrictID nvarchar(5) = NULL,
    @LegalDescription_Clear bit = 0,
    @LegalDescription nvarchar(1500) = NULL,
    @Acreage_Clear bit = 0,
    @Acreage nvarchar(10) = NULL,
    @EstimatedSqFt_Clear bit = 0,
    @EstimatedSqFt int = NULL,
    @Status_Clear bit = 0,
    @Status nvarchar(8) = NULL,
    @SourceModDate_Clear bit = 0,
    @SourceModDate datetimeoffset = NULL,
    @RetrievedAt datetimeoffset = NULL,
    @SourceRegistryID_Clear bit = 0,
    @SourceRegistryID uniqueidentifier = NULL,
    @YearBuilt_Clear bit = 0,
    @YearBuilt smallint = NULL,
    @LastAssessmentChangeDate_Clear bit = 0,
    @LastAssessmentChangeDate date = NULL,
    @TaxYear_Clear bit = 0,
    @TaxYear smallint = NULL,
    @GrossAssessment_Clear bit = 0,
    @GrossAssessment decimal(14, 2) = NULL,
    @DeductionsExemptionsTotal_Clear bit = 0,
    @DeductionsExemptionsTotal decimal(14, 2) = NULL,
    @NetAssessment_Clear bit = 0,
    @NetAssessment decimal(14, 2) = NULL,
    @TaxRate_Clear bit = 0,
    @TaxRate decimal(9, 6) = NULL,
    @NetAnnualTax_Clear bit = 0,
    @NetAnnualTax decimal(14, 2) = NULL,
    @CurrentTaxDue_Clear bit = 0,
    @CurrentTaxDue decimal(14, 2) = NULL,
    @DeedType_Clear bit = 0,
    @DeedType nvarchar(50) = NULL,
    @DeedDate_Clear bit = 0,
    @DeedDate date = NULL,
    @FileDate_Clear bit = 0,
    @FileDate date = NULL,
    @ReportRetrievedAt_Clear bit = 0,
    @ReportRetrievedAt datetimeoffset = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[CountyAssessorRecord]
            (
                [ID],
                [ParcelID],
                [CountyNumber],
                [OwnerName],
                [OwnerAddress],
                [OwnerCity],
                [OwnerState],
                [OwnerZip],
                [PropertyClass],
                [PropertySubClassDescription],
                [AssessedLandAV],
                [AssessedImprovementAV],
                [AssessedTotalAV],
                [CountyParcelID],
                [Neighborhood],
                [TaxDistrictID],
                [LegalDescription],
                [Acreage],
                [EstimatedSqFt],
                [Status],
                [SourceModDate],
                [RetrievedAt],
                [SourceRegistryID],
                [YearBuilt],
                [LastAssessmentChangeDate],
                [TaxYear],
                [GrossAssessment],
                [DeductionsExemptionsTotal],
                [NetAssessment],
                [TaxRate],
                [NetAnnualTax],
                [CurrentTaxDue],
                [DeedType],
                [DeedDate],
                [FileDate],
                [ReportRetrievedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ParcelID,
                @CountyNumber,
                CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, NULL) END,
                CASE WHEN @OwnerAddress_Clear = 1 THEN NULL ELSE ISNULL(@OwnerAddress, NULL) END,
                CASE WHEN @OwnerCity_Clear = 1 THEN NULL ELSE ISNULL(@OwnerCity, NULL) END,
                CASE WHEN @OwnerState_Clear = 1 THEN NULL ELSE ISNULL(@OwnerState, NULL) END,
                CASE WHEN @OwnerZip_Clear = 1 THEN NULL ELSE ISNULL(@OwnerZip, NULL) END,
                CASE WHEN @PropertyClass_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClass, NULL) END,
                CASE WHEN @PropertySubClassDescription_Clear = 1 THEN NULL ELSE ISNULL(@PropertySubClassDescription, NULL) END,
                CASE WHEN @AssessedLandAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedLandAV, NULL) END,
                CASE WHEN @AssessedImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedImprovementAV, NULL) END,
                CASE WHEN @AssessedTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedTotalAV, NULL) END,
                CASE WHEN @CountyParcelID_Clear = 1 THEN NULL ELSE ISNULL(@CountyParcelID, NULL) END,
                CASE WHEN @Neighborhood_Clear = 1 THEN NULL ELSE ISNULL(@Neighborhood, NULL) END,
                CASE WHEN @TaxDistrictID_Clear = 1 THEN NULL ELSE ISNULL(@TaxDistrictID, NULL) END,
                CASE WHEN @LegalDescription_Clear = 1 THEN NULL ELSE ISNULL(@LegalDescription, NULL) END,
                CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, NULL) END,
                CASE WHEN @EstimatedSqFt_Clear = 1 THEN NULL ELSE ISNULL(@EstimatedSqFt, NULL) END,
                CASE WHEN @Status_Clear = 1 THEN NULL ELSE ISNULL(@Status, NULL) END,
                CASE WHEN @SourceModDate_Clear = 1 THEN NULL ELSE ISNULL(@SourceModDate, NULL) END,
                ISNULL(@RetrievedAt, sysdatetimeoffset()),
                CASE WHEN @SourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@SourceRegistryID, NULL) END,
                CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, NULL) END,
                CASE WHEN @LastAssessmentChangeDate_Clear = 1 THEN NULL ELSE ISNULL(@LastAssessmentChangeDate, NULL) END,
                CASE WHEN @TaxYear_Clear = 1 THEN NULL ELSE ISNULL(@TaxYear, NULL) END,
                CASE WHEN @GrossAssessment_Clear = 1 THEN NULL ELSE ISNULL(@GrossAssessment, NULL) END,
                CASE WHEN @DeductionsExemptionsTotal_Clear = 1 THEN NULL ELSE ISNULL(@DeductionsExemptionsTotal, NULL) END,
                CASE WHEN @NetAssessment_Clear = 1 THEN NULL ELSE ISNULL(@NetAssessment, NULL) END,
                CASE WHEN @TaxRate_Clear = 1 THEN NULL ELSE ISNULL(@TaxRate, NULL) END,
                CASE WHEN @NetAnnualTax_Clear = 1 THEN NULL ELSE ISNULL(@NetAnnualTax, NULL) END,
                CASE WHEN @CurrentTaxDue_Clear = 1 THEN NULL ELSE ISNULL(@CurrentTaxDue, NULL) END,
                CASE WHEN @DeedType_Clear = 1 THEN NULL ELSE ISNULL(@DeedType, NULL) END,
                CASE WHEN @DeedDate_Clear = 1 THEN NULL ELSE ISNULL(@DeedDate, NULL) END,
                CASE WHEN @FileDate_Clear = 1 THEN NULL ELSE ISNULL(@FileDate, NULL) END,
                CASE WHEN @ReportRetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@ReportRetrievedAt, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[CountyAssessorRecord]
            (
                [ParcelID],
                [CountyNumber],
                [OwnerName],
                [OwnerAddress],
                [OwnerCity],
                [OwnerState],
                [OwnerZip],
                [PropertyClass],
                [PropertySubClassDescription],
                [AssessedLandAV],
                [AssessedImprovementAV],
                [AssessedTotalAV],
                [CountyParcelID],
                [Neighborhood],
                [TaxDistrictID],
                [LegalDescription],
                [Acreage],
                [EstimatedSqFt],
                [Status],
                [SourceModDate],
                [RetrievedAt],
                [SourceRegistryID],
                [YearBuilt],
                [LastAssessmentChangeDate],
                [TaxYear],
                [GrossAssessment],
                [DeductionsExemptionsTotal],
                [NetAssessment],
                [TaxRate],
                [NetAnnualTax],
                [CurrentTaxDue],
                [DeedType],
                [DeedDate],
                [FileDate],
                [ReportRetrievedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                @CountyNumber,
                CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, NULL) END,
                CASE WHEN @OwnerAddress_Clear = 1 THEN NULL ELSE ISNULL(@OwnerAddress, NULL) END,
                CASE WHEN @OwnerCity_Clear = 1 THEN NULL ELSE ISNULL(@OwnerCity, NULL) END,
                CASE WHEN @OwnerState_Clear = 1 THEN NULL ELSE ISNULL(@OwnerState, NULL) END,
                CASE WHEN @OwnerZip_Clear = 1 THEN NULL ELSE ISNULL(@OwnerZip, NULL) END,
                CASE WHEN @PropertyClass_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClass, NULL) END,
                CASE WHEN @PropertySubClassDescription_Clear = 1 THEN NULL ELSE ISNULL(@PropertySubClassDescription, NULL) END,
                CASE WHEN @AssessedLandAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedLandAV, NULL) END,
                CASE WHEN @AssessedImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedImprovementAV, NULL) END,
                CASE WHEN @AssessedTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedTotalAV, NULL) END,
                CASE WHEN @CountyParcelID_Clear = 1 THEN NULL ELSE ISNULL(@CountyParcelID, NULL) END,
                CASE WHEN @Neighborhood_Clear = 1 THEN NULL ELSE ISNULL(@Neighborhood, NULL) END,
                CASE WHEN @TaxDistrictID_Clear = 1 THEN NULL ELSE ISNULL(@TaxDistrictID, NULL) END,
                CASE WHEN @LegalDescription_Clear = 1 THEN NULL ELSE ISNULL(@LegalDescription, NULL) END,
                CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, NULL) END,
                CASE WHEN @EstimatedSqFt_Clear = 1 THEN NULL ELSE ISNULL(@EstimatedSqFt, NULL) END,
                CASE WHEN @Status_Clear = 1 THEN NULL ELSE ISNULL(@Status, NULL) END,
                CASE WHEN @SourceModDate_Clear = 1 THEN NULL ELSE ISNULL(@SourceModDate, NULL) END,
                ISNULL(@RetrievedAt, sysdatetimeoffset()),
                CASE WHEN @SourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@SourceRegistryID, NULL) END,
                CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, NULL) END,
                CASE WHEN @LastAssessmentChangeDate_Clear = 1 THEN NULL ELSE ISNULL(@LastAssessmentChangeDate, NULL) END,
                CASE WHEN @TaxYear_Clear = 1 THEN NULL ELSE ISNULL(@TaxYear, NULL) END,
                CASE WHEN @GrossAssessment_Clear = 1 THEN NULL ELSE ISNULL(@GrossAssessment, NULL) END,
                CASE WHEN @DeductionsExemptionsTotal_Clear = 1 THEN NULL ELSE ISNULL(@DeductionsExemptionsTotal, NULL) END,
                CASE WHEN @NetAssessment_Clear = 1 THEN NULL ELSE ISNULL(@NetAssessment, NULL) END,
                CASE WHEN @TaxRate_Clear = 1 THEN NULL ELSE ISNULL(@TaxRate, NULL) END,
                CASE WHEN @NetAnnualTax_Clear = 1 THEN NULL ELSE ISNULL(@NetAnnualTax, NULL) END,
                CASE WHEN @CurrentTaxDue_Clear = 1 THEN NULL ELSE ISNULL(@CurrentTaxDue, NULL) END,
                CASE WHEN @DeedType_Clear = 1 THEN NULL ELSE ISNULL(@DeedType, NULL) END,
                CASE WHEN @DeedDate_Clear = 1 THEN NULL ELSE ISNULL(@DeedDate, NULL) END,
                CASE WHEN @FileDate_Clear = 1 THEN NULL ELSE ISNULL(@FileDate, NULL) END,
                CASE WHEN @ReportRetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@ReportRetrievedAt, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwCountyAssessorRecords] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for County Assessor Records */

GRANT EXECUTE ON [indiana_tax].[spCreateCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for County Assessor Records */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: spUpdateCountyAssessorRecord
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR CountyAssessorRecord
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateCountyAssessorRecord]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateCountyAssessorRecord];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateCountyAssessorRecord]
    @ID uniqueidentifier,
    @ParcelID uniqueidentifier = NULL,
    @CountyNumber smallint = NULL,
    @OwnerName_Clear bit = 0,
    @OwnerName nvarchar(500) = NULL,
    @OwnerAddress_Clear bit = 0,
    @OwnerAddress nvarchar(200) = NULL,
    @OwnerCity_Clear bit = 0,
    @OwnerCity nvarchar(100) = NULL,
    @OwnerState_Clear bit = 0,
    @OwnerState nvarchar(10) = NULL,
    @OwnerZip_Clear bit = 0,
    @OwnerZip nvarchar(20) = NULL,
    @PropertyClass_Clear bit = 0,
    @PropertyClass nvarchar(32) = NULL,
    @PropertySubClassDescription_Clear bit = 0,
    @PropertySubClassDescription nvarchar(64) = NULL,
    @AssessedLandAV_Clear bit = 0,
    @AssessedLandAV decimal(14, 2) = NULL,
    @AssessedImprovementAV_Clear bit = 0,
    @AssessedImprovementAV decimal(14, 2) = NULL,
    @AssessedTotalAV_Clear bit = 0,
    @AssessedTotalAV decimal(14, 2) = NULL,
    @CountyParcelID_Clear bit = 0,
    @CountyParcelID nvarchar(50) = NULL,
    @Neighborhood_Clear bit = 0,
    @Neighborhood nvarchar(32) = NULL,
    @TaxDistrictID_Clear bit = 0,
    @TaxDistrictID nvarchar(5) = NULL,
    @LegalDescription_Clear bit = 0,
    @LegalDescription nvarchar(1500) = NULL,
    @Acreage_Clear bit = 0,
    @Acreage nvarchar(10) = NULL,
    @EstimatedSqFt_Clear bit = 0,
    @EstimatedSqFt int = NULL,
    @Status_Clear bit = 0,
    @Status nvarchar(8) = NULL,
    @SourceModDate_Clear bit = 0,
    @SourceModDate datetimeoffset = NULL,
    @RetrievedAt datetimeoffset = NULL,
    @SourceRegistryID_Clear bit = 0,
    @SourceRegistryID uniqueidentifier = NULL,
    @YearBuilt_Clear bit = 0,
    @YearBuilt smallint = NULL,
    @LastAssessmentChangeDate_Clear bit = 0,
    @LastAssessmentChangeDate date = NULL,
    @TaxYear_Clear bit = 0,
    @TaxYear smallint = NULL,
    @GrossAssessment_Clear bit = 0,
    @GrossAssessment decimal(14, 2) = NULL,
    @DeductionsExemptionsTotal_Clear bit = 0,
    @DeductionsExemptionsTotal decimal(14, 2) = NULL,
    @NetAssessment_Clear bit = 0,
    @NetAssessment decimal(14, 2) = NULL,
    @TaxRate_Clear bit = 0,
    @TaxRate decimal(9, 6) = NULL,
    @NetAnnualTax_Clear bit = 0,
    @NetAnnualTax decimal(14, 2) = NULL,
    @CurrentTaxDue_Clear bit = 0,
    @CurrentTaxDue decimal(14, 2) = NULL,
    @DeedType_Clear bit = 0,
    @DeedType nvarchar(50) = NULL,
    @DeedDate_Clear bit = 0,
    @DeedDate date = NULL,
    @FileDate_Clear bit = 0,
    @FileDate date = NULL,
    @ReportRetrievedAt_Clear bit = 0,
    @ReportRetrievedAt datetimeoffset = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CountyAssessorRecord]
    SET
        [ParcelID] = ISNULL(@ParcelID, [ParcelID]),
        [CountyNumber] = ISNULL(@CountyNumber, [CountyNumber]),
        [OwnerName] = CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, [OwnerName]) END,
        [OwnerAddress] = CASE WHEN @OwnerAddress_Clear = 1 THEN NULL ELSE ISNULL(@OwnerAddress, [OwnerAddress]) END,
        [OwnerCity] = CASE WHEN @OwnerCity_Clear = 1 THEN NULL ELSE ISNULL(@OwnerCity, [OwnerCity]) END,
        [OwnerState] = CASE WHEN @OwnerState_Clear = 1 THEN NULL ELSE ISNULL(@OwnerState, [OwnerState]) END,
        [OwnerZip] = CASE WHEN @OwnerZip_Clear = 1 THEN NULL ELSE ISNULL(@OwnerZip, [OwnerZip]) END,
        [PropertyClass] = CASE WHEN @PropertyClass_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClass, [PropertyClass]) END,
        [PropertySubClassDescription] = CASE WHEN @PropertySubClassDescription_Clear = 1 THEN NULL ELSE ISNULL(@PropertySubClassDescription, [PropertySubClassDescription]) END,
        [AssessedLandAV] = CASE WHEN @AssessedLandAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedLandAV, [AssessedLandAV]) END,
        [AssessedImprovementAV] = CASE WHEN @AssessedImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedImprovementAV, [AssessedImprovementAV]) END,
        [AssessedTotalAV] = CASE WHEN @AssessedTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedTotalAV, [AssessedTotalAV]) END,
        [CountyParcelID] = CASE WHEN @CountyParcelID_Clear = 1 THEN NULL ELSE ISNULL(@CountyParcelID, [CountyParcelID]) END,
        [Neighborhood] = CASE WHEN @Neighborhood_Clear = 1 THEN NULL ELSE ISNULL(@Neighborhood, [Neighborhood]) END,
        [TaxDistrictID] = CASE WHEN @TaxDistrictID_Clear = 1 THEN NULL ELSE ISNULL(@TaxDistrictID, [TaxDistrictID]) END,
        [LegalDescription] = CASE WHEN @LegalDescription_Clear = 1 THEN NULL ELSE ISNULL(@LegalDescription, [LegalDescription]) END,
        [Acreage] = CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, [Acreage]) END,
        [EstimatedSqFt] = CASE WHEN @EstimatedSqFt_Clear = 1 THEN NULL ELSE ISNULL(@EstimatedSqFt, [EstimatedSqFt]) END,
        [Status] = CASE WHEN @Status_Clear = 1 THEN NULL ELSE ISNULL(@Status, [Status]) END,
        [SourceModDate] = CASE WHEN @SourceModDate_Clear = 1 THEN NULL ELSE ISNULL(@SourceModDate, [SourceModDate]) END,
        [RetrievedAt] = ISNULL(@RetrievedAt, [RetrievedAt]),
        [SourceRegistryID] = CASE WHEN @SourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@SourceRegistryID, [SourceRegistryID]) END,
        [YearBuilt] = CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, [YearBuilt]) END,
        [LastAssessmentChangeDate] = CASE WHEN @LastAssessmentChangeDate_Clear = 1 THEN NULL ELSE ISNULL(@LastAssessmentChangeDate, [LastAssessmentChangeDate]) END,
        [TaxYear] = CASE WHEN @TaxYear_Clear = 1 THEN NULL ELSE ISNULL(@TaxYear, [TaxYear]) END,
        [GrossAssessment] = CASE WHEN @GrossAssessment_Clear = 1 THEN NULL ELSE ISNULL(@GrossAssessment, [GrossAssessment]) END,
        [DeductionsExemptionsTotal] = CASE WHEN @DeductionsExemptionsTotal_Clear = 1 THEN NULL ELSE ISNULL(@DeductionsExemptionsTotal, [DeductionsExemptionsTotal]) END,
        [NetAssessment] = CASE WHEN @NetAssessment_Clear = 1 THEN NULL ELSE ISNULL(@NetAssessment, [NetAssessment]) END,
        [TaxRate] = CASE WHEN @TaxRate_Clear = 1 THEN NULL ELSE ISNULL(@TaxRate, [TaxRate]) END,
        [NetAnnualTax] = CASE WHEN @NetAnnualTax_Clear = 1 THEN NULL ELSE ISNULL(@NetAnnualTax, [NetAnnualTax]) END,
        [CurrentTaxDue] = CASE WHEN @CurrentTaxDue_Clear = 1 THEN NULL ELSE ISNULL(@CurrentTaxDue, [CurrentTaxDue]) END,
        [DeedType] = CASE WHEN @DeedType_Clear = 1 THEN NULL ELSE ISNULL(@DeedType, [DeedType]) END,
        [DeedDate] = CASE WHEN @DeedDate_Clear = 1 THEN NULL ELSE ISNULL(@DeedDate, [DeedDate]) END,
        [FileDate] = CASE WHEN @FileDate_Clear = 1 THEN NULL ELSE ISNULL(@FileDate, [FileDate]) END,
        [ReportRetrievedAt] = CASE WHEN @ReportRetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@ReportRetrievedAt, [ReportRetrievedAt]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwCountyAssessorRecords] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwCountyAssessorRecords]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the CountyAssessorRecord table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateCountyAssessorRecord]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateCountyAssessorRecord];
GO
CREATE TRIGGER [indiana_tax].trgUpdateCountyAssessorRecord
ON [indiana_tax].[CountyAssessorRecord]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CountyAssessorRecord]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[CountyAssessorRecord] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for County Assessor Records */

GRANT EXECUTE ON [indiana_tax].[spUpdateCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for County Assessor Records */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: spDeleteCountyAssessorRecord
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR CountyAssessorRecord
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteCountyAssessorRecord]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteCountyAssessorRecord];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteCountyAssessorRecord]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[CountyAssessorRecord]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for County Assessor Records */

GRANT EXECUTE ON [indiana_tax].[spDeleteCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6b59a92e-022f-4994-86cb-cbc4a186e4f6' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = '${flyway:defaultSchema}_Latitude')) BEGIN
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
            '6b59a92e-022f-4994-86cb-cbc4a186e4f6',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100081,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'de75612b-4f1a-4529-8c33-afdf5cbd63b7' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = '${flyway:defaultSchema}_Longitude')) BEGIN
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
            'de75612b-4f1a-4529-8c33-afdf5cbd63b7',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100082,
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
UPDATE [${flyway:defaultSchema}].[EntityField] SET [ExtendedType] = 'GeoLatitude' WHERE [Name] = '${flyway:defaultSchema}_Latitude' AND [ExtendedType] IS NULL AND [EntityID] IN ('43815D48-5A63-4FF9-BC25-232DBFB790FE');

/* Set ExtendedType=GeoLongitude on virtual geo fields */
UPDATE [${flyway:defaultSchema}].[EntityField] SET [ExtendedType] = 'GeoLongitude' WHERE [Name] = '${flyway:defaultSchema}_Longitude' AND [ExtendedType] IS NULL AND [EntityID] IN ('43815D48-5A63-4FF9-BC25-232DBFB790FE');

