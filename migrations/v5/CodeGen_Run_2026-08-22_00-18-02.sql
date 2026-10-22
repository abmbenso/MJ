/* SQL generated to create new entity County Resources */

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
         'cc733ea2-3b74-46e2-96d3-43f75056606b',
         'County Resources',
         NULL,
         'A county-level office/resource link relevant to property records (assessor, auditor, treasurer, recorder, GIS), sourced from NETR Online''s public records directory. Reference directory, not a periodically-rescanned document source like SourceRegistry.',
         NULL,
         'CountyResource',
         'vwCountyResources',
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

/* SQL generated to add new entity County Resources to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', 'cc733ea2-3b74-46e2-96d3-43f75056606b', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity County Resources for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('cc733ea2-3b74-46e2-96d3-43f75056606b', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity County Resources for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('cc733ea2-3b74-46e2-96d3-43f75056606b', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity County Resources for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('cc733ea2-3b74-46e2-96d3-43f75056606b', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CountyResource */
ALTER TABLE [indiana_tax].[CountyResource] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CountyResource */
UPDATE [indiana_tax].[CountyResource] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CountyResource */
ALTER TABLE [indiana_tax].[CountyResource] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CountyResource */
ALTER TABLE [indiana_tax].[CountyResource] ADD CONSTRAINT [DF_indiana_tax_CountyResource___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CountyResource */
ALTER TABLE [indiana_tax].[CountyResource] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CountyResource */
UPDATE [indiana_tax].[CountyResource] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CountyResource */
ALTER TABLE [indiana_tax].[CountyResource] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CountyResource */
ALTER TABLE [indiana_tax].[CountyResource] ADD CONSTRAINT [DF_indiana_tax_CountyResource___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 10 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '13859e00-56e1-4086-9a45-2e260124ab84' OR (EntityID = 'CC733EA2-3B74-46E2-96D3-43F75056606B' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '13859e00-56e1-4086-9a45-2e260124ab84',
            'CC733EA2-3B74-46E2-96D3-43F75056606B', -- Entity: County Resources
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '81720a60-02cd-48c2-9094-0289f4d1905f' OR (EntityID = 'CC733EA2-3B74-46E2-96D3-43F75056606B' AND Name = 'CountyName')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '81720a60-02cd-48c2-9094-0289f4d1905f',
            'CC733EA2-3B74-46E2-96D3-43F75056606B', -- Entity: County Resources
            100002,
            'CountyName',
            'County Name',
            'The Indiana county this resource belongs to (as named by the source directory).',
            'nvarchar',
            100,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'eeac9977-4bb6-42a7-8a7a-e9d650d9150a' OR (EntityID = 'CC733EA2-3B74-46E2-96D3-43F75056606B' AND Name = 'ResourceLabel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'eeac9977-4bb6-42a7-8a7a-e9d650d9150a',
            'CC733EA2-3B74-46E2-96D3-43F75056606B', -- Entity: County Resources
            100003,
            'ResourceLabel',
            'Resource Label',
            'The resource''s label as it appeared on the source page, e.g. "Marion Assessor" or "Recorder - Tapestry". Free text — county resource naming isn''t standardized across the state.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7e304d02-57f3-4653-a90d-4a4b8f85aec1' OR (EntityID = 'CC733EA2-3B74-46E2-96D3-43F75056606B' AND Name = 'ResourceCategory')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7e304d02-57f3-4653-a90d-4a4b8f85aec1',
            'CC733EA2-3B74-46E2-96D3-43F75056606B', -- Entity: County Resources
            100004,
            'ResourceCategory',
            'Resource Category',
            'Best-effort category inferred from the label (Assessor/Auditor/Treasurer/Recorder/GIS/Other) — a categorization convenience, not authoritative.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1fd2bfe6-5926-42c4-9d5f-de6c538b1817' OR (EntityID = 'CC733EA2-3B74-46E2-96D3-43F75056606B' AND Name = 'ResourceURL')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1fd2bfe6-5926-42c4-9d5f-de6c538b1817',
            'CC733EA2-3B74-46E2-96D3-43F75056606B', -- Entity: County Resources
            100005,
            'ResourceURL',
            'Resource URL',
            'URL of the resource.',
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
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '22b11227-0020-4f32-946a-5582dbd16ef3' OR (EntityID = 'CC733EA2-3B74-46E2-96D3-43F75056606B' AND Name = 'Phone')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '22b11227-0020-4f32-946a-5582dbd16ef3',
            'CC733EA2-3B74-46E2-96D3-43F75056606B', -- Entity: County Resources
            100006,
            'Phone',
            'Phone',
            'Phone number, if the source directory listed one.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd8434382-d79d-44f6-8a9e-bcb01cc6e16b' OR (EntityID = 'CC733EA2-3B74-46E2-96D3-43F75056606B' AND Name = 'SourceRegistryID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd8434382-d79d-44f6-8a9e-bcb01cc6e16b',
            'CC733EA2-3B74-46E2-96D3-43F75056606B', -- Entity: County Resources
            100007,
            'SourceRegistryID',
            'Source Registry ID',
            'The SourceRegistry entry this was gathered from (the NETR Online county directory).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0172d0d4-c0af-43ee-a5d3-b05b1544e995' OR (EntityID = 'CC733EA2-3B74-46E2-96D3-43F75056606B' AND Name = 'DiscoveredAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0172d0d4-c0af-43ee-a5d3-b05b1544e995',
            'CC733EA2-3B74-46E2-96D3-43F75056606B', -- Entity: County Resources
            100008,
            'DiscoveredAt',
            'Discovered At',
            'When this resource link was gathered.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6c8caad4-5d72-473e-854c-ad520e06533f' OR (EntityID = 'CC733EA2-3B74-46E2-96D3-43F75056606B' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6c8caad4-5d72-473e-854c-ad520e06533f',
            'CC733EA2-3B74-46E2-96D3-43F75056606B', -- Entity: County Resources
            100009,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a456286b-f084-4863-9709-7ceb44bac78f' OR (EntityID = 'CC733EA2-3B74-46E2-96D3-43F75056606B' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a456286b-f084-4863-9709-7ceb44bac78f',
            'CC733EA2-3B74-46E2-96D3-43F75056606B', -- Entity: County Resources
            100010,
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

/* SQL text to insert entity field value with ID 7249ad03-d422-44bf-9b94-cdb2564bb3b4 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('7249ad03-d422-44bf-9b94-cdb2564bb3b4', '7E304D02-57F3-4653-A90D-4A4B8F85AEC1', 1, 'Assessor', 'Assessor', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 6c0cd848-afd7-4d5d-9edd-10ad309d93f4 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('6c0cd848-afd7-4d5d-9edd-10ad309d93f4', '7E304D02-57F3-4653-A90D-4A4B8F85AEC1', 2, 'Auditor', 'Auditor', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 85e1957c-dce5-402c-aabb-f9ce0592cb9b */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('85e1957c-dce5-402c-aabb-f9ce0592cb9b', '7E304D02-57F3-4653-A90D-4A4B8F85AEC1', 3, 'GIS', 'GIS', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 0a1b4d6e-528a-45dc-9f94-7be3f40aae0d */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('0a1b4d6e-528a-45dc-9f94-7be3f40aae0d', '7E304D02-57F3-4653-A90D-4A4B8F85AEC1', 4, 'Other', 'Other', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID a3977638-3fb4-4f70-a6e4-f885449520da */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('a3977638-3fb4-4f70-a6e4-f885449520da', '7E304D02-57F3-4653-A90D-4A4B8F85AEC1', 5, 'Recorder', 'Recorder', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 3632fa75-ecd5-48d4-8e15-6ad41bf9b859 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('3632fa75-ecd5-48d4-8e15-6ad41bf9b859', '7E304D02-57F3-4653-A90D-4A4B8F85AEC1', 6, 'Treasurer', 'Treasurer', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 7E304D02-57F3-4653-A90D-4A4B8F85AEC1 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='7E304D02-57F3-4653-A90D-4A4B8F85AEC1';


/* Create Entity Relationship: Source Registries -> County Resources (One To Many via SourceRegistryID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '302f53e5-6864-4ce5-b38f-feeb7505c9c0'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('302f53e5-6864-4ce5-b38f-feeb7505c9c0', '530EA6C4-17BB-4E66-B392-E5EB61F34589', 'CC733EA2-3B74-46E2-96D3-43F75056606B', 'SourceRegistryID', 'One To Many', 1, 1, 2, GETUTCDATE(), GETUTCDATE())
   END;

/* Index for Foreign Keys for CountyResource */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Resources
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key SourceRegistryID in table CountyResource
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CountyResource_SourceRegistryID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CountyResource]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CountyResource_SourceRegistryID ON [indiana_tax].[CountyResource] ([SourceRegistryID]);

/* SQL text to update entity field related entity name field map for entity field ID D8434382-D79D-44F6-8A9E-BCB01CC6E16B */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='D8434382-D79D-44F6-8A9E-BCB01CC6E16B', @RelatedEntityNameFieldMap='SourceRegistry';

/* Base View SQL for County Resources */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Resources
-- Item: vwCountyResources
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      County Resources
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  CountyResource
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwCountyResources]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwCountyResources];
GO

CREATE VIEW [indiana_tax].[vwCountyResources]
AS
SELECT
    c.*,
    indianataxSourceRegistry_SourceRegistryID.[Name] AS [SourceRegistry]
FROM
    [indiana_tax].[CountyResource] AS c
LEFT OUTER JOIN
    [indiana_tax].[SourceRegistry] AS indianataxSourceRegistry_SourceRegistryID
  ON
    [c].[SourceRegistryID] = indianataxSourceRegistry_SourceRegistryID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwCountyResources] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for County Resources */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Resources
-- Item: Permissions for vwCountyResources
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwCountyResources] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for County Resources */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Resources
-- Item: spCreateCountyResource
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR CountyResource
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateCountyResource]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateCountyResource];
GO

CREATE PROCEDURE [indiana_tax].[spCreateCountyResource]
    @ID uniqueidentifier = NULL,
    @CountyName nvarchar(50),
    @ResourceLabel nvarchar(200),
    @ResourceCategory_Clear bit = 0,
    @ResourceCategory nvarchar(30) = NULL,
    @ResourceURL nvarchar(1000),
    @Phone_Clear bit = 0,
    @Phone nvarchar(30) = NULL,
    @SourceRegistryID_Clear bit = 0,
    @SourceRegistryID uniqueidentifier = NULL,
    @DiscoveredAt datetimeoffset = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[CountyResource]
            (
                [ID],
                [CountyName],
                [ResourceLabel],
                [ResourceCategory],
                [ResourceURL],
                [Phone],
                [SourceRegistryID],
                [DiscoveredAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @CountyName,
                @ResourceLabel,
                CASE WHEN @ResourceCategory_Clear = 1 THEN NULL ELSE ISNULL(@ResourceCategory, NULL) END,
                @ResourceURL,
                CASE WHEN @Phone_Clear = 1 THEN NULL ELSE ISNULL(@Phone, NULL) END,
                CASE WHEN @SourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@SourceRegistryID, NULL) END,
                ISNULL(@DiscoveredAt, sysdatetimeoffset())
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[CountyResource]
            (
                [CountyName],
                [ResourceLabel],
                [ResourceCategory],
                [ResourceURL],
                [Phone],
                [SourceRegistryID],
                [DiscoveredAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @CountyName,
                @ResourceLabel,
                CASE WHEN @ResourceCategory_Clear = 1 THEN NULL ELSE ISNULL(@ResourceCategory, NULL) END,
                @ResourceURL,
                CASE WHEN @Phone_Clear = 1 THEN NULL ELSE ISNULL(@Phone, NULL) END,
                CASE WHEN @SourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@SourceRegistryID, NULL) END,
                ISNULL(@DiscoveredAt, sysdatetimeoffset())
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwCountyResources] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateCountyResource] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for County Resources */

GRANT EXECUTE ON [indiana_tax].[spCreateCountyResource] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for County Resources */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Resources
-- Item: spUpdateCountyResource
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR CountyResource
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateCountyResource]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateCountyResource];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateCountyResource]
    @ID uniqueidentifier,
    @CountyName nvarchar(50) = NULL,
    @ResourceLabel nvarchar(200) = NULL,
    @ResourceCategory_Clear bit = 0,
    @ResourceCategory nvarchar(30) = NULL,
    @ResourceURL nvarchar(1000) = NULL,
    @Phone_Clear bit = 0,
    @Phone nvarchar(30) = NULL,
    @SourceRegistryID_Clear bit = 0,
    @SourceRegistryID uniqueidentifier = NULL,
    @DiscoveredAt datetimeoffset = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CountyResource]
    SET
        [CountyName] = ISNULL(@CountyName, [CountyName]),
        [ResourceLabel] = ISNULL(@ResourceLabel, [ResourceLabel]),
        [ResourceCategory] = CASE WHEN @ResourceCategory_Clear = 1 THEN NULL ELSE ISNULL(@ResourceCategory, [ResourceCategory]) END,
        [ResourceURL] = ISNULL(@ResourceURL, [ResourceURL]),
        [Phone] = CASE WHEN @Phone_Clear = 1 THEN NULL ELSE ISNULL(@Phone, [Phone]) END,
        [SourceRegistryID] = CASE WHEN @SourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@SourceRegistryID, [SourceRegistryID]) END,
        [DiscoveredAt] = ISNULL(@DiscoveredAt, [DiscoveredAt])
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwCountyResources] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwCountyResources]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateCountyResource] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the CountyResource table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateCountyResource]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateCountyResource];
GO
CREATE TRIGGER [indiana_tax].trgUpdateCountyResource
ON [indiana_tax].[CountyResource]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CountyResource]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[CountyResource] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for County Resources */

GRANT EXECUTE ON [indiana_tax].[spUpdateCountyResource] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for County Resources */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Resources
-- Item: spDeleteCountyResource
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR CountyResource
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteCountyResource]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteCountyResource];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteCountyResource]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[CountyResource]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteCountyResource] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for County Resources */

GRANT EXECUTE ON [indiana_tax].[spDeleteCountyResource] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 1 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '294dbd95-1278-44a0-94f4-5e1edcdcf1cc' OR (EntityID = 'CC733EA2-3B74-46E2-96D3-43F75056606B' AND Name = 'SourceRegistry')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '294dbd95-1278-44a0-94f4-5e1edcdcf1cc',
            'CC733EA2-3B74-46E2-96D3-43F75056606B', -- Entity: County Resources
            100021,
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
               WHERE ID = '81720A60-02CD-48C2-9094-0289F4D1905F'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '81720A60-02CD-48C2-9094-0289F4D1905F'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'EEAC9977-4BB6-42A7-8A7A-E9D650D9150A'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '7E304D02-57F3-4653-A90D-4A4B8F85AEC1'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '1FD2BFE6-5926-42C4-9D5F-DE6C538B1817'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '22B11227-0020-4F32-946A-5582DBD16EF3'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '81720A60-02CD-48C2-9094-0289F4D1905F'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'EEAC9977-4BB6-42A7-8A7A-E9D650D9150A'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '7E304D02-57F3-4653-A90D-4A4B8F85AEC1'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '22B11227-0020-4F32-946A-5582DBD16EF3'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '81720A60-02CD-48C2-9094-0289F4D1905F'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '7E304D02-57F3-4653-A90D-4A4B8F85AEC1'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '22B11227-0020-4F32-946A-5582DBD16EF3'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 11 fields */

-- UPDATE Entity Field Category Info County Resources.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Resource Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '13859E00-56E1-4086-9A45-2E260124AB84' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Resources.CountyName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Resource Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '81720A60-02CD-48C2-9094-0289F4D1905F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Resources.ResourceLabel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Resource Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'EEAC9977-4BB6-42A7-8A7A-E9D650D9150A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Resources.ResourceCategory 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Resource Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7E304D02-57F3-4653-A90D-4A4B8F85AEC1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Resources.ResourceURL 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Resource Contact',
   GeneratedFormSection = 'Category',
   ExtendedType = 'URL',
   CodeType = NULL
WHERE 
   ID = '1FD2BFE6-5926-42C4-9D5F-DE6C538B1817' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Resources.Phone 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Resource Contact',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Tel',
   CodeType = NULL
WHERE 
   ID = '22B11227-0020-4F32-946A-5582DBD16EF3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Resources.SourceRegistryID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Registry',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D8434382-D79D-44F6-8A9E-BCB01CC6E16B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Resources.SourceRegistry 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Registry Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '294DBD95-1278-44A0-94F4-5E1EDCDCF1CC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Resources.DiscoveredAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0172D0D4-C0AF-43EE-A5D3-B05B1544E995' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Resources.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6C8CAAD4-5D72-473E-854C-AD520E06533F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Resources.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A456286B-F084-4863-9709-7CEB44BAC78F' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-building */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-building', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = 'CC733EA2-3B74-46E2-96D3-43F75056606B';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('d59b55f4-d697-4261-a8b1-10160e1486dc', 'CC733EA2-3B74-46E2-96D3-43F75056606B', 'FieldCategoryInfo', '{"Resource Identification":{"icon":"fa fa-file-alt","description":"Core identification details for the county resource including name, label, and category classification"},"Resource Contact":{"icon":"fa fa-address-card","description":"Contact information for accessing the county resource including URL and phone number"},"Source Information":{"icon":"fa fa-database","description":"Source tracking information including discovery timestamp and source registry reference"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('eac1bd8f-f31c-45f4-91c0-e7440215cbbb', 'CC733EA2-3B74-46E2-96D3-43F75056606B', 'FieldCategoryIcons', '{"Resource Identification":"fa fa-file-alt","Resource Contact":"fa fa-address-card","Source Information":"fa fa-database","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=false for NEW entity (category: reference, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 0, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = 'CC733EA2-3B74-46E2-96D3-43F75056606B';

