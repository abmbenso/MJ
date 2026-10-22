/* SQL generated to create new entity Form Catalogs */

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
         'ae9ccceb-5457-4c80-a568-b8dde4fb03e4',
         'Form Catalogs',
         NULL,
         NULL,
         NULL,
         'FormCatalog',
         'vwFormCatalogs',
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

/* SQL generated to add new entity Form Catalogs to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', 'ae9ccceb-5457-4c80-a568-b8dde4fb03e4', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Form Catalogs for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('ae9ccceb-5457-4c80-a568-b8dde4fb03e4', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Form Catalogs for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('ae9ccceb-5457-4c80-a568-b8dde4fb03e4', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Form Catalogs for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('ae9ccceb-5457-4c80-a568-b8dde4fb03e4', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.FormCatalog */
ALTER TABLE [indiana_tax].[FormCatalog] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.FormCatalog */
UPDATE [indiana_tax].[FormCatalog] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.FormCatalog */
ALTER TABLE [indiana_tax].[FormCatalog] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.FormCatalog */
ALTER TABLE [indiana_tax].[FormCatalog] ADD CONSTRAINT [DF_indiana_tax_FormCatalog___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.FormCatalog */
ALTER TABLE [indiana_tax].[FormCatalog] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.FormCatalog */
UPDATE [indiana_tax].[FormCatalog] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.FormCatalog */
ALTER TABLE [indiana_tax].[FormCatalog] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.FormCatalog */
ALTER TABLE [indiana_tax].[FormCatalog] ADD CONSTRAINT [DF_indiana_tax_FormCatalog___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 16 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd6e5f050-7f6b-4240-a6bf-8282f985bbcb' OR (EntityID = 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd6e5f050-7f6b-4240-a6bf-8282f985bbcb',
            'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', -- Entity: Form Catalogs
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f7e03b17-fef2-41fc-b083-b2b7167b242e' OR (EntityID = 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4' AND Name = 'StateFormNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f7e03b17-fef2-41fc-b083-b2b7167b242e',
            'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', -- Entity: Form Catalogs
            100002,
            'StateFormNumber',
            'State Form Number',
            'The number printed on every DLGF form itself (e.g. "21521", "53958", "21366") -- the reliable, near-deterministic way to identify which form a taxpayer uploaded, before any interpretive/LLM matching is needed.',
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
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4f357885-e433-4df9-8888-50f5b5719ecf' OR (EntityID = 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4' AND Name = 'FormLabel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4f357885-e433-4df9-8888-50f5b5719ecf',
            'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', -- Entity: Form Catalogs
            100003,
            'FormLabel',
            'Form Label',
            'The colloquial form name (e.g. "Form 113/PP", "Form 130", "Form 11") -- deliberately matches AppealStage.FormRequired''s own free-text convention exactly, so the two can be joined/compared as plain strings.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'fb864736-a84a-4263-93a3-18d063318dd8' OR (EntityID = 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4' AND Name = 'FullTitle')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'fb864736-a84a-4263-93a3-18d063318dd8',
            'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', -- Entity: Form Catalogs
            100004,
            'FullTitle',
            'Full Title',
            'The form''s full official title as printed (e.g. "Notice of Assessment / Change by an Assessing Official").',
            'nvarchar',
            600,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9b489a70-02e5-4351-9236-99b8457a86d7' OR (EntityID = 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4' AND Name = 'RevisionCode')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9b489a70-02e5-4351-9236-99b8457a86d7',
            'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', -- Entity: Form Catalogs
            100005,
            'RevisionCode',
            'Revision Code',
            'The revision code printed on the form (e.g. "R12 / 10-19") -- forms get revised periodically; this records which revision was actually verified against, so a later revision can be detected as needing re-verification.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '10172d7c-25d3-4710-98fd-173afb2b2a2f' OR (EntityID = 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4' AND Name = 'Purpose')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '10172d7c-25d3-4710-98fd-173afb2b2a2f',
            'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', -- Entity: Form Catalogs
            100006,
            'Purpose',
            'Purpose',
            'Plain-language description of what this form is for and when it''s used.',
            'nvarchar',
            -1,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2cc13a61-c8cc-4282-9a27-6cc4eba3a9bd' OR (EntityID = 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4' AND Name = 'FiledBy')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2cc13a61-c8cc-4282-9a27-6cc4eba3a9bd',
            'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', -- Entity: Form Catalogs
            100007,
            'FiledBy',
            'Filed By',
            'Who completes/files this form (e.g. "Assessing Official", "Taxpayer").',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3e880968-d8e4-4f9a-bb5a-89b1355ebea3' OR (EntityID = 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4' AND Name = 'FiledWith')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3e880968-d8e4-4f9a-bb5a-89b1355ebea3',
            'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', -- Entity: Form Catalogs
            100008,
            'FiledWith',
            'Filed With',
            'Who receives this form (e.g. "Township Assessor or County Assessor"). Null for a form that is only issued outward (a notice), not filed with anyone.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5fd3b9b2-2256-41cb-afa9-f23dfe5507ae' OR (EntityID = 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4' AND Name = 'PropertyTypeScope')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5fd3b9b2-2256-41cb-afa9-f23dfe5507ae',
            'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', -- Entity: Form Catalogs
            100009,
            'PropertyTypeScope',
            'Property Type Scope',
            'Which kind of property this form applies to -- Real, Personal, Both, or PublicUtility.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '436d7cb6-dd0a-4ac6-93ea-5a5ac6e77217' OR (EntityID = 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4' AND Name = 'CorrespondingAppealStageID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '436d7cb6-dd0a-4ac6-93ea-5a5ac6e77217',
            'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', -- Entity: Form Catalogs
            100010,
            'CorrespondingAppealStageID',
            'Corresponding Appeal Stage ID',
            'For a form that IS a step in the appeal process (Form 130, 131, 134): the indiana_tax.AppealStage row it corresponds to -- that row already carries the authoritative deadline/citation, not duplicated here. Null for a form that is not itself an appeal-process step.',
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
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ad007528-3640-49d9-a310-cee04c256310' OR (EntityID = 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4' AND Name = 'TriggersAppealStageID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ad007528-3640-49d9-a310-cee04c256310',
            'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', -- Entity: Form Catalogs
            100011,
            'TriggersAppealStageID',
            'Triggers Appeal Stage ID',
            'For a NOTICE form (e.g. Form 11, Form 113/PP) whose issuance is what starts the clock on a downstream appeal-process step: the indiana_tax.AppealStage row it triggers. Null for a form that is not a triggering notice. A form should generally have exactly one of CorrespondingAppealStageID or TriggersAppealStageID set, not both -- not enforced by a CHECK since the distinction isn''t safety-critical, just documented here.',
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
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5264d8b1-9b06-45b2-a84c-a93299949259' OR (EntityID = 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4' AND Name = 'SourceDocumentID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5264d8b1-9b06-45b2-a84c-a93299949259',
            'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', -- Entity: Form Catalogs
            100012,
            'SourceDocumentID',
            'Source Document ID',
            'The SourceDocument row for this form''s own actual PDF (DocumentType = ''Form'', same convention already used for AppealStage.SourceDocumentID''s Form 130 row) -- every catalog row traces back to a real, hashed, retained document, not an assertion.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '20d68a3b-c03a-4f14-bcbc-1f25b335a3e0' OR (EntityID = 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4' AND Name = 'SourceURL')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '20d68a3b-c03a-4f14-bcbc-1f25b335a3e0',
            'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', -- Entity: Form Catalogs
            100013,
            'SourceURL',
            'Source URL',
            'The forms.in.gov download URL this form was fetched from.',
            'nvarchar',
            1000,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd97c184d-3bd1-404a-bb10-30a61d483d75' OR (EntityID = 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4' AND Name = 'LastVerifiedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd97c184d-3bd1-404a-bb10-30a61d483d75',
            'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', -- Entity: Form Catalogs
            100014,
            'LastVerifiedAt',
            'Last Verified At',
            'When this row was last verified against the actual form text -- distinct from __mj_UpdatedAt, which would also change on a purely mechanical edit.',
            'datetimeoffset',
            10,
            34,
            7,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'dc07e2a0-7943-45b4-8963-f62eeff64df5' OR (EntityID = 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'dc07e2a0-7943-45b4-8963-f62eeff64df5',
            'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', -- Entity: Form Catalogs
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4b5ba1dd-8a52-4f61-95a5-76700ac457f5' OR (EntityID = 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4b5ba1dd-8a52-4f61-95a5-76700ac457f5',
            'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', -- Entity: Form Catalogs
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

/* SQL text to insert entity field value with ID 954686e3-bce1-4977-b186-33d5bcbad987 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('954686e3-bce1-4977-b186-33d5bcbad987', '5FD3B9B2-2256-41CB-AFA9-F23DFE5507AE', 1, 'Both', 'Both', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID cb8ab592-7842-459e-bb4b-270d584d94a4 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('cb8ab592-7842-459e-bb4b-270d584d94a4', '5FD3B9B2-2256-41CB-AFA9-F23DFE5507AE', 2, 'Personal', 'Personal', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID bdcaf516-3b4c-4050-a1dd-2c8cf5e541e9 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('bdcaf516-3b4c-4050-a1dd-2c8cf5e541e9', '5FD3B9B2-2256-41CB-AFA9-F23DFE5507AE', 3, 'PublicUtility', 'PublicUtility', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID a9dc9c88-1909-4176-a4d1-452b2fee9b17 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('a9dc9c88-1909-4176-a4d1-452b2fee9b17', '5FD3B9B2-2256-41CB-AFA9-F23DFE5507AE', 4, 'Real', 'Real', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 5FD3B9B2-2256-41CB-AFA9-F23DFE5507AE */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='5FD3B9B2-2256-41CB-AFA9-F23DFE5507AE';


/* Create Entity Relationship: Source Documents -> Form Catalogs (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'e404f3f3-95bf-4e1b-9248-4b13ee66edb1'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('e404f3f3-95bf-4e1b-9248-4b13ee66edb1', '30AF9254-9D7A-442A-A064-0B4448E21AB1', 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', 'SourceDocumentID', 'One To Many', 1, 1, 12, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Appeal Stages -> Form Catalogs (One To Many via CorrespondingAppealStageID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '55f8400d-b031-463a-96bc-76cd0c97155f'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('55f8400d-b031-463a-96bc-76cd0c97155f', 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', 'CorrespondingAppealStageID', 'One To Many', 1, 1, 2, GETUTCDATE(), GETUTCDATE())
   END;
                    
/* Create Entity Relationship: Appeal Stages -> Form Catalogs (One To Many via TriggersAppealStageID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '8d9bb19d-185e-42d5-955b-d7c1253b5ee4'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('8d9bb19d-185e-42d5-955b-d7c1253b5ee4', 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', 'TriggersAppealStageID', 'One To Many', 1, 1, 3, GETUTCDATE(), GETUTCDATE())
   END;

/* Index for Foreign Keys for FormCatalog */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Form Catalogs
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key CorrespondingAppealStageID in table FormCatalog
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_FormCatalog_CorrespondingAppealStageID' 
    AND object_id = OBJECT_ID('[indiana_tax].[FormCatalog]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_FormCatalog_CorrespondingAppealStageID ON [indiana_tax].[FormCatalog] ([CorrespondingAppealStageID]);

-- Index for foreign key TriggersAppealStageID in table FormCatalog
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_FormCatalog_TriggersAppealStageID' 
    AND object_id = OBJECT_ID('[indiana_tax].[FormCatalog]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_FormCatalog_TriggersAppealStageID ON [indiana_tax].[FormCatalog] ([TriggersAppealStageID]);

-- Index for foreign key SourceDocumentID in table FormCatalog
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_FormCatalog_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[FormCatalog]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_FormCatalog_SourceDocumentID ON [indiana_tax].[FormCatalog] ([SourceDocumentID]);

/* SQL text to update entity field related entity name field map for entity field ID 436D7CB6-DD0A-4AC6-93EA-5A5AC6E77217 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='436D7CB6-DD0A-4AC6-93EA-5A5AC6E77217', @RelatedEntityNameFieldMap='CorrespondingAppealStage';

/* SQL text to update entity field related entity name field map for entity field ID AD007528-3640-49D9-A310-CEE04C256310 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='AD007528-3640-49D9-A310-CEE04C256310', @RelatedEntityNameFieldMap='TriggersAppealStage';

/* Base View SQL for Form Catalogs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Form Catalogs
-- Item: vwFormCatalogs
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Form Catalogs
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  FormCatalog
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwFormCatalogs]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwFormCatalogs];
GO

CREATE VIEW [indiana_tax].[vwFormCatalogs]
AS
SELECT
    f.*,
    indianataxAppealStage_CorrespondingAppealStageID.[StageName] AS [CorrespondingAppealStage],
    indianataxAppealStage_TriggersAppealStageID.[StageName] AS [TriggersAppealStage]
FROM
    [indiana_tax].[FormCatalog] AS f
LEFT OUTER JOIN
    [indiana_tax].[AppealStage] AS indianataxAppealStage_CorrespondingAppealStageID
  ON
    [f].[CorrespondingAppealStageID] = indianataxAppealStage_CorrespondingAppealStageID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[AppealStage] AS indianataxAppealStage_TriggersAppealStageID
  ON
    [f].[TriggersAppealStageID] = indianataxAppealStage_TriggersAppealStageID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwFormCatalogs] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Form Catalogs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Form Catalogs
-- Item: Permissions for vwFormCatalogs
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwFormCatalogs] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Form Catalogs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Form Catalogs
-- Item: spCreateFormCatalog
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR FormCatalog
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateFormCatalog]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateFormCatalog];
GO

CREATE PROCEDURE [indiana_tax].[spCreateFormCatalog]
    @ID uniqueidentifier = NULL,
    @StateFormNumber nvarchar(20),
    @FormLabel nvarchar(30),
    @FullTitle nvarchar(300),
    @RevisionCode_Clear bit = 0,
    @RevisionCode nvarchar(30) = NULL,
    @Purpose nvarchar(MAX),
    @FiledBy nvarchar(100),
    @FiledWith_Clear bit = 0,
    @FiledWith nvarchar(200) = NULL,
    @PropertyTypeScope nvarchar(20),
    @CorrespondingAppealStageID_Clear bit = 0,
    @CorrespondingAppealStageID uniqueidentifier = NULL,
    @TriggersAppealStageID_Clear bit = 0,
    @TriggersAppealStageID uniqueidentifier = NULL,
    @SourceDocumentID uniqueidentifier,
    @SourceURL nvarchar(500),
    @LastVerifiedAt datetimeoffset
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[FormCatalog]
            (
                [ID],
                [StateFormNumber],
                [FormLabel],
                [FullTitle],
                [RevisionCode],
                [Purpose],
                [FiledBy],
                [FiledWith],
                [PropertyTypeScope],
                [CorrespondingAppealStageID],
                [TriggersAppealStageID],
                [SourceDocumentID],
                [SourceURL],
                [LastVerifiedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @StateFormNumber,
                @FormLabel,
                @FullTitle,
                CASE WHEN @RevisionCode_Clear = 1 THEN NULL ELSE ISNULL(@RevisionCode, NULL) END,
                @Purpose,
                @FiledBy,
                CASE WHEN @FiledWith_Clear = 1 THEN NULL ELSE ISNULL(@FiledWith, NULL) END,
                @PropertyTypeScope,
                CASE WHEN @CorrespondingAppealStageID_Clear = 1 THEN NULL ELSE ISNULL(@CorrespondingAppealStageID, NULL) END,
                CASE WHEN @TriggersAppealStageID_Clear = 1 THEN NULL ELSE ISNULL(@TriggersAppealStageID, NULL) END,
                @SourceDocumentID,
                @SourceURL,
                @LastVerifiedAt
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[FormCatalog]
            (
                [StateFormNumber],
                [FormLabel],
                [FullTitle],
                [RevisionCode],
                [Purpose],
                [FiledBy],
                [FiledWith],
                [PropertyTypeScope],
                [CorrespondingAppealStageID],
                [TriggersAppealStageID],
                [SourceDocumentID],
                [SourceURL],
                [LastVerifiedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @StateFormNumber,
                @FormLabel,
                @FullTitle,
                CASE WHEN @RevisionCode_Clear = 1 THEN NULL ELSE ISNULL(@RevisionCode, NULL) END,
                @Purpose,
                @FiledBy,
                CASE WHEN @FiledWith_Clear = 1 THEN NULL ELSE ISNULL(@FiledWith, NULL) END,
                @PropertyTypeScope,
                CASE WHEN @CorrespondingAppealStageID_Clear = 1 THEN NULL ELSE ISNULL(@CorrespondingAppealStageID, NULL) END,
                CASE WHEN @TriggersAppealStageID_Clear = 1 THEN NULL ELSE ISNULL(@TriggersAppealStageID, NULL) END,
                @SourceDocumentID,
                @SourceURL,
                @LastVerifiedAt
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwFormCatalogs] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateFormCatalog] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Form Catalogs */

GRANT EXECUTE ON [indiana_tax].[spCreateFormCatalog] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Form Catalogs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Form Catalogs
-- Item: spUpdateFormCatalog
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR FormCatalog
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateFormCatalog]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateFormCatalog];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateFormCatalog]
    @ID uniqueidentifier,
    @StateFormNumber nvarchar(20) = NULL,
    @FormLabel nvarchar(30) = NULL,
    @FullTitle nvarchar(300) = NULL,
    @RevisionCode_Clear bit = 0,
    @RevisionCode nvarchar(30) = NULL,
    @Purpose nvarchar(MAX) = NULL,
    @FiledBy nvarchar(100) = NULL,
    @FiledWith_Clear bit = 0,
    @FiledWith nvarchar(200) = NULL,
    @PropertyTypeScope nvarchar(20) = NULL,
    @CorrespondingAppealStageID_Clear bit = 0,
    @CorrespondingAppealStageID uniqueidentifier = NULL,
    @TriggersAppealStageID_Clear bit = 0,
    @TriggersAppealStageID uniqueidentifier = NULL,
    @SourceDocumentID uniqueidentifier = NULL,
    @SourceURL nvarchar(500) = NULL,
    @LastVerifiedAt datetimeoffset = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[FormCatalog]
    SET
        [StateFormNumber] = ISNULL(@StateFormNumber, [StateFormNumber]),
        [FormLabel] = ISNULL(@FormLabel, [FormLabel]),
        [FullTitle] = ISNULL(@FullTitle, [FullTitle]),
        [RevisionCode] = CASE WHEN @RevisionCode_Clear = 1 THEN NULL ELSE ISNULL(@RevisionCode, [RevisionCode]) END,
        [Purpose] = ISNULL(@Purpose, [Purpose]),
        [FiledBy] = ISNULL(@FiledBy, [FiledBy]),
        [FiledWith] = CASE WHEN @FiledWith_Clear = 1 THEN NULL ELSE ISNULL(@FiledWith, [FiledWith]) END,
        [PropertyTypeScope] = ISNULL(@PropertyTypeScope, [PropertyTypeScope]),
        [CorrespondingAppealStageID] = CASE WHEN @CorrespondingAppealStageID_Clear = 1 THEN NULL ELSE ISNULL(@CorrespondingAppealStageID, [CorrespondingAppealStageID]) END,
        [TriggersAppealStageID] = CASE WHEN @TriggersAppealStageID_Clear = 1 THEN NULL ELSE ISNULL(@TriggersAppealStageID, [TriggersAppealStageID]) END,
        [SourceDocumentID] = ISNULL(@SourceDocumentID, [SourceDocumentID]),
        [SourceURL] = ISNULL(@SourceURL, [SourceURL]),
        [LastVerifiedAt] = ISNULL(@LastVerifiedAt, [LastVerifiedAt])
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwFormCatalogs] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwFormCatalogs]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateFormCatalog] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the FormCatalog table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateFormCatalog]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateFormCatalog];
GO
CREATE TRIGGER [indiana_tax].trgUpdateFormCatalog
ON [indiana_tax].[FormCatalog]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[FormCatalog]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[FormCatalog] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Form Catalogs */

GRANT EXECUTE ON [indiana_tax].[spUpdateFormCatalog] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Form Catalogs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Form Catalogs
-- Item: spDeleteFormCatalog
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR FormCatalog
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteFormCatalog]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteFormCatalog];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteFormCatalog]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[FormCatalog]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteFormCatalog] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Form Catalogs */

GRANT EXECUTE ON [indiana_tax].[spDeleteFormCatalog] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c8cc65bd-1f96-4810-877c-76501f93128a' OR (EntityID = 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4' AND Name = 'CorrespondingAppealStage')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c8cc65bd-1f96-4810-877c-76501f93128a',
            'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', -- Entity: Form Catalogs
            100033,
            'CorrespondingAppealStage',
            'Corresponding Appeal Stage',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '301c3f22-db97-49a9-aa49-e6eba040a107' OR (EntityID = 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4' AND Name = 'TriggersAppealStage')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '301c3f22-db97-49a9-aa49-e6eba040a107',
            'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', -- Entity: Form Catalogs
            100034,
            'TriggersAppealStage',
            'Triggers Appeal Stage',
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
               WHERE ID = '4F357885-E433-4DF9-8888-50F5B5719ECF'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'F7E03B17-FEF2-41FC-B083-B2B7167B242E'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '4F357885-E433-4DF9-8888-50F5B5719ECF'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'FB864736-A84A-4263-93A3-18D063318DD8'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '2CC13A61-C8CC-4282-9A27-6CC4EBA3A9BD'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '5FD3B9B2-2256-41CB-AFA9-F23DFE5507AE'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'F7E03B17-FEF2-41FC-B083-B2B7167B242E'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '4F357885-E433-4DF9-8888-50F5B5719ECF'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'FB864736-A84A-4263-93A3-18D063318DD8'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '4F357885-E433-4DF9-8888-50F5B5719ECF'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = 'F7E03B17-FEF2-41FC-B083-B2B7167B242E'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 18 fields */

-- UPDATE Entity Field Category Info Form Catalogs.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D6E5F050-7F6B-4240-A6BF-8282F985BBCB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Form Catalogs.StateFormNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Form Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = 'F7E03B17-FEF2-41FC-B083-B2B7167B242E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Form Catalogs.FormLabel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Form Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4F357885-E433-4DF9-8888-50F5B5719ECF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Form Catalogs.FullTitle 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Form Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FB864736-A84A-4263-93A3-18D063318DD8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Form Catalogs.RevisionCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Form Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9B489A70-02E5-4351-9236-99B8457A86D7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Form Catalogs.Purpose 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Form Description',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '10172D7C-25D3-4710-98FD-173AFB2B2A2F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Form Catalogs.FiledBy 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Form Description',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2CC13A61-C8CC-4282-9A27-6CC4EBA3A9BD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Form Catalogs.FiledWith 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Form Description',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3E880968-D8E4-4F9A-BB5A-89B1355EBEA3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Form Catalogs.PropertyTypeScope 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Form Description',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5FD3B9B2-2256-41CB-AFA9-F23DFE5507AE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Form Catalogs.CorrespondingAppealStageID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Process Links',
   GeneratedFormSection = 'Category',
   DisplayName = 'Corresponding Appeal Stage',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '436D7CB6-DD0A-4AC6-93EA-5A5AC6E77217' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Form Catalogs.TriggersAppealStageID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Process Links',
   GeneratedFormSection = 'Category',
   DisplayName = 'Triggers Appeal Stage',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AD007528-3640-49D9-A310-CEE04C256310' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Form Catalogs.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source and Verification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5264D8B1-9B06-45B2-A84C-A93299949259' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Form Catalogs.SourceURL 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source and Verification',
   GeneratedFormSection = 'Category',
   ExtendedType = 'URL',
   CodeType = NULL
WHERE 
   ID = '20D68A3B-C03A-4F14-BCBC-1F25B335A3E0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Form Catalogs.LastVerifiedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source and Verification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D97C184D-3BD1-404A-BB10-30A61D483D75' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Form Catalogs.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DC07E2A0-7943-45B4-8963-F62EEFF64DF5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Form Catalogs.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4B5BA1DD-8A52-4F61-95A5-76700AC457F5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Form Catalogs.CorrespondingAppealStage 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Process Links',
   GeneratedFormSection = 'Category',
   DisplayName = 'Corresponding Appeal Stage Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C8CC65BD-1F96-4810-877C-76501F93128A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Form Catalogs.TriggersAppealStage 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Process Links',
   GeneratedFormSection = 'Category',
   DisplayName = 'Triggers Appeal Stage Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '301C3F22-DB97-49A9-AA49-E6EBA040A107' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-file-alt */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-file-alt', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('cf713850-83e7-4901-bc8d-623ab1082578', 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', 'FieldCategoryInfo', '{"Form Identification":{"icon":"fa fa-barcode","description":"Official form identifiers including number, label, title, and revision tracking"},"Form Description":{"icon":"fa fa-align-left","description":"Business context describing form purpose, filing requirements, and property type applicability"},"Appeal Process Links":{"icon":"fa fa-link","description":"References to appeal stages this form corresponds to or triggers in the appeal workflow"},"Source and Verification":{"icon":"fa fa-check-circle","description":"Document source tracking and verification metadata for maintaining form accuracy"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('b4e49b93-7a59-4596-b97e-b81e0f759403', 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4', 'FieldCategoryIcons', '{"Form Identification":"fa fa-barcode","Form Description":"fa fa-align-left","Appeal Process Links":"fa fa-link","Source and Verification":"fa fa-check-circle","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = 'AE9CCCEB-5457-4C80-A568-B8DDE4FB03E4';

