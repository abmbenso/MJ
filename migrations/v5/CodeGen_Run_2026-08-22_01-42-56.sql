/* SQL generated to create new entity Research Tasks */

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
         '06afeef8-2306-4d9f-b611-6e667e239d2a',
         'Research Tasks',
         NULL,
         'A research direction identified, evaluated, and tracked — most often deliberately deferred (too large to pursue immediately, or needing a scope decision) rather than silently dropped. The paper trail for "we looked into this and chose not to pursue it yet," distinct from SourceRegistry (sources monitored) and DocumentCatalog (documents reviewed).',
         NULL,
         'ResearchTask',
         'vwResearchTasks',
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

/* SQL generated to add new entity Research Tasks to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '06afeef8-2306-4d9f-b611-6e667e239d2a', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Research Tasks for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('06afeef8-2306-4d9f-b611-6e667e239d2a', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Research Tasks for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('06afeef8-2306-4d9f-b611-6e667e239d2a', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Research Tasks for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('06afeef8-2306-4d9f-b611-6e667e239d2a', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity Appeal Stages */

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
         'b4058ec7-35d5-412a-9de0-2f33af1ad987',
         'Appeal Stages',
         NULL,
         'One stage in the Indiana real property tax appeal lifecycle (statewide standard procedure). Normalized from Form 130''s "Procedure for Appeal of Assessment" instructions so the sequence, deadlines, and governing statutes are queryable rather than embedded in document text.',
         NULL,
         'AppealStage',
         'vwAppealStages',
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

/* SQL generated to add new entity Appeal Stages to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', 'b4058ec7-35d5-412a-9de0-2f33af1ad987', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Stages for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('b4058ec7-35d5-412a-9de0-2f33af1ad987', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Stages for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('b4058ec7-35d5-412a-9de0-2f33af1ad987', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Stages for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('b4058ec7-35d5-412a-9de0-2f33af1ad987', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity Appeal Stage Statutes */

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
         '82d7449e-f069-414f-a0af-dae29aab94c7',
         'Appeal Stage Statutes',
         NULL,
         'A statute citation governing an AppealStage. StatuteSectionID resolves when we''ve ingested that section (Title 6 Articles 1.1/1.5); NULL when the citation is outside that scope (e.g. IC 33-26-6-7, Title 33). CitationText is always populated regardless, so the raw citation is never lost to a missing join.',
         NULL,
         'AppealStageStatute',
         'vwAppealStageStatutes',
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

/* SQL generated to add new entity Appeal Stage Statutes to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '82d7449e-f069-414f-a0af-dae29aab94c7', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Stage Statutes for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('82d7449e-f069-414f-a0af-dae29aab94c7', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Stage Statutes for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('82d7449e-f069-414f-a0af-dae29aab94c7', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Stage Statutes for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('82d7449e-f069-414f-a0af-dae29aab94c7', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealStage */
ALTER TABLE [indiana_tax].[AppealStage] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealStage */
UPDATE [indiana_tax].[AppealStage] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealStage */
ALTER TABLE [indiana_tax].[AppealStage] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealStage */
ALTER TABLE [indiana_tax].[AppealStage] ADD CONSTRAINT [DF_indiana_tax_AppealStage___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealStage */
ALTER TABLE [indiana_tax].[AppealStage] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealStage */
UPDATE [indiana_tax].[AppealStage] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealStage */
ALTER TABLE [indiana_tax].[AppealStage] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealStage */
ALTER TABLE [indiana_tax].[AppealStage] ADD CONSTRAINT [DF_indiana_tax_AppealStage___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.ResearchTask */
ALTER TABLE [indiana_tax].[ResearchTask] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.ResearchTask */
UPDATE [indiana_tax].[ResearchTask] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.ResearchTask */
ALTER TABLE [indiana_tax].[ResearchTask] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.ResearchTask */
ALTER TABLE [indiana_tax].[ResearchTask] ADD CONSTRAINT [DF_indiana_tax_ResearchTask___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.ResearchTask */
ALTER TABLE [indiana_tax].[ResearchTask] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.ResearchTask */
UPDATE [indiana_tax].[ResearchTask] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.ResearchTask */
ALTER TABLE [indiana_tax].[ResearchTask] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.ResearchTask */
ALTER TABLE [indiana_tax].[ResearchTask] ADD CONSTRAINT [DF_indiana_tax_ResearchTask___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealStageStatute */
ALTER TABLE [indiana_tax].[AppealStageStatute] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealStageStatute */
UPDATE [indiana_tax].[AppealStageStatute] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealStageStatute */
ALTER TABLE [indiana_tax].[AppealStageStatute] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealStageStatute */
ALTER TABLE [indiana_tax].[AppealStageStatute] ADD CONSTRAINT [DF_indiana_tax_AppealStageStatute___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealStageStatute */
ALTER TABLE [indiana_tax].[AppealStageStatute] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealStageStatute */
UPDATE [indiana_tax].[AppealStageStatute] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealStageStatute */
ALTER TABLE [indiana_tax].[AppealStageStatute] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealStageStatute */
ALTER TABLE [indiana_tax].[AppealStageStatute] ADD CONSTRAINT [DF_indiana_tax_AppealStageStatute___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 42 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8bf68a1d-d2ba-476c-8b3e-914c87e20d5a' OR (EntityID = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '8bf68a1d-d2ba-476c-8b3e-914c87e20d5a',
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', -- Entity: Appeal Stages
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '07eeeca1-326a-4584-bc67-5a1fafcd604c' OR (EntityID = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND Name = 'StageOrder')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '07eeeca1-326a-4584-bc67-5a1fafcd604c',
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', -- Entity: Appeal Stages
            100002,
            'StageOrder',
            'Stage Order',
            'Sequence position in the normal-path appeal lifecycle (1 = first stage). Conditional escalation paths (e.g. skipping ahead if PTABOA misses its hearing deadline) are captured in Notes on the relevant stage, not as separate branching rows.',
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
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e90f3970-66e8-41d5-95ba-f12ed986f39a' OR (EntityID = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND Name = 'StageName')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e90f3970-66e8-41d5-95ba-f12ed986f39a',
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', -- Entity: Appeal Stages
            100003,
            'StageName',
            'Stage Name',
            'Short name for the stage.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1e82b279-a787-4bc4-897a-4d9c08459a00' OR (EntityID = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND Name = 'AppealLevel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1e82b279-a787-4bc4-897a-4d9c08459a00',
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', -- Entity: Appeal Stages
            100004,
            'AppealLevel',
            'Appeal Level',
            'Where in the appeal hierarchy this stage sits: County-PTABOA (the initial, county-level appeal), State-IBTR (state board, afforded deference to its factual determinations), State-TaxCourt (reviews IBTR determinations), or State-SupremeCourt (discretionary review of Tax Court determinations).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1caf8325-9dff-462b-9230-00c9a100802c' OR (EntityID = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND Name = 'ResponsibleParty')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1caf8325-9dff-462b-9230-00c9a100802c',
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', -- Entity: Appeal Stages
            100005,
            'ResponsibleParty',
            'Responsible Party',
            'Who acts at this stage (e.g. Taxpayer, Assessing Official, PTABOA, IBTR, Tax Court, Supreme Court).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '26e4ec2e-eafc-4be0-bb52-2bed628c32d7' OR (EntityID = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND Name = 'Description')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '26e4ec2e-eafc-4be0-bb52-2bed628c32d7',
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', -- Entity: Appeal Stages
            100006,
            'Description',
            'Description',
            'What happens at this stage.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a8c63c77-99f5-4047-b31a-4fbbdcf7bbf4' OR (EntityID = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND Name = 'FormRequired')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a8c63c77-99f5-4047-b31a-4fbbdcf7bbf4',
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', -- Entity: Appeal Stages
            100007,
            'FormRequired',
            'Form Required',
            'The DLGF form required to act at this stage, if any (e.g. Form 130, Form 134, Form 131).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f501ca63-e5f3-41bd-8366-8d92ffee5769' OR (EntityID = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND Name = 'DeadlineDescription')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f501ca63-e5f3-41bd-8366-8d92ffee5769',
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', -- Entity: Appeal Stages
            100008,
            'DeadlineDescription',
            'Deadline Description',
            'Full deadline rule in prose — often conditional (varies by mailing date, property type, etc.), which is why this is text rather than only a day count.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '54c929de-477b-4ea7-9b4b-f9250b45ee7b' OR (EntityID = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND Name = 'DeadlineDays')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '54c929de-477b-4ea7-9b4b-f9250b45ee7b',
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', -- Entity: Appeal Stages
            100009,
            'DeadlineDays',
            'Deadline Days',
            'A single day-count figure when the deadline reduces to one cleanly (e.g. 45, 180, 90) — NULL when the real rule is conditional and a single number would be misleading; see DeadlineDescription for the full rule either way.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '27c20bea-41c9-4925-9d8e-541bdb2c29b7' OR (EntityID = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND Name = 'CountyNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '27c20bea-41c9-4925-9d8e-541bdb2c29b7',
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', -- Entity: Appeal Stages
            100010,
            'CountyNumber',
            'County Number',
            'NULL = statewide standard procedure (every row populated so far). Reserved for a future county-specific variant of this stage, since local practice can differ by county — a county override would be its own row with this set, not an edit to the statewide row.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1be111b5-a0c6-4dbb-932d-a91435d89b3e' OR (EntityID = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND Name = 'SourceDocumentID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1be111b5-a0c6-4dbb-932d-a91435d89b3e',
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', -- Entity: Appeal Stages
            100011,
            'SourceDocumentID',
            'Source Document ID',
            'The document this stage was extracted from (e.g. Form 130''s instructions).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '951bc690-4487-4b85-b39d-6d3eb51a0dc2' OR (EntityID = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND Name = 'Notes')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '951bc690-4487-4b85-b39d-6d3eb51a0dc2',
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', -- Entity: Appeal Stages
            100012,
            'Notes',
            'Notes',
            'Free-text notes — standard of review, burden of proof, escalation conditions, or other context that doesn''t fit a structured column.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7f0675d7-ac3e-4d18-948d-3519a84b911a' OR (EntityID = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7f0675d7-ac3e-4d18-948d-3519a84b911a',
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', -- Entity: Appeal Stages
            100013,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c23ffc91-f36a-4a8b-a40b-7bcb29c81aec' OR (EntityID = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c23ffc91-f36a-4a8b-a40b-7bcb29c81aec',
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', -- Entity: Appeal Stages
            100014,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '898949dd-61c1-4812-92ca-9d2cc9f2924d' OR (EntityID = '06AFEEF8-2306-4D9F-B611-6E667E239D2A' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '898949dd-61c1-4812-92ca-9d2cc9f2924d',
            '06AFEEF8-2306-4D9F-B611-6E667E239D2A', -- Entity: Research Tasks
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9311c36b-7a69-4c0a-a866-380250ca1fba' OR (EntityID = '06AFEEF8-2306-4D9F-B611-6E667E239D2A' AND Name = 'Title')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9311c36b-7a69-4c0a-a866-380250ca1fba',
            '06AFEEF8-2306-4D9F-B611-6E667E239D2A', -- Entity: Research Tasks
            100002,
            'Title',
            'Title',
            'Short name for the task.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c1c00f13-9d85-402f-95cf-8edd9e6d4130' OR (EntityID = '06AFEEF8-2306-4D9F-B611-6E667E239D2A' AND Name = 'Description')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c1c00f13-9d85-402f-95cf-8edd9e6d4130',
            '06AFEEF8-2306-4D9F-B611-6E667E239D2A', -- Entity: Research Tasks
            100003,
            'Description',
            'Description',
            'What this task is — what was found, what it would take to pursue it.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'dcc68b1d-6c41-4f36-9122-779994efab2b' OR (EntityID = '06AFEEF8-2306-4D9F-B611-6E667E239D2A' AND Name = 'Status')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'dcc68b1d-6c41-4f36-9122-779994efab2b',
            '06AFEEF8-2306-4D9F-B611-6E667E239D2A', -- Entity: Research Tasks
            100004,
            'Status',
            'Status',
            'Open (identified, not yet evaluated further) / Deferred (evaluated, deliberately held) / InProgress / Completed / Abandoned (evaluated and decided not worth pursuing at all, distinct from Deferred).',
            'nvarchar',
            40,
            0,
            0,
            0,
            'Deferred',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '589687c3-23d9-4c32-8cdd-b12f0900fbba' OR (EntityID = '06AFEEF8-2306-4D9F-B611-6E667E239D2A' AND Name = 'DeferralReason')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '589687c3-23d9-4c32-8cdd-b12f0900fbba',
            '06AFEEF8-2306-4D9F-B611-6E667E239D2A', -- Entity: Research Tasks
            100005,
            'DeferralReason',
            'Deferral Reason',
            'Why this is being held rather than pursued now — e.g. scale, needs a scope decision, needs tooling not yet built, needs a source spec not yet found.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8b29b724-d7ab-4738-bda4-3a3d6c756e2d' OR (EntityID = '06AFEEF8-2306-4D9F-B611-6E667E239D2A' AND Name = 'RelatedSourceRegistryID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '8b29b724-d7ab-4738-bda4-3a3d6c756e2d',
            '06AFEEF8-2306-4D9F-B611-6E667E239D2A', -- Entity: Research Tasks
            100006,
            'RelatedSourceRegistryID',
            'Related Source Registry ID',
            'The SourceRegistry entry this task concerns, if any.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5123d4c7-edfc-47ba-8dd5-65036adaae0e' OR (EntityID = '06AFEEF8-2306-4D9F-B611-6E667E239D2A' AND Name = 'RelatedSourceDocumentID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5123d4c7-edfc-47ba-8dd5-65036adaae0e',
            '06AFEEF8-2306-4D9F-B611-6E667E239D2A', -- Entity: Research Tasks
            100007,
            'RelatedSourceDocumentID',
            'Related Source Document ID',
            'The SourceDocument this task concerns, if any (e.g. a spec document that unblocks the task once found).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '856e192c-0e6c-4c94-b9e6-0d5281d60bd5' OR (EntityID = '06AFEEF8-2306-4D9F-B611-6E667E239D2A' AND Name = 'RaisedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '856e192c-0e6c-4c94-b9e6-0d5281d60bd5',
            '06AFEEF8-2306-4D9F-B611-6E667E239D2A', -- Entity: Research Tasks
            100008,
            'RaisedAt',
            'Raised At',
            'When this task was first identified.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'fc3fea0f-2305-41b6-aea0-2d2eddaced47' OR (EntityID = '06AFEEF8-2306-4D9F-B611-6E667E239D2A' AND Name = 'RevisitAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'fc3fea0f-2305-41b6-aea0-2d2eddaced47',
            '06AFEEF8-2306-4D9F-B611-6E667E239D2A', -- Entity: Research Tasks
            100009,
            'RevisitAt',
            'Revisit At',
            'A natural date to reconsider this task, if there is one (e.g. a next annual data cycle). NULL means "revisit whenever it becomes a priority," not "no need to revisit."',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b322d063-4969-46f1-9d13-2c193e148fcd' OR (EntityID = '06AFEEF8-2306-4D9F-B611-6E667E239D2A' AND Name = 'Notes')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b322d063-4969-46f1-9d13-2c193e148fcd',
            '06AFEEF8-2306-4D9F-B611-6E667E239D2A', -- Entity: Research Tasks
            100010,
            'Notes',
            'Notes',
            'Free-text running notes — updated as understanding of the task evolves.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '318614c1-eda4-4f70-93f9-2de11e1425c8' OR (EntityID = '06AFEEF8-2306-4D9F-B611-6E667E239D2A' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '318614c1-eda4-4f70-93f9-2de11e1425c8',
            '06AFEEF8-2306-4D9F-B611-6E667E239D2A', -- Entity: Research Tasks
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '62bf2f5e-0254-4526-8cba-b336f93010bb' OR (EntityID = '06AFEEF8-2306-4D9F-B611-6E667E239D2A' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '62bf2f5e-0254-4526-8cba-b336f93010bb',
            '06AFEEF8-2306-4D9F-B611-6E667E239D2A', -- Entity: Research Tasks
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '84215f6d-4ea0-46d7-b29e-cc63431a7b66' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'TaxDistrictCode')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '84215f6d-4ea0-46d7-b29e-cc63431a7b66',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100035,
            'TaxDistrictCode',
            'Tax District Code',
            'The county''s own tax district code for this parcel (source field: cnty_tax_dist_cd) — identifies the specific combination of overlapping taxing units (township + school + library + special districts) that applies.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f82304d2-4c6f-46ed-b5f0-ecfe8a5e0fda' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'TaxTownship')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f82304d2-4c6f-46ed-b5f0-ecfe8a5e0fda',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100036,
            'TaxTownship',
            'Tax Township',
            'Civil township this parcel is taxed under.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '02d2b7ea-6b87-4bb0-9460-f118f9e117b9' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'TaxSchoolCorp')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '02d2b7ea-6b87-4bb0-9460-f118f9e117b9',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100037,
            'TaxSchoolCorp',
            'Tax School Corp',
            'School corporation this parcel is taxed under.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2377484f-3d85-4f16-8224-82c311ce01bd' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'TaxLibraryDistrict')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2377484f-3d85-4f16-8224-82c311ce01bd',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100038,
            'TaxLibraryDistrict',
            'Tax Library District',
            'Library taxing district this parcel falls in, if any.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f1392682-2c85-4b24-a249-a59723ad5ca4' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'TaxSpecialDistrict')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f1392682-2c85-4b24-a249-a59723ad5ca4',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100039,
            'TaxSpecialDistrict',
            'Tax Special District',
            'Special taxing district(s) this parcel falls in (e.g. solid waste management), if any. Can be a combined/concatenated value per the source.',
            'nvarchar',
            720,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ca59c274-0683-457f-b61d-c43fde654115' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'TaxCity')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ca59c274-0683-457f-b61d-c43fde654115',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100040,
            'TaxCity',
            'Tax City',
            'City/municipal taxing unit this parcel falls in, if any (NULL for unincorporated areas).',
            'nvarchar',
            140,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1c0b5250-e900-47c8-acaa-3e0dec888774' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'ShapeAreaDecimalDegrees')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1c0b5250-e900-47c8-acaa-3e0dec888774',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100041,
            'ShapeAreaDecimalDegrees',
            'Shape Area Decimal Degrees',
            'Parcel boundary area in decimal degrees squared (source: SHAPE__Area, confirmed unit esriDecimalDegrees) — NOT a real-world area (not square feet/meters/acres). Only useful as a cheap relative sanity-check against Acreage; a proper acreage figure would need a geodesic area calculation this field does not provide.',
            'float',
            8,
            53,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6a5bb574-7a69-4bd5-9ba0-612c44c870f2' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'SourceLoadDate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6a5bb574-7a69-4bd5-9ba0-612c44c870f2',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100042,
            'SourceLoadDate',
            'Source Load Date',
            'The date the SOURCE (IndianaMap/IGIO Feature Service) last updated this record — distinct from GeometryRetrievedAt, which is when WE fetched it.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0930b07a-50f5-4391-9dbd-388fc715c45f' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'GeometrySourceRegistryID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0930b07a-50f5-4391-9dbd-388fc715c45f',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100043,
            'GeometrySourceRegistryID',
            'Geometry Source Registry ID',
            'The SourceRegistry entry for the Feature Service this parcel''s geometry/location/taxing-district fields came from.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a9a6d5f9-174b-4688-89b8-275483d2aa35' OR (EntityID = '82D7449E-F069-414F-A0AF-DAE29AAB94C7' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a9a6d5f9-174b-4688-89b8-275483d2aa35',
            '82D7449E-F069-414F-A0AF-DAE29AAB94C7', -- Entity: Appeal Stage Statutes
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '31786c5b-0962-4a9e-b405-f82338563389' OR (EntityID = '82D7449E-F069-414F-A0AF-DAE29AAB94C7' AND Name = 'AppealStageID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '31786c5b-0962-4a9e-b405-f82338563389',
            '82D7449E-F069-414F-A0AF-DAE29AAB94C7', -- Entity: Appeal Stage Statutes
            100002,
            'AppealStageID',
            'Appeal Stage ID',
            'The stage this citation governs.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd59d0b53-180e-41b9-933a-2b62918d49a0' OR (EntityID = '82D7449E-F069-414F-A0AF-DAE29AAB94C7' AND Name = 'StatuteSectionID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd59d0b53-180e-41b9-933a-2b62918d49a0',
            '82D7449E-F069-414F-A0AF-DAE29AAB94C7', -- Entity: Appeal Stage Statutes
            100003,
            'StatuteSectionID',
            'Statute Section ID',
            'The matching StatuteSection row, if the cited section is one we''ve ingested (Title 6 Articles 1.1/1.5 only).',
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
            '1E9FCF5E-8390-4914-BCA8-4B5985C57B74',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '19370429-3910-4d99-a108-9ceb7ba34610' OR (EntityID = '82D7449E-F069-414F-A0AF-DAE29AAB94C7' AND Name = 'CitationText')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '19370429-3910-4d99-a108-9ceb7ba34610',
            '82D7449E-F069-414F-A0AF-DAE29AAB94C7', -- Entity: Appeal Stage Statutes
            100004,
            'CitationText',
            'Citation Text',
            'The citation exactly as written on the source document, e.g. "IC 6-1.1-15-1.2(d)-(g), (l)".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '636f5c53-0138-462a-99ae-d3703e8683b0' OR (EntityID = '82D7449E-F069-414F-A0AF-DAE29AAB94C7' AND Name = 'SubsectionReference')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '636f5c53-0138-462a-99ae-d3703e8683b0',
            '82D7449E-F069-414F-A0AF-DAE29AAB94C7', -- Entity: Appeal Stage Statutes
            100005,
            'SubsectionReference',
            'Subsection Reference',
            'The specific subsection(s) cited within the section, e.g. "(d)-(g), (l)" — StatuteSection is section-granular, not subsection-granular, so this carries the finer reference the flowchart actually makes.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6594a83e-630f-4077-afbd-a8b67f82388d' OR (EntityID = '82D7449E-F069-414F-A0AF-DAE29AAB94C7' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6594a83e-630f-4077-afbd-a8b67f82388d',
            '82D7449E-F069-414F-A0AF-DAE29AAB94C7', -- Entity: Appeal Stage Statutes
            100006,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cb3c88c7-b958-4a60-8365-9f81b0f69f47' OR (EntityID = '82D7449E-F069-414F-A0AF-DAE29AAB94C7' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'cb3c88c7-b958-4a60-8365-9f81b0f69f47',
            '82D7449E-F069-414F-A0AF-DAE29AAB94C7', -- Entity: Appeal Stage Statutes
            100007,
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

/* SQL text to insert entity field value with ID e6bc34fa-c2d7-4613-8f5a-a687b91b0d9d */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('e6bc34fa-c2d7-4613-8f5a-a687b91b0d9d', 'DCC68B1D-6C41-4F36-9122-779994EFAB2B', 1, 'Abandoned', 'Abandoned', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 853395ea-3342-487f-934d-149b58f7a1fd */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('853395ea-3342-487f-934d-149b58f7a1fd', 'DCC68B1D-6C41-4F36-9122-779994EFAB2B', 2, 'Completed', 'Completed', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID b3b44656-34ac-4c40-8ff5-004783652174 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('b3b44656-34ac-4c40-8ff5-004783652174', 'DCC68B1D-6C41-4F36-9122-779994EFAB2B', 3, 'Deferred', 'Deferred', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID bacb96a4-fd3a-4aec-bde8-a99c06813613 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('bacb96a4-fd3a-4aec-bde8-a99c06813613', 'DCC68B1D-6C41-4F36-9122-779994EFAB2B', 4, 'InProgress', 'InProgress', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 794bd363-9d05-461b-b85b-b08228e3a82a */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('794bd363-9d05-461b-b85b-b08228e3a82a', 'DCC68B1D-6C41-4F36-9122-779994EFAB2B', 5, 'Open', 'Open', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID DCC68B1D-6C41-4F36-9122-779994EFAB2B */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='DCC68B1D-6C41-4F36-9122-779994EFAB2B';

/* SQL text to insert entity field value with ID 09dea4a2-4ffa-4114-9e15-65c97cd04d95 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('09dea4a2-4ffa-4114-9e15-65c97cd04d95', '1E82B279-A787-4BC4-897A-4D9C08459A00', 1, 'County-PTABOA', 'County-PTABOA', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 5d737ca0-991f-4923-8ef9-71d6ad3d728b */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('5d737ca0-991f-4923-8ef9-71d6ad3d728b', '1E82B279-A787-4BC4-897A-4D9C08459A00', 2, 'State-IBTR', 'State-IBTR', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID e7aff4c3-3a70-4e4e-a587-6fb0cd0ebe62 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('e7aff4c3-3a70-4e4e-a587-6fb0cd0ebe62', '1E82B279-A787-4BC4-897A-4D9C08459A00', 3, 'State-SupremeCourt', 'State-SupremeCourt', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 1f0d6e49-15d1-4676-893e-c26131bc37a2 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('1f0d6e49-15d1-4676-893e-c26131bc37a2', '1E82B279-A787-4BC4-897A-4D9C08459A00', 4, 'State-TaxCourt', 'State-TaxCourt', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 1E82B279-A787-4BC4-897A-4D9C08459A00 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='1E82B279-A787-4BC4-897A-4D9C08459A00';


/* Create Entity Relationship: Source Documents -> Appeal Stages (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '9606a0ea-001e-417f-87a1-6a85f06c0072'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('9606a0ea-001e-417f-87a1-6a85f06c0072', '30AF9254-9D7A-442A-A064-0B4448E21AB1', 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', 'SourceDocumentID', 'One To Many', 1, 1, 5, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Source Documents -> Research Tasks (One To Many via RelatedSourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'c92a3d70-9ec4-4664-a458-4797249b331f'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('c92a3d70-9ec4-4664-a458-4797249b331f', '30AF9254-9D7A-442A-A064-0B4448E21AB1', '06AFEEF8-2306-4D9F-B611-6E667E239D2A', 'RelatedSourceDocumentID', 'One To Many', 1, 1, 6, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Appeal Stages -> Appeal Stage Statutes (One To Many via AppealStageID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '0f13daee-058a-4e7c-9bec-edb892a9bd7f'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('0f13daee-058a-4e7c-9bec-edb892a9bd7f', 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', '82D7449E-F069-414F-A0AF-DAE29AAB94C7', 'AppealStageID', 'One To Many', 1, 1, 1, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Statute Sections -> Appeal Stage Statutes (One To Many via StatuteSectionID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'b42d063e-f462-4946-a7a9-575a43cd6f9a'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('b42d063e-f462-4946-a7a9-575a43cd6f9a', '1E9FCF5E-8390-4914-BCA8-4B5985C57B74', '82D7449E-F069-414F-A0AF-DAE29AAB94C7', 'StatuteSectionID', 'One To Many', 1, 1, 1, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Source Registries -> Parcels (One To Many via GeometrySourceRegistryID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '1270083c-ebbd-4ddb-b8a0-0eb9d4950f65'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('1270083c-ebbd-4ddb-b8a0-0eb9d4950f65', '530EA6C4-17BB-4E66-B392-E5EB61F34589', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', 'GeometrySourceRegistryID', 'One To Many', 1, 1, 3, GETUTCDATE(), GETUTCDATE())
   END;
                    
/* Create Entity Relationship: Source Registries -> Research Tasks (One To Many via RelatedSourceRegistryID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '7071dae1-119b-4829-b59f-4ff16e20af79'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('7071dae1-119b-4829-b59f-4ff16e20af79', '530EA6C4-17BB-4E66-B392-E5EB61F34589', '06AFEEF8-2306-4D9F-B611-6E667E239D2A', 'RelatedSourceRegistryID', 'One To Many', 1, 1, 4, GETUTCDATE(), GETUTCDATE())
   END;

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

/* Index for Foreign Keys for AppealStage */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Stages
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key SourceDocumentID in table AppealStage
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealStage_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealStage]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealStage_SourceDocumentID ON [indiana_tax].[AppealStage] ([SourceDocumentID]);

/* SQL text to update entity field related entity name field map for entity field ID 5F02DE23-CF10-4E19-8D6A-A82A9FAC4B31 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='5F02DE23-CF10-4E19-8D6A-A82A9FAC4B31', @RelatedEntityNameFieldMap='Parcel';

/* SQL text to update entity field related entity name field map for entity field ID 926BBC95-32B8-4AF8-9FB0-EDCEF4FFAC36 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='926BBC95-32B8-4AF8-9FB0-EDCEF4FFAC36', @RelatedEntityNameFieldMap='Parcel';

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
    a.*
FROM
    [indiana_tax].[AppealStageStatute] AS a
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

/* Base View SQL for Appeal Stages */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Stages
-- Item: vwAppealStages
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Appeal Stages
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  AppealStage
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwAppealStages]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwAppealStages];
GO

CREATE VIEW [indiana_tax].[vwAppealStages]
AS
SELECT
    a.*
FROM
    [indiana_tax].[AppealStage] AS a
GO
GRANT SELECT ON [indiana_tax].[vwAppealStages] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Appeal Stages */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Stages
-- Item: Permissions for vwAppealStages
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwAppealStages] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Appeal Stages */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Stages
-- Item: spCreateAppealStage
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR AppealStage
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateAppealStage]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateAppealStage];
GO

CREATE PROCEDURE [indiana_tax].[spCreateAppealStage]
    @ID uniqueidentifier = NULL,
    @StageOrder int,
    @StageName nvarchar(200),
    @AppealLevel nvarchar(30),
    @ResponsibleParty_Clear bit = 0,
    @ResponsibleParty nvarchar(50) = NULL,
    @Description nvarchar(MAX),
    @FormRequired_Clear bit = 0,
    @FormRequired nvarchar(50) = NULL,
    @DeadlineDescription_Clear bit = 0,
    @DeadlineDescription nvarchar(MAX) = NULL,
    @DeadlineDays_Clear bit = 0,
    @DeadlineDays int = NULL,
    @CountyNumber_Clear bit = 0,
    @CountyNumber smallint = NULL,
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
        INSERT INTO [indiana_tax].[AppealStage]
            (
                [ID],
                [StageOrder],
                [StageName],
                [AppealLevel],
                [ResponsibleParty],
                [Description],
                [FormRequired],
                [DeadlineDescription],
                [DeadlineDays],
                [CountyNumber],
                [SourceDocumentID],
                [Notes]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @StageOrder,
                @StageName,
                @AppealLevel,
                CASE WHEN @ResponsibleParty_Clear = 1 THEN NULL ELSE ISNULL(@ResponsibleParty, NULL) END,
                @Description,
                CASE WHEN @FormRequired_Clear = 1 THEN NULL ELSE ISNULL(@FormRequired, NULL) END,
                CASE WHEN @DeadlineDescription_Clear = 1 THEN NULL ELSE ISNULL(@DeadlineDescription, NULL) END,
                CASE WHEN @DeadlineDays_Clear = 1 THEN NULL ELSE ISNULL(@DeadlineDays, NULL) END,
                CASE WHEN @CountyNumber_Clear = 1 THEN NULL ELSE ISNULL(@CountyNumber, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[AppealStage]
            (
                [StageOrder],
                [StageName],
                [AppealLevel],
                [ResponsibleParty],
                [Description],
                [FormRequired],
                [DeadlineDescription],
                [DeadlineDays],
                [CountyNumber],
                [SourceDocumentID],
                [Notes]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @StageOrder,
                @StageName,
                @AppealLevel,
                CASE WHEN @ResponsibleParty_Clear = 1 THEN NULL ELSE ISNULL(@ResponsibleParty, NULL) END,
                @Description,
                CASE WHEN @FormRequired_Clear = 1 THEN NULL ELSE ISNULL(@FormRequired, NULL) END,
                CASE WHEN @DeadlineDescription_Clear = 1 THEN NULL ELSE ISNULL(@DeadlineDescription, NULL) END,
                CASE WHEN @DeadlineDays_Clear = 1 THEN NULL ELSE ISNULL(@DeadlineDays, NULL) END,
                CASE WHEN @CountyNumber_Clear = 1 THEN NULL ELSE ISNULL(@CountyNumber, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwAppealStages] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateAppealStage] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Appeal Stages */

GRANT EXECUTE ON [indiana_tax].[spCreateAppealStage] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Appeal Stages */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Stages
-- Item: spUpdateAppealStage
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR AppealStage
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateAppealStage]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateAppealStage];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateAppealStage]
    @ID uniqueidentifier,
    @StageOrder int = NULL,
    @StageName nvarchar(200) = NULL,
    @AppealLevel nvarchar(30) = NULL,
    @ResponsibleParty_Clear bit = 0,
    @ResponsibleParty nvarchar(50) = NULL,
    @Description nvarchar(MAX) = NULL,
    @FormRequired_Clear bit = 0,
    @FormRequired nvarchar(50) = NULL,
    @DeadlineDescription_Clear bit = 0,
    @DeadlineDescription nvarchar(MAX) = NULL,
    @DeadlineDays_Clear bit = 0,
    @DeadlineDays int = NULL,
    @CountyNumber_Clear bit = 0,
    @CountyNumber smallint = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @Notes_Clear bit = 0,
    @Notes nvarchar(MAX) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealStage]
    SET
        [StageOrder] = ISNULL(@StageOrder, [StageOrder]),
        [StageName] = ISNULL(@StageName, [StageName]),
        [AppealLevel] = ISNULL(@AppealLevel, [AppealLevel]),
        [ResponsibleParty] = CASE WHEN @ResponsibleParty_Clear = 1 THEN NULL ELSE ISNULL(@ResponsibleParty, [ResponsibleParty]) END,
        [Description] = ISNULL(@Description, [Description]),
        [FormRequired] = CASE WHEN @FormRequired_Clear = 1 THEN NULL ELSE ISNULL(@FormRequired, [FormRequired]) END,
        [DeadlineDescription] = CASE WHEN @DeadlineDescription_Clear = 1 THEN NULL ELSE ISNULL(@DeadlineDescription, [DeadlineDescription]) END,
        [DeadlineDays] = CASE WHEN @DeadlineDays_Clear = 1 THEN NULL ELSE ISNULL(@DeadlineDays, [DeadlineDays]) END,
        [CountyNumber] = CASE WHEN @CountyNumber_Clear = 1 THEN NULL ELSE ISNULL(@CountyNumber, [CountyNumber]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END,
        [Notes] = CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, [Notes]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwAppealStages] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwAppealStages]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealStage] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the AppealStage table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateAppealStage]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateAppealStage];
GO
CREATE TRIGGER [indiana_tax].trgUpdateAppealStage
ON [indiana_tax].[AppealStage]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealStage]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[AppealStage] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Appeal Stages */

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealStage] TO [cdp_Developer], [cdp_Integration];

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

/* spDelete SQL for Appeal Stages */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Stages
-- Item: spDeleteAppealStage
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR AppealStage
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteAppealStage]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteAppealStage];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteAppealStage]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[AppealStage]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteAppealStage] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Appeal Stages */

GRANT EXECUTE ON [indiana_tax].[spDeleteAppealStage] TO [cdp_Developer], [cdp_Integration];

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

/* Index for Foreign Keys for Parcel */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcels
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key GeometrySourceRegistryID in table Parcel
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_Parcel_GeometrySourceRegistryID' 
    AND object_id = OBJECT_ID('[indiana_tax].[Parcel]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_Parcel_GeometrySourceRegistryID ON [indiana_tax].[Parcel] ([GeometrySourceRegistryID]);

/* SQL text to update entity field related entity name field map for entity field ID 0930B07A-50F5-4391-9DBD-388FC715C45F */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='0930B07A-50F5-4391-9DBD-388FC715C45F', @RelatedEntityNameFieldMap='GeometrySourceRegistry';

/* Base View SQL for Parcels */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcels
-- Item: vwParcels
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Parcels
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  Parcel
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwParcels]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwParcels];
GO

CREATE VIEW [indiana_tax].[vwParcels]
AS
SELECT
    p.*,
    indianataxSourceRegistry_GeometrySourceRegistryID.[Name] AS [GeometrySourceRegistry]
FROM
    [indiana_tax].[Parcel] AS p
LEFT OUTER JOIN
    [indiana_tax].[SourceRegistry] AS indianataxSourceRegistry_GeometrySourceRegistryID
  ON
    [p].[GeometrySourceRegistryID] = indianataxSourceRegistry_GeometrySourceRegistryID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwParcels] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Parcels */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcels
-- Item: Permissions for vwParcels
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwParcels] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Parcels */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcels
-- Item: spCreateParcel
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR Parcel
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateParcel]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateParcel];
GO

CREATE PROCEDURE [indiana_tax].[spCreateParcel]
    @ID uniqueidentifier = NULL,
    @CountyNumber smallint,
    @ParcelNumber nvarchar(30),
    @GISParcelNumber_Clear bit = 0,
    @GISParcelNumber nvarchar(30) = NULL,
    @Address_Clear bit = 0,
    @Address nvarchar(300) = NULL,
    @OwnerName_Clear bit = 0,
    @OwnerName nvarchar(300) = NULL,
    @Acreage_Clear bit = 0,
    @Acreage decimal(12, 4) = NULL,
    @Zoning_Clear bit = 0,
    @Zoning nvarchar(50) = NULL,
    @PropertyClassCode_Clear bit = 0,
    @PropertyClassCode nvarchar(10) = NULL,
    @CharacteristicsSourceYear_Clear bit = 0,
    @CharacteristicsSourceYear smallint = NULL,
    @Latitude_Clear bit = 0,
    @Latitude float(53) = NULL,
    @Longitude_Clear bit = 0,
    @Longitude float(53) = NULL,
    @CountyFIPS_Clear bit = 0,
    @CountyFIPS nvarchar(10) = NULL,
    @BoundaryGeoJSON_Clear bit = 0,
    @BoundaryGeoJSON nvarchar(MAX) = NULL,
    @GeometryRetrievedAt_Clear bit = 0,
    @GeometryRetrievedAt datetimeoffset = NULL,
    @TaxDistrictCode_Clear bit = 0,
    @TaxDistrictCode nvarchar(200) = NULL,
    @TaxTownship_Clear bit = 0,
    @TaxTownship nvarchar(50) = NULL,
    @TaxSchoolCorp_Clear bit = 0,
    @TaxSchoolCorp nvarchar(100) = NULL,
    @TaxLibraryDistrict_Clear bit = 0,
    @TaxLibraryDistrict nvarchar(50) = NULL,
    @TaxSpecialDistrict_Clear bit = 0,
    @TaxSpecialDistrict nvarchar(360) = NULL,
    @TaxCity_Clear bit = 0,
    @TaxCity nvarchar(70) = NULL,
    @ShapeAreaDecimalDegrees_Clear bit = 0,
    @ShapeAreaDecimalDegrees float(53) = NULL,
    @SourceLoadDate_Clear bit = 0,
    @SourceLoadDate date = NULL,
    @GeometrySourceRegistryID_Clear bit = 0,
    @GeometrySourceRegistryID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[Parcel]
            (
                [ID],
                [CountyNumber],
                [ParcelNumber],
                [GISParcelNumber],
                [Address],
                [OwnerName],
                [Acreage],
                [Zoning],
                [PropertyClassCode],
                [CharacteristicsSourceYear],
                [Latitude],
                [Longitude],
                [CountyFIPS],
                [BoundaryGeoJSON],
                [GeometryRetrievedAt],
                [TaxDistrictCode],
                [TaxTownship],
                [TaxSchoolCorp],
                [TaxLibraryDistrict],
                [TaxSpecialDistrict],
                [TaxCity],
                [ShapeAreaDecimalDegrees],
                [SourceLoadDate],
                [GeometrySourceRegistryID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @CountyNumber,
                @ParcelNumber,
                CASE WHEN @GISParcelNumber_Clear = 1 THEN NULL ELSE ISNULL(@GISParcelNumber, NULL) END,
                CASE WHEN @Address_Clear = 1 THEN NULL ELSE ISNULL(@Address, NULL) END,
                CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, NULL) END,
                CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, NULL) END,
                CASE WHEN @Zoning_Clear = 1 THEN NULL ELSE ISNULL(@Zoning, NULL) END,
                CASE WHEN @PropertyClassCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClassCode, NULL) END,
                CASE WHEN @CharacteristicsSourceYear_Clear = 1 THEN NULL ELSE ISNULL(@CharacteristicsSourceYear, NULL) END,
                CASE WHEN @Latitude_Clear = 1 THEN NULL ELSE ISNULL(@Latitude, NULL) END,
                CASE WHEN @Longitude_Clear = 1 THEN NULL ELSE ISNULL(@Longitude, NULL) END,
                CASE WHEN @CountyFIPS_Clear = 1 THEN NULL ELSE ISNULL(@CountyFIPS, NULL) END,
                CASE WHEN @BoundaryGeoJSON_Clear = 1 THEN NULL ELSE ISNULL(@BoundaryGeoJSON, NULL) END,
                CASE WHEN @GeometryRetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@GeometryRetrievedAt, NULL) END,
                CASE WHEN @TaxDistrictCode_Clear = 1 THEN NULL ELSE ISNULL(@TaxDistrictCode, NULL) END,
                CASE WHEN @TaxTownship_Clear = 1 THEN NULL ELSE ISNULL(@TaxTownship, NULL) END,
                CASE WHEN @TaxSchoolCorp_Clear = 1 THEN NULL ELSE ISNULL(@TaxSchoolCorp, NULL) END,
                CASE WHEN @TaxLibraryDistrict_Clear = 1 THEN NULL ELSE ISNULL(@TaxLibraryDistrict, NULL) END,
                CASE WHEN @TaxSpecialDistrict_Clear = 1 THEN NULL ELSE ISNULL(@TaxSpecialDistrict, NULL) END,
                CASE WHEN @TaxCity_Clear = 1 THEN NULL ELSE ISNULL(@TaxCity, NULL) END,
                CASE WHEN @ShapeAreaDecimalDegrees_Clear = 1 THEN NULL ELSE ISNULL(@ShapeAreaDecimalDegrees, NULL) END,
                CASE WHEN @SourceLoadDate_Clear = 1 THEN NULL ELSE ISNULL(@SourceLoadDate, NULL) END,
                CASE WHEN @GeometrySourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@GeometrySourceRegistryID, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[Parcel]
            (
                [CountyNumber],
                [ParcelNumber],
                [GISParcelNumber],
                [Address],
                [OwnerName],
                [Acreage],
                [Zoning],
                [PropertyClassCode],
                [CharacteristicsSourceYear],
                [Latitude],
                [Longitude],
                [CountyFIPS],
                [BoundaryGeoJSON],
                [GeometryRetrievedAt],
                [TaxDistrictCode],
                [TaxTownship],
                [TaxSchoolCorp],
                [TaxLibraryDistrict],
                [TaxSpecialDistrict],
                [TaxCity],
                [ShapeAreaDecimalDegrees],
                [SourceLoadDate],
                [GeometrySourceRegistryID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @CountyNumber,
                @ParcelNumber,
                CASE WHEN @GISParcelNumber_Clear = 1 THEN NULL ELSE ISNULL(@GISParcelNumber, NULL) END,
                CASE WHEN @Address_Clear = 1 THEN NULL ELSE ISNULL(@Address, NULL) END,
                CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, NULL) END,
                CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, NULL) END,
                CASE WHEN @Zoning_Clear = 1 THEN NULL ELSE ISNULL(@Zoning, NULL) END,
                CASE WHEN @PropertyClassCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClassCode, NULL) END,
                CASE WHEN @CharacteristicsSourceYear_Clear = 1 THEN NULL ELSE ISNULL(@CharacteristicsSourceYear, NULL) END,
                CASE WHEN @Latitude_Clear = 1 THEN NULL ELSE ISNULL(@Latitude, NULL) END,
                CASE WHEN @Longitude_Clear = 1 THEN NULL ELSE ISNULL(@Longitude, NULL) END,
                CASE WHEN @CountyFIPS_Clear = 1 THEN NULL ELSE ISNULL(@CountyFIPS, NULL) END,
                CASE WHEN @BoundaryGeoJSON_Clear = 1 THEN NULL ELSE ISNULL(@BoundaryGeoJSON, NULL) END,
                CASE WHEN @GeometryRetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@GeometryRetrievedAt, NULL) END,
                CASE WHEN @TaxDistrictCode_Clear = 1 THEN NULL ELSE ISNULL(@TaxDistrictCode, NULL) END,
                CASE WHEN @TaxTownship_Clear = 1 THEN NULL ELSE ISNULL(@TaxTownship, NULL) END,
                CASE WHEN @TaxSchoolCorp_Clear = 1 THEN NULL ELSE ISNULL(@TaxSchoolCorp, NULL) END,
                CASE WHEN @TaxLibraryDistrict_Clear = 1 THEN NULL ELSE ISNULL(@TaxLibraryDistrict, NULL) END,
                CASE WHEN @TaxSpecialDistrict_Clear = 1 THEN NULL ELSE ISNULL(@TaxSpecialDistrict, NULL) END,
                CASE WHEN @TaxCity_Clear = 1 THEN NULL ELSE ISNULL(@TaxCity, NULL) END,
                CASE WHEN @ShapeAreaDecimalDegrees_Clear = 1 THEN NULL ELSE ISNULL(@ShapeAreaDecimalDegrees, NULL) END,
                CASE WHEN @SourceLoadDate_Clear = 1 THEN NULL ELSE ISNULL(@SourceLoadDate, NULL) END,
                CASE WHEN @GeometrySourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@GeometrySourceRegistryID, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwParcels] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateParcel] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Parcels */

GRANT EXECUTE ON [indiana_tax].[spCreateParcel] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Parcels */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcels
-- Item: spUpdateParcel
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR Parcel
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateParcel]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateParcel];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateParcel]
    @ID uniqueidentifier,
    @CountyNumber smallint = NULL,
    @ParcelNumber nvarchar(30) = NULL,
    @GISParcelNumber_Clear bit = 0,
    @GISParcelNumber nvarchar(30) = NULL,
    @Address_Clear bit = 0,
    @Address nvarchar(300) = NULL,
    @OwnerName_Clear bit = 0,
    @OwnerName nvarchar(300) = NULL,
    @Acreage_Clear bit = 0,
    @Acreage decimal(12, 4) = NULL,
    @Zoning_Clear bit = 0,
    @Zoning nvarchar(50) = NULL,
    @PropertyClassCode_Clear bit = 0,
    @PropertyClassCode nvarchar(10) = NULL,
    @CharacteristicsSourceYear_Clear bit = 0,
    @CharacteristicsSourceYear smallint = NULL,
    @Latitude_Clear bit = 0,
    @Latitude float(53) = NULL,
    @Longitude_Clear bit = 0,
    @Longitude float(53) = NULL,
    @CountyFIPS_Clear bit = 0,
    @CountyFIPS nvarchar(10) = NULL,
    @BoundaryGeoJSON_Clear bit = 0,
    @BoundaryGeoJSON nvarchar(MAX) = NULL,
    @GeometryRetrievedAt_Clear bit = 0,
    @GeometryRetrievedAt datetimeoffset = NULL,
    @TaxDistrictCode_Clear bit = 0,
    @TaxDistrictCode nvarchar(200) = NULL,
    @TaxTownship_Clear bit = 0,
    @TaxTownship nvarchar(50) = NULL,
    @TaxSchoolCorp_Clear bit = 0,
    @TaxSchoolCorp nvarchar(100) = NULL,
    @TaxLibraryDistrict_Clear bit = 0,
    @TaxLibraryDistrict nvarchar(50) = NULL,
    @TaxSpecialDistrict_Clear bit = 0,
    @TaxSpecialDistrict nvarchar(360) = NULL,
    @TaxCity_Clear bit = 0,
    @TaxCity nvarchar(70) = NULL,
    @ShapeAreaDecimalDegrees_Clear bit = 0,
    @ShapeAreaDecimalDegrees float(53) = NULL,
    @SourceLoadDate_Clear bit = 0,
    @SourceLoadDate date = NULL,
    @GeometrySourceRegistryID_Clear bit = 0,
    @GeometrySourceRegistryID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[Parcel]
    SET
        [CountyNumber] = ISNULL(@CountyNumber, [CountyNumber]),
        [ParcelNumber] = ISNULL(@ParcelNumber, [ParcelNumber]),
        [GISParcelNumber] = CASE WHEN @GISParcelNumber_Clear = 1 THEN NULL ELSE ISNULL(@GISParcelNumber, [GISParcelNumber]) END,
        [Address] = CASE WHEN @Address_Clear = 1 THEN NULL ELSE ISNULL(@Address, [Address]) END,
        [OwnerName] = CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, [OwnerName]) END,
        [Acreage] = CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, [Acreage]) END,
        [Zoning] = CASE WHEN @Zoning_Clear = 1 THEN NULL ELSE ISNULL(@Zoning, [Zoning]) END,
        [PropertyClassCode] = CASE WHEN @PropertyClassCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClassCode, [PropertyClassCode]) END,
        [CharacteristicsSourceYear] = CASE WHEN @CharacteristicsSourceYear_Clear = 1 THEN NULL ELSE ISNULL(@CharacteristicsSourceYear, [CharacteristicsSourceYear]) END,
        [Latitude] = CASE WHEN @Latitude_Clear = 1 THEN NULL ELSE ISNULL(@Latitude, [Latitude]) END,
        [Longitude] = CASE WHEN @Longitude_Clear = 1 THEN NULL ELSE ISNULL(@Longitude, [Longitude]) END,
        [CountyFIPS] = CASE WHEN @CountyFIPS_Clear = 1 THEN NULL ELSE ISNULL(@CountyFIPS, [CountyFIPS]) END,
        [BoundaryGeoJSON] = CASE WHEN @BoundaryGeoJSON_Clear = 1 THEN NULL ELSE ISNULL(@BoundaryGeoJSON, [BoundaryGeoJSON]) END,
        [GeometryRetrievedAt] = CASE WHEN @GeometryRetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@GeometryRetrievedAt, [GeometryRetrievedAt]) END,
        [TaxDistrictCode] = CASE WHEN @TaxDistrictCode_Clear = 1 THEN NULL ELSE ISNULL(@TaxDistrictCode, [TaxDistrictCode]) END,
        [TaxTownship] = CASE WHEN @TaxTownship_Clear = 1 THEN NULL ELSE ISNULL(@TaxTownship, [TaxTownship]) END,
        [TaxSchoolCorp] = CASE WHEN @TaxSchoolCorp_Clear = 1 THEN NULL ELSE ISNULL(@TaxSchoolCorp, [TaxSchoolCorp]) END,
        [TaxLibraryDistrict] = CASE WHEN @TaxLibraryDistrict_Clear = 1 THEN NULL ELSE ISNULL(@TaxLibraryDistrict, [TaxLibraryDistrict]) END,
        [TaxSpecialDistrict] = CASE WHEN @TaxSpecialDistrict_Clear = 1 THEN NULL ELSE ISNULL(@TaxSpecialDistrict, [TaxSpecialDistrict]) END,
        [TaxCity] = CASE WHEN @TaxCity_Clear = 1 THEN NULL ELSE ISNULL(@TaxCity, [TaxCity]) END,
        [ShapeAreaDecimalDegrees] = CASE WHEN @ShapeAreaDecimalDegrees_Clear = 1 THEN NULL ELSE ISNULL(@ShapeAreaDecimalDegrees, [ShapeAreaDecimalDegrees]) END,
        [SourceLoadDate] = CASE WHEN @SourceLoadDate_Clear = 1 THEN NULL ELSE ISNULL(@SourceLoadDate, [SourceLoadDate]) END,
        [GeometrySourceRegistryID] = CASE WHEN @GeometrySourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@GeometrySourceRegistryID, [GeometrySourceRegistryID]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwParcels] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwParcels]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateParcel] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the Parcel table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateParcel]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateParcel];
GO
CREATE TRIGGER [indiana_tax].trgUpdateParcel
ON [indiana_tax].[Parcel]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[Parcel]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[Parcel] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Parcels */

GRANT EXECUTE ON [indiana_tax].[spUpdateParcel] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Parcels */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcels
-- Item: spDeleteParcel
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR Parcel
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteParcel]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteParcel];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteParcel]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[Parcel]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteParcel] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Parcels */

GRANT EXECUTE ON [indiana_tax].[spDeleteParcel] TO [cdp_Developer], [cdp_Integration];

/* SQL text to update entity field related entity name field map for entity field ID 639E7CA5-E3A4-42A0-854F-1D8C14B8B0D4 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='639E7CA5-E3A4-42A0-854F-1D8C14B8B0D4', @RelatedEntityNameFieldMap='Parcel';

/* Index for Foreign Keys for ResearchTask */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Research Tasks
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key RelatedSourceRegistryID in table ResearchTask
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ResearchTask_RelatedSourceRegistryID' 
    AND object_id = OBJECT_ID('[indiana_tax].[ResearchTask]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ResearchTask_RelatedSourceRegistryID ON [indiana_tax].[ResearchTask] ([RelatedSourceRegistryID]);

-- Index for foreign key RelatedSourceDocumentID in table ResearchTask
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ResearchTask_RelatedSourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[ResearchTask]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ResearchTask_RelatedSourceDocumentID ON [indiana_tax].[ResearchTask] ([RelatedSourceDocumentID]);

/* SQL text to update entity field related entity name field map for entity field ID 8B29B724-D7AB-4738-BDA4-3A3D6C756E2D */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='8B29B724-D7AB-4738-BDA4-3A3D6C756E2D', @RelatedEntityNameFieldMap='RelatedSourceRegistry';

/* Base View SQL for Research Tasks */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Research Tasks
-- Item: vwResearchTasks
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Research Tasks
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  ResearchTask
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwResearchTasks]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwResearchTasks];
GO

CREATE VIEW [indiana_tax].[vwResearchTasks]
AS
SELECT
    r.*,
    indianataxSourceRegistry_RelatedSourceRegistryID.[Name] AS [RelatedSourceRegistry]
FROM
    [indiana_tax].[ResearchTask] AS r
LEFT OUTER JOIN
    [indiana_tax].[SourceRegistry] AS indianataxSourceRegistry_RelatedSourceRegistryID
  ON
    [r].[RelatedSourceRegistryID] = indianataxSourceRegistry_RelatedSourceRegistryID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwResearchTasks] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Research Tasks */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Research Tasks
-- Item: Permissions for vwResearchTasks
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwResearchTasks] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Research Tasks */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Research Tasks
-- Item: spCreateResearchTask
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR ResearchTask
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateResearchTask]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateResearchTask];
GO

CREATE PROCEDURE [indiana_tax].[spCreateResearchTask]
    @ID uniqueidentifier = NULL,
    @Title nvarchar(200),
    @Description nvarchar(MAX),
    @Status nvarchar(20) = NULL,
    @DeferralReason_Clear bit = 0,
    @DeferralReason nvarchar(MAX) = NULL,
    @RelatedSourceRegistryID_Clear bit = 0,
    @RelatedSourceRegistryID uniqueidentifier = NULL,
    @RelatedSourceDocumentID_Clear bit = 0,
    @RelatedSourceDocumentID uniqueidentifier = NULL,
    @RaisedAt datetimeoffset = NULL,
    @RevisitAt_Clear bit = 0,
    @RevisitAt date = NULL,
    @Notes_Clear bit = 0,
    @Notes nvarchar(MAX) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[ResearchTask]
            (
                [ID],
                [Title],
                [Description],
                [Status],
                [DeferralReason],
                [RelatedSourceRegistryID],
                [RelatedSourceDocumentID],
                [RaisedAt],
                [RevisitAt],
                [Notes]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @Title,
                @Description,
                ISNULL(@Status, 'Deferred'),
                CASE WHEN @DeferralReason_Clear = 1 THEN NULL ELSE ISNULL(@DeferralReason, NULL) END,
                CASE WHEN @RelatedSourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@RelatedSourceRegistryID, NULL) END,
                CASE WHEN @RelatedSourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@RelatedSourceDocumentID, NULL) END,
                ISNULL(@RaisedAt, sysdatetimeoffset()),
                CASE WHEN @RevisitAt_Clear = 1 THEN NULL ELSE ISNULL(@RevisitAt, NULL) END,
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[ResearchTask]
            (
                [Title],
                [Description],
                [Status],
                [DeferralReason],
                [RelatedSourceRegistryID],
                [RelatedSourceDocumentID],
                [RaisedAt],
                [RevisitAt],
                [Notes]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @Title,
                @Description,
                ISNULL(@Status, 'Deferred'),
                CASE WHEN @DeferralReason_Clear = 1 THEN NULL ELSE ISNULL(@DeferralReason, NULL) END,
                CASE WHEN @RelatedSourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@RelatedSourceRegistryID, NULL) END,
                CASE WHEN @RelatedSourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@RelatedSourceDocumentID, NULL) END,
                ISNULL(@RaisedAt, sysdatetimeoffset()),
                CASE WHEN @RevisitAt_Clear = 1 THEN NULL ELSE ISNULL(@RevisitAt, NULL) END,
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwResearchTasks] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateResearchTask] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Research Tasks */

GRANT EXECUTE ON [indiana_tax].[spCreateResearchTask] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Research Tasks */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Research Tasks
-- Item: spUpdateResearchTask
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR ResearchTask
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateResearchTask]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateResearchTask];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateResearchTask]
    @ID uniqueidentifier,
    @Title nvarchar(200) = NULL,
    @Description nvarchar(MAX) = NULL,
    @Status nvarchar(20) = NULL,
    @DeferralReason_Clear bit = 0,
    @DeferralReason nvarchar(MAX) = NULL,
    @RelatedSourceRegistryID_Clear bit = 0,
    @RelatedSourceRegistryID uniqueidentifier = NULL,
    @RelatedSourceDocumentID_Clear bit = 0,
    @RelatedSourceDocumentID uniqueidentifier = NULL,
    @RaisedAt datetimeoffset = NULL,
    @RevisitAt_Clear bit = 0,
    @RevisitAt date = NULL,
    @Notes_Clear bit = 0,
    @Notes nvarchar(MAX) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ResearchTask]
    SET
        [Title] = ISNULL(@Title, [Title]),
        [Description] = ISNULL(@Description, [Description]),
        [Status] = ISNULL(@Status, [Status]),
        [DeferralReason] = CASE WHEN @DeferralReason_Clear = 1 THEN NULL ELSE ISNULL(@DeferralReason, [DeferralReason]) END,
        [RelatedSourceRegistryID] = CASE WHEN @RelatedSourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@RelatedSourceRegistryID, [RelatedSourceRegistryID]) END,
        [RelatedSourceDocumentID] = CASE WHEN @RelatedSourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@RelatedSourceDocumentID, [RelatedSourceDocumentID]) END,
        [RaisedAt] = ISNULL(@RaisedAt, [RaisedAt]),
        [RevisitAt] = CASE WHEN @RevisitAt_Clear = 1 THEN NULL ELSE ISNULL(@RevisitAt, [RevisitAt]) END,
        [Notes] = CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, [Notes]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwResearchTasks] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwResearchTasks]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateResearchTask] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the ResearchTask table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateResearchTask]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateResearchTask];
GO
CREATE TRIGGER [indiana_tax].trgUpdateResearchTask
ON [indiana_tax].[ResearchTask]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ResearchTask]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[ResearchTask] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Research Tasks */

GRANT EXECUTE ON [indiana_tax].[spUpdateResearchTask] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Research Tasks */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Research Tasks
-- Item: spDeleteResearchTask
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR ResearchTask
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteResearchTask]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteResearchTask];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteResearchTask]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[ResearchTask]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteResearchTask] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Research Tasks */

GRANT EXECUTE ON [indiana_tax].[spDeleteResearchTask] TO [cdp_Developer], [cdp_Integration];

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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f5814cb2-bb6f-4345-a6c3-4caa1ea527b5' OR (EntityID = '06AFEEF8-2306-4D9F-B611-6E667E239D2A' AND Name = 'RelatedSourceRegistry')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f5814cb2-bb6f-4345-a6c3-4caa1ea527b5',
            '06AFEEF8-2306-4D9F-B611-6E667E239D2A', -- Entity: Research Tasks
            100025,
            'RelatedSourceRegistry',
            'Related Source Registry',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f6f9c443-68a0-4103-8421-4cd436e28b2d' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'GeometrySourceRegistry')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f6f9c443-68a0-4103-8421-4cd436e28b2d',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100053,
            'GeometrySourceRegistry',
            'Geometry Source Registry',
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
               WHERE ID = '9311C36B-7A69-4C0A-A866-380250CA1FBA'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '9311C36B-7A69-4C0A-A866-380250CA1FBA'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'DCC68B1D-6C41-4F36-9122-779994EFAB2B'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '856E192C-0E6C-4C94-B9E6-0D5281D60BD5'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'FC3FEA0F-2305-41B6-AEA0-2D2EDDACED47'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '9311C36B-7A69-4C0A-A866-380250CA1FBA'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'DCC68B1D-6C41-4F36-9122-779994EFAB2B'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '9311C36B-7A69-4C0A-A866-380250CA1FBA'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = 'DCC68B1D-6C41-4F36-9122-779994EFAB2B'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'A64A8D35-054C-4F41-8FEF-E09E46EEE8F2'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'A64A8D35-054C-4F41-8FEF-E09E46EEE8F2'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'F82304D2-4C6F-46ED-B5F0-ECFE8A5E0FDA'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'CA59C274-0683-457F-B61D-C43FDE654115'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = 'EDE3A273-918B-4A31-BDB9-0214272B08FF'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'CA21A8D5-0FFB-4DC9-BF24-71E487823490'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'A64A8D35-054C-4F41-8FEF-E09E46EEE8F2'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'F82304D2-4C6F-46ED-B5F0-ECFE8A5E0FDA'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'CA59C274-0683-457F-B61D-C43FDE654115'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = 'E90F3970-66E8-41D5-95BA-F12ED986F39A'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '07EEECA1-326A-4584-BC67-5A1FAFCD604C'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'E90F3970-66E8-41D5-95BA-F12ED986F39A'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '1E82B279-A787-4BC4-897A-4D9C08459A00'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '1CAF8325-9DFF-462B-9230-00C9A100802C'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '54C929DE-477B-4EA7-9B4B-F9250B45EE7B'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'E90F3970-66E8-41D5-95BA-F12ED986F39A'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '1E82B279-A787-4BC4-897A-4D9C08459A00'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '1CAF8325-9DFF-462B-9230-00C9A100802C'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'E90F3970-66E8-41D5-95BA-F12ED986F39A'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '1E82B279-A787-4BC4-897A-4D9C08459A00'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '1CAF8325-9DFF-462B-9230-00C9A100802C'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = '19370429-3910-4D99-A108-9CEB7BA34610'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '19370429-3910-4D99-A108-9CEB7BA34610'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '636F5C53-0138-462A-99AE-D3703E8683B0'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '19370429-3910-4D99-A108-9CEB7BA34610'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '19370429-3910-4D99-A108-9CEB7BA34610'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 13 fields */

-- UPDATE Entity Field Category Info Research Tasks.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Task Identity',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '898949DD-61C1-4812-92CA-9D2CC9F2924D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Research Tasks.Title 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Task Identity',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9311C36B-7A69-4C0A-A866-380250CA1FBA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Research Tasks.Description 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Task Identity',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C1C00F13-9D85-402F-95CF-8EDD9E6D4130' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Research Tasks.Status 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Task Lifecycle',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DCC68B1D-6C41-4F36-9122-779994EFAB2B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Research Tasks.DeferralReason 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Task Lifecycle',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '589687C3-23D9-4C32-8CDD-B12F0900FBBA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Research Tasks.RaisedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Task Lifecycle',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '856E192C-0E6C-4C94-B9E6-0D5281D60BD5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Research Tasks.RevisitAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Task Lifecycle',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FC3FEA0F-2305-41B6-AEA0-2D2EDDACED47' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Research Tasks.Notes 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Task Documentation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B322D063-4969-46F1-9D13-2C193E148FCD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Research Tasks.RelatedSourceRegistryID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Related Entities',
   GeneratedFormSection = 'Category',
   DisplayName = 'Related Source Registry',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8B29B724-D7AB-4738-BDA4-3A3D6C756E2D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Research Tasks.RelatedSourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Related Entities',
   GeneratedFormSection = 'Category',
   DisplayName = 'Related Source Document',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5123D4C7-EDFC-47BA-8DD5-65036ADAAE0E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Research Tasks.RelatedSourceRegistry 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Related Entities',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F5814CB2-BB6F-4345-A6C3-4CAA1EA527B5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Research Tasks.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '318614C1-EDA4-4F70-93F9-2DE11E1425C8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Research Tasks.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '62BF2F5E-0254-4526-8CBA-B336F93010BB' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-flask */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-flask', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '06AFEEF8-2306-4D9F-B611-6E667E239D2A';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('0719aca8-59ee-475a-9b94-80ab70754b22', '06AFEEF8-2306-4D9F-B611-6E667E239D2A', 'FieldCategoryInfo', '{"Task Identity":{"icon":"fa fa-heading","description":"Core research task identification including title and detailed description"},"Task Lifecycle":{"icon":"fa fa-sync-alt","description":"Task status, deferral reasoning, and timeline for identification and revisit"},"Task Documentation":{"icon":"fa fa-align-left","description":"Free-text notes tracking task understanding and evolution over time"},"Related Entities":{"icon":"fa fa-link","description":"References to related source registries and documents that inform this task"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('58188724-236e-4c05-bc48-6194742e4bf2', '06AFEEF8-2306-4D9F-B611-6E667E239D2A', 'FieldCategoryIcons', '{"Task Identity":"fa fa-heading","Task Lifecycle":"fa fa-sync-alt","Task Documentation":"fa fa-align-left","Related Entities":"fa fa-link","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '06AFEEF8-2306-4D9F-B611-6E667E239D2A';

/* Set categories for 14 fields */

-- UPDATE Entity Field Category Info Appeal Stages.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8BF68A1D-D2BA-476C-8B3E-914C87E20D5A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.StageOrder 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Process Definition',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '07EEECA1-326A-4584-BC67-5A1FAFCD604C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.StageName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Process Definition',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E90F3970-66E8-41D5-95BA-F12ED986F39A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.AppealLevel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Process Definition',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1E82B279-A787-4BC4-897A-4D9C08459A00' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.ResponsibleParty 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Process Definition',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1CAF8325-9DFF-462B-9230-00C9A100802C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.Description 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Process Definition',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '26E4EC2E-EAFC-4BE0-BB52-2BED628C32D7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.FormRequired 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Procedural Requirements',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A8C63C77-99F5-4047-B31A-4FBBDCF7BBF4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.DeadlineDescription 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Procedural Requirements',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F501CA63-E5F3-41BD-8366-8D92FFEE5769' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.DeadlineDays 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Procedural Requirements',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '54C929DE-477B-4EA7-9B4B-F9250B45EE7B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.CountyNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Jurisdictional Scope',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '27C20BEA-41C9-4925-9D8E-541BDB2C29B7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source and Context',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1BE111B5-A0C6-4DBB-932D-A91435D89B3E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.Notes 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source and Context',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '951BC690-4487-4B85-B39D-6D3EB51A0DC2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7F0675D7-AC3E-4D18-948D-3519A84B911A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C23FFC91-F36A-4A8B-A40B-7BCB29C81AEC' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-sitemap */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-sitemap', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('2f006f22-fb9a-4927-98b4-631d967f45d7', 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', 'FieldCategoryInfo', '{"Appeal Process Definition":{"icon":"fa fa-sitemap","description":"Core stage definition including sequence, name, jurisdiction level, responsible party, and description of stage activities"},"Procedural Requirements":{"icon":"fa fa-clipboard-list","description":"Required forms and deadline rules governing action at this stage"},"Jurisdictional Scope":{"icon":"fa fa-map-marker-alt","description":"Geographic scope indicator for statewide versus county-specific procedures"},"Source and Context":{"icon":"fa fa-file-alt","description":"Source documentation reference and supplementary notes on standards, burdens, and escalation conditions"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('da3ec7ec-1f3b-43e3-a4b2-b55335064a1f', 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', 'FieldCategoryIcons', '{"Appeal Process Definition":"fa fa-sitemap","Procedural Requirements":"fa fa-clipboard-list","Jurisdictional Scope":"fa fa-map-marker-alt","Source and Context":"fa fa-file-alt","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987';

/* Set categories for 7 fields */

-- UPDATE Entity Field Category Info Appeal Stage Statutes.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A9A6D5F9-174B-4688-89B8-275483D2AA35' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Statutes.AppealStageID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Statute Citation Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Appeal Stage',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '31786C5B-0962-4A9E-B405-F82338563389' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Statutes.StatuteSectionID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Statute Citation Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Statute Section',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D59D0B53-180E-41B9-933A-2B62918D49A0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Statutes.CitationText 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Statute Citation Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '19370429-3910-4D99-A108-9CEB7BA34610' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Statutes.SubsectionReference 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Statute Citation Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '636F5C53-0138-462A-99AE-D3703E8683B0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Statutes.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6594A83E-630F-4077-AFBD-A8B67F82388D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Statutes.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CB3C88C7-B958-4A60-8365-9F81B0F69F47' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-scale-balanced */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-scale-balanced', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '82D7449E-F069-414F-A0AF-DAE29AAB94C7';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('938426d1-9991-4157-9eda-d205b53b342c', '82D7449E-F069-414F-A0AF-DAE29AAB94C7', 'FieldCategoryInfo', '{"Statute Citation Details":{"icon":"fa fa-scale-balanced","description":"Legal statute citations and subsection references governing the appeal stage procedure"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('c032aa47-c3e3-4702-879b-ae22e86beeee', '82D7449E-F069-414F-A0AF-DAE29AAB94C7', 'FieldCategoryIcons', '{"Statute Citation Details":"fa fa-scale-balanced","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=false for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 0, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '82D7449E-F069-414F-A0AF-DAE29AAB94C7';

/* Set categories for 27 fields */

-- UPDATE Entity Field Category Info Parcels.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'ABFC2388-86CB-434E-BB47-5B669EFF0279' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.CountyNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '93025877-1C4C-4D45-BD71-1E8C43622E5A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.ParcelNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = 'EDE3A273-918B-4A31-BDB9-0214272B08FF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.GISParcelNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = 'F8AE5D68-34CB-4F3B-8735-1E6B094DE61D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.Address 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Location',
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoAddress',
   CodeType = NULL
WHERE 
   ID = 'CA21A8D5-0FFB-4DC9-BF24-71E487823490' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.Latitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Location',
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoLatitude',
   CodeType = NULL
WHERE 
   ID = 'E6C2991C-DA7E-4C85-B524-C3821B9116D8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.Longitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Location',
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoLongitude',
   CodeType = NULL
WHERE 
   ID = '2E7638C4-530C-45D1-ADEB-558987374D6C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.BoundaryGeoJSON 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Location',
   GeneratedFormSection = 'Category',
   DisplayName = 'Boundary GeoJSON',
   ExtendedType = 'Geo',
   CodeType = NULL
WHERE 
   ID = '550B787D-3F81-4F20-98B8-93BDBE245124' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.ShapeAreaDecimalDegrees 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Location',
   GeneratedFormSection = 'Category',
   DisplayName = 'Shape Area (Decimal Degrees)',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1C0B5250-E900-47C8-ACAA-3E0DEC888774' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.OwnerName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Ownership Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0BE1721B-62F6-49BE-9D8D-24A57666CF7B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.Acreage 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5308ADFF-4229-4C87-8BCA-4A1A33B39836' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.PropertyClassCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = '0039B5C3-66E9-4037-B3E2-42BB8FCB7C75' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.Zoning 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A64A8D35-054C-4F41-8FEF-E09E46EEE8F2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.TaxDistrictCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax District Information',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = '84215F6D-4EA0-46D7-B29E-CC63431A7B66' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.TaxTownship 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax District Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F82304D2-4C6F-46ED-B5F0-ECFE8A5E0FDA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.TaxSchoolCorp 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax District Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax School Corporation',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '02D2B7EA-6B87-4BB0-9460-F118F9E117B9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.TaxCity 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax District Information',
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoCity',
   CodeType = NULL
WHERE 
   ID = 'CA59C274-0683-457F-B61D-C43FDE654115' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.TaxLibraryDistrict 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax District Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2377484F-3D85-4F16-8224-82C311CE01BD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.TaxSpecialDistrict 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax District Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F1392682-2C85-4B24-A249-A59723AD5CA4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.CharacteristicsSourceYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Provenance',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3A24AC12-3F4F-4450-994E-AF8276187E78' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.CountyFIPS 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Provenance',
   GeneratedFormSection = 'Category',
   DisplayName = 'County FIPS Code',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = 'BA530F9C-8B85-4EF3-98C3-F6C87F238250' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.GeometryRetrievedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Provenance',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5E3C5706-AB01-472D-BBE1-1F13877C768C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.SourceLoadDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Provenance',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6A5BB574-7A69-4BD5-9BA0-612C44C870F2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.GeometrySourceRegistryID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0930B07A-50F5-4391-9DBD-388FC715C45F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.GeometrySourceRegistry 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F6F9C443-68A0-4103-8421-4CD436E28B2D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '900E70FE-32CF-4FD7-882B-00A5E07A7E02' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcels.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D44DD571-6C66-4C89-9961-B0411438B903' AND AutoUpdateCategory = 1;

/* Set SupportsGeoCoding = true for Parcels */

            UPDATE [${flyway:defaultSchema}].[Entity]
            SET [SupportsGeoCoding] = 1
            WHERE [ID] = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND [AutoUpdateSupportsGeoCoding] = 1;

/* Set entity icon to fa fa-map */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-map', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('8f90e904-7701-4dcb-bf1f-cf54e472b8f4', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', 'FieldCategoryInfo', '{"Parcel Identification":{"icon":"fa fa-barcode","description":"Statewide and local parcel identifiers for referencing and cross-referencing records"},"Property Location":{"icon":"fa fa-map-marker-alt","description":"Geographic location data including address, coordinates, boundaries, and mapping information"},"Ownership Information":{"icon":"fa fa-user-tie","description":"Owner of record information as maintained in the assessment records"},"Property Characteristics":{"icon":"fa fa-home","description":"Physical and classification attributes of the parcel including acreage, zoning, and property class"},"Tax District Information":{"icon":"fa fa-file-alt","description":"Overlapping taxing units including township, school, city, library, and special districts"},"Data Provenance":{"icon":"fa fa-history","description":"Source and currency information tracking when characteristics and geometry were last updated"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and technical reference fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('3d429de4-cbfa-47e3-82cf-0daab4c08575', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', 'FieldCategoryIcons', '{"Parcel Identification":"fa fa-barcode","Property Location":"fa fa-map-marker-alt","Ownership Information":"fa fa-user-tie","Property Characteristics":"fa fa-home","Tax District Information":"fa fa-file-alt","Data Provenance":"fa fa-history","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Index for Foreign Keys for Parcel */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcels
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key GeometrySourceRegistryID in table Parcel
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_Parcel_GeometrySourceRegistryID' 
    AND object_id = OBJECT_ID('[indiana_tax].[Parcel]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_Parcel_GeometrySourceRegistryID ON [indiana_tax].[Parcel] ([GeometrySourceRegistryID]);

/* Base View SQL for Parcels */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcels
-- Item: vwParcels
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Parcels
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  Parcel
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwParcels]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwParcels];
GO

CREATE VIEW [indiana_tax].[vwParcels]
AS
SELECT
    p.*,
    indianataxSourceRegistry_GeometrySourceRegistryID.[Name] AS [GeometrySourceRegistry],
    [p].[Latitude] AS [${flyway:defaultSchema}_Latitude],
    [p].[Longitude] AS [${flyway:defaultSchema}_Longitude]
FROM
    [indiana_tax].[Parcel] AS p
LEFT OUTER JOIN
    [indiana_tax].[SourceRegistry] AS indianataxSourceRegistry_GeometrySourceRegistryID
  ON
    [p].[GeometrySourceRegistryID] = indianataxSourceRegistry_GeometrySourceRegistryID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwParcels] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Parcels */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcels
-- Item: Permissions for vwParcels
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwParcels] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Parcels */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcels
-- Item: spCreateParcel
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR Parcel
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateParcel]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateParcel];
GO

CREATE PROCEDURE [indiana_tax].[spCreateParcel]
    @ID uniqueidentifier = NULL,
    @CountyNumber smallint,
    @ParcelNumber nvarchar(30),
    @GISParcelNumber_Clear bit = 0,
    @GISParcelNumber nvarchar(30) = NULL,
    @Address_Clear bit = 0,
    @Address nvarchar(300) = NULL,
    @OwnerName_Clear bit = 0,
    @OwnerName nvarchar(300) = NULL,
    @Acreage_Clear bit = 0,
    @Acreage decimal(12, 4) = NULL,
    @Zoning_Clear bit = 0,
    @Zoning nvarchar(50) = NULL,
    @PropertyClassCode_Clear bit = 0,
    @PropertyClassCode nvarchar(10) = NULL,
    @CharacteristicsSourceYear_Clear bit = 0,
    @CharacteristicsSourceYear smallint = NULL,
    @Latitude_Clear bit = 0,
    @Latitude float(53) = NULL,
    @Longitude_Clear bit = 0,
    @Longitude float(53) = NULL,
    @CountyFIPS_Clear bit = 0,
    @CountyFIPS nvarchar(10) = NULL,
    @BoundaryGeoJSON_Clear bit = 0,
    @BoundaryGeoJSON nvarchar(MAX) = NULL,
    @GeometryRetrievedAt_Clear bit = 0,
    @GeometryRetrievedAt datetimeoffset = NULL,
    @TaxDistrictCode_Clear bit = 0,
    @TaxDistrictCode nvarchar(200) = NULL,
    @TaxTownship_Clear bit = 0,
    @TaxTownship nvarchar(50) = NULL,
    @TaxSchoolCorp_Clear bit = 0,
    @TaxSchoolCorp nvarchar(100) = NULL,
    @TaxLibraryDistrict_Clear bit = 0,
    @TaxLibraryDistrict nvarchar(50) = NULL,
    @TaxSpecialDistrict_Clear bit = 0,
    @TaxSpecialDistrict nvarchar(360) = NULL,
    @TaxCity_Clear bit = 0,
    @TaxCity nvarchar(70) = NULL,
    @ShapeAreaDecimalDegrees_Clear bit = 0,
    @ShapeAreaDecimalDegrees float(53) = NULL,
    @SourceLoadDate_Clear bit = 0,
    @SourceLoadDate date = NULL,
    @GeometrySourceRegistryID_Clear bit = 0,
    @GeometrySourceRegistryID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[Parcel]
            (
                [ID],
                [CountyNumber],
                [ParcelNumber],
                [GISParcelNumber],
                [Address],
                [OwnerName],
                [Acreage],
                [Zoning],
                [PropertyClassCode],
                [CharacteristicsSourceYear],
                [Latitude],
                [Longitude],
                [CountyFIPS],
                [BoundaryGeoJSON],
                [GeometryRetrievedAt],
                [TaxDistrictCode],
                [TaxTownship],
                [TaxSchoolCorp],
                [TaxLibraryDistrict],
                [TaxSpecialDistrict],
                [TaxCity],
                [ShapeAreaDecimalDegrees],
                [SourceLoadDate],
                [GeometrySourceRegistryID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @CountyNumber,
                @ParcelNumber,
                CASE WHEN @GISParcelNumber_Clear = 1 THEN NULL ELSE ISNULL(@GISParcelNumber, NULL) END,
                CASE WHEN @Address_Clear = 1 THEN NULL ELSE ISNULL(@Address, NULL) END,
                CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, NULL) END,
                CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, NULL) END,
                CASE WHEN @Zoning_Clear = 1 THEN NULL ELSE ISNULL(@Zoning, NULL) END,
                CASE WHEN @PropertyClassCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClassCode, NULL) END,
                CASE WHEN @CharacteristicsSourceYear_Clear = 1 THEN NULL ELSE ISNULL(@CharacteristicsSourceYear, NULL) END,
                CASE WHEN @Latitude_Clear = 1 THEN NULL ELSE ISNULL(@Latitude, NULL) END,
                CASE WHEN @Longitude_Clear = 1 THEN NULL ELSE ISNULL(@Longitude, NULL) END,
                CASE WHEN @CountyFIPS_Clear = 1 THEN NULL ELSE ISNULL(@CountyFIPS, NULL) END,
                CASE WHEN @BoundaryGeoJSON_Clear = 1 THEN NULL ELSE ISNULL(@BoundaryGeoJSON, NULL) END,
                CASE WHEN @GeometryRetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@GeometryRetrievedAt, NULL) END,
                CASE WHEN @TaxDistrictCode_Clear = 1 THEN NULL ELSE ISNULL(@TaxDistrictCode, NULL) END,
                CASE WHEN @TaxTownship_Clear = 1 THEN NULL ELSE ISNULL(@TaxTownship, NULL) END,
                CASE WHEN @TaxSchoolCorp_Clear = 1 THEN NULL ELSE ISNULL(@TaxSchoolCorp, NULL) END,
                CASE WHEN @TaxLibraryDistrict_Clear = 1 THEN NULL ELSE ISNULL(@TaxLibraryDistrict, NULL) END,
                CASE WHEN @TaxSpecialDistrict_Clear = 1 THEN NULL ELSE ISNULL(@TaxSpecialDistrict, NULL) END,
                CASE WHEN @TaxCity_Clear = 1 THEN NULL ELSE ISNULL(@TaxCity, NULL) END,
                CASE WHEN @ShapeAreaDecimalDegrees_Clear = 1 THEN NULL ELSE ISNULL(@ShapeAreaDecimalDegrees, NULL) END,
                CASE WHEN @SourceLoadDate_Clear = 1 THEN NULL ELSE ISNULL(@SourceLoadDate, NULL) END,
                CASE WHEN @GeometrySourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@GeometrySourceRegistryID, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[Parcel]
            (
                [CountyNumber],
                [ParcelNumber],
                [GISParcelNumber],
                [Address],
                [OwnerName],
                [Acreage],
                [Zoning],
                [PropertyClassCode],
                [CharacteristicsSourceYear],
                [Latitude],
                [Longitude],
                [CountyFIPS],
                [BoundaryGeoJSON],
                [GeometryRetrievedAt],
                [TaxDistrictCode],
                [TaxTownship],
                [TaxSchoolCorp],
                [TaxLibraryDistrict],
                [TaxSpecialDistrict],
                [TaxCity],
                [ShapeAreaDecimalDegrees],
                [SourceLoadDate],
                [GeometrySourceRegistryID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @CountyNumber,
                @ParcelNumber,
                CASE WHEN @GISParcelNumber_Clear = 1 THEN NULL ELSE ISNULL(@GISParcelNumber, NULL) END,
                CASE WHEN @Address_Clear = 1 THEN NULL ELSE ISNULL(@Address, NULL) END,
                CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, NULL) END,
                CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, NULL) END,
                CASE WHEN @Zoning_Clear = 1 THEN NULL ELSE ISNULL(@Zoning, NULL) END,
                CASE WHEN @PropertyClassCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClassCode, NULL) END,
                CASE WHEN @CharacteristicsSourceYear_Clear = 1 THEN NULL ELSE ISNULL(@CharacteristicsSourceYear, NULL) END,
                CASE WHEN @Latitude_Clear = 1 THEN NULL ELSE ISNULL(@Latitude, NULL) END,
                CASE WHEN @Longitude_Clear = 1 THEN NULL ELSE ISNULL(@Longitude, NULL) END,
                CASE WHEN @CountyFIPS_Clear = 1 THEN NULL ELSE ISNULL(@CountyFIPS, NULL) END,
                CASE WHEN @BoundaryGeoJSON_Clear = 1 THEN NULL ELSE ISNULL(@BoundaryGeoJSON, NULL) END,
                CASE WHEN @GeometryRetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@GeometryRetrievedAt, NULL) END,
                CASE WHEN @TaxDistrictCode_Clear = 1 THEN NULL ELSE ISNULL(@TaxDistrictCode, NULL) END,
                CASE WHEN @TaxTownship_Clear = 1 THEN NULL ELSE ISNULL(@TaxTownship, NULL) END,
                CASE WHEN @TaxSchoolCorp_Clear = 1 THEN NULL ELSE ISNULL(@TaxSchoolCorp, NULL) END,
                CASE WHEN @TaxLibraryDistrict_Clear = 1 THEN NULL ELSE ISNULL(@TaxLibraryDistrict, NULL) END,
                CASE WHEN @TaxSpecialDistrict_Clear = 1 THEN NULL ELSE ISNULL(@TaxSpecialDistrict, NULL) END,
                CASE WHEN @TaxCity_Clear = 1 THEN NULL ELSE ISNULL(@TaxCity, NULL) END,
                CASE WHEN @ShapeAreaDecimalDegrees_Clear = 1 THEN NULL ELSE ISNULL(@ShapeAreaDecimalDegrees, NULL) END,
                CASE WHEN @SourceLoadDate_Clear = 1 THEN NULL ELSE ISNULL(@SourceLoadDate, NULL) END,
                CASE WHEN @GeometrySourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@GeometrySourceRegistryID, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwParcels] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateParcel] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Parcels */

GRANT EXECUTE ON [indiana_tax].[spCreateParcel] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Parcels */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcels
-- Item: spUpdateParcel
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR Parcel
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateParcel]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateParcel];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateParcel]
    @ID uniqueidentifier,
    @CountyNumber smallint = NULL,
    @ParcelNumber nvarchar(30) = NULL,
    @GISParcelNumber_Clear bit = 0,
    @GISParcelNumber nvarchar(30) = NULL,
    @Address_Clear bit = 0,
    @Address nvarchar(300) = NULL,
    @OwnerName_Clear bit = 0,
    @OwnerName nvarchar(300) = NULL,
    @Acreage_Clear bit = 0,
    @Acreage decimal(12, 4) = NULL,
    @Zoning_Clear bit = 0,
    @Zoning nvarchar(50) = NULL,
    @PropertyClassCode_Clear bit = 0,
    @PropertyClassCode nvarchar(10) = NULL,
    @CharacteristicsSourceYear_Clear bit = 0,
    @CharacteristicsSourceYear smallint = NULL,
    @Latitude_Clear bit = 0,
    @Latitude float(53) = NULL,
    @Longitude_Clear bit = 0,
    @Longitude float(53) = NULL,
    @CountyFIPS_Clear bit = 0,
    @CountyFIPS nvarchar(10) = NULL,
    @BoundaryGeoJSON_Clear bit = 0,
    @BoundaryGeoJSON nvarchar(MAX) = NULL,
    @GeometryRetrievedAt_Clear bit = 0,
    @GeometryRetrievedAt datetimeoffset = NULL,
    @TaxDistrictCode_Clear bit = 0,
    @TaxDistrictCode nvarchar(200) = NULL,
    @TaxTownship_Clear bit = 0,
    @TaxTownship nvarchar(50) = NULL,
    @TaxSchoolCorp_Clear bit = 0,
    @TaxSchoolCorp nvarchar(100) = NULL,
    @TaxLibraryDistrict_Clear bit = 0,
    @TaxLibraryDistrict nvarchar(50) = NULL,
    @TaxSpecialDistrict_Clear bit = 0,
    @TaxSpecialDistrict nvarchar(360) = NULL,
    @TaxCity_Clear bit = 0,
    @TaxCity nvarchar(70) = NULL,
    @ShapeAreaDecimalDegrees_Clear bit = 0,
    @ShapeAreaDecimalDegrees float(53) = NULL,
    @SourceLoadDate_Clear bit = 0,
    @SourceLoadDate date = NULL,
    @GeometrySourceRegistryID_Clear bit = 0,
    @GeometrySourceRegistryID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[Parcel]
    SET
        [CountyNumber] = ISNULL(@CountyNumber, [CountyNumber]),
        [ParcelNumber] = ISNULL(@ParcelNumber, [ParcelNumber]),
        [GISParcelNumber] = CASE WHEN @GISParcelNumber_Clear = 1 THEN NULL ELSE ISNULL(@GISParcelNumber, [GISParcelNumber]) END,
        [Address] = CASE WHEN @Address_Clear = 1 THEN NULL ELSE ISNULL(@Address, [Address]) END,
        [OwnerName] = CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, [OwnerName]) END,
        [Acreage] = CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, [Acreage]) END,
        [Zoning] = CASE WHEN @Zoning_Clear = 1 THEN NULL ELSE ISNULL(@Zoning, [Zoning]) END,
        [PropertyClassCode] = CASE WHEN @PropertyClassCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClassCode, [PropertyClassCode]) END,
        [CharacteristicsSourceYear] = CASE WHEN @CharacteristicsSourceYear_Clear = 1 THEN NULL ELSE ISNULL(@CharacteristicsSourceYear, [CharacteristicsSourceYear]) END,
        [Latitude] = CASE WHEN @Latitude_Clear = 1 THEN NULL ELSE ISNULL(@Latitude, [Latitude]) END,
        [Longitude] = CASE WHEN @Longitude_Clear = 1 THEN NULL ELSE ISNULL(@Longitude, [Longitude]) END,
        [CountyFIPS] = CASE WHEN @CountyFIPS_Clear = 1 THEN NULL ELSE ISNULL(@CountyFIPS, [CountyFIPS]) END,
        [BoundaryGeoJSON] = CASE WHEN @BoundaryGeoJSON_Clear = 1 THEN NULL ELSE ISNULL(@BoundaryGeoJSON, [BoundaryGeoJSON]) END,
        [GeometryRetrievedAt] = CASE WHEN @GeometryRetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@GeometryRetrievedAt, [GeometryRetrievedAt]) END,
        [TaxDistrictCode] = CASE WHEN @TaxDistrictCode_Clear = 1 THEN NULL ELSE ISNULL(@TaxDistrictCode, [TaxDistrictCode]) END,
        [TaxTownship] = CASE WHEN @TaxTownship_Clear = 1 THEN NULL ELSE ISNULL(@TaxTownship, [TaxTownship]) END,
        [TaxSchoolCorp] = CASE WHEN @TaxSchoolCorp_Clear = 1 THEN NULL ELSE ISNULL(@TaxSchoolCorp, [TaxSchoolCorp]) END,
        [TaxLibraryDistrict] = CASE WHEN @TaxLibraryDistrict_Clear = 1 THEN NULL ELSE ISNULL(@TaxLibraryDistrict, [TaxLibraryDistrict]) END,
        [TaxSpecialDistrict] = CASE WHEN @TaxSpecialDistrict_Clear = 1 THEN NULL ELSE ISNULL(@TaxSpecialDistrict, [TaxSpecialDistrict]) END,
        [TaxCity] = CASE WHEN @TaxCity_Clear = 1 THEN NULL ELSE ISNULL(@TaxCity, [TaxCity]) END,
        [ShapeAreaDecimalDegrees] = CASE WHEN @ShapeAreaDecimalDegrees_Clear = 1 THEN NULL ELSE ISNULL(@ShapeAreaDecimalDegrees, [ShapeAreaDecimalDegrees]) END,
        [SourceLoadDate] = CASE WHEN @SourceLoadDate_Clear = 1 THEN NULL ELSE ISNULL(@SourceLoadDate, [SourceLoadDate]) END,
        [GeometrySourceRegistryID] = CASE WHEN @GeometrySourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@GeometrySourceRegistryID, [GeometrySourceRegistryID]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwParcels] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwParcels]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateParcel] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the Parcel table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateParcel]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateParcel];
GO
CREATE TRIGGER [indiana_tax].trgUpdateParcel
ON [indiana_tax].[Parcel]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[Parcel]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[Parcel] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Parcels */

GRANT EXECUTE ON [indiana_tax].[spUpdateParcel] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Parcels */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcels
-- Item: spDeleteParcel
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR Parcel
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteParcel]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteParcel];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteParcel]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[Parcel]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteParcel] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Parcels */

GRANT EXECUTE ON [indiana_tax].[spDeleteParcel] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7449c28b-a241-4a1d-94f9-d93ba13e099b' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = '${flyway:defaultSchema}_Latitude')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7449c28b-a241-4a1d-94f9-d93ba13e099b',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100055,
            '${flyway:defaultSchema}_Latitude',
            'Mj Latitude',
            NULL,
            'float',
            8,
            53,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f140a3ab-c4f7-4b92-a917-fe52cb70b214' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = '${flyway:defaultSchema}_Longitude')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f140a3ab-c4f7-4b92-a917-fe52cb70b214',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100056,
            '${flyway:defaultSchema}_Longitude',
            'Mj Longitude',
            NULL,
            'float',
            8,
            53,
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

/* Set ExtendedType=GeoLatitude on virtual geo fields */
UPDATE [${flyway:defaultSchema}].[EntityField] SET [ExtendedType] = 'GeoLatitude' WHERE [Name] = '${flyway:defaultSchema}_Latitude' AND [ExtendedType] IS NULL AND [EntityID] IN ('D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB');

/* Set ExtendedType=GeoLongitude on virtual geo fields */
UPDATE [${flyway:defaultSchema}].[EntityField] SET [ExtendedType] = 'GeoLongitude' WHERE [Name] = '${flyway:defaultSchema}_Longitude' AND [ExtendedType] IS NULL AND [EntityID] IN ('D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB');

