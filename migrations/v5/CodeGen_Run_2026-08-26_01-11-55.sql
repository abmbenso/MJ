/* SQL generated to create new entity Co Star Properties */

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
         '2ed6a8ba-0715-47a7-bdb8-8ebfa2d84657',
         'Co Star Properties',
         NULL,
         NULL,
         NULL,
         'CoStarProperty',
         'vwCoStarProperties',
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

/* SQL generated to add new entity Co Star Properties to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '2ed6a8ba-0715-47a7-bdb8-8ebfa2d84657', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Co Star Properties for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('2ed6a8ba-0715-47a7-bdb8-8ebfa2d84657', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Co Star Properties for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('2ed6a8ba-0715-47a7-bdb8-8ebfa2d84657', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Co Star Properties for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('2ed6a8ba-0715-47a7-bdb8-8ebfa2d84657', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CoStarProperty */
ALTER TABLE [indiana_tax].[CoStarProperty] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CoStarProperty */
UPDATE [indiana_tax].[CoStarProperty] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CoStarProperty */
ALTER TABLE [indiana_tax].[CoStarProperty] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CoStarProperty */
ALTER TABLE [indiana_tax].[CoStarProperty] ADD CONSTRAINT [DF_indiana_tax_CoStarProperty___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CoStarProperty */
ALTER TABLE [indiana_tax].[CoStarProperty] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CoStarProperty */
UPDATE [indiana_tax].[CoStarProperty] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CoStarProperty */
ALTER TABLE [indiana_tax].[CoStarProperty] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CoStarProperty */
ALTER TABLE [indiana_tax].[CoStarProperty] ADD CONSTRAINT [DF_indiana_tax_CoStarProperty___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 55 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '46d04dc9-4fec-4b3f-ac4f-57cbab6fcf48' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '46d04dc9-4fec-4b3f-ac4f-57cbab6fcf48',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ac21f120-6135-4fe8-bb3c-57eebba707f3' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarPropertyID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ac21f120-6135-4fe8-bb3c-57eebba707f3',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100002,
            'CoStarPropertyID',
            'Co Star Property ID',
            'CoStar''s own stable property identifier (their own "PropertyID" field) -- the natural key for this table, unique across all 8 imported export files.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '99f824a5-7840-452e-8525-313e347ce033' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'SourceExportFile')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '99f824a5-7840-452e-8525-313e347ce033',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100003,
            'SourceExportFile',
            'Source Export File',
            'Which of the 8 CoStar export files/size bands this property came from (e.g. "Multi-Family (100+ Units)") -- CoStar splits exports at 500 rows, so this is provenance, not a property-type classification (see CoStarPropertyType/CoStarSecondaryType for that).',
            'nvarchar',
            200,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c77e80d4-474a-4ea4-8ff9-ee8d6be6cb08' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'ParcelID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c77e80d4-474a-4ea4-8ff9-ee8d6be6cb08',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100004,
            'ParcelID',
            'Parcel ID',
            'The Marion County Parcel matched from CoStar''s "Parcel Number 1(Min)" (or, failing that, address). NULL means no match was found -- the row is still kept, not dropped. For a multi-parcel property (see CoStarIsMultiParcel) this is only ONE of the constituent parcels -- do not treat its AV as representing the whole property.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '21c1c4fe-9c50-4669-b04c-729f93edfd3d' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarSecondaryParcelID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '21c1c4fe-9c50-4669-b04c-729f93edfd3d',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100005,
            'CoStarSecondaryParcelID',
            'Co Star Secondary Parcel ID',
            'The Marion County Parcel matched from CoStar''s "Parcel Number 2(Max)", when it differs from ParcelID and itself resolves to a real parcel. NULL does not mean no second parcel exists -- CoStar''s Min/Max is an outer bound, not a full membership list (see this migration''s header comment); it means we could not resolve the Max end specifically.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '241c157b-77da-4843-b8df-6cff3254c000' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarIsMultiParcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '241c157b-77da-4843-b8df-6cff3254c000',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100006,
            'CoStarIsMultiParcel',
            'Co Star Is Multi Parcel',
            'True when CoStar''s own "Parcel Number 1(Min)" and "Parcel Number 2(Max)" differ -- CoStar''s signal that this property spans more than one parcel. Any per-unit/per-key/per-SF assessed-value figure derived from this row should be flagged as partial/incomplete when this is true, since we generally cannot enumerate every constituent parcel (see this migration''s header comment) and CoStarNumberOfUnits/CoStarRBA/CoStarRooms are whole-property aggregates that a single matched parcel''s AV does not fully cover.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'fc6198c2-fff5-4ff0-9cfa-081985958a78' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'MatchMethod')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'fc6198c2-fff5-4ff0-9cfa-081985958a78',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100007,
            'MatchMethod',
            'Match Method',
            'How ParcelID was resolved: ParcelNumberMin (exact match on the stripped "Parcel Number 1(Min)"), ParcelNumberMax (Min failed, Max matched), Address (both parcel-number attempts failed, a normalized-address match succeeded), or NULL (nothing matched).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1d463c88-0f7e-4ace-ab46-4de7aee15601' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarAddress')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1d463c88-0f7e-4ace-ab46-4de7aee15601',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100008,
            'CoStarAddress',
            'Co Star Address',
            'CoStar "Property Address".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7996b780-2b4f-463f-9e77-d9a829903d48' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarPropertyName')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7996b780-2b4f-463f-9e77-d9a829903d48',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100009,
            'CoStarPropertyName',
            'Co Star Property Name',
            'CoStar "Property Name".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a20f0c67-4e45-45a4-b300-d2c0df820649' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarPropertyType')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a20f0c67-4e45-45a4-b300-d2c0df820649',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100010,
            'CoStarPropertyType',
            'Co Star Property Type',
            'CoStar "Property Type" (e.g. Multifamily, Office, Retail, Industrial, Hospitality).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b1d98370-3550-431c-81fa-bf8278752795' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarSecondaryType')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b1d98370-3550-431c-81fa-bf8278752795',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100011,
            'CoStarSecondaryType',
            'Co Star Secondary Type',
            'CoStar "Secondary Type" -- a finer-grained classification than CoStarPropertyType.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c9e99259-3631-4dad-b3e3-3f76494477a0' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarCity')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c9e99259-3631-4dad-b3e3-3f76494477a0',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100012,
            'CoStarCity',
            'Co Star City',
            'CoStar "City".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b6dedd0b-b2b9-4c6c-81a8-d2ffcf2484b4' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarState')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b6dedd0b-b2b9-4c6c-81a8-d2ffcf2484b4',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100013,
            'CoStarState',
            'Co Star State',
            'CoStar "State".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9c659a0d-aa90-4f3b-9ffb-fc5d45417af0' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarZip')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9c659a0d-aa90-4f3b-9ffb-fc5d45417af0',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100014,
            'CoStarZip',
            'Co Star Zip',
            'CoStar "Zip".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c780140c-b3d7-447e-84d1-0b25682d363c' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarCountyName')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c780140c-b3d7-447e-84d1-0b25682d363c',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100015,
            'CoStarCountyName',
            'Co Star County Name',
            'CoStar "County Name".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '25caa70d-436c-447a-baeb-45447ff58e49' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarLatitude')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '25caa70d-436c-447a-baeb-45447ff58e49',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100016,
            'CoStarLatitude',
            'Co Star Latitude',
            'CoStar "Latitude".',
            'decimal',
            9,
            10,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd919367c-549d-4cd6-b7bd-48e110bd433f' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarLongitude')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd919367c-549d-4cd6-b7bd-48e110bd433f',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100017,
            'CoStarLongitude',
            'Co Star Longitude',
            'CoStar "Longitude".',
            'decimal',
            9,
            10,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'da6158b9-743f-4fc3-952b-a913bf283f15' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarParcelNumberMin')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'da6158b9-743f-4fc3-952b-a913bf283f15',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100018,
            'CoStarParcelNumberMin',
            'Co Star Parcel Number Min',
            'CoStar "Parcel Number 1(Min)", raw as exported (with punctuation, e.g. "49-11-01-240-261.002-101") -- kept for audit; ParcelID is the resolved match after stripping punctuation.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0459361c-64d9-489a-bfd2-d724b87ec610' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarParcelNumberMax')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0459361c-64d9-489a-bfd2-d724b87ec610',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100019,
            'CoStarParcelNumberMax',
            'Co Star Parcel Number Max',
            'CoStar "Parcel Number 2(Max)", raw as exported. Equal to CoStarParcelNumberMin for a single-parcel property; different for a multi-parcel one (see CoStarIsMultiParcel).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2352655f-4482-4e7a-a362-0bbcabc1d87a' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarOwnerName')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2352655f-4482-4e7a-a362-0bbcabc1d87a',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100020,
            'CoStarOwnerName',
            'Co Star Owner Name',
            'CoStar "Owner Name" -- CoStar carries three distinct owner fields (this one, RecordedOwnerName, TrueOwnerName) that routinely disagree (e.g. a management company name here vs. the actual holding LLC in RecordedOwnerName) -- do not assume they match each other or indiana_tax.CountyAssessorRecord.OwnerName.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f5cb0838-b567-49b4-985d-48a073288f3e' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarRecordedOwnerName')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f5cb0838-b567-49b4-985d-48a073288f3e',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100021,
            'CoStarRecordedOwnerName',
            'Co Star Recorded Owner Name',
            'CoStar "Recorded Owner Name" -- see CoStarOwnerName''s comment on why this often differs from it.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd9983ffd-af96-4d36-aa15-38ae95678bc6' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarTrueOwnerName')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd9983ffd-af96-4d36-aa15-38ae95678bc6',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100022,
            'CoStarTrueOwnerName',
            'Co Star True Owner Name',
            'CoStar "True Owner Name" -- see CoStarOwnerName''s comment.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b82e8441-e900-49c2-921b-ba41554ad868' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarNumberOfUnits')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b82e8441-e900-49c2-921b-ba41554ad868',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100023,
            'CoStarNumberOfUnits',
            'Co Star Number Of Units',
            'CoStar "Number of Units" -- whole-property unit count for multifamily/student housing, the correct denominator for a per-unit comparison (see CoStarIsMultiParcel for why the AV numerator may only be partial).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '23f84d9b-a00e-4c57-8972-5b2216849b8f' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarRooms')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '23f84d9b-a00e-4c57-8972-5b2216849b8f',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100024,
            'CoStarRooms',
            'Co Star Rooms',
            'CoStar "Rooms" -- whole-property room/key count for hospitality properties.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5346d2bf-5cb0-4626-8ac9-52687208da27' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarRBA')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5346d2bf-5cb0-4626-8ac9-52687208da27',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100025,
            'CoStarRBA',
            'Co Star RBA',
            'CoStar "RBA" (Rentable Building Area, SF) -- whole-property building square footage for office/industrial/retail.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f9fc4764-1b01-4feb-b417-a252c7636c43' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarTotalBuildings')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f9fc4764-1b01-4feb-b417-a252c7636c43',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100026,
            'CoStarTotalBuildings',
            'Co Star Total Buildings',
            'CoStar "Total Buildings" -- number of distinct buildings on the property (independent of parcel count).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3b8c2a7f-b338-45b4-a851-3810fc3a048b' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarLandAreaAcres')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3b8c2a7f-b338-45b4-a851-3810fc3a048b',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100027,
            'CoStarLandAreaAcres',
            'Co Star Land Area Acres',
            'CoStar "Land Area (AC)".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '606e3e65-330f-49eb-bea3-ad01c8df9ba0' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarLandAreaSF')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '606e3e65-330f-49eb-bea3-ad01c8df9ba0',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100028,
            'CoStarLandAreaSF',
            'Co Star Land Area SF',
            'CoStar "Land Area (SF)".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bd83c9a3-ecc2-4e36-8d0e-28ef7f604378' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarNumberOfStories')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bd83c9a3-ecc2-4e36-8d0e-28ef7f604378',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100029,
            'CoStarNumberOfStories',
            'Co Star Number Of Stories',
            'CoStar "Number of Stories".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '482c2626-8828-4b85-a3d0-5c1c6798338f' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarYearBuilt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '482c2626-8828-4b85-a3d0-5c1c6798338f',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100030,
            'CoStarYearBuilt',
            'Co Star Year Built',
            'CoStar "Year Built".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3495063c-83ab-4752-88f8-9a71d6df291a' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarYearRenovated')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3495063c-83ab-4752-88f8-9a71d6df291a',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100031,
            'CoStarYearRenovated',
            'Co Star Year Renovated',
            'CoStar "Year Renovated".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '76f75678-a1c4-4121-91b8-37e8d1ac020a' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarBuildingClass')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '76f75678-a1c4-4121-91b8-37e8d1ac020a',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100032,
            'CoStarBuildingClass',
            'Co Star Building Class',
            'CoStar "Building Class" (A/B/C).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd0b46091-0731-4fc2-a077-ca22a1ae81c7' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarStarRating')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd0b46091-0731-4fc2-a077-ca22a1ae81c7',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100033,
            'CoStarStarRating',
            'Co Star Star Rating',
            'CoStar "Star Rating" (1-5).',
            'tinyint',
            1,
            3,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b1d8799b-1fcc-460c-808f-4a3d89910cd1' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarLastSalePrice')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b1d8799b-1fcc-460c-808f-4a3d89910cd1',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100034,
            'CoStarLastSalePrice',
            'Co Star Last Sale Price',
            'CoStar "Last Sale Price".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b6a3b0ac-f4a3-40dd-abcc-b1965eb7ec8f' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarLastSaleDate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b6a3b0ac-f4a3-40dd-abcc-b1965eb7ec8f',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100035,
            'CoStarLastSaleDate',
            'Co Star Last Sale Date',
            'CoStar "Last Sale Date".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '07714a1f-2d34-4f56-bbf4-e689d754522e' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarForSalePrice')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '07714a1f-2d34-4f56-bbf4-e689d754522e',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100036,
            'CoStarForSalePrice',
            'Co Star For Sale Price',
            'CoStar "For Sale Price" -- current asking price, if actively listed (see CoStarForSaleStatus).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'af140b4f-25d5-41ae-9274-2ed15ae03d7f' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarForSalePricePerUnit')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'af140b4f-25d5-41ae-9274-2ed15ae03d7f',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100037,
            'CoStarForSalePricePerUnit',
            'Co Star For Sale Price Per Unit',
            'CoStar "For Sale Price Per Unit".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '15710747-4323-4e3e-98a8-16fee1692137' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarForSalePricePerSF')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '15710747-4323-4e3e-98a8-16fee1692137',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100038,
            'CoStarForSalePricePerSF',
            'Co Star For Sale Price Per SF',
            'CoStar "For Sale Price Per SF".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '62f4b02e-4a85-40b3-96d1-f19294b12389' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarForSalePricePerRoom')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '62f4b02e-4a85-40b3-96d1-f19294b12389',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100039,
            'CoStarForSalePricePerRoom',
            'Co Star For Sale Price Per Room',
            'CoStar "For Sale Price Per Room" -- hospitality only.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '18e9cc5b-6aa2-4c12-9646-bc7db10c0643' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarForSaleStatus')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '18e9cc5b-6aa2-4c12-9646-bc7db10c0643',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100040,
            'CoStarForSaleStatus',
            'Co Star For Sale Status',
            'CoStar "For Sale Status".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6a371e90-24ce-4598-8884-3e41acbf321d' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarCapRate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6a371e90-24ce-4598-8884-3e41acbf321d',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100041,
            'CoStarCapRate',
            'Co Star Cap Rate',
            'CoStar "Cap Rate", already a plain decimal percentage (e.g. 6.12 means 6.12%), not a 0-1 fraction.',
            'decimal',
            5,
            9,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '031c57f1-b8ea-4b68-8a3a-2062fb1bb308' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarTaxesTotal')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '031c57f1-b8ea-4b68-8a3a-2062fb1bb308',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100042,
            'CoStarTaxesTotal',
            'Co Star Taxes Total',
            'CoStar "Taxes Total" -- CoStar''s own figure for this property''s total tax bill, useful as an independent cross-check against indiana_tax.TaxHistoryYear/CountyAssessorRecord.NetAnnualTax for the matched parcel(s).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f4f39e47-2213-4d94-a602-6922ce80d3c7' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarTaxesPerSF')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f4f39e47-2213-4d94-a602-6922ce80d3c7',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100043,
            'CoStarTaxesPerSF',
            'Co Star Taxes Per SF',
            'CoStar "Taxes Per SF".',
            'decimal',
            5,
            9,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '51ea683a-face-476c-adda-a3dda8ae8284' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarTaxYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '51ea683a-face-476c-adda-a3dda8ae8284',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100044,
            'CoStarTaxYear',
            'Co Star Tax Year',
            'CoStar "Tax Year" -- the year CoStarTaxesTotal/CoStarTaxesPerSF apply to; compare against indiana_tax.Assessment.AssessmentYear before treating the two sources as describing the same year.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'dacd77a7-2201-4696-a121-5af7390eccb6' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarAvgAskingPerSF')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'dacd77a7-2201-4696-a121-5af7390eccb6',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100045,
            'CoStarAvgAskingPerSF',
            'Co Star Avg Asking Per SF',
            'CoStar "Avg Asking/SF".',
            'decimal',
            5,
            9,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a88b7f77-6ebd-4bae-a10e-afe9f891293a' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarAvgAskingPerUnit')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a88b7f77-6ebd-4bae-a10e-afe9f891293a',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100046,
            'CoStarAvgAskingPerUnit',
            'Co Star Avg Asking Per Unit',
            'CoStar "Avg Asking/Unit".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9df40800-2580-4e3f-85af-32ac3ca233cb' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarAvgEffectivePerSF')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9df40800-2580-4e3f-85af-32ac3ca233cb',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100047,
            'CoStarAvgEffectivePerSF',
            'Co Star Avg Effective Per SF',
            'CoStar "Avg Effective/SF".',
            'decimal',
            5,
            9,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '22936493-d586-4989-8eb2-7ac8a23e4a0c' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarAvgEffectivePerUnit')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '22936493-d586-4989-8eb2-7ac8a23e4a0c',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100048,
            'CoStarAvgEffectivePerUnit',
            'Co Star Avg Effective Per Unit',
            'CoStar "Avg Effective/Unit".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd8574c33-5e8e-4ac0-8317-32bb3489df02' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarPercentLeased')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd8574c33-5e8e-4ac0-8317-32bb3489df02',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100049,
            'CoStarPercentLeased',
            'Co Star Percent Leased',
            'CoStar "Percent Leased", already a plain decimal percentage.',
            'decimal',
            5,
            6,
            3,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '33e73cad-a0eb-4e1f-b3d9-396cf04da8e6' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarVacancyPct')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '33e73cad-a0eb-4e1f-b3d9-396cf04da8e6',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100050,
            'CoStarVacancyPct',
            'Co Star Vacancy Pct',
            'CoStar "Vacancy %", already a plain decimal percentage.',
            'decimal',
            5,
            6,
            3,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1fe474c5-f02f-4198-b627-8ed9522b8d6c' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarDaysOnMarket')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1fe474c5-f02f-4198-b627-8ed9522b8d6c',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100051,
            'CoStarDaysOnMarket',
            'Co Star Days On Market',
            'CoStar "Days On Market".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '449e558b-d949-443d-8a88-239e7b401c90' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarSubmarketName')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '449e558b-d949-443d-8a88-239e7b401c90',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100052,
            'CoStarSubmarketName',
            'Co Star Submarket Name',
            'CoStar "Submarket Name".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e9ac21dd-088a-4df1-ac71-879eb96decf7' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarMarketName')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e9ac21dd-088a-4df1-ac71-879eb96decf7',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100053,
            'CoStarMarketName',
            'Co Star Market Name',
            'CoStar "Market Name".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '85052874-cb7c-4e95-bebc-9b6078bfa311' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '85052874-cb7c-4e95-bebc-9b6078bfa311',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100054,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c1ed1cb8-b279-4afe-af76-b04f3d20c473' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c1ed1cb8-b279-4afe-af76-b04f3d20c473',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100055,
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

/* SQL text to insert entity field value with ID a4149a52-42e9-4d13-8c34-df28e503c15d */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('a4149a52-42e9-4d13-8c34-df28e503c15d', 'FC6198C2-FFF5-4FF0-9CFA-081985958A78', 1, 'Address', 'Address', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID f95672b0-a35b-4e7d-ba6c-4d2be2fc8ba1 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('f95672b0-a35b-4e7d-ba6c-4d2be2fc8ba1', 'FC6198C2-FFF5-4FF0-9CFA-081985958A78', 2, 'ParcelNumberMax', 'ParcelNumberMax', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 25d48d49-ac3e-4da3-b46c-cfed4cd4119c */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('25d48d49-ac3e-4da3-b46c-cfed4cd4119c', 'FC6198C2-FFF5-4FF0-9CFA-081985958A78', 3, 'ParcelNumberMin', 'ParcelNumberMin', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID FC6198C2-FFF5-4FF0-9CFA-081985958A78 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='FC6198C2-FFF5-4FF0-9CFA-081985958A78';


/* Create Entity Relationship: Parcels -> Co Star Properties (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'd524e9ff-bc7e-4265-8463-68a99a96ca67'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('d524e9ff-bc7e-4265-8463-68a99a96ca67', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', 'ParcelID', 'One To Many', 1, 1, 8, GETUTCDATE(), GETUTCDATE())
   END;
                    
/* Create Entity Relationship: Parcels -> Co Star Properties (One To Many via CoStarSecondaryParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '9260494a-d113-4b60-af35-a97a113d2841'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('9260494a-d113-4b60-af35-a97a113d2841', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', 'CoStarSecondaryParcelID', 'One To Many', 1, 1, 9, GETUTCDATE(), GETUTCDATE())
   END;

/* Index for Foreign Keys for CoStarProperty */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Properties
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table CoStarProperty
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CoStarProperty_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CoStarProperty]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CoStarProperty_ParcelID ON [indiana_tax].[CoStarProperty] ([ParcelID]);

-- Index for foreign key CoStarSecondaryParcelID in table CoStarProperty
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CoStarProperty_CoStarSecondaryParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CoStarProperty]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CoStarProperty_CoStarSecondaryParcelID ON [indiana_tax].[CoStarProperty] ([CoStarSecondaryParcelID]);

/* SQL text to update entity field related entity name field map for entity field ID C77E80D4-474A-4EA4-8FF9-EE8D6BE6CB08 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='C77E80D4-474A-4EA4-8FF9-EE8D6BE6CB08', @RelatedEntityNameFieldMap='Parcel';

/* SQL text to update entity field related entity name field map for entity field ID 21C1C4FE-9C50-4669-B04C-729F93EDFD3D */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='21C1C4FE-9C50-4669-B04C-729F93EDFD3D', @RelatedEntityNameFieldMap='CoStarSecondaryParcel';

/* Base View SQL for Co Star Properties */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Properties
-- Item: vwCoStarProperties
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Co Star Properties
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  CoStarProperty
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwCoStarProperties]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwCoStarProperties];
GO

CREATE VIEW [indiana_tax].[vwCoStarProperties]
AS
SELECT
    c.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    indianataxParcel_CoStarSecondaryParcelID.[ParcelNumber] AS [CoStarSecondaryParcel]
FROM
    [indiana_tax].[CoStarProperty] AS c
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [c].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_CoStarSecondaryParcelID
  ON
    [c].[CoStarSecondaryParcelID] = indianataxParcel_CoStarSecondaryParcelID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwCoStarProperties] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Co Star Properties */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Properties
-- Item: Permissions for vwCoStarProperties
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwCoStarProperties] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Co Star Properties */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Properties
-- Item: spCreateCoStarProperty
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR CoStarProperty
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateCoStarProperty]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateCoStarProperty];
GO

CREATE PROCEDURE [indiana_tax].[spCreateCoStarProperty]
    @ID uniqueidentifier = NULL,
    @CoStarPropertyID int,
    @SourceExportFile nvarchar(100),
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @CoStarSecondaryParcelID_Clear bit = 0,
    @CoStarSecondaryParcelID uniqueidentifier = NULL,
    @CoStarIsMultiParcel bit = NULL,
    @MatchMethod_Clear bit = 0,
    @MatchMethod nvarchar(20) = NULL,
    @CoStarAddress_Clear bit = 0,
    @CoStarAddress nvarchar(200) = NULL,
    @CoStarPropertyName_Clear bit = 0,
    @CoStarPropertyName nvarchar(200) = NULL,
    @CoStarPropertyType_Clear bit = 0,
    @CoStarPropertyType nvarchar(50) = NULL,
    @CoStarSecondaryType_Clear bit = 0,
    @CoStarSecondaryType nvarchar(50) = NULL,
    @CoStarCity_Clear bit = 0,
    @CoStarCity nvarchar(100) = NULL,
    @CoStarState_Clear bit = 0,
    @CoStarState nvarchar(10) = NULL,
    @CoStarZip_Clear bit = 0,
    @CoStarZip nvarchar(20) = NULL,
    @CoStarCountyName_Clear bit = 0,
    @CoStarCountyName nvarchar(50) = NULL,
    @CoStarLatitude_Clear bit = 0,
    @CoStarLatitude decimal(10, 6) = NULL,
    @CoStarLongitude_Clear bit = 0,
    @CoStarLongitude decimal(10, 6) = NULL,
    @CoStarParcelNumberMin_Clear bit = 0,
    @CoStarParcelNumberMin nvarchar(40) = NULL,
    @CoStarParcelNumberMax_Clear bit = 0,
    @CoStarParcelNumberMax nvarchar(40) = NULL,
    @CoStarOwnerName_Clear bit = 0,
    @CoStarOwnerName nvarchar(300) = NULL,
    @CoStarRecordedOwnerName_Clear bit = 0,
    @CoStarRecordedOwnerName nvarchar(300) = NULL,
    @CoStarTrueOwnerName_Clear bit = 0,
    @CoStarTrueOwnerName nvarchar(300) = NULL,
    @CoStarNumberOfUnits_Clear bit = 0,
    @CoStarNumberOfUnits int = NULL,
    @CoStarRooms_Clear bit = 0,
    @CoStarRooms int = NULL,
    @CoStarRBA_Clear bit = 0,
    @CoStarRBA int = NULL,
    @CoStarTotalBuildings_Clear bit = 0,
    @CoStarTotalBuildings int = NULL,
    @CoStarLandAreaAcres_Clear bit = 0,
    @CoStarLandAreaAcres decimal(10, 4) = NULL,
    @CoStarLandAreaSF_Clear bit = 0,
    @CoStarLandAreaSF decimal(14, 2) = NULL,
    @CoStarNumberOfStories_Clear bit = 0,
    @CoStarNumberOfStories int = NULL,
    @CoStarYearBuilt_Clear bit = 0,
    @CoStarYearBuilt smallint = NULL,
    @CoStarYearRenovated_Clear bit = 0,
    @CoStarYearRenovated smallint = NULL,
    @CoStarBuildingClass_Clear bit = 0,
    @CoStarBuildingClass nvarchar(10) = NULL,
    @CoStarStarRating_Clear bit = 0,
    @CoStarStarRating tinyint = NULL,
    @CoStarLastSalePrice_Clear bit = 0,
    @CoStarLastSalePrice decimal(14, 2) = NULL,
    @CoStarLastSaleDate_Clear bit = 0,
    @CoStarLastSaleDate date = NULL,
    @CoStarForSalePrice_Clear bit = 0,
    @CoStarForSalePrice decimal(14, 2) = NULL,
    @CoStarForSalePricePerUnit_Clear bit = 0,
    @CoStarForSalePricePerUnit decimal(14, 2) = NULL,
    @CoStarForSalePricePerSF_Clear bit = 0,
    @CoStarForSalePricePerSF decimal(14, 2) = NULL,
    @CoStarForSalePricePerRoom_Clear bit = 0,
    @CoStarForSalePricePerRoom decimal(14, 2) = NULL,
    @CoStarForSaleStatus_Clear bit = 0,
    @CoStarForSaleStatus nvarchar(10) = NULL,
    @CoStarCapRate_Clear bit = 0,
    @CoStarCapRate decimal(9, 4) = NULL,
    @CoStarTaxesTotal_Clear bit = 0,
    @CoStarTaxesTotal decimal(14, 2) = NULL,
    @CoStarTaxesPerSF_Clear bit = 0,
    @CoStarTaxesPerSF decimal(9, 4) = NULL,
    @CoStarTaxYear_Clear bit = 0,
    @CoStarTaxYear smallint = NULL,
    @CoStarAvgAskingPerSF_Clear bit = 0,
    @CoStarAvgAskingPerSF decimal(9, 4) = NULL,
    @CoStarAvgAskingPerUnit_Clear bit = 0,
    @CoStarAvgAskingPerUnit decimal(14, 2) = NULL,
    @CoStarAvgEffectivePerSF_Clear bit = 0,
    @CoStarAvgEffectivePerSF decimal(9, 4) = NULL,
    @CoStarAvgEffectivePerUnit_Clear bit = 0,
    @CoStarAvgEffectivePerUnit decimal(14, 2) = NULL,
    @CoStarPercentLeased_Clear bit = 0,
    @CoStarPercentLeased decimal(6, 3) = NULL,
    @CoStarVacancyPct_Clear bit = 0,
    @CoStarVacancyPct decimal(6, 3) = NULL,
    @CoStarDaysOnMarket_Clear bit = 0,
    @CoStarDaysOnMarket int = NULL,
    @CoStarSubmarketName_Clear bit = 0,
    @CoStarSubmarketName nvarchar(100) = NULL,
    @CoStarMarketName_Clear bit = 0,
    @CoStarMarketName nvarchar(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[CoStarProperty]
            (
                [ID],
                [CoStarPropertyID],
                [SourceExportFile],
                [ParcelID],
                [CoStarSecondaryParcelID],
                [CoStarIsMultiParcel],
                [MatchMethod],
                [CoStarAddress],
                [CoStarPropertyName],
                [CoStarPropertyType],
                [CoStarSecondaryType],
                [CoStarCity],
                [CoStarState],
                [CoStarZip],
                [CoStarCountyName],
                [CoStarLatitude],
                [CoStarLongitude],
                [CoStarParcelNumberMin],
                [CoStarParcelNumberMax],
                [CoStarOwnerName],
                [CoStarRecordedOwnerName],
                [CoStarTrueOwnerName],
                [CoStarNumberOfUnits],
                [CoStarRooms],
                [CoStarRBA],
                [CoStarTotalBuildings],
                [CoStarLandAreaAcres],
                [CoStarLandAreaSF],
                [CoStarNumberOfStories],
                [CoStarYearBuilt],
                [CoStarYearRenovated],
                [CoStarBuildingClass],
                [CoStarStarRating],
                [CoStarLastSalePrice],
                [CoStarLastSaleDate],
                [CoStarForSalePrice],
                [CoStarForSalePricePerUnit],
                [CoStarForSalePricePerSF],
                [CoStarForSalePricePerRoom],
                [CoStarForSaleStatus],
                [CoStarCapRate],
                [CoStarTaxesTotal],
                [CoStarTaxesPerSF],
                [CoStarTaxYear],
                [CoStarAvgAskingPerSF],
                [CoStarAvgAskingPerUnit],
                [CoStarAvgEffectivePerSF],
                [CoStarAvgEffectivePerUnit],
                [CoStarPercentLeased],
                [CoStarVacancyPct],
                [CoStarDaysOnMarket],
                [CoStarSubmarketName],
                [CoStarMarketName]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @CoStarPropertyID,
                @SourceExportFile,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @CoStarSecondaryParcelID_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSecondaryParcelID, NULL) END,
                ISNULL(@CoStarIsMultiParcel, 0),
                CASE WHEN @MatchMethod_Clear = 1 THEN NULL ELSE ISNULL(@MatchMethod, NULL) END,
                CASE WHEN @CoStarAddress_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAddress, NULL) END,
                CASE WHEN @CoStarPropertyName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyName, NULL) END,
                CASE WHEN @CoStarPropertyType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyType, NULL) END,
                CASE WHEN @CoStarSecondaryType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSecondaryType, NULL) END,
                CASE WHEN @CoStarCity_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCity, NULL) END,
                CASE WHEN @CoStarState_Clear = 1 THEN NULL ELSE ISNULL(@CoStarState, NULL) END,
                CASE WHEN @CoStarZip_Clear = 1 THEN NULL ELSE ISNULL(@CoStarZip, NULL) END,
                CASE WHEN @CoStarCountyName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCountyName, NULL) END,
                CASE WHEN @CoStarLatitude_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLatitude, NULL) END,
                CASE WHEN @CoStarLongitude_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLongitude, NULL) END,
                CASE WHEN @CoStarParcelNumberMin_Clear = 1 THEN NULL ELSE ISNULL(@CoStarParcelNumberMin, NULL) END,
                CASE WHEN @CoStarParcelNumberMax_Clear = 1 THEN NULL ELSE ISNULL(@CoStarParcelNumberMax, NULL) END,
                CASE WHEN @CoStarOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarOwnerName, NULL) END,
                CASE WHEN @CoStarRecordedOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRecordedOwnerName, NULL) END,
                CASE WHEN @CoStarTrueOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTrueOwnerName, NULL) END,
                CASE WHEN @CoStarNumberOfUnits_Clear = 1 THEN NULL ELSE ISNULL(@CoStarNumberOfUnits, NULL) END,
                CASE WHEN @CoStarRooms_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRooms, NULL) END,
                CASE WHEN @CoStarRBA_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRBA, NULL) END,
                CASE WHEN @CoStarTotalBuildings_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTotalBuildings, NULL) END,
                CASE WHEN @CoStarLandAreaAcres_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLandAreaAcres, NULL) END,
                CASE WHEN @CoStarLandAreaSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLandAreaSF, NULL) END,
                CASE WHEN @CoStarNumberOfStories_Clear = 1 THEN NULL ELSE ISNULL(@CoStarNumberOfStories, NULL) END,
                CASE WHEN @CoStarYearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@CoStarYearBuilt, NULL) END,
                CASE WHEN @CoStarYearRenovated_Clear = 1 THEN NULL ELSE ISNULL(@CoStarYearRenovated, NULL) END,
                CASE WHEN @CoStarBuildingClass_Clear = 1 THEN NULL ELSE ISNULL(@CoStarBuildingClass, NULL) END,
                CASE WHEN @CoStarStarRating_Clear = 1 THEN NULL ELSE ISNULL(@CoStarStarRating, NULL) END,
                CASE WHEN @CoStarLastSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLastSalePrice, NULL) END,
                CASE WHEN @CoStarLastSaleDate_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLastSaleDate, NULL) END,
                CASE WHEN @CoStarForSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePrice, NULL) END,
                CASE WHEN @CoStarForSalePricePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerUnit, NULL) END,
                CASE WHEN @CoStarForSalePricePerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerSF, NULL) END,
                CASE WHEN @CoStarForSalePricePerRoom_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerRoom, NULL) END,
                CASE WHEN @CoStarForSaleStatus_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSaleStatus, NULL) END,
                CASE WHEN @CoStarCapRate_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCapRate, NULL) END,
                CASE WHEN @CoStarTaxesTotal_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxesTotal, NULL) END,
                CASE WHEN @CoStarTaxesPerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxesPerSF, NULL) END,
                CASE WHEN @CoStarTaxYear_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxYear, NULL) END,
                CASE WHEN @CoStarAvgAskingPerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgAskingPerSF, NULL) END,
                CASE WHEN @CoStarAvgAskingPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgAskingPerUnit, NULL) END,
                CASE WHEN @CoStarAvgEffectivePerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgEffectivePerSF, NULL) END,
                CASE WHEN @CoStarAvgEffectivePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgEffectivePerUnit, NULL) END,
                CASE WHEN @CoStarPercentLeased_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPercentLeased, NULL) END,
                CASE WHEN @CoStarVacancyPct_Clear = 1 THEN NULL ELSE ISNULL(@CoStarVacancyPct, NULL) END,
                CASE WHEN @CoStarDaysOnMarket_Clear = 1 THEN NULL ELSE ISNULL(@CoStarDaysOnMarket, NULL) END,
                CASE WHEN @CoStarSubmarketName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSubmarketName, NULL) END,
                CASE WHEN @CoStarMarketName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarMarketName, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[CoStarProperty]
            (
                [CoStarPropertyID],
                [SourceExportFile],
                [ParcelID],
                [CoStarSecondaryParcelID],
                [CoStarIsMultiParcel],
                [MatchMethod],
                [CoStarAddress],
                [CoStarPropertyName],
                [CoStarPropertyType],
                [CoStarSecondaryType],
                [CoStarCity],
                [CoStarState],
                [CoStarZip],
                [CoStarCountyName],
                [CoStarLatitude],
                [CoStarLongitude],
                [CoStarParcelNumberMin],
                [CoStarParcelNumberMax],
                [CoStarOwnerName],
                [CoStarRecordedOwnerName],
                [CoStarTrueOwnerName],
                [CoStarNumberOfUnits],
                [CoStarRooms],
                [CoStarRBA],
                [CoStarTotalBuildings],
                [CoStarLandAreaAcres],
                [CoStarLandAreaSF],
                [CoStarNumberOfStories],
                [CoStarYearBuilt],
                [CoStarYearRenovated],
                [CoStarBuildingClass],
                [CoStarStarRating],
                [CoStarLastSalePrice],
                [CoStarLastSaleDate],
                [CoStarForSalePrice],
                [CoStarForSalePricePerUnit],
                [CoStarForSalePricePerSF],
                [CoStarForSalePricePerRoom],
                [CoStarForSaleStatus],
                [CoStarCapRate],
                [CoStarTaxesTotal],
                [CoStarTaxesPerSF],
                [CoStarTaxYear],
                [CoStarAvgAskingPerSF],
                [CoStarAvgAskingPerUnit],
                [CoStarAvgEffectivePerSF],
                [CoStarAvgEffectivePerUnit],
                [CoStarPercentLeased],
                [CoStarVacancyPct],
                [CoStarDaysOnMarket],
                [CoStarSubmarketName],
                [CoStarMarketName]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @CoStarPropertyID,
                @SourceExportFile,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @CoStarSecondaryParcelID_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSecondaryParcelID, NULL) END,
                ISNULL(@CoStarIsMultiParcel, 0),
                CASE WHEN @MatchMethod_Clear = 1 THEN NULL ELSE ISNULL(@MatchMethod, NULL) END,
                CASE WHEN @CoStarAddress_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAddress, NULL) END,
                CASE WHEN @CoStarPropertyName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyName, NULL) END,
                CASE WHEN @CoStarPropertyType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyType, NULL) END,
                CASE WHEN @CoStarSecondaryType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSecondaryType, NULL) END,
                CASE WHEN @CoStarCity_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCity, NULL) END,
                CASE WHEN @CoStarState_Clear = 1 THEN NULL ELSE ISNULL(@CoStarState, NULL) END,
                CASE WHEN @CoStarZip_Clear = 1 THEN NULL ELSE ISNULL(@CoStarZip, NULL) END,
                CASE WHEN @CoStarCountyName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCountyName, NULL) END,
                CASE WHEN @CoStarLatitude_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLatitude, NULL) END,
                CASE WHEN @CoStarLongitude_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLongitude, NULL) END,
                CASE WHEN @CoStarParcelNumberMin_Clear = 1 THEN NULL ELSE ISNULL(@CoStarParcelNumberMin, NULL) END,
                CASE WHEN @CoStarParcelNumberMax_Clear = 1 THEN NULL ELSE ISNULL(@CoStarParcelNumberMax, NULL) END,
                CASE WHEN @CoStarOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarOwnerName, NULL) END,
                CASE WHEN @CoStarRecordedOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRecordedOwnerName, NULL) END,
                CASE WHEN @CoStarTrueOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTrueOwnerName, NULL) END,
                CASE WHEN @CoStarNumberOfUnits_Clear = 1 THEN NULL ELSE ISNULL(@CoStarNumberOfUnits, NULL) END,
                CASE WHEN @CoStarRooms_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRooms, NULL) END,
                CASE WHEN @CoStarRBA_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRBA, NULL) END,
                CASE WHEN @CoStarTotalBuildings_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTotalBuildings, NULL) END,
                CASE WHEN @CoStarLandAreaAcres_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLandAreaAcres, NULL) END,
                CASE WHEN @CoStarLandAreaSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLandAreaSF, NULL) END,
                CASE WHEN @CoStarNumberOfStories_Clear = 1 THEN NULL ELSE ISNULL(@CoStarNumberOfStories, NULL) END,
                CASE WHEN @CoStarYearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@CoStarYearBuilt, NULL) END,
                CASE WHEN @CoStarYearRenovated_Clear = 1 THEN NULL ELSE ISNULL(@CoStarYearRenovated, NULL) END,
                CASE WHEN @CoStarBuildingClass_Clear = 1 THEN NULL ELSE ISNULL(@CoStarBuildingClass, NULL) END,
                CASE WHEN @CoStarStarRating_Clear = 1 THEN NULL ELSE ISNULL(@CoStarStarRating, NULL) END,
                CASE WHEN @CoStarLastSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLastSalePrice, NULL) END,
                CASE WHEN @CoStarLastSaleDate_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLastSaleDate, NULL) END,
                CASE WHEN @CoStarForSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePrice, NULL) END,
                CASE WHEN @CoStarForSalePricePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerUnit, NULL) END,
                CASE WHEN @CoStarForSalePricePerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerSF, NULL) END,
                CASE WHEN @CoStarForSalePricePerRoom_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerRoom, NULL) END,
                CASE WHEN @CoStarForSaleStatus_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSaleStatus, NULL) END,
                CASE WHEN @CoStarCapRate_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCapRate, NULL) END,
                CASE WHEN @CoStarTaxesTotal_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxesTotal, NULL) END,
                CASE WHEN @CoStarTaxesPerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxesPerSF, NULL) END,
                CASE WHEN @CoStarTaxYear_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxYear, NULL) END,
                CASE WHEN @CoStarAvgAskingPerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgAskingPerSF, NULL) END,
                CASE WHEN @CoStarAvgAskingPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgAskingPerUnit, NULL) END,
                CASE WHEN @CoStarAvgEffectivePerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgEffectivePerSF, NULL) END,
                CASE WHEN @CoStarAvgEffectivePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgEffectivePerUnit, NULL) END,
                CASE WHEN @CoStarPercentLeased_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPercentLeased, NULL) END,
                CASE WHEN @CoStarVacancyPct_Clear = 1 THEN NULL ELSE ISNULL(@CoStarVacancyPct, NULL) END,
                CASE WHEN @CoStarDaysOnMarket_Clear = 1 THEN NULL ELSE ISNULL(@CoStarDaysOnMarket, NULL) END,
                CASE WHEN @CoStarSubmarketName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSubmarketName, NULL) END,
                CASE WHEN @CoStarMarketName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarMarketName, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwCoStarProperties] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateCoStarProperty] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Co Star Properties */

GRANT EXECUTE ON [indiana_tax].[spCreateCoStarProperty] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Co Star Properties */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Properties
-- Item: spUpdateCoStarProperty
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR CoStarProperty
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateCoStarProperty]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateCoStarProperty];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateCoStarProperty]
    @ID uniqueidentifier,
    @CoStarPropertyID int = NULL,
    @SourceExportFile nvarchar(100) = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @CoStarSecondaryParcelID_Clear bit = 0,
    @CoStarSecondaryParcelID uniqueidentifier = NULL,
    @CoStarIsMultiParcel bit = NULL,
    @MatchMethod_Clear bit = 0,
    @MatchMethod nvarchar(20) = NULL,
    @CoStarAddress_Clear bit = 0,
    @CoStarAddress nvarchar(200) = NULL,
    @CoStarPropertyName_Clear bit = 0,
    @CoStarPropertyName nvarchar(200) = NULL,
    @CoStarPropertyType_Clear bit = 0,
    @CoStarPropertyType nvarchar(50) = NULL,
    @CoStarSecondaryType_Clear bit = 0,
    @CoStarSecondaryType nvarchar(50) = NULL,
    @CoStarCity_Clear bit = 0,
    @CoStarCity nvarchar(100) = NULL,
    @CoStarState_Clear bit = 0,
    @CoStarState nvarchar(10) = NULL,
    @CoStarZip_Clear bit = 0,
    @CoStarZip nvarchar(20) = NULL,
    @CoStarCountyName_Clear bit = 0,
    @CoStarCountyName nvarchar(50) = NULL,
    @CoStarLatitude_Clear bit = 0,
    @CoStarLatitude decimal(10, 6) = NULL,
    @CoStarLongitude_Clear bit = 0,
    @CoStarLongitude decimal(10, 6) = NULL,
    @CoStarParcelNumberMin_Clear bit = 0,
    @CoStarParcelNumberMin nvarchar(40) = NULL,
    @CoStarParcelNumberMax_Clear bit = 0,
    @CoStarParcelNumberMax nvarchar(40) = NULL,
    @CoStarOwnerName_Clear bit = 0,
    @CoStarOwnerName nvarchar(300) = NULL,
    @CoStarRecordedOwnerName_Clear bit = 0,
    @CoStarRecordedOwnerName nvarchar(300) = NULL,
    @CoStarTrueOwnerName_Clear bit = 0,
    @CoStarTrueOwnerName nvarchar(300) = NULL,
    @CoStarNumberOfUnits_Clear bit = 0,
    @CoStarNumberOfUnits int = NULL,
    @CoStarRooms_Clear bit = 0,
    @CoStarRooms int = NULL,
    @CoStarRBA_Clear bit = 0,
    @CoStarRBA int = NULL,
    @CoStarTotalBuildings_Clear bit = 0,
    @CoStarTotalBuildings int = NULL,
    @CoStarLandAreaAcres_Clear bit = 0,
    @CoStarLandAreaAcres decimal(10, 4) = NULL,
    @CoStarLandAreaSF_Clear bit = 0,
    @CoStarLandAreaSF decimal(14, 2) = NULL,
    @CoStarNumberOfStories_Clear bit = 0,
    @CoStarNumberOfStories int = NULL,
    @CoStarYearBuilt_Clear bit = 0,
    @CoStarYearBuilt smallint = NULL,
    @CoStarYearRenovated_Clear bit = 0,
    @CoStarYearRenovated smallint = NULL,
    @CoStarBuildingClass_Clear bit = 0,
    @CoStarBuildingClass nvarchar(10) = NULL,
    @CoStarStarRating_Clear bit = 0,
    @CoStarStarRating tinyint = NULL,
    @CoStarLastSalePrice_Clear bit = 0,
    @CoStarLastSalePrice decimal(14, 2) = NULL,
    @CoStarLastSaleDate_Clear bit = 0,
    @CoStarLastSaleDate date = NULL,
    @CoStarForSalePrice_Clear bit = 0,
    @CoStarForSalePrice decimal(14, 2) = NULL,
    @CoStarForSalePricePerUnit_Clear bit = 0,
    @CoStarForSalePricePerUnit decimal(14, 2) = NULL,
    @CoStarForSalePricePerSF_Clear bit = 0,
    @CoStarForSalePricePerSF decimal(14, 2) = NULL,
    @CoStarForSalePricePerRoom_Clear bit = 0,
    @CoStarForSalePricePerRoom decimal(14, 2) = NULL,
    @CoStarForSaleStatus_Clear bit = 0,
    @CoStarForSaleStatus nvarchar(10) = NULL,
    @CoStarCapRate_Clear bit = 0,
    @CoStarCapRate decimal(9, 4) = NULL,
    @CoStarTaxesTotal_Clear bit = 0,
    @CoStarTaxesTotal decimal(14, 2) = NULL,
    @CoStarTaxesPerSF_Clear bit = 0,
    @CoStarTaxesPerSF decimal(9, 4) = NULL,
    @CoStarTaxYear_Clear bit = 0,
    @CoStarTaxYear smallint = NULL,
    @CoStarAvgAskingPerSF_Clear bit = 0,
    @CoStarAvgAskingPerSF decimal(9, 4) = NULL,
    @CoStarAvgAskingPerUnit_Clear bit = 0,
    @CoStarAvgAskingPerUnit decimal(14, 2) = NULL,
    @CoStarAvgEffectivePerSF_Clear bit = 0,
    @CoStarAvgEffectivePerSF decimal(9, 4) = NULL,
    @CoStarAvgEffectivePerUnit_Clear bit = 0,
    @CoStarAvgEffectivePerUnit decimal(14, 2) = NULL,
    @CoStarPercentLeased_Clear bit = 0,
    @CoStarPercentLeased decimal(6, 3) = NULL,
    @CoStarVacancyPct_Clear bit = 0,
    @CoStarVacancyPct decimal(6, 3) = NULL,
    @CoStarDaysOnMarket_Clear bit = 0,
    @CoStarDaysOnMarket int = NULL,
    @CoStarSubmarketName_Clear bit = 0,
    @CoStarSubmarketName nvarchar(100) = NULL,
    @CoStarMarketName_Clear bit = 0,
    @CoStarMarketName nvarchar(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CoStarProperty]
    SET
        [CoStarPropertyID] = ISNULL(@CoStarPropertyID, [CoStarPropertyID]),
        [SourceExportFile] = ISNULL(@SourceExportFile, [SourceExportFile]),
        [ParcelID] = CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, [ParcelID]) END,
        [CoStarSecondaryParcelID] = CASE WHEN @CoStarSecondaryParcelID_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSecondaryParcelID, [CoStarSecondaryParcelID]) END,
        [CoStarIsMultiParcel] = ISNULL(@CoStarIsMultiParcel, [CoStarIsMultiParcel]),
        [MatchMethod] = CASE WHEN @MatchMethod_Clear = 1 THEN NULL ELSE ISNULL(@MatchMethod, [MatchMethod]) END,
        [CoStarAddress] = CASE WHEN @CoStarAddress_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAddress, [CoStarAddress]) END,
        [CoStarPropertyName] = CASE WHEN @CoStarPropertyName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyName, [CoStarPropertyName]) END,
        [CoStarPropertyType] = CASE WHEN @CoStarPropertyType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyType, [CoStarPropertyType]) END,
        [CoStarSecondaryType] = CASE WHEN @CoStarSecondaryType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSecondaryType, [CoStarSecondaryType]) END,
        [CoStarCity] = CASE WHEN @CoStarCity_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCity, [CoStarCity]) END,
        [CoStarState] = CASE WHEN @CoStarState_Clear = 1 THEN NULL ELSE ISNULL(@CoStarState, [CoStarState]) END,
        [CoStarZip] = CASE WHEN @CoStarZip_Clear = 1 THEN NULL ELSE ISNULL(@CoStarZip, [CoStarZip]) END,
        [CoStarCountyName] = CASE WHEN @CoStarCountyName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCountyName, [CoStarCountyName]) END,
        [CoStarLatitude] = CASE WHEN @CoStarLatitude_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLatitude, [CoStarLatitude]) END,
        [CoStarLongitude] = CASE WHEN @CoStarLongitude_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLongitude, [CoStarLongitude]) END,
        [CoStarParcelNumberMin] = CASE WHEN @CoStarParcelNumberMin_Clear = 1 THEN NULL ELSE ISNULL(@CoStarParcelNumberMin, [CoStarParcelNumberMin]) END,
        [CoStarParcelNumberMax] = CASE WHEN @CoStarParcelNumberMax_Clear = 1 THEN NULL ELSE ISNULL(@CoStarParcelNumberMax, [CoStarParcelNumberMax]) END,
        [CoStarOwnerName] = CASE WHEN @CoStarOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarOwnerName, [CoStarOwnerName]) END,
        [CoStarRecordedOwnerName] = CASE WHEN @CoStarRecordedOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRecordedOwnerName, [CoStarRecordedOwnerName]) END,
        [CoStarTrueOwnerName] = CASE WHEN @CoStarTrueOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTrueOwnerName, [CoStarTrueOwnerName]) END,
        [CoStarNumberOfUnits] = CASE WHEN @CoStarNumberOfUnits_Clear = 1 THEN NULL ELSE ISNULL(@CoStarNumberOfUnits, [CoStarNumberOfUnits]) END,
        [CoStarRooms] = CASE WHEN @CoStarRooms_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRooms, [CoStarRooms]) END,
        [CoStarRBA] = CASE WHEN @CoStarRBA_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRBA, [CoStarRBA]) END,
        [CoStarTotalBuildings] = CASE WHEN @CoStarTotalBuildings_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTotalBuildings, [CoStarTotalBuildings]) END,
        [CoStarLandAreaAcres] = CASE WHEN @CoStarLandAreaAcres_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLandAreaAcres, [CoStarLandAreaAcres]) END,
        [CoStarLandAreaSF] = CASE WHEN @CoStarLandAreaSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLandAreaSF, [CoStarLandAreaSF]) END,
        [CoStarNumberOfStories] = CASE WHEN @CoStarNumberOfStories_Clear = 1 THEN NULL ELSE ISNULL(@CoStarNumberOfStories, [CoStarNumberOfStories]) END,
        [CoStarYearBuilt] = CASE WHEN @CoStarYearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@CoStarYearBuilt, [CoStarYearBuilt]) END,
        [CoStarYearRenovated] = CASE WHEN @CoStarYearRenovated_Clear = 1 THEN NULL ELSE ISNULL(@CoStarYearRenovated, [CoStarYearRenovated]) END,
        [CoStarBuildingClass] = CASE WHEN @CoStarBuildingClass_Clear = 1 THEN NULL ELSE ISNULL(@CoStarBuildingClass, [CoStarBuildingClass]) END,
        [CoStarStarRating] = CASE WHEN @CoStarStarRating_Clear = 1 THEN NULL ELSE ISNULL(@CoStarStarRating, [CoStarStarRating]) END,
        [CoStarLastSalePrice] = CASE WHEN @CoStarLastSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLastSalePrice, [CoStarLastSalePrice]) END,
        [CoStarLastSaleDate] = CASE WHEN @CoStarLastSaleDate_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLastSaleDate, [CoStarLastSaleDate]) END,
        [CoStarForSalePrice] = CASE WHEN @CoStarForSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePrice, [CoStarForSalePrice]) END,
        [CoStarForSalePricePerUnit] = CASE WHEN @CoStarForSalePricePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerUnit, [CoStarForSalePricePerUnit]) END,
        [CoStarForSalePricePerSF] = CASE WHEN @CoStarForSalePricePerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerSF, [CoStarForSalePricePerSF]) END,
        [CoStarForSalePricePerRoom] = CASE WHEN @CoStarForSalePricePerRoom_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerRoom, [CoStarForSalePricePerRoom]) END,
        [CoStarForSaleStatus] = CASE WHEN @CoStarForSaleStatus_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSaleStatus, [CoStarForSaleStatus]) END,
        [CoStarCapRate] = CASE WHEN @CoStarCapRate_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCapRate, [CoStarCapRate]) END,
        [CoStarTaxesTotal] = CASE WHEN @CoStarTaxesTotal_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxesTotal, [CoStarTaxesTotal]) END,
        [CoStarTaxesPerSF] = CASE WHEN @CoStarTaxesPerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxesPerSF, [CoStarTaxesPerSF]) END,
        [CoStarTaxYear] = CASE WHEN @CoStarTaxYear_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxYear, [CoStarTaxYear]) END,
        [CoStarAvgAskingPerSF] = CASE WHEN @CoStarAvgAskingPerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgAskingPerSF, [CoStarAvgAskingPerSF]) END,
        [CoStarAvgAskingPerUnit] = CASE WHEN @CoStarAvgAskingPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgAskingPerUnit, [CoStarAvgAskingPerUnit]) END,
        [CoStarAvgEffectivePerSF] = CASE WHEN @CoStarAvgEffectivePerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgEffectivePerSF, [CoStarAvgEffectivePerSF]) END,
        [CoStarAvgEffectivePerUnit] = CASE WHEN @CoStarAvgEffectivePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgEffectivePerUnit, [CoStarAvgEffectivePerUnit]) END,
        [CoStarPercentLeased] = CASE WHEN @CoStarPercentLeased_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPercentLeased, [CoStarPercentLeased]) END,
        [CoStarVacancyPct] = CASE WHEN @CoStarVacancyPct_Clear = 1 THEN NULL ELSE ISNULL(@CoStarVacancyPct, [CoStarVacancyPct]) END,
        [CoStarDaysOnMarket] = CASE WHEN @CoStarDaysOnMarket_Clear = 1 THEN NULL ELSE ISNULL(@CoStarDaysOnMarket, [CoStarDaysOnMarket]) END,
        [CoStarSubmarketName] = CASE WHEN @CoStarSubmarketName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSubmarketName, [CoStarSubmarketName]) END,
        [CoStarMarketName] = CASE WHEN @CoStarMarketName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarMarketName, [CoStarMarketName]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwCoStarProperties] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwCoStarProperties]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateCoStarProperty] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the CoStarProperty table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateCoStarProperty]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateCoStarProperty];
GO
CREATE TRIGGER [indiana_tax].trgUpdateCoStarProperty
ON [indiana_tax].[CoStarProperty]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CoStarProperty]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[CoStarProperty] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Co Star Properties */

GRANT EXECUTE ON [indiana_tax].[spUpdateCoStarProperty] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Co Star Properties */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Properties
-- Item: spDeleteCoStarProperty
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR CoStarProperty
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteCoStarProperty]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteCoStarProperty];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteCoStarProperty]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[CoStarProperty]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteCoStarProperty] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Co Star Properties */

GRANT EXECUTE ON [indiana_tax].[spDeleteCoStarProperty] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2d3c5f14-d95e-496d-80ee-5d0fd74fcd60' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'Parcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2d3c5f14-d95e-496d-80ee-5d0fd74fcd60',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100111,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cf17cae1-c85c-42b5-a53e-95908874c69b' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = 'CoStarSecondaryParcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'cf17cae1-c85c-42b5-a53e-95908874c69b',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100112,
            'CoStarSecondaryParcel',
            'Co Star Secondary Parcel',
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
               WHERE ID = '7996B780-2B4F-463F-9E77-D9A829903D48'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '1D463C88-0F7E-4ACE-AB46-4DE7AEE15601'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '7996B780-2B4F-463F-9E77-D9A829903D48'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'A20F0C67-4E45-45A4-B300-D2C0DF820649'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'B1D98370-3550-431C-81FA-BF8278752795'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'C9E99259-3631-4DAD-B3E3-3F76494477A0'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'B6DEDD0B-B2B9-4C6C-81A8-D2FFCF2484B4'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'B82E8441-E900-49C2-921B-BA41554AD868'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '5346D2BF-5CB0-4626-8AC9-52687208DA27'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '1D463C88-0F7E-4ACE-AB46-4DE7AEE15601'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '7996B780-2B4F-463F-9E77-D9A829903D48'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'C9E99259-3631-4DAD-B3E3-3F76494477A0'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'B6DEDD0B-B2B9-4C6C-81A8-D2FFCF2484B4'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '9C659A0D-AA90-4F3B-9FFB-FC5D45417AF0'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '2352655F-4482-4E7A-A362-0BBCABC1D87A'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '449E558B-D949-443D-8A88-239E7B401C90'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'E9AC21DD-088A-4DF1-AC71-879EB96DECF7'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '7996B780-2B4F-463F-9E77-D9A829903D48'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '1D463C88-0F7E-4ACE-AB46-4DE7AEE15601'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'C9E99259-3631-4DAD-B3E3-3F76494477A0'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = 'B6DEDD0B-B2B9-4C6C-81A8-D2FFCF2484B4'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '9C659A0D-AA90-4F3B-9FFB-FC5D45417AF0'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '2352655F-4482-4E7A-A362-0BBCABC1D87A'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '449E558B-D949-443D-8A88-239E7B401C90'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'E9AC21DD-088A-4DF1-AC71-879EB96DECF7'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 57 fields */

-- UPDATE Entity Field Category Info Co Star Properties.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '46D04DC9-4FEC-4B3F-AC4F-57CBAB6FCF48' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarPropertyID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'CoStar Property ID',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AC21F120-6135-4FE8-BB3C-57EEBBA707F3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.SourceExportFile 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '99F824A5-7840-452E-8525-313E347CE033' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C77E80D4-474A-4EA4-8FF9-EE8D6BE6CB08' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarSecondaryParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Secondary Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '21C1C4FE-9C50-4669-B04C-729F93EDFD3D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarIsMultiParcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Is Multi-Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '241C157B-77DA-4843-B8DF-6CFF3254C000' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.MatchMethod 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FC6198C2-FFF5-4FF0-9CFA-081985958A78' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarPropertyName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Basic Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Property Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7996B780-2B4F-463F-9E77-D9A829903D48' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarPropertyType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Basic Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Property Type',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A20F0C67-4E45-45A4-B300-D2C0DF820649' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarSecondaryType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Basic Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Secondary Type',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B1D98370-3550-431C-81FA-BF8278752795' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarAddress 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Location and Geography',
   GeneratedFormSection = 'Category',
   DisplayName = 'Address',
   ExtendedType = 'GeoAddress',
   CodeType = NULL
WHERE 
   ID = '1D463C88-0F7E-4ACE-AB46-4DE7AEE15601' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarCity 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Location and Geography',
   GeneratedFormSection = 'Category',
   DisplayName = 'City',
   ExtendedType = 'GeoCity',
   CodeType = NULL
WHERE 
   ID = 'C9E99259-3631-4DAD-B3E3-3F76494477A0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarState 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Location and Geography',
   GeneratedFormSection = 'Category',
   DisplayName = 'State',
   ExtendedType = 'GeoStateProvince',
   CodeType = NULL
WHERE 
   ID = 'B6DEDD0B-B2B9-4C6C-81A8-D2FFCF2484B4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarZip 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Location and Geography',
   GeneratedFormSection = 'Category',
   DisplayName = 'Zip Code',
   ExtendedType = 'GeoPostalCode',
   CodeType = NULL
WHERE 
   ID = '9C659A0D-AA90-4F3B-9FFB-FC5D45417AF0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarCountyName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Location and Geography',
   GeneratedFormSection = 'Category',
   DisplayName = 'County Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C780140C-B3D7-447E-84D1-0B25682D363C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarLatitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Location and Geography',
   GeneratedFormSection = 'Category',
   DisplayName = 'Latitude',
   ExtendedType = 'GeoLatitude',
   CodeType = NULL
WHERE 
   ID = '25CAA70D-436C-447A-BAEB-45447FF58E49' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarLongitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Location and Geography',
   GeneratedFormSection = 'Category',
   DisplayName = 'Longitude',
   ExtendedType = 'GeoLongitude',
   CodeType = NULL
WHERE 
   ID = 'D919367C-549D-4CD6-B7BD-48E110BD433F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarParcelNumberMin 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Number Min',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DA6158B9-743F-4FC3-952B-A913BF283F15' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarParcelNumberMax 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Number Max',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0459361C-64D9-489A-BFD2-D724B87EC610' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Reference',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2D3C5F14-D95E-496D-80EE-5D0FD74FCD60' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarSecondaryParcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Secondary Parcel Reference',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CF17CAE1-C85C-42B5-A53E-95908874C69B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarOwnerName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Ownership Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Owner Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2352655F-4482-4E7A-A362-0BBCABC1D87A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarRecordedOwnerName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Ownership Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Recorded Owner Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F5CB0838-B567-49B4-985D-48A073288F3E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarTrueOwnerName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Ownership Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'True Owner Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D9983FFD-AF96-4D36-AA15-38AE95678BC6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarNumberOfUnits 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Physical Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Number of Units',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B82E8441-E900-49C2-921B-BA41554AD868' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarRooms 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Physical Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Rooms',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '23F84D9B-A00E-4C57-8972-5B2216849B8F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarRBA 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Physical Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'RBA (Square Feet)',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5346D2BF-5CB0-4626-8AC9-52687208DA27' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarTotalBuildings 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Physical Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Total Buildings',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F9FC4764-1B01-4FEB-B417-A252C7636C43' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarLandAreaAcres 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Physical Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Land Area (Acres)',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3B8C2A7F-B338-45B4-A851-3810FC3A048B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarLandAreaSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Physical Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Land Area (Square Feet)',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '606E3E65-330F-49EB-BEA3-AD01C8DF9BA0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarNumberOfStories 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Physical Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Number of Stories',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BD83C9A3-ECC2-4E36-8D0E-28EF7F604378' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarYearBuilt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building History',
   GeneratedFormSection = 'Category',
   DisplayName = 'Year Built',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '482C2626-8828-4B85-A3D0-5C1C6798338F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarYearRenovated 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building History',
   GeneratedFormSection = 'Category',
   DisplayName = 'Year Renovated',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3495063C-83AB-4752-88F8-9A71D6DF291A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarBuildingClass 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building History',
   GeneratedFormSection = 'Category',
   DisplayName = 'Building Class',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '76F75678-A1C4-4121-91B8-37E8D1AC020A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarStarRating 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building History',
   GeneratedFormSection = 'Category',
   DisplayName = 'Star Rating',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D0B46091-0731-4FC2-A077-CA22A1AE81C7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarLastSalePrice 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transaction History',
   GeneratedFormSection = 'Category',
   DisplayName = 'Last Sale Price',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B1D8799B-1FCC-460C-808F-4A3D89910CD1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarLastSaleDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transaction History',
   GeneratedFormSection = 'Category',
   DisplayName = 'Last Sale Date',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B6A3B0AC-F4A3-40DD-ABCC-B1965EB7EC8F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarForSalePrice 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'For-Sale Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'For Sale Price',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '07714A1F-2D34-4F56-BBF4-E689D754522E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarForSalePricePerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'For-Sale Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'For Sale Price Per Unit',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AF140B4F-25D5-41AE-9274-2ED15AE03D7F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarForSalePricePerSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'For-Sale Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'For Sale Price Per SF',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '15710747-4323-4E3E-98A8-16FEE1692137' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarForSalePricePerRoom 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'For-Sale Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'For Sale Price Per Room',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '62F4B02E-4A85-40B3-96D1-F19294B12389' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarForSaleStatus 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'For-Sale Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'For Sale Status',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '18E9CC5B-6AA2-4C12-9646-BC7DB10C0643' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarCapRate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Financial Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Cap Rate (%)',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6A371E90-24CE-4598-8884-3E41ACBF321D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarTaxesTotal 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Financial Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Total Taxes',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '031C57F1-B8EA-4B68-8A3A-2062FB1BB308' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarTaxesPerSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Financial Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Taxes Per SF',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F4F39E47-2213-4D94-A602-6922CE80D3C7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarTaxYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Financial Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax Year',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '51EA683A-FACE-476C-ADDA-A3DDA8AE8284' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarAvgAskingPerSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Market Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Avg Asking Per SF',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DACD77A7-2201-4696-A121-5AF7390ECCB6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarAvgAskingPerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Market Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Avg Asking Per Unit',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A88B7F77-6EBD-4BAE-A10E-AFE9F891293A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarAvgEffectivePerSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Market Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Avg Effective Per SF',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9DF40800-2580-4E3F-85AF-32AC3CA233CB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarAvgEffectivePerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Market Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Avg Effective Per Unit',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '22936493-D586-4989-8EB2-7AC8A23E4A0C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarPercentLeased 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Occupancy Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Percent Leased',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D8574C33-5E8E-4AC0-8317-32BB3489DF02' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarVacancyPct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Occupancy Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Vacancy %',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '33E73CAD-A0EB-4E1F-B3D9-396CF04DA8E6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarDaysOnMarket 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Occupancy Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Days On Market',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1FE474C5-F02F-4198-B627-8ED9522B8D6C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarSubmarketName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Market Classification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Submarket Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '449E558B-D949-443D-8A88-239E7B401C90' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.CoStarMarketName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Market Classification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Market Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E9AC21DD-088A-4DF1-AC71-879EB96DECF7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '85052874-CB7C-4E95-BEBC-9B6078BFA311' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Properties.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C1ED1CB8-B279-4AFE-AF76-B04F3D20C473' AND AutoUpdateCategory = 1;

/* Set SupportsGeoCoding = true for Co Star Properties */

            UPDATE [${flyway:defaultSchema}].[Entity]
            SET [SupportsGeoCoding] = 1
            WHERE [ID] = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND [AutoUpdateSupportsGeoCoding] = 1;

/* Set entity icon to fa fa-building */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-building', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('f4e8e24b-d6f7-4391-baed-51ca47f5fda6', '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', 'FieldCategoryInfo', '{"Property Identification":{"icon":"fa fa-id-card","description":"Core identifiers linking CoStar property records to Marion County parcels"},"Basic Property Details":{"icon":"fa fa-building","description":"Property name, type classification, and primary characteristics"},"Location and Geography":{"icon":"fa fa-map-marker-alt","description":"Property address, location coordinates, and geographic information"},"Parcel Information":{"icon":"fa fa-scroll","description":"Parcel number references and related parcel record links"},"Ownership Information":{"icon":"fa fa-user-tie","description":"Owner names from multiple sources (CoStar, recorded, beneficial)"},"Physical Characteristics":{"icon":"fa fa-ruler-combined","description":"Property dimensions including units, rooms, building area, and land size"},"Building History":{"icon":"fa fa-clock","description":"Construction date, renovation history, building class, and condition rating"},"Transaction History":{"icon":"fa fa-handshake","description":"Recent sale price and date information"},"For-Sale Information":{"icon":"fa fa-tag","description":"Current listing price, per-unit/per-SF pricing, and sale status"},"Financial Metrics":{"icon":"fa fa-dollar-sign","description":"Capitalization rate, tax information, and financial figures by year"},"Market Metrics":{"icon":"fa fa-chart-line","description":"Submarket rental rates and pricing comparisons"},"Occupancy Metrics":{"icon":"fa fa-percentage","description":"Leased percentage, vacancy rates, and time on market"},"Market Classification":{"icon":"fa fa-layer-group","description":"CoStar market and submarket segmentation"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('358eb0d2-e74f-4caf-a581-604392e630f5', '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', 'FieldCategoryIcons', '{"Property Identification":"fa fa-id-card","Basic Property Details":"fa fa-building","Location and Geography":"fa fa-map-marker-alt","Parcel Information":"fa fa-scroll","Ownership Information":"fa fa-user-tie","Physical Characteristics":"fa fa-ruler-combined","Building History":"fa fa-clock","Transaction History":"fa fa-handshake","For-Sale Information":"fa fa-tag","Financial Metrics":"fa fa-dollar-sign","Market Metrics":"fa fa-chart-line","Occupancy Metrics":"fa fa-percentage","Market Classification":"fa fa-layer-group","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657';

/* Index for Foreign Keys for CoStarProperty */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Properties
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table CoStarProperty
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CoStarProperty_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CoStarProperty]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CoStarProperty_ParcelID ON [indiana_tax].[CoStarProperty] ([ParcelID]);

-- Index for foreign key CoStarSecondaryParcelID in table CoStarProperty
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CoStarProperty_CoStarSecondaryParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CoStarProperty]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CoStarProperty_CoStarSecondaryParcelID ON [indiana_tax].[CoStarProperty] ([CoStarSecondaryParcelID]);

/* Base View SQL for Co Star Properties */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Properties
-- Item: vwCoStarProperties
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Co Star Properties
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  CoStarProperty
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwCoStarProperties]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwCoStarProperties];
GO

CREATE VIEW [indiana_tax].[vwCoStarProperties]
AS
SELECT
    c.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    indianataxParcel_CoStarSecondaryParcelID.[ParcelNumber] AS [CoStarSecondaryParcel],
    [c].[CoStarLatitude] AS [${flyway:defaultSchema}_Latitude],
    [c].[CoStarLongitude] AS [${flyway:defaultSchema}_Longitude]
FROM
    [indiana_tax].[CoStarProperty] AS c
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [c].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_CoStarSecondaryParcelID
  ON
    [c].[CoStarSecondaryParcelID] = indianataxParcel_CoStarSecondaryParcelID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwCoStarProperties] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Co Star Properties */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Properties
-- Item: Permissions for vwCoStarProperties
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwCoStarProperties] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Co Star Properties */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Properties
-- Item: spCreateCoStarProperty
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR CoStarProperty
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateCoStarProperty]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateCoStarProperty];
GO

CREATE PROCEDURE [indiana_tax].[spCreateCoStarProperty]
    @ID uniqueidentifier = NULL,
    @CoStarPropertyID int,
    @SourceExportFile nvarchar(100),
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @CoStarSecondaryParcelID_Clear bit = 0,
    @CoStarSecondaryParcelID uniqueidentifier = NULL,
    @CoStarIsMultiParcel bit = NULL,
    @MatchMethod_Clear bit = 0,
    @MatchMethod nvarchar(20) = NULL,
    @CoStarAddress_Clear bit = 0,
    @CoStarAddress nvarchar(200) = NULL,
    @CoStarPropertyName_Clear bit = 0,
    @CoStarPropertyName nvarchar(200) = NULL,
    @CoStarPropertyType_Clear bit = 0,
    @CoStarPropertyType nvarchar(50) = NULL,
    @CoStarSecondaryType_Clear bit = 0,
    @CoStarSecondaryType nvarchar(50) = NULL,
    @CoStarCity_Clear bit = 0,
    @CoStarCity nvarchar(100) = NULL,
    @CoStarState_Clear bit = 0,
    @CoStarState nvarchar(10) = NULL,
    @CoStarZip_Clear bit = 0,
    @CoStarZip nvarchar(20) = NULL,
    @CoStarCountyName_Clear bit = 0,
    @CoStarCountyName nvarchar(50) = NULL,
    @CoStarLatitude_Clear bit = 0,
    @CoStarLatitude decimal(10, 6) = NULL,
    @CoStarLongitude_Clear bit = 0,
    @CoStarLongitude decimal(10, 6) = NULL,
    @CoStarParcelNumberMin_Clear bit = 0,
    @CoStarParcelNumberMin nvarchar(40) = NULL,
    @CoStarParcelNumberMax_Clear bit = 0,
    @CoStarParcelNumberMax nvarchar(40) = NULL,
    @CoStarOwnerName_Clear bit = 0,
    @CoStarOwnerName nvarchar(300) = NULL,
    @CoStarRecordedOwnerName_Clear bit = 0,
    @CoStarRecordedOwnerName nvarchar(300) = NULL,
    @CoStarTrueOwnerName_Clear bit = 0,
    @CoStarTrueOwnerName nvarchar(300) = NULL,
    @CoStarNumberOfUnits_Clear bit = 0,
    @CoStarNumberOfUnits int = NULL,
    @CoStarRooms_Clear bit = 0,
    @CoStarRooms int = NULL,
    @CoStarRBA_Clear bit = 0,
    @CoStarRBA int = NULL,
    @CoStarTotalBuildings_Clear bit = 0,
    @CoStarTotalBuildings int = NULL,
    @CoStarLandAreaAcres_Clear bit = 0,
    @CoStarLandAreaAcres decimal(10, 4) = NULL,
    @CoStarLandAreaSF_Clear bit = 0,
    @CoStarLandAreaSF decimal(14, 2) = NULL,
    @CoStarNumberOfStories_Clear bit = 0,
    @CoStarNumberOfStories int = NULL,
    @CoStarYearBuilt_Clear bit = 0,
    @CoStarYearBuilt smallint = NULL,
    @CoStarYearRenovated_Clear bit = 0,
    @CoStarYearRenovated smallint = NULL,
    @CoStarBuildingClass_Clear bit = 0,
    @CoStarBuildingClass nvarchar(10) = NULL,
    @CoStarStarRating_Clear bit = 0,
    @CoStarStarRating tinyint = NULL,
    @CoStarLastSalePrice_Clear bit = 0,
    @CoStarLastSalePrice decimal(14, 2) = NULL,
    @CoStarLastSaleDate_Clear bit = 0,
    @CoStarLastSaleDate date = NULL,
    @CoStarForSalePrice_Clear bit = 0,
    @CoStarForSalePrice decimal(14, 2) = NULL,
    @CoStarForSalePricePerUnit_Clear bit = 0,
    @CoStarForSalePricePerUnit decimal(14, 2) = NULL,
    @CoStarForSalePricePerSF_Clear bit = 0,
    @CoStarForSalePricePerSF decimal(14, 2) = NULL,
    @CoStarForSalePricePerRoom_Clear bit = 0,
    @CoStarForSalePricePerRoom decimal(14, 2) = NULL,
    @CoStarForSaleStatus_Clear bit = 0,
    @CoStarForSaleStatus nvarchar(10) = NULL,
    @CoStarCapRate_Clear bit = 0,
    @CoStarCapRate decimal(9, 4) = NULL,
    @CoStarTaxesTotal_Clear bit = 0,
    @CoStarTaxesTotal decimal(14, 2) = NULL,
    @CoStarTaxesPerSF_Clear bit = 0,
    @CoStarTaxesPerSF decimal(9, 4) = NULL,
    @CoStarTaxYear_Clear bit = 0,
    @CoStarTaxYear smallint = NULL,
    @CoStarAvgAskingPerSF_Clear bit = 0,
    @CoStarAvgAskingPerSF decimal(9, 4) = NULL,
    @CoStarAvgAskingPerUnit_Clear bit = 0,
    @CoStarAvgAskingPerUnit decimal(14, 2) = NULL,
    @CoStarAvgEffectivePerSF_Clear bit = 0,
    @CoStarAvgEffectivePerSF decimal(9, 4) = NULL,
    @CoStarAvgEffectivePerUnit_Clear bit = 0,
    @CoStarAvgEffectivePerUnit decimal(14, 2) = NULL,
    @CoStarPercentLeased_Clear bit = 0,
    @CoStarPercentLeased decimal(6, 3) = NULL,
    @CoStarVacancyPct_Clear bit = 0,
    @CoStarVacancyPct decimal(6, 3) = NULL,
    @CoStarDaysOnMarket_Clear bit = 0,
    @CoStarDaysOnMarket int = NULL,
    @CoStarSubmarketName_Clear bit = 0,
    @CoStarSubmarketName nvarchar(100) = NULL,
    @CoStarMarketName_Clear bit = 0,
    @CoStarMarketName nvarchar(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[CoStarProperty]
            (
                [ID],
                [CoStarPropertyID],
                [SourceExportFile],
                [ParcelID],
                [CoStarSecondaryParcelID],
                [CoStarIsMultiParcel],
                [MatchMethod],
                [CoStarAddress],
                [CoStarPropertyName],
                [CoStarPropertyType],
                [CoStarSecondaryType],
                [CoStarCity],
                [CoStarState],
                [CoStarZip],
                [CoStarCountyName],
                [CoStarLatitude],
                [CoStarLongitude],
                [CoStarParcelNumberMin],
                [CoStarParcelNumberMax],
                [CoStarOwnerName],
                [CoStarRecordedOwnerName],
                [CoStarTrueOwnerName],
                [CoStarNumberOfUnits],
                [CoStarRooms],
                [CoStarRBA],
                [CoStarTotalBuildings],
                [CoStarLandAreaAcres],
                [CoStarLandAreaSF],
                [CoStarNumberOfStories],
                [CoStarYearBuilt],
                [CoStarYearRenovated],
                [CoStarBuildingClass],
                [CoStarStarRating],
                [CoStarLastSalePrice],
                [CoStarLastSaleDate],
                [CoStarForSalePrice],
                [CoStarForSalePricePerUnit],
                [CoStarForSalePricePerSF],
                [CoStarForSalePricePerRoom],
                [CoStarForSaleStatus],
                [CoStarCapRate],
                [CoStarTaxesTotal],
                [CoStarTaxesPerSF],
                [CoStarTaxYear],
                [CoStarAvgAskingPerSF],
                [CoStarAvgAskingPerUnit],
                [CoStarAvgEffectivePerSF],
                [CoStarAvgEffectivePerUnit],
                [CoStarPercentLeased],
                [CoStarVacancyPct],
                [CoStarDaysOnMarket],
                [CoStarSubmarketName],
                [CoStarMarketName]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @CoStarPropertyID,
                @SourceExportFile,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @CoStarSecondaryParcelID_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSecondaryParcelID, NULL) END,
                ISNULL(@CoStarIsMultiParcel, 0),
                CASE WHEN @MatchMethod_Clear = 1 THEN NULL ELSE ISNULL(@MatchMethod, NULL) END,
                CASE WHEN @CoStarAddress_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAddress, NULL) END,
                CASE WHEN @CoStarPropertyName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyName, NULL) END,
                CASE WHEN @CoStarPropertyType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyType, NULL) END,
                CASE WHEN @CoStarSecondaryType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSecondaryType, NULL) END,
                CASE WHEN @CoStarCity_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCity, NULL) END,
                CASE WHEN @CoStarState_Clear = 1 THEN NULL ELSE ISNULL(@CoStarState, NULL) END,
                CASE WHEN @CoStarZip_Clear = 1 THEN NULL ELSE ISNULL(@CoStarZip, NULL) END,
                CASE WHEN @CoStarCountyName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCountyName, NULL) END,
                CASE WHEN @CoStarLatitude_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLatitude, NULL) END,
                CASE WHEN @CoStarLongitude_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLongitude, NULL) END,
                CASE WHEN @CoStarParcelNumberMin_Clear = 1 THEN NULL ELSE ISNULL(@CoStarParcelNumberMin, NULL) END,
                CASE WHEN @CoStarParcelNumberMax_Clear = 1 THEN NULL ELSE ISNULL(@CoStarParcelNumberMax, NULL) END,
                CASE WHEN @CoStarOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarOwnerName, NULL) END,
                CASE WHEN @CoStarRecordedOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRecordedOwnerName, NULL) END,
                CASE WHEN @CoStarTrueOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTrueOwnerName, NULL) END,
                CASE WHEN @CoStarNumberOfUnits_Clear = 1 THEN NULL ELSE ISNULL(@CoStarNumberOfUnits, NULL) END,
                CASE WHEN @CoStarRooms_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRooms, NULL) END,
                CASE WHEN @CoStarRBA_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRBA, NULL) END,
                CASE WHEN @CoStarTotalBuildings_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTotalBuildings, NULL) END,
                CASE WHEN @CoStarLandAreaAcres_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLandAreaAcres, NULL) END,
                CASE WHEN @CoStarLandAreaSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLandAreaSF, NULL) END,
                CASE WHEN @CoStarNumberOfStories_Clear = 1 THEN NULL ELSE ISNULL(@CoStarNumberOfStories, NULL) END,
                CASE WHEN @CoStarYearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@CoStarYearBuilt, NULL) END,
                CASE WHEN @CoStarYearRenovated_Clear = 1 THEN NULL ELSE ISNULL(@CoStarYearRenovated, NULL) END,
                CASE WHEN @CoStarBuildingClass_Clear = 1 THEN NULL ELSE ISNULL(@CoStarBuildingClass, NULL) END,
                CASE WHEN @CoStarStarRating_Clear = 1 THEN NULL ELSE ISNULL(@CoStarStarRating, NULL) END,
                CASE WHEN @CoStarLastSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLastSalePrice, NULL) END,
                CASE WHEN @CoStarLastSaleDate_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLastSaleDate, NULL) END,
                CASE WHEN @CoStarForSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePrice, NULL) END,
                CASE WHEN @CoStarForSalePricePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerUnit, NULL) END,
                CASE WHEN @CoStarForSalePricePerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerSF, NULL) END,
                CASE WHEN @CoStarForSalePricePerRoom_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerRoom, NULL) END,
                CASE WHEN @CoStarForSaleStatus_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSaleStatus, NULL) END,
                CASE WHEN @CoStarCapRate_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCapRate, NULL) END,
                CASE WHEN @CoStarTaxesTotal_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxesTotal, NULL) END,
                CASE WHEN @CoStarTaxesPerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxesPerSF, NULL) END,
                CASE WHEN @CoStarTaxYear_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxYear, NULL) END,
                CASE WHEN @CoStarAvgAskingPerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgAskingPerSF, NULL) END,
                CASE WHEN @CoStarAvgAskingPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgAskingPerUnit, NULL) END,
                CASE WHEN @CoStarAvgEffectivePerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgEffectivePerSF, NULL) END,
                CASE WHEN @CoStarAvgEffectivePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgEffectivePerUnit, NULL) END,
                CASE WHEN @CoStarPercentLeased_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPercentLeased, NULL) END,
                CASE WHEN @CoStarVacancyPct_Clear = 1 THEN NULL ELSE ISNULL(@CoStarVacancyPct, NULL) END,
                CASE WHEN @CoStarDaysOnMarket_Clear = 1 THEN NULL ELSE ISNULL(@CoStarDaysOnMarket, NULL) END,
                CASE WHEN @CoStarSubmarketName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSubmarketName, NULL) END,
                CASE WHEN @CoStarMarketName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarMarketName, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[CoStarProperty]
            (
                [CoStarPropertyID],
                [SourceExportFile],
                [ParcelID],
                [CoStarSecondaryParcelID],
                [CoStarIsMultiParcel],
                [MatchMethod],
                [CoStarAddress],
                [CoStarPropertyName],
                [CoStarPropertyType],
                [CoStarSecondaryType],
                [CoStarCity],
                [CoStarState],
                [CoStarZip],
                [CoStarCountyName],
                [CoStarLatitude],
                [CoStarLongitude],
                [CoStarParcelNumberMin],
                [CoStarParcelNumberMax],
                [CoStarOwnerName],
                [CoStarRecordedOwnerName],
                [CoStarTrueOwnerName],
                [CoStarNumberOfUnits],
                [CoStarRooms],
                [CoStarRBA],
                [CoStarTotalBuildings],
                [CoStarLandAreaAcres],
                [CoStarLandAreaSF],
                [CoStarNumberOfStories],
                [CoStarYearBuilt],
                [CoStarYearRenovated],
                [CoStarBuildingClass],
                [CoStarStarRating],
                [CoStarLastSalePrice],
                [CoStarLastSaleDate],
                [CoStarForSalePrice],
                [CoStarForSalePricePerUnit],
                [CoStarForSalePricePerSF],
                [CoStarForSalePricePerRoom],
                [CoStarForSaleStatus],
                [CoStarCapRate],
                [CoStarTaxesTotal],
                [CoStarTaxesPerSF],
                [CoStarTaxYear],
                [CoStarAvgAskingPerSF],
                [CoStarAvgAskingPerUnit],
                [CoStarAvgEffectivePerSF],
                [CoStarAvgEffectivePerUnit],
                [CoStarPercentLeased],
                [CoStarVacancyPct],
                [CoStarDaysOnMarket],
                [CoStarSubmarketName],
                [CoStarMarketName]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @CoStarPropertyID,
                @SourceExportFile,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @CoStarSecondaryParcelID_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSecondaryParcelID, NULL) END,
                ISNULL(@CoStarIsMultiParcel, 0),
                CASE WHEN @MatchMethod_Clear = 1 THEN NULL ELSE ISNULL(@MatchMethod, NULL) END,
                CASE WHEN @CoStarAddress_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAddress, NULL) END,
                CASE WHEN @CoStarPropertyName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyName, NULL) END,
                CASE WHEN @CoStarPropertyType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyType, NULL) END,
                CASE WHEN @CoStarSecondaryType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSecondaryType, NULL) END,
                CASE WHEN @CoStarCity_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCity, NULL) END,
                CASE WHEN @CoStarState_Clear = 1 THEN NULL ELSE ISNULL(@CoStarState, NULL) END,
                CASE WHEN @CoStarZip_Clear = 1 THEN NULL ELSE ISNULL(@CoStarZip, NULL) END,
                CASE WHEN @CoStarCountyName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCountyName, NULL) END,
                CASE WHEN @CoStarLatitude_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLatitude, NULL) END,
                CASE WHEN @CoStarLongitude_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLongitude, NULL) END,
                CASE WHEN @CoStarParcelNumberMin_Clear = 1 THEN NULL ELSE ISNULL(@CoStarParcelNumberMin, NULL) END,
                CASE WHEN @CoStarParcelNumberMax_Clear = 1 THEN NULL ELSE ISNULL(@CoStarParcelNumberMax, NULL) END,
                CASE WHEN @CoStarOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarOwnerName, NULL) END,
                CASE WHEN @CoStarRecordedOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRecordedOwnerName, NULL) END,
                CASE WHEN @CoStarTrueOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTrueOwnerName, NULL) END,
                CASE WHEN @CoStarNumberOfUnits_Clear = 1 THEN NULL ELSE ISNULL(@CoStarNumberOfUnits, NULL) END,
                CASE WHEN @CoStarRooms_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRooms, NULL) END,
                CASE WHEN @CoStarRBA_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRBA, NULL) END,
                CASE WHEN @CoStarTotalBuildings_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTotalBuildings, NULL) END,
                CASE WHEN @CoStarLandAreaAcres_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLandAreaAcres, NULL) END,
                CASE WHEN @CoStarLandAreaSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLandAreaSF, NULL) END,
                CASE WHEN @CoStarNumberOfStories_Clear = 1 THEN NULL ELSE ISNULL(@CoStarNumberOfStories, NULL) END,
                CASE WHEN @CoStarYearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@CoStarYearBuilt, NULL) END,
                CASE WHEN @CoStarYearRenovated_Clear = 1 THEN NULL ELSE ISNULL(@CoStarYearRenovated, NULL) END,
                CASE WHEN @CoStarBuildingClass_Clear = 1 THEN NULL ELSE ISNULL(@CoStarBuildingClass, NULL) END,
                CASE WHEN @CoStarStarRating_Clear = 1 THEN NULL ELSE ISNULL(@CoStarStarRating, NULL) END,
                CASE WHEN @CoStarLastSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLastSalePrice, NULL) END,
                CASE WHEN @CoStarLastSaleDate_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLastSaleDate, NULL) END,
                CASE WHEN @CoStarForSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePrice, NULL) END,
                CASE WHEN @CoStarForSalePricePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerUnit, NULL) END,
                CASE WHEN @CoStarForSalePricePerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerSF, NULL) END,
                CASE WHEN @CoStarForSalePricePerRoom_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerRoom, NULL) END,
                CASE WHEN @CoStarForSaleStatus_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSaleStatus, NULL) END,
                CASE WHEN @CoStarCapRate_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCapRate, NULL) END,
                CASE WHEN @CoStarTaxesTotal_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxesTotal, NULL) END,
                CASE WHEN @CoStarTaxesPerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxesPerSF, NULL) END,
                CASE WHEN @CoStarTaxYear_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxYear, NULL) END,
                CASE WHEN @CoStarAvgAskingPerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgAskingPerSF, NULL) END,
                CASE WHEN @CoStarAvgAskingPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgAskingPerUnit, NULL) END,
                CASE WHEN @CoStarAvgEffectivePerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgEffectivePerSF, NULL) END,
                CASE WHEN @CoStarAvgEffectivePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgEffectivePerUnit, NULL) END,
                CASE WHEN @CoStarPercentLeased_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPercentLeased, NULL) END,
                CASE WHEN @CoStarVacancyPct_Clear = 1 THEN NULL ELSE ISNULL(@CoStarVacancyPct, NULL) END,
                CASE WHEN @CoStarDaysOnMarket_Clear = 1 THEN NULL ELSE ISNULL(@CoStarDaysOnMarket, NULL) END,
                CASE WHEN @CoStarSubmarketName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSubmarketName, NULL) END,
                CASE WHEN @CoStarMarketName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarMarketName, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwCoStarProperties] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateCoStarProperty] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Co Star Properties */

GRANT EXECUTE ON [indiana_tax].[spCreateCoStarProperty] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Co Star Properties */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Properties
-- Item: spUpdateCoStarProperty
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR CoStarProperty
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateCoStarProperty]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateCoStarProperty];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateCoStarProperty]
    @ID uniqueidentifier,
    @CoStarPropertyID int = NULL,
    @SourceExportFile nvarchar(100) = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @CoStarSecondaryParcelID_Clear bit = 0,
    @CoStarSecondaryParcelID uniqueidentifier = NULL,
    @CoStarIsMultiParcel bit = NULL,
    @MatchMethod_Clear bit = 0,
    @MatchMethod nvarchar(20) = NULL,
    @CoStarAddress_Clear bit = 0,
    @CoStarAddress nvarchar(200) = NULL,
    @CoStarPropertyName_Clear bit = 0,
    @CoStarPropertyName nvarchar(200) = NULL,
    @CoStarPropertyType_Clear bit = 0,
    @CoStarPropertyType nvarchar(50) = NULL,
    @CoStarSecondaryType_Clear bit = 0,
    @CoStarSecondaryType nvarchar(50) = NULL,
    @CoStarCity_Clear bit = 0,
    @CoStarCity nvarchar(100) = NULL,
    @CoStarState_Clear bit = 0,
    @CoStarState nvarchar(10) = NULL,
    @CoStarZip_Clear bit = 0,
    @CoStarZip nvarchar(20) = NULL,
    @CoStarCountyName_Clear bit = 0,
    @CoStarCountyName nvarchar(50) = NULL,
    @CoStarLatitude_Clear bit = 0,
    @CoStarLatitude decimal(10, 6) = NULL,
    @CoStarLongitude_Clear bit = 0,
    @CoStarLongitude decimal(10, 6) = NULL,
    @CoStarParcelNumberMin_Clear bit = 0,
    @CoStarParcelNumberMin nvarchar(40) = NULL,
    @CoStarParcelNumberMax_Clear bit = 0,
    @CoStarParcelNumberMax nvarchar(40) = NULL,
    @CoStarOwnerName_Clear bit = 0,
    @CoStarOwnerName nvarchar(300) = NULL,
    @CoStarRecordedOwnerName_Clear bit = 0,
    @CoStarRecordedOwnerName nvarchar(300) = NULL,
    @CoStarTrueOwnerName_Clear bit = 0,
    @CoStarTrueOwnerName nvarchar(300) = NULL,
    @CoStarNumberOfUnits_Clear bit = 0,
    @CoStarNumberOfUnits int = NULL,
    @CoStarRooms_Clear bit = 0,
    @CoStarRooms int = NULL,
    @CoStarRBA_Clear bit = 0,
    @CoStarRBA int = NULL,
    @CoStarTotalBuildings_Clear bit = 0,
    @CoStarTotalBuildings int = NULL,
    @CoStarLandAreaAcres_Clear bit = 0,
    @CoStarLandAreaAcres decimal(10, 4) = NULL,
    @CoStarLandAreaSF_Clear bit = 0,
    @CoStarLandAreaSF decimal(14, 2) = NULL,
    @CoStarNumberOfStories_Clear bit = 0,
    @CoStarNumberOfStories int = NULL,
    @CoStarYearBuilt_Clear bit = 0,
    @CoStarYearBuilt smallint = NULL,
    @CoStarYearRenovated_Clear bit = 0,
    @CoStarYearRenovated smallint = NULL,
    @CoStarBuildingClass_Clear bit = 0,
    @CoStarBuildingClass nvarchar(10) = NULL,
    @CoStarStarRating_Clear bit = 0,
    @CoStarStarRating tinyint = NULL,
    @CoStarLastSalePrice_Clear bit = 0,
    @CoStarLastSalePrice decimal(14, 2) = NULL,
    @CoStarLastSaleDate_Clear bit = 0,
    @CoStarLastSaleDate date = NULL,
    @CoStarForSalePrice_Clear bit = 0,
    @CoStarForSalePrice decimal(14, 2) = NULL,
    @CoStarForSalePricePerUnit_Clear bit = 0,
    @CoStarForSalePricePerUnit decimal(14, 2) = NULL,
    @CoStarForSalePricePerSF_Clear bit = 0,
    @CoStarForSalePricePerSF decimal(14, 2) = NULL,
    @CoStarForSalePricePerRoom_Clear bit = 0,
    @CoStarForSalePricePerRoom decimal(14, 2) = NULL,
    @CoStarForSaleStatus_Clear bit = 0,
    @CoStarForSaleStatus nvarchar(10) = NULL,
    @CoStarCapRate_Clear bit = 0,
    @CoStarCapRate decimal(9, 4) = NULL,
    @CoStarTaxesTotal_Clear bit = 0,
    @CoStarTaxesTotal decimal(14, 2) = NULL,
    @CoStarTaxesPerSF_Clear bit = 0,
    @CoStarTaxesPerSF decimal(9, 4) = NULL,
    @CoStarTaxYear_Clear bit = 0,
    @CoStarTaxYear smallint = NULL,
    @CoStarAvgAskingPerSF_Clear bit = 0,
    @CoStarAvgAskingPerSF decimal(9, 4) = NULL,
    @CoStarAvgAskingPerUnit_Clear bit = 0,
    @CoStarAvgAskingPerUnit decimal(14, 2) = NULL,
    @CoStarAvgEffectivePerSF_Clear bit = 0,
    @CoStarAvgEffectivePerSF decimal(9, 4) = NULL,
    @CoStarAvgEffectivePerUnit_Clear bit = 0,
    @CoStarAvgEffectivePerUnit decimal(14, 2) = NULL,
    @CoStarPercentLeased_Clear bit = 0,
    @CoStarPercentLeased decimal(6, 3) = NULL,
    @CoStarVacancyPct_Clear bit = 0,
    @CoStarVacancyPct decimal(6, 3) = NULL,
    @CoStarDaysOnMarket_Clear bit = 0,
    @CoStarDaysOnMarket int = NULL,
    @CoStarSubmarketName_Clear bit = 0,
    @CoStarSubmarketName nvarchar(100) = NULL,
    @CoStarMarketName_Clear bit = 0,
    @CoStarMarketName nvarchar(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CoStarProperty]
    SET
        [CoStarPropertyID] = ISNULL(@CoStarPropertyID, [CoStarPropertyID]),
        [SourceExportFile] = ISNULL(@SourceExportFile, [SourceExportFile]),
        [ParcelID] = CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, [ParcelID]) END,
        [CoStarSecondaryParcelID] = CASE WHEN @CoStarSecondaryParcelID_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSecondaryParcelID, [CoStarSecondaryParcelID]) END,
        [CoStarIsMultiParcel] = ISNULL(@CoStarIsMultiParcel, [CoStarIsMultiParcel]),
        [MatchMethod] = CASE WHEN @MatchMethod_Clear = 1 THEN NULL ELSE ISNULL(@MatchMethod, [MatchMethod]) END,
        [CoStarAddress] = CASE WHEN @CoStarAddress_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAddress, [CoStarAddress]) END,
        [CoStarPropertyName] = CASE WHEN @CoStarPropertyName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyName, [CoStarPropertyName]) END,
        [CoStarPropertyType] = CASE WHEN @CoStarPropertyType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyType, [CoStarPropertyType]) END,
        [CoStarSecondaryType] = CASE WHEN @CoStarSecondaryType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSecondaryType, [CoStarSecondaryType]) END,
        [CoStarCity] = CASE WHEN @CoStarCity_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCity, [CoStarCity]) END,
        [CoStarState] = CASE WHEN @CoStarState_Clear = 1 THEN NULL ELSE ISNULL(@CoStarState, [CoStarState]) END,
        [CoStarZip] = CASE WHEN @CoStarZip_Clear = 1 THEN NULL ELSE ISNULL(@CoStarZip, [CoStarZip]) END,
        [CoStarCountyName] = CASE WHEN @CoStarCountyName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCountyName, [CoStarCountyName]) END,
        [CoStarLatitude] = CASE WHEN @CoStarLatitude_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLatitude, [CoStarLatitude]) END,
        [CoStarLongitude] = CASE WHEN @CoStarLongitude_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLongitude, [CoStarLongitude]) END,
        [CoStarParcelNumberMin] = CASE WHEN @CoStarParcelNumberMin_Clear = 1 THEN NULL ELSE ISNULL(@CoStarParcelNumberMin, [CoStarParcelNumberMin]) END,
        [CoStarParcelNumberMax] = CASE WHEN @CoStarParcelNumberMax_Clear = 1 THEN NULL ELSE ISNULL(@CoStarParcelNumberMax, [CoStarParcelNumberMax]) END,
        [CoStarOwnerName] = CASE WHEN @CoStarOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarOwnerName, [CoStarOwnerName]) END,
        [CoStarRecordedOwnerName] = CASE WHEN @CoStarRecordedOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRecordedOwnerName, [CoStarRecordedOwnerName]) END,
        [CoStarTrueOwnerName] = CASE WHEN @CoStarTrueOwnerName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTrueOwnerName, [CoStarTrueOwnerName]) END,
        [CoStarNumberOfUnits] = CASE WHEN @CoStarNumberOfUnits_Clear = 1 THEN NULL ELSE ISNULL(@CoStarNumberOfUnits, [CoStarNumberOfUnits]) END,
        [CoStarRooms] = CASE WHEN @CoStarRooms_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRooms, [CoStarRooms]) END,
        [CoStarRBA] = CASE WHEN @CoStarRBA_Clear = 1 THEN NULL ELSE ISNULL(@CoStarRBA, [CoStarRBA]) END,
        [CoStarTotalBuildings] = CASE WHEN @CoStarTotalBuildings_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTotalBuildings, [CoStarTotalBuildings]) END,
        [CoStarLandAreaAcres] = CASE WHEN @CoStarLandAreaAcres_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLandAreaAcres, [CoStarLandAreaAcres]) END,
        [CoStarLandAreaSF] = CASE WHEN @CoStarLandAreaSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLandAreaSF, [CoStarLandAreaSF]) END,
        [CoStarNumberOfStories] = CASE WHEN @CoStarNumberOfStories_Clear = 1 THEN NULL ELSE ISNULL(@CoStarNumberOfStories, [CoStarNumberOfStories]) END,
        [CoStarYearBuilt] = CASE WHEN @CoStarYearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@CoStarYearBuilt, [CoStarYearBuilt]) END,
        [CoStarYearRenovated] = CASE WHEN @CoStarYearRenovated_Clear = 1 THEN NULL ELSE ISNULL(@CoStarYearRenovated, [CoStarYearRenovated]) END,
        [CoStarBuildingClass] = CASE WHEN @CoStarBuildingClass_Clear = 1 THEN NULL ELSE ISNULL(@CoStarBuildingClass, [CoStarBuildingClass]) END,
        [CoStarStarRating] = CASE WHEN @CoStarStarRating_Clear = 1 THEN NULL ELSE ISNULL(@CoStarStarRating, [CoStarStarRating]) END,
        [CoStarLastSalePrice] = CASE WHEN @CoStarLastSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLastSalePrice, [CoStarLastSalePrice]) END,
        [CoStarLastSaleDate] = CASE WHEN @CoStarLastSaleDate_Clear = 1 THEN NULL ELSE ISNULL(@CoStarLastSaleDate, [CoStarLastSaleDate]) END,
        [CoStarForSalePrice] = CASE WHEN @CoStarForSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePrice, [CoStarForSalePrice]) END,
        [CoStarForSalePricePerUnit] = CASE WHEN @CoStarForSalePricePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerUnit, [CoStarForSalePricePerUnit]) END,
        [CoStarForSalePricePerSF] = CASE WHEN @CoStarForSalePricePerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerSF, [CoStarForSalePricePerSF]) END,
        [CoStarForSalePricePerRoom] = CASE WHEN @CoStarForSalePricePerRoom_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSalePricePerRoom, [CoStarForSalePricePerRoom]) END,
        [CoStarForSaleStatus] = CASE WHEN @CoStarForSaleStatus_Clear = 1 THEN NULL ELSE ISNULL(@CoStarForSaleStatus, [CoStarForSaleStatus]) END,
        [CoStarCapRate] = CASE WHEN @CoStarCapRate_Clear = 1 THEN NULL ELSE ISNULL(@CoStarCapRate, [CoStarCapRate]) END,
        [CoStarTaxesTotal] = CASE WHEN @CoStarTaxesTotal_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxesTotal, [CoStarTaxesTotal]) END,
        [CoStarTaxesPerSF] = CASE WHEN @CoStarTaxesPerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxesPerSF, [CoStarTaxesPerSF]) END,
        [CoStarTaxYear] = CASE WHEN @CoStarTaxYear_Clear = 1 THEN NULL ELSE ISNULL(@CoStarTaxYear, [CoStarTaxYear]) END,
        [CoStarAvgAskingPerSF] = CASE WHEN @CoStarAvgAskingPerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgAskingPerSF, [CoStarAvgAskingPerSF]) END,
        [CoStarAvgAskingPerUnit] = CASE WHEN @CoStarAvgAskingPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgAskingPerUnit, [CoStarAvgAskingPerUnit]) END,
        [CoStarAvgEffectivePerSF] = CASE WHEN @CoStarAvgEffectivePerSF_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgEffectivePerSF, [CoStarAvgEffectivePerSF]) END,
        [CoStarAvgEffectivePerUnit] = CASE WHEN @CoStarAvgEffectivePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CoStarAvgEffectivePerUnit, [CoStarAvgEffectivePerUnit]) END,
        [CoStarPercentLeased] = CASE WHEN @CoStarPercentLeased_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPercentLeased, [CoStarPercentLeased]) END,
        [CoStarVacancyPct] = CASE WHEN @CoStarVacancyPct_Clear = 1 THEN NULL ELSE ISNULL(@CoStarVacancyPct, [CoStarVacancyPct]) END,
        [CoStarDaysOnMarket] = CASE WHEN @CoStarDaysOnMarket_Clear = 1 THEN NULL ELSE ISNULL(@CoStarDaysOnMarket, [CoStarDaysOnMarket]) END,
        [CoStarSubmarketName] = CASE WHEN @CoStarSubmarketName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarSubmarketName, [CoStarSubmarketName]) END,
        [CoStarMarketName] = CASE WHEN @CoStarMarketName_Clear = 1 THEN NULL ELSE ISNULL(@CoStarMarketName, [CoStarMarketName]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwCoStarProperties] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwCoStarProperties]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateCoStarProperty] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the CoStarProperty table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateCoStarProperty]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateCoStarProperty];
GO
CREATE TRIGGER [indiana_tax].trgUpdateCoStarProperty
ON [indiana_tax].[CoStarProperty]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CoStarProperty]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[CoStarProperty] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Co Star Properties */

GRANT EXECUTE ON [indiana_tax].[spUpdateCoStarProperty] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Co Star Properties */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Properties
-- Item: spDeleteCoStarProperty
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR CoStarProperty
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteCoStarProperty]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteCoStarProperty];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteCoStarProperty]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[CoStarProperty]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteCoStarProperty] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Co Star Properties */

GRANT EXECUTE ON [indiana_tax].[spDeleteCoStarProperty] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cdcb803c-ae88-42ae-bd77-d2d3e8637520' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = '${flyway:defaultSchema}_Latitude')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'cdcb803c-ae88-42ae-bd77-d2d3e8637520',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100115,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f2e9a3e4-9280-45f1-a9f4-329b7a6704f3' OR (EntityID = '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657' AND Name = '${flyway:defaultSchema}_Longitude')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f2e9a3e4-9280-45f1-a9f4-329b7a6704f3',
            '2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657', -- Entity: Co Star Properties
            100116,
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
UPDATE [${flyway:defaultSchema}].[EntityField] SET [ExtendedType] = 'GeoLatitude' WHERE [Name] = '${flyway:defaultSchema}_Latitude' AND [ExtendedType] IS NULL AND [EntityID] IN ('2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657');

/* Set ExtendedType=GeoLongitude on virtual geo fields */
UPDATE [${flyway:defaultSchema}].[EntityField] SET [ExtendedType] = 'GeoLongitude' WHERE [Name] = '${flyway:defaultSchema}_Longitude' AND [ExtendedType] IS NULL AND [EntityID] IN ('2ED6A8BA-0715-47A7-BDB8-8EBFA2D84657');

