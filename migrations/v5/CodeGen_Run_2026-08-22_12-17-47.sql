/* SQL generated to create new entity Appeal Leads */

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
         '1e08a19c-ab69-4461-a508-d5660ae3f53b',
         'Appeal Leads',
         NULL,
         'A scored appeal-candidate lead: a parcel flagged as likely over-assessed via peer-group improvement AV/sqft outlier detection, a year-over-year jump, and historical PTABOA win-rate by property class. Ranked by estimated dollar excess AV. Statistical screen, not a substitute for reviewing the flagged parcel. KNOWN GAP: current rows use total building sqft (including garage space) in the comparison -- see MethodologyVersion and the corresponding ResearchTask.',
         NULL,
         'AppealLead',
         'vwAppealLeads',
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

/* SQL generated to add new entity Appeal Leads to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '1e08a19c-ab69-4461-a508-d5660ae3f53b', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Leads for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('1e08a19c-ab69-4461-a508-d5660ae3f53b', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Leads for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('1e08a19c-ab69-4461-a508-d5660ae3f53b', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Leads for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('1e08a19c-ab69-4461-a508-d5660ae3f53b', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealLead */
ALTER TABLE [indiana_tax].[AppealLead] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealLead */
UPDATE [indiana_tax].[AppealLead] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealLead */
ALTER TABLE [indiana_tax].[AppealLead] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealLead */
ALTER TABLE [indiana_tax].[AppealLead] ADD CONSTRAINT [DF_indiana_tax_AppealLead___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealLead */
ALTER TABLE [indiana_tax].[AppealLead] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealLead */
UPDATE [indiana_tax].[AppealLead] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealLead */
ALTER TABLE [indiana_tax].[AppealLead] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealLead */
ALTER TABLE [indiana_tax].[AppealLead] ADD CONSTRAINT [DF_indiana_tax_AppealLead___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 33 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5f5fdc71-3318-4b0a-8b6c-e96a2c3b2e64' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5f5fdc71-3318-4b0a-8b6c-e96a2c3b2e64',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0a7b8132-693b-4fd3-b07b-35d21d3b16ce' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'ParcelID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0a7b8132-693b-4fd3-b07b-35d21d3b16ce',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100002,
            'ParcelID',
            'Parcel ID',
            'The parcel this lead concerns.',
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
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'dc667da9-14ae-49bc-a49f-8ec96028c741' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'Rank')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'dc667da9-14ae-49bc-a49f-8ec96028c741',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100003,
            'Rank',
            'Rank',
            'Rank by EstimatedExcessAV within this scoring pass (1 = highest estimated excess). No minimum case-size floor -- rank order matters more than a cutoff.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ebb920b3-083e-44b7-b8c6-0534962742fd' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'CurrentLandAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ebb920b3-083e-44b7-b8c6-0534962742fd',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100004,
            'CurrentLandAV',
            'Current Land AV',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3906f174-0f6d-4d41-a26b-c0a7cbe9990e' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'CurrentImprovementAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3906f174-0f6d-4d41-a26b-c0a7cbe9990e',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100005,
            'CurrentImprovementAV',
            'Current Improvement AV',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b4ae769c-b034-49dc-957e-41db416e46e3' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'CurrentTotalAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b4ae769c-b034-49dc-957e-41db416e46e3',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100006,
            'CurrentTotalAV',
            'Current Total AV',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '90ec42c2-73c5-440e-a138-196dc34343db' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'PriorTotalAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '90ec42c2-73c5-440e-a138-196dc34343db',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100007,
            'PriorTotalAV',
            'Prior Total AV',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '97214907-2237-4189-93d7-36629f62cba7' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'YoyPctChange')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '97214907-2237-4189-93d7-36629f62cba7',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100008,
            'YoyPctChange',
            'Yoy Pct Change',
            'Year-over-year percent change in total AV (current vs. prior source pull).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a782138c-a69d-46bc-a0a4-2180f7c9d976' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'YoyJumpFlag')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a782138c-a69d-46bc-a0a4-2180f7c9d976',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100009,
            'YoyJumpFlag',
            'Yoy Jump Flag',
            'Flagged when YoyPctChange met or exceeded the jump threshold (15% in the original methodology) -- a second, independent trigger from the peer-group comparison.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9f8ede61-8be2-4546-b3fc-19e0acdb3375' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'Grade')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9f8ede61-8be2-4546-b3fc-19e0acdb3375',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100010,
            'Grade',
            'Grade',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '636cd34a-1295-41f2-85b7-b6e84181dd62' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'ConditionCode')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '636cd34a-1295-41f2-85b7-b6e84181dd62',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100011,
            'ConditionCode',
            'Condition Code',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5bc9feb7-e2dd-42b0-9322-8477e514a3e0' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'YearConstructed')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5bc9feb7-e2dd-42b0-9322-8477e514a3e0',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100012,
            'YearConstructed',
            'Year Constructed',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1ad50c6b-b019-42a3-958e-e203da4e1645' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'EffectiveConstructionYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1ad50c6b-b019-42a3-958e-e203da4e1645',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100013,
            'EffectiveConstructionYear',
            'Effective Construction Year',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '85c00278-90ff-41d1-93ea-58b64be6631f' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'BuildingSqFt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '85c00278-90ff-41d1-93ea-58b64be6631f',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100014,
            'BuildingSqFt',
            'Building Sq Ft',
            'Total building square footage summed across all building rows for the parcel (source: building.total_square_foot_area). Includes garage space -- kept as a sanity-check total, not the basis for a corrected per-sqft comparison. See GarageSqFt.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '91781623-39ac-493f-a278-f9469d47cf13' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'GarageSqFt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '91781623-39ac-493f-a278-f9469d47cf13',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100015,
            'GarageSqFt',
            'Garage Sq Ft',
            'Square footage identified as commercial garage space (source: building_detail rows where use_code = ''COMGAR''), so it can be excluded or separately weighted in a corrected improvement-AV-per-sqft comparison. NULL where not yet computed for this parcel, not necessarily zero.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '54758640-9d04-47a0-8b59-ba3d50400b18' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'HasGarage')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '54758640-9d04-47a0-8b59-ba3d50400b18',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100016,
            'HasGarage',
            'Has Garage',
            'Whether any COMGAR (commercial garage) square footage was found for this parcel.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9f7fdd5c-27cf-4528-96e5-596055178804' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'ImprovementAVPerSqFt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9f7fdd5c-27cf-4528-96e5-596055178804',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100017,
            'ImprovementAVPerSqFt',
            'Improvement AV Per Sq Ft',
            'This parcel''s improvement AV divided by TOTAL building sqft (including garage space) -- the metric actually used to rank this scoring pass. See the table-level note on the known garage-weighting gap.',
            'decimal',
            9,
            14,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bae27408-b391-4f5c-a68c-9daf9c2debd6' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'PeerMedianImprovementAVPerSqFt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bae27408-b391-4f5c-a68c-9daf9c2debd6',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100018,
            'PeerMedianImprovementAVPerSqFt',
            'Peer Median Improvement AV Per Sq Ft',
            'Median ImprovementAVPerSqFt within this parcel''s peer group (property class + grade, falling back to class alone when the group is too thin).',
            'decimal',
            9,
            14,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'fd3598ae-6a75-4d54-b526-da420ea99a92' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'PeerGroupBasis')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'fd3598ae-6a75-4d54-b526-da420ea99a92',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100019,
            'PeerGroupBasis',
            'Peer Group Basis',
            'Which peer-group basis was used: "class+grade" or the class-only fallback (used when the class+grade group had fewer than the minimum peer-group size).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '09708c6c-218f-43e6-87b1-676ef176d61e' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'PeerGroupSize')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '09708c6c-218f-43e6-87b1-676ef176d61e',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100020,
            'PeerGroupSize',
            'Peer Group Size',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '31074732-9f69-4511-bc56-31a2b0f1bc11' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'ExcessRatio')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '31074732-9f69-4511-bc56-31a2b0f1bc11',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100021,
            'ExcessRatio',
            'Excess Ratio',
            'This parcel''s ImprovementAVPerSqFt divided by its peer group''s median -- the core outlier-detection ratio driving the rank.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a03ca86c-2b50-4e37-91b2-13d1c8824269' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'EstimatedExcessAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a03ca86c-2b50-4e37-91b2-13d1c8824269',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100022,
            'EstimatedExcessAV',
            'Estimated Excess AV',
            'Estimated dollar excess assessed value implied by ExcessRatio -- what the ranking is sorted by.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '78ccc304-d235-4d84-9806-3eb0334b71ae' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'PeerAppealCount')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '78ccc304-d235-4d84-9806-3eb0334b71ae',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100023,
            'PeerAppealCount',
            'Peer Appeal Count',
            'Count of historical real-property (non-BPP) PTABOA appeals for this parcel''s property class that resolve to a parcel in this database''s scope -- a directional signal, not a precise win rate (covers a minority of all real-property appeals filed).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f48a1e60-a769-4325-a6b3-fd6e2dcb5420' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'PeerAppealWins')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f48a1e60-a769-4325-a6b3-fd6e2dcb5420',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100024,
            'PeerAppealWins',
            'Peer Appeal Wins',
            'Of PeerAppealCount, how many resulted in a reduction.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1527271c-4fe8-4de0-9b86-de9f16f3fbca' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'PeerWinRate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1527271c-4fe8-4de0-9b86-de9f16f3fbca',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100025,
            'PeerWinRate',
            'Peer Win Rate',
            'PeerAppealWins / PeerAppealCount for this property class.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f88eade9-cd95-42d3-bb53-9e671647715b' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'PeerAvgPctReduction')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f88eade9-cd95-42d3-bb53-9e671647715b',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100026,
            'PeerAvgPctReduction',
            'Peer Avg Pct Reduction',
            'Average percent reduction among winning appeals for this property class.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '38a9f218-d309-492b-8592-89dc7850a5c9' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'AbsenteeOwnerFlag')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '38a9f218-d309-492b-8592-89dc7850a5c9',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100027,
            'AbsenteeOwnerFlag',
            'Absentee Owner Flag',
            'Owner''s mailing address differs from the property address -- a lead-qualification signal, not a data-quality flag.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd0960cb1-d357-4a6f-98f3-e2197f4ebec2' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'OutOfCityOwnerFlag')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd0960cb1-d357-4a6f-98f3-e2197f4ebec2',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100028,
            'OutOfCityOwnerFlag',
            'Out Of City Owner Flag',
            'Owner''s mailing address is outside the property''s city.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '30a9f84b-18bd-4f76-9df6-26443c66a5ac' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'MethodologyVersion')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '30a9f84b-18bd-4f76-9df6-26443c66a5ac',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100029,
            'MethodologyVersion',
            'Methodology Version',
            'Which scoring methodology pass produced this row (e.g. "v1-total-sqft-2026"). Exists specifically so a future corrected pass (garage-adjusted comparison) is distinguishable from this one rather than silently overwriting/mixing with it.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '43c345fe-567e-4976-bf3b-7be9cfe50392' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'GeneratedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '43c345fe-567e-4976-bf3b-7be9cfe50392',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100030,
            'GeneratedAt',
            'Generated At',
            'When this scoring pass was run.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1c474973-6c2c-4340-8bd4-b32ab4752837' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1c474973-6c2c-4340-8bd4-b32ab4752837',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100031,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bd26b791-8cfb-42a3-869a-b0f8c21ba1be' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bd26b791-8cfb-42a3-869a-b0f8c21ba1be',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100032,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3164df6c-e9cb-4bb7-8ca0-83faeb9b3a85' OR (EntityID = '82D7449E-F069-414F-A0AF-DAE29AAB94C7' AND Name = 'AppealStage')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3164df6c-e9cb-4bb7-8ca0-83faeb9b3a85',
            '82D7449E-F069-414F-A0AF-DAE29AAB94C7', -- Entity: Appeal Stage Statutes
            100015,
            'AppealStage',
            'Appeal Stage',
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


/* Create Entity Relationship: Parcels -> Appeal Leads (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'd47766b4-2752-4e35-ad98-b2c2e6b8da06'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('d47766b4-2752-4e35-ad98-b2c2e6b8da06', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', '1E08A19C-AB69-4461-A508-D5660AE3F53B', 'ParcelID', 'One To Many', 1, 1, 5, GETUTCDATE(), GETUTCDATE())
   END;

/* Index for Foreign Keys for AppealLead */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Leads
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table AppealLead
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealLead_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealLead]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealLead_ParcelID ON [indiana_tax].[AppealLead] ([ParcelID]);

/* SQL text to update entity field related entity name field map for entity field ID 0A7B8132-693B-4FD3-B07B-35D21D3B16CE */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='0A7B8132-693B-4FD3-B07B-35D21D3B16CE', @RelatedEntityNameFieldMap='Parcel';

/* Index for Foreign Keys for AppealStageStatute */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Stage Statutes
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key AppealStageID in table AppealStageStatute
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealStageStatute_AppealStageID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealStageStatute]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealStageStatute_AppealStageID ON [indiana_tax].[AppealStageStatute] ([AppealStageID]);

-- Index for foreign key StatuteSectionID in table AppealStageStatute
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealStageStatute_StatuteSectionID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealStageStatute]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealStageStatute_StatuteSectionID ON [indiana_tax].[AppealStageStatute] ([StatuteSectionID]);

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

/* Base View SQL for Appeal Leads */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Leads
-- Item: vwAppealLeads
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Appeal Leads
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  AppealLead
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwAppealLeads]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwAppealLeads];
GO

CREATE VIEW [indiana_tax].[vwAppealLeads]
AS
SELECT
    a.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel]
FROM
    [indiana_tax].[AppealLead] AS a
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [a].[ParcelID] = indianataxParcel_ParcelID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwAppealLeads] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Appeal Leads */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Leads
-- Item: Permissions for vwAppealLeads
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwAppealLeads] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Appeal Leads */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Leads
-- Item: spCreateAppealLead
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR AppealLead
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateAppealLead]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateAppealLead];
GO

CREATE PROCEDURE [indiana_tax].[spCreateAppealLead]
    @ID uniqueidentifier = NULL,
    @ParcelID uniqueidentifier,
    @Rank_Clear bit = 0,
    @Rank int = NULL,
    @CurrentLandAV_Clear bit = 0,
    @CurrentLandAV decimal(14, 2) = NULL,
    @CurrentImprovementAV_Clear bit = 0,
    @CurrentImprovementAV decimal(14, 2) = NULL,
    @CurrentTotalAV_Clear bit = 0,
    @CurrentTotalAV decimal(14, 2) = NULL,
    @PriorTotalAV_Clear bit = 0,
    @PriorTotalAV decimal(14, 2) = NULL,
    @YoyPctChange_Clear bit = 0,
    @YoyPctChange decimal(9, 6) = NULL,
    @YoyJumpFlag_Clear bit = 0,
    @YoyJumpFlag bit = NULL,
    @Grade_Clear bit = 0,
    @Grade nvarchar(10) = NULL,
    @ConditionCode_Clear bit = 0,
    @ConditionCode nvarchar(10) = NULL,
    @YearConstructed_Clear bit = 0,
    @YearConstructed smallint = NULL,
    @EffectiveConstructionYear_Clear bit = 0,
    @EffectiveConstructionYear smallint = NULL,
    @BuildingSqFt_Clear bit = 0,
    @BuildingSqFt decimal(14, 2) = NULL,
    @GarageSqFt_Clear bit = 0,
    @GarageSqFt decimal(14, 2) = NULL,
    @HasGarage_Clear bit = 0,
    @HasGarage bit = NULL,
    @ImprovementAVPerSqFt_Clear bit = 0,
    @ImprovementAVPerSqFt decimal(14, 4) = NULL,
    @PeerMedianImprovementAVPerSqFt_Clear bit = 0,
    @PeerMedianImprovementAVPerSqFt decimal(14, 4) = NULL,
    @PeerGroupBasis_Clear bit = 0,
    @PeerGroupBasis nvarchar(20) = NULL,
    @PeerGroupSize_Clear bit = 0,
    @PeerGroupSize int = NULL,
    @ExcessRatio_Clear bit = 0,
    @ExcessRatio decimal(9, 4) = NULL,
    @EstimatedExcessAV_Clear bit = 0,
    @EstimatedExcessAV decimal(14, 2) = NULL,
    @PeerAppealCount_Clear bit = 0,
    @PeerAppealCount int = NULL,
    @PeerAppealWins_Clear bit = 0,
    @PeerAppealWins int = NULL,
    @PeerWinRate_Clear bit = 0,
    @PeerWinRate decimal(9, 6) = NULL,
    @PeerAvgPctReduction_Clear bit = 0,
    @PeerAvgPctReduction decimal(9, 6) = NULL,
    @AbsenteeOwnerFlag_Clear bit = 0,
    @AbsenteeOwnerFlag bit = NULL,
    @OutOfCityOwnerFlag_Clear bit = 0,
    @OutOfCityOwnerFlag bit = NULL,
    @MethodologyVersion nvarchar(30),
    @GeneratedAt datetimeoffset = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[AppealLead]
            (
                [ID],
                [ParcelID],
                [Rank],
                [CurrentLandAV],
                [CurrentImprovementAV],
                [CurrentTotalAV],
                [PriorTotalAV],
                [YoyPctChange],
                [YoyJumpFlag],
                [Grade],
                [ConditionCode],
                [YearConstructed],
                [EffectiveConstructionYear],
                [BuildingSqFt],
                [GarageSqFt],
                [HasGarage],
                [ImprovementAVPerSqFt],
                [PeerMedianImprovementAVPerSqFt],
                [PeerGroupBasis],
                [PeerGroupSize],
                [ExcessRatio],
                [EstimatedExcessAV],
                [PeerAppealCount],
                [PeerAppealWins],
                [PeerWinRate],
                [PeerAvgPctReduction],
                [AbsenteeOwnerFlag],
                [OutOfCityOwnerFlag],
                [MethodologyVersion],
                [GeneratedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ParcelID,
                CASE WHEN @Rank_Clear = 1 THEN NULL ELSE ISNULL(@Rank, NULL) END,
                CASE WHEN @CurrentLandAV_Clear = 1 THEN NULL ELSE ISNULL(@CurrentLandAV, NULL) END,
                CASE WHEN @CurrentImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@CurrentImprovementAV, NULL) END,
                CASE WHEN @CurrentTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@CurrentTotalAV, NULL) END,
                CASE WHEN @PriorTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@PriorTotalAV, NULL) END,
                CASE WHEN @YoyPctChange_Clear = 1 THEN NULL ELSE ISNULL(@YoyPctChange, NULL) END,
                CASE WHEN @YoyJumpFlag_Clear = 1 THEN NULL ELSE ISNULL(@YoyJumpFlag, NULL) END,
                CASE WHEN @Grade_Clear = 1 THEN NULL ELSE ISNULL(@Grade, NULL) END,
                CASE WHEN @ConditionCode_Clear = 1 THEN NULL ELSE ISNULL(@ConditionCode, NULL) END,
                CASE WHEN @YearConstructed_Clear = 1 THEN NULL ELSE ISNULL(@YearConstructed, NULL) END,
                CASE WHEN @EffectiveConstructionYear_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveConstructionYear, NULL) END,
                CASE WHEN @BuildingSqFt_Clear = 1 THEN NULL ELSE ISNULL(@BuildingSqFt, NULL) END,
                CASE WHEN @GarageSqFt_Clear = 1 THEN NULL ELSE ISNULL(@GarageSqFt, NULL) END,
                CASE WHEN @HasGarage_Clear = 1 THEN NULL ELSE ISNULL(@HasGarage, NULL) END,
                CASE WHEN @ImprovementAVPerSqFt_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementAVPerSqFt, NULL) END,
                CASE WHEN @PeerMedianImprovementAVPerSqFt_Clear = 1 THEN NULL ELSE ISNULL(@PeerMedianImprovementAVPerSqFt, NULL) END,
                CASE WHEN @PeerGroupBasis_Clear = 1 THEN NULL ELSE ISNULL(@PeerGroupBasis, NULL) END,
                CASE WHEN @PeerGroupSize_Clear = 1 THEN NULL ELSE ISNULL(@PeerGroupSize, NULL) END,
                CASE WHEN @ExcessRatio_Clear = 1 THEN NULL ELSE ISNULL(@ExcessRatio, NULL) END,
                CASE WHEN @EstimatedExcessAV_Clear = 1 THEN NULL ELSE ISNULL(@EstimatedExcessAV, NULL) END,
                CASE WHEN @PeerAppealCount_Clear = 1 THEN NULL ELSE ISNULL(@PeerAppealCount, NULL) END,
                CASE WHEN @PeerAppealWins_Clear = 1 THEN NULL ELSE ISNULL(@PeerAppealWins, NULL) END,
                CASE WHEN @PeerWinRate_Clear = 1 THEN NULL ELSE ISNULL(@PeerWinRate, NULL) END,
                CASE WHEN @PeerAvgPctReduction_Clear = 1 THEN NULL ELSE ISNULL(@PeerAvgPctReduction, NULL) END,
                CASE WHEN @AbsenteeOwnerFlag_Clear = 1 THEN NULL ELSE ISNULL(@AbsenteeOwnerFlag, NULL) END,
                CASE WHEN @OutOfCityOwnerFlag_Clear = 1 THEN NULL ELSE ISNULL(@OutOfCityOwnerFlag, NULL) END,
                @MethodologyVersion,
                ISNULL(@GeneratedAt, sysdatetimeoffset())
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[AppealLead]
            (
                [ParcelID],
                [Rank],
                [CurrentLandAV],
                [CurrentImprovementAV],
                [CurrentTotalAV],
                [PriorTotalAV],
                [YoyPctChange],
                [YoyJumpFlag],
                [Grade],
                [ConditionCode],
                [YearConstructed],
                [EffectiveConstructionYear],
                [BuildingSqFt],
                [GarageSqFt],
                [HasGarage],
                [ImprovementAVPerSqFt],
                [PeerMedianImprovementAVPerSqFt],
                [PeerGroupBasis],
                [PeerGroupSize],
                [ExcessRatio],
                [EstimatedExcessAV],
                [PeerAppealCount],
                [PeerAppealWins],
                [PeerWinRate],
                [PeerAvgPctReduction],
                [AbsenteeOwnerFlag],
                [OutOfCityOwnerFlag],
                [MethodologyVersion],
                [GeneratedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                CASE WHEN @Rank_Clear = 1 THEN NULL ELSE ISNULL(@Rank, NULL) END,
                CASE WHEN @CurrentLandAV_Clear = 1 THEN NULL ELSE ISNULL(@CurrentLandAV, NULL) END,
                CASE WHEN @CurrentImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@CurrentImprovementAV, NULL) END,
                CASE WHEN @CurrentTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@CurrentTotalAV, NULL) END,
                CASE WHEN @PriorTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@PriorTotalAV, NULL) END,
                CASE WHEN @YoyPctChange_Clear = 1 THEN NULL ELSE ISNULL(@YoyPctChange, NULL) END,
                CASE WHEN @YoyJumpFlag_Clear = 1 THEN NULL ELSE ISNULL(@YoyJumpFlag, NULL) END,
                CASE WHEN @Grade_Clear = 1 THEN NULL ELSE ISNULL(@Grade, NULL) END,
                CASE WHEN @ConditionCode_Clear = 1 THEN NULL ELSE ISNULL(@ConditionCode, NULL) END,
                CASE WHEN @YearConstructed_Clear = 1 THEN NULL ELSE ISNULL(@YearConstructed, NULL) END,
                CASE WHEN @EffectiveConstructionYear_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveConstructionYear, NULL) END,
                CASE WHEN @BuildingSqFt_Clear = 1 THEN NULL ELSE ISNULL(@BuildingSqFt, NULL) END,
                CASE WHEN @GarageSqFt_Clear = 1 THEN NULL ELSE ISNULL(@GarageSqFt, NULL) END,
                CASE WHEN @HasGarage_Clear = 1 THEN NULL ELSE ISNULL(@HasGarage, NULL) END,
                CASE WHEN @ImprovementAVPerSqFt_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementAVPerSqFt, NULL) END,
                CASE WHEN @PeerMedianImprovementAVPerSqFt_Clear = 1 THEN NULL ELSE ISNULL(@PeerMedianImprovementAVPerSqFt, NULL) END,
                CASE WHEN @PeerGroupBasis_Clear = 1 THEN NULL ELSE ISNULL(@PeerGroupBasis, NULL) END,
                CASE WHEN @PeerGroupSize_Clear = 1 THEN NULL ELSE ISNULL(@PeerGroupSize, NULL) END,
                CASE WHEN @ExcessRatio_Clear = 1 THEN NULL ELSE ISNULL(@ExcessRatio, NULL) END,
                CASE WHEN @EstimatedExcessAV_Clear = 1 THEN NULL ELSE ISNULL(@EstimatedExcessAV, NULL) END,
                CASE WHEN @PeerAppealCount_Clear = 1 THEN NULL ELSE ISNULL(@PeerAppealCount, NULL) END,
                CASE WHEN @PeerAppealWins_Clear = 1 THEN NULL ELSE ISNULL(@PeerAppealWins, NULL) END,
                CASE WHEN @PeerWinRate_Clear = 1 THEN NULL ELSE ISNULL(@PeerWinRate, NULL) END,
                CASE WHEN @PeerAvgPctReduction_Clear = 1 THEN NULL ELSE ISNULL(@PeerAvgPctReduction, NULL) END,
                CASE WHEN @AbsenteeOwnerFlag_Clear = 1 THEN NULL ELSE ISNULL(@AbsenteeOwnerFlag, NULL) END,
                CASE WHEN @OutOfCityOwnerFlag_Clear = 1 THEN NULL ELSE ISNULL(@OutOfCityOwnerFlag, NULL) END,
                @MethodologyVersion,
                ISNULL(@GeneratedAt, sysdatetimeoffset())
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwAppealLeads] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateAppealLead] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Appeal Leads */

GRANT EXECUTE ON [indiana_tax].[spCreateAppealLead] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Appeal Leads */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Leads
-- Item: spUpdateAppealLead
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR AppealLead
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateAppealLead]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateAppealLead];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateAppealLead]
    @ID uniqueidentifier,
    @ParcelID uniqueidentifier = NULL,
    @Rank_Clear bit = 0,
    @Rank int = NULL,
    @CurrentLandAV_Clear bit = 0,
    @CurrentLandAV decimal(14, 2) = NULL,
    @CurrentImprovementAV_Clear bit = 0,
    @CurrentImprovementAV decimal(14, 2) = NULL,
    @CurrentTotalAV_Clear bit = 0,
    @CurrentTotalAV decimal(14, 2) = NULL,
    @PriorTotalAV_Clear bit = 0,
    @PriorTotalAV decimal(14, 2) = NULL,
    @YoyPctChange_Clear bit = 0,
    @YoyPctChange decimal(9, 6) = NULL,
    @YoyJumpFlag_Clear bit = 0,
    @YoyJumpFlag bit = NULL,
    @Grade_Clear bit = 0,
    @Grade nvarchar(10) = NULL,
    @ConditionCode_Clear bit = 0,
    @ConditionCode nvarchar(10) = NULL,
    @YearConstructed_Clear bit = 0,
    @YearConstructed smallint = NULL,
    @EffectiveConstructionYear_Clear bit = 0,
    @EffectiveConstructionYear smallint = NULL,
    @BuildingSqFt_Clear bit = 0,
    @BuildingSqFt decimal(14, 2) = NULL,
    @GarageSqFt_Clear bit = 0,
    @GarageSqFt decimal(14, 2) = NULL,
    @HasGarage_Clear bit = 0,
    @HasGarage bit = NULL,
    @ImprovementAVPerSqFt_Clear bit = 0,
    @ImprovementAVPerSqFt decimal(14, 4) = NULL,
    @PeerMedianImprovementAVPerSqFt_Clear bit = 0,
    @PeerMedianImprovementAVPerSqFt decimal(14, 4) = NULL,
    @PeerGroupBasis_Clear bit = 0,
    @PeerGroupBasis nvarchar(20) = NULL,
    @PeerGroupSize_Clear bit = 0,
    @PeerGroupSize int = NULL,
    @ExcessRatio_Clear bit = 0,
    @ExcessRatio decimal(9, 4) = NULL,
    @EstimatedExcessAV_Clear bit = 0,
    @EstimatedExcessAV decimal(14, 2) = NULL,
    @PeerAppealCount_Clear bit = 0,
    @PeerAppealCount int = NULL,
    @PeerAppealWins_Clear bit = 0,
    @PeerAppealWins int = NULL,
    @PeerWinRate_Clear bit = 0,
    @PeerWinRate decimal(9, 6) = NULL,
    @PeerAvgPctReduction_Clear bit = 0,
    @PeerAvgPctReduction decimal(9, 6) = NULL,
    @AbsenteeOwnerFlag_Clear bit = 0,
    @AbsenteeOwnerFlag bit = NULL,
    @OutOfCityOwnerFlag_Clear bit = 0,
    @OutOfCityOwnerFlag bit = NULL,
    @MethodologyVersion nvarchar(30) = NULL,
    @GeneratedAt datetimeoffset = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealLead]
    SET
        [ParcelID] = ISNULL(@ParcelID, [ParcelID]),
        [Rank] = CASE WHEN @Rank_Clear = 1 THEN NULL ELSE ISNULL(@Rank, [Rank]) END,
        [CurrentLandAV] = CASE WHEN @CurrentLandAV_Clear = 1 THEN NULL ELSE ISNULL(@CurrentLandAV, [CurrentLandAV]) END,
        [CurrentImprovementAV] = CASE WHEN @CurrentImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@CurrentImprovementAV, [CurrentImprovementAV]) END,
        [CurrentTotalAV] = CASE WHEN @CurrentTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@CurrentTotalAV, [CurrentTotalAV]) END,
        [PriorTotalAV] = CASE WHEN @PriorTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@PriorTotalAV, [PriorTotalAV]) END,
        [YoyPctChange] = CASE WHEN @YoyPctChange_Clear = 1 THEN NULL ELSE ISNULL(@YoyPctChange, [YoyPctChange]) END,
        [YoyJumpFlag] = CASE WHEN @YoyJumpFlag_Clear = 1 THEN NULL ELSE ISNULL(@YoyJumpFlag, [YoyJumpFlag]) END,
        [Grade] = CASE WHEN @Grade_Clear = 1 THEN NULL ELSE ISNULL(@Grade, [Grade]) END,
        [ConditionCode] = CASE WHEN @ConditionCode_Clear = 1 THEN NULL ELSE ISNULL(@ConditionCode, [ConditionCode]) END,
        [YearConstructed] = CASE WHEN @YearConstructed_Clear = 1 THEN NULL ELSE ISNULL(@YearConstructed, [YearConstructed]) END,
        [EffectiveConstructionYear] = CASE WHEN @EffectiveConstructionYear_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveConstructionYear, [EffectiveConstructionYear]) END,
        [BuildingSqFt] = CASE WHEN @BuildingSqFt_Clear = 1 THEN NULL ELSE ISNULL(@BuildingSqFt, [BuildingSqFt]) END,
        [GarageSqFt] = CASE WHEN @GarageSqFt_Clear = 1 THEN NULL ELSE ISNULL(@GarageSqFt, [GarageSqFt]) END,
        [HasGarage] = CASE WHEN @HasGarage_Clear = 1 THEN NULL ELSE ISNULL(@HasGarage, [HasGarage]) END,
        [ImprovementAVPerSqFt] = CASE WHEN @ImprovementAVPerSqFt_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementAVPerSqFt, [ImprovementAVPerSqFt]) END,
        [PeerMedianImprovementAVPerSqFt] = CASE WHEN @PeerMedianImprovementAVPerSqFt_Clear = 1 THEN NULL ELSE ISNULL(@PeerMedianImprovementAVPerSqFt, [PeerMedianImprovementAVPerSqFt]) END,
        [PeerGroupBasis] = CASE WHEN @PeerGroupBasis_Clear = 1 THEN NULL ELSE ISNULL(@PeerGroupBasis, [PeerGroupBasis]) END,
        [PeerGroupSize] = CASE WHEN @PeerGroupSize_Clear = 1 THEN NULL ELSE ISNULL(@PeerGroupSize, [PeerGroupSize]) END,
        [ExcessRatio] = CASE WHEN @ExcessRatio_Clear = 1 THEN NULL ELSE ISNULL(@ExcessRatio, [ExcessRatio]) END,
        [EstimatedExcessAV] = CASE WHEN @EstimatedExcessAV_Clear = 1 THEN NULL ELSE ISNULL(@EstimatedExcessAV, [EstimatedExcessAV]) END,
        [PeerAppealCount] = CASE WHEN @PeerAppealCount_Clear = 1 THEN NULL ELSE ISNULL(@PeerAppealCount, [PeerAppealCount]) END,
        [PeerAppealWins] = CASE WHEN @PeerAppealWins_Clear = 1 THEN NULL ELSE ISNULL(@PeerAppealWins, [PeerAppealWins]) END,
        [PeerWinRate] = CASE WHEN @PeerWinRate_Clear = 1 THEN NULL ELSE ISNULL(@PeerWinRate, [PeerWinRate]) END,
        [PeerAvgPctReduction] = CASE WHEN @PeerAvgPctReduction_Clear = 1 THEN NULL ELSE ISNULL(@PeerAvgPctReduction, [PeerAvgPctReduction]) END,
        [AbsenteeOwnerFlag] = CASE WHEN @AbsenteeOwnerFlag_Clear = 1 THEN NULL ELSE ISNULL(@AbsenteeOwnerFlag, [AbsenteeOwnerFlag]) END,
        [OutOfCityOwnerFlag] = CASE WHEN @OutOfCityOwnerFlag_Clear = 1 THEN NULL ELSE ISNULL(@OutOfCityOwnerFlag, [OutOfCityOwnerFlag]) END,
        [MethodologyVersion] = ISNULL(@MethodologyVersion, [MethodologyVersion]),
        [GeneratedAt] = ISNULL(@GeneratedAt, [GeneratedAt])
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwAppealLeads] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwAppealLeads]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealLead] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the AppealLead table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateAppealLead]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateAppealLead];
GO
CREATE TRIGGER [indiana_tax].trgUpdateAppealLead
ON [indiana_tax].[AppealLead]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealLead]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[AppealLead] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Appeal Leads */

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealLead] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Appeal Leads */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Leads
-- Item: spDeleteAppealLead
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR AppealLead
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteAppealLead]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteAppealLead];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteAppealLead]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[AppealLead]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteAppealLead] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Appeal Leads */

GRANT EXECUTE ON [indiana_tax].[spDeleteAppealLead] TO [cdp_Developer], [cdp_Integration];

/* SQL text to update entity field related entity name field map for entity field ID E7531735-FF8A-4EDE-8473-EEDC78757539 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='E7531735-FF8A-4EDE-8473-EEDC78757539', @RelatedEntityNameFieldMap='CountyAssessorRecord';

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
    c.*,
    indianataxCountyAssessorRecord_CountyAssessorRecordID.[OwnerName] AS [CountyAssessorRecord]
FROM
    [indiana_tax].[CountyAssessorSaleHistory] AS c
INNER JOIN
    [indiana_tax].[CountyAssessorRecord] AS indianataxCountyAssessorRecord_CountyAssessorRecordID
  ON
    [c].[CountyAssessorRecordID] = indianataxCountyAssessorRecord_CountyAssessorRecordID.[ID]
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

/* SQL text to insert 1 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0f7944d1-8b36-43b7-9d65-2591fc191716' OR (EntityID = '1E08A19C-AB69-4461-A508-D5660AE3F53B' AND Name = 'Parcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0f7944d1-8b36-43b7-9d65-2591fc191716',
            '1E08A19C-AB69-4461-A508-D5660AE3F53B', -- Entity: Appeal Leads
            100065,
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
               WHERE ID = 'DC667DA9-14AE-49BC-A49F-8EC96028C741'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'B4AE769C-B034-49DC-957E-41DB416E46E3'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '97214907-2237-4189-93D7-36629F62CBA7'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '31074732-9F69-4511-BC56-31A2B0F1BC11'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'A03CA86C-2B50-4E37-91B2-13D1C8824269'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '1527271C-4FE8-4DE0-9B86-DE9F16F3FBCA'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '0F7944D1-8B36-43B7-9D65-2591FC191716'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '0F7944D1-8B36-43B7-9D65-2591FC191716'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '0F7944D1-8B36-43B7-9D65-2591FC191716'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 8 fields */

-- UPDATE Entity Field Category Info Appeal Stage Statutes.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A9A6D5F9-174B-4688-89B8-275483D2AA35' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Statutes.AppealStageID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '31786C5B-0962-4A9E-B405-F82338563389' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Statutes.StatuteSectionID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D59D0B53-180E-41B9-933A-2B62918D49A0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Statutes.CitationText 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = '19370429-3910-4D99-A108-9CEB7BA34610' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Statutes.SubsectionReference 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '636F5C53-0138-462A-99AE-D3703E8683B0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Statutes.AppealStage 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Statute Citation Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Appeal Stage Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3164DF6C-E9CB-4BB7-8CA0-83FAEB9B3A85' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Statutes.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6594A83E-630F-4077-AFBD-A8B67F82388D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Statutes.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CB3C88C7-B958-4A60-8365-9F81B0F69F47' AND AutoUpdateCategory = 1;

/* Set categories for 33 fields */

-- UPDATE Entity Field Category Info Appeal Leads.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5F5FDC71-3318-4B0A-8B6C-E96A2C3B2E64' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0A7B8132-693B-4FD3-B07B-35D21D3B16CE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Number',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0F7944D1-8B36-43B7-9D65-2591FC191716' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.Rank 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Lead Scoring',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DC667DA9-14AE-49BC-A49F-8EC96028C741' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.EstimatedExcessAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Lead Scoring',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A03CA86C-2B50-4E37-91B2-13D1C8824269' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.ExcessRatio 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Lead Scoring',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '31074732-9F69-4511-BC56-31A2B0F1BC11' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.CurrentLandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Valuation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'EBB920B3-083E-44B7-B8C6-0534962742FD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.CurrentImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Valuation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3906F174-0F6D-4D41-A26B-C0A7CBE9990E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.CurrentTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Valuation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B4AE769C-B034-49DC-957E-41DB416E46E3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.PriorTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Valuation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '90EC42C2-73C5-440E-A138-196DC34343DB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.ImprovementAVPerSqFt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Improvement Comparison',
   GeneratedFormSection = 'Category',
   DisplayName = 'Improvement AV Per Sqft',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9F7FDD5C-27CF-4528-96E5-596055178804' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.PeerMedianImprovementAVPerSqFt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Improvement Comparison',
   GeneratedFormSection = 'Category',
   DisplayName = 'Peer Median Improvement AV Per Sqft',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BAE27408-B391-4F5C-A68C-9DAF9C2DEBD6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.YoyPctChange 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Year-Over-Year Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'YoY Percent Change',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '97214907-2237-4189-93D7-36629F62CBA7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.YoyJumpFlag 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Year-Over-Year Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'YoY Jump Flag',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A782138C-A69D-46BC-A0A4-2180F7C9D976' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.Grade 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9F8EDE61-8BE2-4546-B3FC-19E0ACDB3375' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.ConditionCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '636CD34A-1295-41F2-85B7-B6E84181DD62' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.YearConstructed 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5BC9FEB7-E2DD-42B0-9322-8477E514A3E0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.EffectiveConstructionYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1AD50C6B-B019-42A3-958E-E203DA4E1645' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.BuildingSqFt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building Dimensions',
   GeneratedFormSection = 'Category',
   DisplayName = 'Building Sqft',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '85C00278-90FF-41D1-93EA-58B64BE6631F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.GarageSqFt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building Dimensions',
   GeneratedFormSection = 'Category',
   DisplayName = 'Garage Sqft',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '91781623-39AC-493F-A278-F9469D47CF13' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.HasGarage 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building Dimensions',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '54758640-9D04-47A0-8B59-BA3D50400B18' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.PeerGroupBasis 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Peer Group Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FD3598AE-6A75-4D54-B526-DA420EA99A92' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.PeerGroupSize 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Peer Group Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '09708C6C-218F-43E6-87B1-676EF176D61E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.PeerAppealCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal History',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '78CCC304-D235-4D84-9806-3EB0334B71AE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.PeerAppealWins 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal History',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F48A1E60-A769-4325-A6B3-FD6E2DCB5420' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.PeerWinRate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal History',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1527271C-4FE8-4DE0-9B86-DE9F16F3FBCA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.PeerAvgPctReduction 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal History',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F88EADE9-CD95-42D3-BB53-9E671647715B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.AbsenteeOwnerFlag 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Owner Qualification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '38A9F218-D309-492B-8592-89DC7850A5C9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.OutOfCityOwnerFlag 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Owner Qualification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Out of City Owner Flag',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D0960CB1-D357-4A6F-98F3-E2197F4EBEC2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.MethodologyVersion 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '30A9F84B-18BD-4F76-9DF6-26443C66A5AC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.GeneratedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '43C345FE-567E-4976-BF3B-7BE9CFE50392' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1C474973-6C2C-4340-8BD4-B32AB4752837' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Leads.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BD26B791-8CFB-42A3-869A-B0F8C21BA1BE' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-bullseye */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-bullseye', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '1E08A19C-AB69-4461-A508-D5660AE3F53B';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('c1a9239f-7111-411e-9ea1-f33590f80734', '1E08A19C-AB69-4461-A508-D5660AE3F53B', 'FieldCategoryInfo', '{"Parcel Identification":{"icon":"fa fa-home","description":"Identifies the specific parcel property being flagged as an appeal lead"},"Lead Scoring":{"icon":"fa fa-star","description":"Ranking and scoring metrics indicating likelihood of successful appeal"},"Property Valuation":{"icon":"fa fa-money-bill-alt","description":"Current and prior assessed values for land, improvements, and total"},"Improvement Comparison":{"icon":"fa fa-chart-bar","description":"Per-square-foot improvement value comparison with peer group median"},"Year-Over-Year Analysis":{"icon":"fa fa-arrow-trend-up","description":"Year-over-year valuation changes and jump flags"},"Property Characteristics":{"icon":"fa fa-info-circle","description":"Grade, condition, and construction details used in peer grouping"},"Building Dimensions":{"icon":"fa fa-ruler-combined","description":"Square footage measurements including garage identification"},"Peer Group Analysis":{"icon":"fa fa-users","description":"Peer group composition and basis for improvement value comparison"},"Appeal History":{"icon":"fa fa-history","description":"Historical appeal success rates and reduction data by property class"},"Owner Qualification":{"icon":"fa fa-user-check","description":"Owner address indicators for lead qualification and appeal likelihood"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and processing timestamps"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('cb37648f-3e54-4c93-9245-6fad0a827019', '1E08A19C-AB69-4461-A508-D5660AE3F53B', 'FieldCategoryIcons', '{"Parcel Identification":"fa fa-home","Lead Scoring":"fa fa-star","Property Valuation":"fa fa-money-bill-alt","Improvement Comparison":"fa fa-chart-bar","Year-Over-Year Analysis":"fa fa-arrow-trend-up","Property Characteristics":"fa fa-info-circle","Building Dimensions":"fa fa-ruler-combined","Peer Group Analysis":"fa fa-users","Appeal History":"fa fa-history","Owner Qualification":"fa fa-user-check","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '1E08A19C-AB69-4461-A508-D5660AE3F53B';

