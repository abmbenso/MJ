/* SQL generated to create new entity Appeal Triages */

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
         '3502c03c-c795-4e52-bdd1-141b41a726df',
         'Appeal Triages',
         NULL,
         'One row per current appeal recommendation that could be evaluated: the graded strength of support, the separate weight against, two likelihood figures, the tax at issue and the expected savings, and a triage rank. A layer over the recommendation: it never changes the verdict, the floor or the ask. Practitioner only. Rebuilt whole by Indiana_Tax_Expert/scripts/build-appeal-triage.js; rule owner mj-indiana-tax packages/core/src/recommend/triage-rules.ts.',
         NULL,
         'AppealTriage',
         'vwAppealTriages',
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

/* SQL generated to add new entity Appeal Triages to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '3502c03c-c795-4e52-bdd1-141b41a726df', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Triages for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('3502c03c-c795-4e52-bdd1-141b41a726df', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Triages for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('3502c03c-c795-4e52-bdd1-141b41a726df', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Triages for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('3502c03c-c795-4e52-bdd1-141b41a726df', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity Appeal Triage Lines */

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
         '97bf1bd2-6432-4374-9596-9306c3f4045c',
         'Appeal Triage Lines',
         NULL,
         'The line items behind an AppealTriage row: one Support line per ground that grades above 0, one Against line per contrary item. StrengthScore is the sum of the Support grades; AgainstScore is the sum of the Against grades.',
         NULL,
         'AppealTriageLine',
         'vwAppealTriageLines',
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

/* SQL generated to add new entity Appeal Triage Lines to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '97bf1bd2-6432-4374-9596-9306c3f4045c', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Triage Lines for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('97bf1bd2-6432-4374-9596-9306c3f4045c', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Triage Lines for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('97bf1bd2-6432-4374-9596-9306c3f4045c', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Triage Lines for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('97bf1bd2-6432-4374-9596-9306c3f4045c', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealTriage */
ALTER TABLE [indiana_tax].[AppealTriage] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealTriage */
UPDATE [indiana_tax].[AppealTriage] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealTriage */
ALTER TABLE [indiana_tax].[AppealTriage] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealTriage */
ALTER TABLE [indiana_tax].[AppealTriage] ADD CONSTRAINT [DF_indiana_tax_AppealTriage___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealTriage */
ALTER TABLE [indiana_tax].[AppealTriage] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealTriage */
UPDATE [indiana_tax].[AppealTriage] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealTriage */
ALTER TABLE [indiana_tax].[AppealTriage] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealTriage */
ALTER TABLE [indiana_tax].[AppealTriage] ADD CONSTRAINT [DF_indiana_tax_AppealTriage___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealTriageLine */
ALTER TABLE [indiana_tax].[AppealTriageLine] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealTriageLine */
UPDATE [indiana_tax].[AppealTriageLine] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealTriageLine */
ALTER TABLE [indiana_tax].[AppealTriageLine] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealTriageLine */
ALTER TABLE [indiana_tax].[AppealTriageLine] ADD CONSTRAINT [DF_indiana_tax_AppealTriageLine___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealTriageLine */
ALTER TABLE [indiana_tax].[AppealTriageLine] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealTriageLine */
UPDATE [indiana_tax].[AppealTriageLine] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealTriageLine */
ALTER TABLE [indiana_tax].[AppealTriageLine] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealTriageLine */
ALTER TABLE [indiana_tax].[AppealTriageLine] ADD CONSTRAINT [DF_indiana_tax_AppealTriageLine___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 38 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0a7c9b0e-227c-4f24-a14a-a7489030cf66' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0a7c9b0e-227c-4f24-a14a-a7489030cf66',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100001,
            'ID',
            'ID',
            'Primary key.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f25d05f1-089f-4b0f-b748-1255bd0f8db0' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'AppealRecommendationID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f25d05f1-089f-4b0f-b748-1255bd0f8db0',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100002,
            'AppealRecommendationID',
            'Appeal Recommendation ID',
            'The recommendation this triage row grades. One triage row per recommendation; deleted with it.',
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
            '39DD9AEC-F3C1-425C-85EA-3261C47173D2',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f89619a6-dcbd-43da-b288-518832c4c8b7' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'TriageVersion')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f89619a6-dcbd-43da-b288-518832c4c8b7',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100003,
            'TriageVersion',
            'Triage Version',
            'The triage rule version (TRIAGE_RULES.version) the row was computed under. It moves on any change to the triage rules.',
            'nvarchar',
            80,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f6e4a24d-fa1e-4a4e-9854-f5fad7a740d5' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'CalibrationFittedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f6e4a24d-fa1e-4a4e-9854-f5fad7a740d5',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100004,
            'CalibrationFittedAt',
            'Calibration Fitted At',
            'When the likelihood calibration used for this row was fitted (the fittedAt of docs/analysis/appeal-triage-calibration-<version>.json).',
            'datetime2',
            8,
            27,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5ce5b789-6d44-42c9-90c1-8312574e2f06' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'StrengthScore')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5ce5b789-6d44-42c9-90c1-8312574e2f06',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100005,
            'StrengthScore',
            'Strength Score',
            'Strength of support: the sum of the grades of every ground (its Support lines). Contrary evidence never lowers it.',
            'tinyint',
            1,
            3,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a354f81e-ad90-420d-9392-06fa333cac80' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'StrengthMax')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a354f81e-ad90-420d-9392-06fa333cac80',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100006,
            'StrengthMax',
            'Strength Max',
            'The highest StrengthScore the rule version allows (36 under triage-v1-2026-10-02).',
            'tinyint',
            1,
            3,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '098f21d3-d855-4a62-aaa5-5456aea3af99' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'TestedStrength')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '098f21d3-d855-4a62-aaa5-5456aea3af99',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100007,
            'TestedStrength',
            'Tested Strength',
            'The sum of the grades of the back-tested grounds only (Support lines with Tested = 1). The only strength figure the likelihood reads.',
            'tinyint',
            1,
            3,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '97239a69-93ed-41b0-a748-21032d7ced10' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'AgainstScore')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '97239a69-93ed-41b0-a748-21032d7ced10',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100008,
            'AgainstScore',
            'Against Score',
            'Weight against: the sum of the weights of the contrary items (its Against lines). A separate line item; it does not change StrengthScore.',
            'tinyint',
            1,
            3,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '50aeadb3-46d4-4423-a5db-549f0ef0a7de' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'AgainstLevel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '50aeadb3-46d4-4423-a5db-549f0ef0a7de',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100009,
            'AgainstLevel',
            'Against Level',
            'AgainstScore as a level: none (0), light (1-2), moderate (3-4), heavy (5 or more).',
            'nvarchar',
            20,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2b7ef2ed-feca-4a48-b10d-6a149241ce5b' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'BoardSimilarCount')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2b7ef2ed-feca-4a48-b10d-6a149241ce5b',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100010,
            'BoardSimilarCount',
            'Board Similar Count',
            'How many of the board decisions behind signal S7 resemble the subject (size within half to twice the subject''s, effective year within 15 years, both years on record). Fewer than 3 caps the board ground at grade 2. NULL when S7 had no decision pool.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c97bd90e-9299-4ff0-8d77-abf6f3eaac59' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'LikelihoodSoFar')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c97bd90e-9299-4ff0-8d77-abf6f3eaac59',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100011,
            'LikelihoodSoFar',
            'Likelihood So Far',
            'The lower likelihood of a reduction: the fitted share of ALL subjects on the county''s list of appeals for the calibration year, with this tested strength and weight against, that have a reduction so far. Appeals still undecided count as not reduced. Conditional on appealing.',
            'decimal',
            5,
            5,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'edde02d7-d790-426d-ab80-7dbd29a306e0' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'LikelihoodDecided')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'edde02d7-d790-426d-ab80-7dbd29a306e0',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100012,
            'LikelihoodDecided',
            'Likelihood Decided',
            'The upper likelihood of a reduction: the fitted share of DECIDED appeals with this tested strength and weight against that were reduced. Undecided appeals are left out. Conditional on appealing. The triage rank uses this figure.',
            'decimal',
            5,
            5,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '784810c4-fc1e-4da1-8c45-bfb2b7834ce4' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'IssueValue')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '784810c4-fc1e-4da1-8c45-bfb2b7834ce4',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100013,
            'IssueValue',
            'Issue Value',
            'The value the tax at issue is measured to: the recommendation''s ask, or, where an own sale removed the ask, the ask the rule would have set from the supporting indications (IssueBasis says which). NULL when there is no supporting indication.',
            'decimal',
            9,
            18,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '886a6a37-ed20-493a-bf6d-526131e1613b' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'IssueBasis')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '886a6a37-ed20-493a-bf6d-526131e1613b',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100014,
            'IssueBasis',
            'Issue Basis',
            'ask = the recommendation''s AskValue; ask-before-own-sale = the ask before the own-sale cap removed it.',
            'nvarchar',
            48,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6c1745c9-3ade-4dd6-b158-a1439f0b98c1' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'TaxAtIssue')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6c1745c9-3ade-4dd6-b158-a1439f0b98c1',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100015,
            'TaxAtIssue',
            'Tax At Issue',
            '(CurrentAV - IssueValue) x EffectiveTaxRate of the recommendation: one year of tax. NULL without an issue value or a tax rate.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7d9369e7-d2ea-4fb0-9a4f-9ca602b15c3c' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'AchievedShare')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7d9369e7-d2ea-4fb0-9a4f-9ca602b15c3c',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100016,
            'AchievedShare',
            'Achieved Share',
            'The share of the cut at the ask that decided reductions actually achieved, for an ask of this depth: the calibration file''s achievedShare.byDepth median for the band of (CurrentAV - IssueValue) / CurrentAV, capped at 1. NULL without an issue value.',
            'decimal',
            5,
            6,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '30181678-d3ee-4908-a07c-1588c942d9ae' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'ExpectedSavingsLow')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '30181678-d3ee-4908-a07c-1588c942d9ae',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100017,
            'ExpectedSavingsLow',
            'Expected Savings Low',
            'TaxAtIssue x AchievedShare x LikelihoodSoFar.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e25ef251-ba3f-452b-9842-af8ec3762097' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'ExpectedSavingsBase')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e25ef251-ba3f-452b-9842-af8ec3762097',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100018,
            'ExpectedSavingsBase',
            'Expected Savings Base',
            'TaxAtIssue x AchievedShare x LikelihoodDecided. The triage rank orders by this figure.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bf6da72b-7da3-4ffb-aeda-3f7412cb74c3' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'TriageRank')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bf6da72b-7da3-4ffb-aeda-3f7412cb74c3',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100019,
            'TriageRank',
            'Triage Rank',
            '1 = the highest ExpectedSavingsBase among the year''s current recommendations. NULL when ExpectedSavingsBase is NULL.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1e3f153f-c7a3-46d2-9cfd-7c99218013fb' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'GeneratedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1e3f153f-c7a3-46d2-9cfd-7c99218013fb',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100020,
            'GeneratedAt',
            'Generated At',
            'When build-appeal-triage.js wrote the row.',
            'datetime2',
            8,
            27,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd6c3878b-2ac0-4029-9c3d-c7c5bc2c4ca1' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'WorkableRank')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd6c3878b-2ac0-4029-9c3d-c7c5bc2c4ca1',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100021,
            'WorkableRank',
            'Workable Rank',
            '1 = the highest ExpectedSavingsBase among the year''s current recommendations that can be worked (NotWorkableReason IS NULL). NULL when the subject is not workable or has no expected savings.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '473d5cfb-842e-4c0c-8e74-dad7f8557816' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = 'NotWorkableReason')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '473d5cfb-842e-4c0c-8e74-dad7f8557816',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100022,
            'NotWorkableReason',
            'Not Workable Reason',
            'Why the subject cannot be worked whatever its strength: exempt (an exemption on record) or already-appealed (an appeal already on file for the year, from the board record). NULL = workable. Representation by another firm is not a reason.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '223980cd-53c9-47d6-ab8d-893dfb748554' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '223980cd-53c9-47d6-ab8d-893dfb748554',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100023,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1f29282a-ccb1-4fda-9bc4-664427afbf86' OR (EntityID = '3502C03C-C795-4E52-BDD1-141B41A726DF' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1f29282a-ccb1-4fda-9bc4-664427afbf86',
            '3502C03C-C795-4E52-BDD1-141B41A726DF', -- Entity: Appeal Triages
            100024,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c591680b-13ac-4d37-8aeb-a188169bcf23' OR (EntityID = '97BF1BD2-6432-4374-9596-9306C3F4045C' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c591680b-13ac-4d37-8aeb-a188169bcf23',
            '97BF1BD2-6432-4374-9596-9306C3F4045C', -- Entity: Appeal Triage Lines
            100001,
            'ID',
            'ID',
            'Primary key.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c6f3b3c5-de5f-4168-8b14-9c7c21948c14' OR (EntityID = '97BF1BD2-6432-4374-9596-9306C3F4045C' AND Name = 'AppealTriageID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c6f3b3c5-de5f-4168-8b14-9c7c21948c14',
            '97BF1BD2-6432-4374-9596-9306C3F4045C', -- Entity: Appeal Triage Lines
            100002,
            'AppealTriageID',
            'Appeal Triage ID',
            'The triage row this line belongs to; deleted with it.',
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
            '3502C03C-C795-4E52-BDD1-141B41A726DF',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bf84637e-b717-4a6c-9943-e7c79806319f' OR (EntityID = '97BF1BD2-6432-4374-9596-9306C3F4045C' AND Name = 'Side')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bf84637e-b717-4a6c-9943-e7c79806319f',
            '97BF1BD2-6432-4374-9596-9306C3F4045C', -- Entity: Appeal Triage Lines
            100003,
            'Side',
            'Side',
            'Support = evidence for a lower value (a ground); Against = contrary evidence (a counterweight item).',
            'nvarchar',
            16,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '75a32dca-bf3d-4152-b1b1-b33facbf0d4d' OR (EntityID = '97BF1BD2-6432-4374-9596-9306C3F4045C' AND Name = 'Code')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '75a32dca-bf3d-4152-b1b1-b33facbf0d4d',
            '97BF1BD2-6432-4374-9596-9306C3F4045C', -- Entity: Appeal Triage Lines
            100004,
            'Code',
            'Code',
            'Support: ASSESS, SALES, INCOME, BOARD, THRESHOLD, OWNSALE, OWNBOARD, INCREASE or PEERS. Against: OWN-SALE-AT-OR-ABOVE, NEW-IMPROVEMENT, BOARD-SUSTAINED, ASSESS-ABOVE, SALES-ABOVE or BOARD-ABOVE.',
            'nvarchar',
            48,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c289e0bd-44cc-488e-9eae-35a6c243a2fb' OR (EntityID = '97BF1BD2-6432-4374-9596-9306C3F4045C' AND Name = 'Grade')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c289e0bd-44cc-488e-9eae-35a6c243a2fb',
            '97BF1BD2-6432-4374-9596-9306C3F4045C', -- Entity: Appeal Triage Lines
            100005,
            'Grade',
            'Grade',
            'Support: the ground''s grade, 1 to 5. Against: the item''s weight.',
            'tinyint',
            1,
            3,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1f07f4ee-1e83-48af-add8-d3520f11d722' OR (EntityID = '97BF1BD2-6432-4374-9596-9306C3F4045C' AND Name = 'Tested')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1f07f4ee-1e83-48af-add8-d3520f11d722',
            '97BF1BD2-6432-4374-9596-9306C3F4045C', -- Entity: Appeal Triage Lines
            100006,
            'Tested',
            'Tested',
            '1 when the line feeds the likelihood: a back-tested ground, or any Against line. 0 for a ground the back-test cannot measure (income, class threshold, the increase flag).',
            'bit',
            1,
            1,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9e0d72c2-9969-4187-9a13-ce72309caad1' OR (EntityID = '97BF1BD2-6432-4374-9596-9306C3F4045C' AND Name = 'SourceSignal')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9e0d72c2-9969-4187-9a13-ce72309caad1',
            '97BF1BD2-6432-4374-9596-9306C3F4045C', -- Entity: Appeal Triage Lines
            100007,
            'SourceSignal',
            'Source Signal',
            'The signal (S1-S11) of the recommendation the line was read from.',
            'nvarchar',
            8,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '24e75cb0-b3da-4c1c-9773-dce7683e4fa7' OR (EntityID = '97BF1BD2-6432-4374-9596-9306C3F4045C' AND Name = 'IndicatedValue')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '24e75cb0-b3da-4c1c-9773-dce7683e4fa7',
            '97BF1BD2-6432-4374-9596-9306C3F4045C', -- Entity: Appeal Triage Lines
            100008,
            'IndicatedValue',
            'Indicated Value',
            'The source signal''s indicated value, where the line reads one.',
            'decimal',
            9,
            18,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b6e9a2ca-db0d-498d-8aac-662c53b00e7e' OR (EntityID = '97BF1BD2-6432-4374-9596-9306C3F4045C' AND Name = 'RatioToAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b6e9a2ca-db0d-498d-8aac-662c53b00e7e',
            '97BF1BD2-6432-4374-9596-9306C3F4045C', -- Entity: Appeal Triage Lines
            100009,
            'RatioToAV',
            'Ratio To AV',
            'IndicatedValue over the recommendation''s CurrentAV; stored at most 99999.9999.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'afd133dd-bd14-4ec7-afa3-4e051a156623' OR (EntityID = '97BF1BD2-6432-4374-9596-9306C3F4045C' AND Name = 'ThinSimilarity')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'afd133dd-bd14-4ec7-afa3-4e051a156623',
            '97BF1BD2-6432-4374-9596-9306C3F4045C', -- Entity: Appeal Triage Lines
            100010,
            'ThinSimilarity',
            'Thin Similarity',
            'BOARD lines only: 1 when the grade was capped because fewer than 3 board decisions resemble the subject.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4ab9794a-8647-40d8-bb8a-1dd61dc8373e' OR (EntityID = '97BF1BD2-6432-4374-9596-9306C3F4045C' AND Name = 'BelowBand')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4ab9794a-8647-40d8-bb8a-1dd61dc8373e',
            '97BF1BD2-6432-4374-9596-9306C3F4045C', -- Entity: Appeal Triage Lines
            100011,
            'BelowBand',
            'Below Band',
            'Support lines only: 1 when the grade rests on an indication under half the assessed value, which the verdict, floor and ask do not use.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ac2d24bb-3738-4a03-bf94-12f2695ff255' OR (EntityID = '97BF1BD2-6432-4374-9596-9306C3F4045C' AND Name = 'Note')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ac2d24bb-3738-4a03-bf94-12f2695ff255',
            '97BF1BD2-6432-4374-9596-9306C3F4045C', -- Entity: Appeal Triage Lines
            100012,
            'Note',
            'Note',
            'The line in words: what was read, the grade or weight, and any cap or caveat.',
            'nvarchar',
            800,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '09cc3180-3958-4b28-ba79-059296926340' OR (EntityID = '97BF1BD2-6432-4374-9596-9306C3F4045C' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '09cc3180-3958-4b28-ba79-059296926340',
            '97BF1BD2-6432-4374-9596-9306C3F4045C', -- Entity: Appeal Triage Lines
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f7f64aa3-ae98-42c2-bf7e-3cfbcf04b492' OR (EntityID = '97BF1BD2-6432-4374-9596-9306C3F4045C' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f7f64aa3-ae98-42c2-bf7e-3cfbcf04b492',
            '97BF1BD2-6432-4374-9596-9306C3F4045C', -- Entity: Appeal Triage Lines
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

/* SQL text to insert entity field value with ID c8ebeeff-8991-4ca4-a1fe-8733f051d7e3 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('c8ebeeff-8991-4ca4-a1fe-8733f051d7e3', '50AEADB3-46D4-4423-A5DB-549F0EF0A7DE', 1, 'heavy', 'heavy', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 4b9743cd-d321-400b-a66c-892b03f52007 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('4b9743cd-d321-400b-a66c-892b03f52007', '50AEADB3-46D4-4423-A5DB-549F0EF0A7DE', 2, 'light', 'light', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID b2295c90-cfc3-42fc-9b40-80b712a5458f */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('b2295c90-cfc3-42fc-9b40-80b712a5458f', '50AEADB3-46D4-4423-A5DB-549F0EF0A7DE', 3, 'moderate', 'moderate', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID e4c9608a-da64-4e65-b2ee-236847ae6edb */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('e4c9608a-da64-4e65-b2ee-236847ae6edb', '50AEADB3-46D4-4423-A5DB-549F0EF0A7DE', 4, 'none', 'none', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 50AEADB3-46D4-4423-A5DB-549F0EF0A7DE */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='50AEADB3-46D4-4423-A5DB-549F0EF0A7DE';

/* SQL text to insert entity field value with ID 1544d448-97d1-419d-955f-022412e79136 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('1544d448-97d1-419d-955f-022412e79136', '886A6A37-ED20-493A-BF6D-526131E1613B', 1, 'ask', 'ask', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID a5c291a6-7ab6-446e-872f-0bc72519e50d */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('a5c291a6-7ab6-446e-872f-0bc72519e50d', '886A6A37-ED20-493A-BF6D-526131E1613B', 2, 'ask-before-own-sale', 'ask-before-own-sale', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 886A6A37-ED20-493A-BF6D-526131E1613B */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='886A6A37-ED20-493A-BF6D-526131E1613B';

/* SQL text to insert entity field value with ID 98b5d864-9f9e-49b3-afaf-a6ca5438ce91 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('98b5d864-9f9e-49b3-afaf-a6ca5438ce91', 'BF84637E-B717-4A6C-9943-E7C79806319F', 1, 'Against', 'Against', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID f5f76217-6681-45d5-a346-10e2b17b2b47 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('f5f76217-6681-45d5-a346-10e2b17b2b47', 'BF84637E-B717-4A6C-9943-E7C79806319F', 2, 'Support', 'Support', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID BF84637E-B717-4A6C-9943-E7C79806319F */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='BF84637E-B717-4A6C-9943-E7C79806319F';

/* SQL text to insert entity field value with ID 2c91c5d7-969d-4336-a1c0-75172e75bc45 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('2c91c5d7-969d-4336-a1c0-75172e75bc45', '473D5CFB-842E-4C0C-8E74-DAD7F8557816', 1, 'already-appealed', 'already-appealed', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 68de61a9-aab6-417d-80cf-7487cfc5772d */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('68de61a9-aab6-417d-80cf-7487cfc5772d', '473D5CFB-842E-4C0C-8E74-DAD7F8557816', 2, 'exempt', 'exempt', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 473D5CFB-842E-4C0C-8E74-DAD7F8557816 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='473D5CFB-842E-4C0C-8E74-DAD7F8557816';

/* SQL text to insert entity field value with ID 483a3912-2ca7-4f7e-825d-d6452ae2bcb3 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('483a3912-2ca7-4f7e-825d-d6452ae2bcb3', 'E894CCFB-C162-47E3-9762-3310825BC8F4', 1, 'ask-floor', 'ask-floor', GETUTCDATE(), GETUTCDATE());

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=2 WHERE ID='13810BC2-DA02-42F0-AA75-C4C325610E2C';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=3 WHERE ID='91D760E3-0449-417C-A996-855DCB25D0FF';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=4 WHERE ID='B414D409-D0F2-470F-8CDA-BEB98D0C282D';


/* Create Entity Relationship: Appeal Triages -> Appeal Triage Lines (One To Many via AppealTriageID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '1701d7f9-4353-41e6-a60e-20358f4145dc'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('1701d7f9-4353-41e6-a60e-20358f4145dc', '3502C03C-C795-4E52-BDD1-141B41A726DF', '97BF1BD2-6432-4374-9596-9306C3F4045C', 'AppealTriageID', 'One To Many', 1, 1, 1, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Appeal Recommendations -> Appeal Triages (One To Many via AppealRecommendationID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '355ba392-eb25-44bc-82dc-61cf58902c08'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('355ba392-eb25-44bc-82dc-61cf58902c08', '39DD9AEC-F3C1-425C-85EA-3261C47173D2', '3502C03C-C795-4E52-BDD1-141B41A726DF', 'AppealRecommendationID', 'One To Many', 1, 1, 3, GETUTCDATE(), GETUTCDATE())
   END;

/* SQL text to update virtual entity field UnverifiedCompCount for entity Store Analysis */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=70,
                                    Type='int',
                                    AllowsNull=1,
                                    
                                    Length=4,
                                    Precision=10,
                                    Scale=0
                                  WHERE
                                    ID = '377D324C-20CB-4A76-AB06-CB439830F01E';

/* Index for Foreign Keys for AppealRecommendation */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendations
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table AppealRecommendation
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealRecommendation_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealRecommendation]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealRecommendation_ParcelID ON [indiana_tax].[AppealRecommendation] ([ParcelID]);

-- Index for foreign key PropertyID in table AppealRecommendation
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealRecommendation_PropertyID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealRecommendation]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealRecommendation_PropertyID ON [indiana_tax].[AppealRecommendation] ([PropertyID]);

/* Base View SQL for Appeal Recommendations */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendations
-- Item: vwAppealRecommendations
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Appeal Recommendations
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  AppealRecommendation
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwAppealRecommendations]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwAppealRecommendations];
GO

CREATE VIEW [indiana_tax].[vwAppealRecommendations]
AS
SELECT
    a.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    indianataxProperty_PropertyID.[Name] AS [Property]
FROM
    [indiana_tax].[AppealRecommendation] AS a
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [a].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[Property] AS indianataxProperty_PropertyID
  ON
    [a].[PropertyID] = indianataxProperty_PropertyID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwAppealRecommendations] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Appeal Recommendations */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendations
-- Item: Permissions for vwAppealRecommendations
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwAppealRecommendations] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Appeal Recommendations */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendations
-- Item: spCreateAppealRecommendation
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR AppealRecommendation
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateAppealRecommendation]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateAppealRecommendation];
GO

CREATE PROCEDURE [indiana_tax].[spCreateAppealRecommendation]
    @ID uniqueidentifier = NULL,
    @SubjectKind nvarchar(10),
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @PropertyID_Clear bit = 0,
    @PropertyID uniqueidentifier = NULL,
    @AssessmentYear int,
    @MethodologyVersion nvarchar(40),
    @IsCurrent bit = NULL,
    @CurrentAV_Clear bit = 0,
    @CurrentAV decimal(18, 2) = NULL,
    @PriorAVAsDetermined_Clear bit = 0,
    @PriorAVAsDetermined decimal(18, 2) = NULL,
    @UnitOfComparison_Clear bit = 0,
    @UnitOfComparison nvarchar(10) = NULL,
    @Denominator_Clear bit = 0,
    @Denominator decimal(14, 2) = NULL,
    @DenominatorSource_Clear bit = 0,
    @DenominatorSource nvarchar(20) = NULL,
    @DenominatorIsFallback bit = NULL,
    @ValueSignalCount tinyint,
    @IncreaseFlag bit,
    @FloorSupport bit,
    @PeerOutOfLine bit,
    @OwnSaleContrary bit,
    @Verdict nvarchar(16),
    @NotAvailableReason_Clear bit = 0,
    @NotAvailableReason nvarchar(60) = NULL,
    @ConfidenceTier_Clear bit = 0,
    @ConfidenceTier nvarchar(8) = NULL,
    @FloorValue_Clear bit = 0,
    @FloorValue decimal(18, 2) = NULL,
    @AskValue_Clear bit = 0,
    @AskValue decimal(18, 2) = NULL,
    @AskPolicy nvarchar(16),
    @AskBasis_Clear bit = 0,
    @AskBasis nvarchar(20) = NULL,
    @EstSavingsAtAsk_Clear bit = 0,
    @EstSavingsAtAsk decimal(14, 2) = NULL,
    @EstSavingsAtFloor_Clear bit = 0,
    @EstSavingsAtFloor decimal(14, 2) = NULL,
    @EffectiveTaxRate_Clear bit = 0,
    @EffectiveTaxRate decimal(9, 6) = NULL,
    @GroupingStatus nvarchar(20),
    @GroupingVersion_Clear bit = 0,
    @GroupingVersion datetime2 = NULL,
    @AlreadyAppealed bit,
    @ExistingRep_Clear bit = 0,
    @ExistingRep nvarchar(200) = NULL,
    @Exempt bit,
    @BelowSavingsFloor bit,
    @RunStamp datetime2,
    @GeneratedAt datetime2
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[AppealRecommendation]
            (
                [ID],
                [SubjectKind],
                [ParcelID],
                [PropertyID],
                [AssessmentYear],
                [MethodologyVersion],
                [IsCurrent],
                [CurrentAV],
                [PriorAVAsDetermined],
                [UnitOfComparison],
                [Denominator],
                [DenominatorSource],
                [DenominatorIsFallback],
                [ValueSignalCount],
                [IncreaseFlag],
                [FloorSupport],
                [PeerOutOfLine],
                [OwnSaleContrary],
                [Verdict],
                [NotAvailableReason],
                [ConfidenceTier],
                [FloorValue],
                [AskValue],
                [AskPolicy],
                [AskBasis],
                [EstSavingsAtAsk],
                [EstSavingsAtFloor],
                [EffectiveTaxRate],
                [GroupingStatus],
                [GroupingVersion],
                [AlreadyAppealed],
                [ExistingRep],
                [Exempt],
                [BelowSavingsFloor],
                [RunStamp],
                [GeneratedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @SubjectKind,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @PropertyID_Clear = 1 THEN NULL ELSE ISNULL(@PropertyID, NULL) END,
                @AssessmentYear,
                @MethodologyVersion,
                ISNULL(@IsCurrent, 1),
                CASE WHEN @CurrentAV_Clear = 1 THEN NULL ELSE ISNULL(@CurrentAV, NULL) END,
                CASE WHEN @PriorAVAsDetermined_Clear = 1 THEN NULL ELSE ISNULL(@PriorAVAsDetermined, NULL) END,
                CASE WHEN @UnitOfComparison_Clear = 1 THEN NULL ELSE ISNULL(@UnitOfComparison, NULL) END,
                CASE WHEN @Denominator_Clear = 1 THEN NULL ELSE ISNULL(@Denominator, NULL) END,
                CASE WHEN @DenominatorSource_Clear = 1 THEN NULL ELSE ISNULL(@DenominatorSource, NULL) END,
                ISNULL(@DenominatorIsFallback, 0),
                @ValueSignalCount,
                @IncreaseFlag,
                @FloorSupport,
                @PeerOutOfLine,
                @OwnSaleContrary,
                @Verdict,
                CASE WHEN @NotAvailableReason_Clear = 1 THEN NULL ELSE ISNULL(@NotAvailableReason, NULL) END,
                CASE WHEN @ConfidenceTier_Clear = 1 THEN NULL ELSE ISNULL(@ConfidenceTier, NULL) END,
                CASE WHEN @FloorValue_Clear = 1 THEN NULL ELSE ISNULL(@FloorValue, NULL) END,
                CASE WHEN @AskValue_Clear = 1 THEN NULL ELSE ISNULL(@AskValue, NULL) END,
                @AskPolicy,
                CASE WHEN @AskBasis_Clear = 1 THEN NULL ELSE ISNULL(@AskBasis, NULL) END,
                CASE WHEN @EstSavingsAtAsk_Clear = 1 THEN NULL ELSE ISNULL(@EstSavingsAtAsk, NULL) END,
                CASE WHEN @EstSavingsAtFloor_Clear = 1 THEN NULL ELSE ISNULL(@EstSavingsAtFloor, NULL) END,
                CASE WHEN @EffectiveTaxRate_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveTaxRate, NULL) END,
                @GroupingStatus,
                CASE WHEN @GroupingVersion_Clear = 1 THEN NULL ELSE ISNULL(@GroupingVersion, NULL) END,
                @AlreadyAppealed,
                CASE WHEN @ExistingRep_Clear = 1 THEN NULL ELSE ISNULL(@ExistingRep, NULL) END,
                @Exempt,
                @BelowSavingsFloor,
                @RunStamp,
                @GeneratedAt
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[AppealRecommendation]
            (
                [SubjectKind],
                [ParcelID],
                [PropertyID],
                [AssessmentYear],
                [MethodologyVersion],
                [IsCurrent],
                [CurrentAV],
                [PriorAVAsDetermined],
                [UnitOfComparison],
                [Denominator],
                [DenominatorSource],
                [DenominatorIsFallback],
                [ValueSignalCount],
                [IncreaseFlag],
                [FloorSupport],
                [PeerOutOfLine],
                [OwnSaleContrary],
                [Verdict],
                [NotAvailableReason],
                [ConfidenceTier],
                [FloorValue],
                [AskValue],
                [AskPolicy],
                [AskBasis],
                [EstSavingsAtAsk],
                [EstSavingsAtFloor],
                [EffectiveTaxRate],
                [GroupingStatus],
                [GroupingVersion],
                [AlreadyAppealed],
                [ExistingRep],
                [Exempt],
                [BelowSavingsFloor],
                [RunStamp],
                [GeneratedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @SubjectKind,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @PropertyID_Clear = 1 THEN NULL ELSE ISNULL(@PropertyID, NULL) END,
                @AssessmentYear,
                @MethodologyVersion,
                ISNULL(@IsCurrent, 1),
                CASE WHEN @CurrentAV_Clear = 1 THEN NULL ELSE ISNULL(@CurrentAV, NULL) END,
                CASE WHEN @PriorAVAsDetermined_Clear = 1 THEN NULL ELSE ISNULL(@PriorAVAsDetermined, NULL) END,
                CASE WHEN @UnitOfComparison_Clear = 1 THEN NULL ELSE ISNULL(@UnitOfComparison, NULL) END,
                CASE WHEN @Denominator_Clear = 1 THEN NULL ELSE ISNULL(@Denominator, NULL) END,
                CASE WHEN @DenominatorSource_Clear = 1 THEN NULL ELSE ISNULL(@DenominatorSource, NULL) END,
                ISNULL(@DenominatorIsFallback, 0),
                @ValueSignalCount,
                @IncreaseFlag,
                @FloorSupport,
                @PeerOutOfLine,
                @OwnSaleContrary,
                @Verdict,
                CASE WHEN @NotAvailableReason_Clear = 1 THEN NULL ELSE ISNULL(@NotAvailableReason, NULL) END,
                CASE WHEN @ConfidenceTier_Clear = 1 THEN NULL ELSE ISNULL(@ConfidenceTier, NULL) END,
                CASE WHEN @FloorValue_Clear = 1 THEN NULL ELSE ISNULL(@FloorValue, NULL) END,
                CASE WHEN @AskValue_Clear = 1 THEN NULL ELSE ISNULL(@AskValue, NULL) END,
                @AskPolicy,
                CASE WHEN @AskBasis_Clear = 1 THEN NULL ELSE ISNULL(@AskBasis, NULL) END,
                CASE WHEN @EstSavingsAtAsk_Clear = 1 THEN NULL ELSE ISNULL(@EstSavingsAtAsk, NULL) END,
                CASE WHEN @EstSavingsAtFloor_Clear = 1 THEN NULL ELSE ISNULL(@EstSavingsAtFloor, NULL) END,
                CASE WHEN @EffectiveTaxRate_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveTaxRate, NULL) END,
                @GroupingStatus,
                CASE WHEN @GroupingVersion_Clear = 1 THEN NULL ELSE ISNULL(@GroupingVersion, NULL) END,
                @AlreadyAppealed,
                CASE WHEN @ExistingRep_Clear = 1 THEN NULL ELSE ISNULL(@ExistingRep, NULL) END,
                @Exempt,
                @BelowSavingsFloor,
                @RunStamp,
                @GeneratedAt
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwAppealRecommendations] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateAppealRecommendation] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Appeal Recommendations */

GRANT EXECUTE ON [indiana_tax].[spCreateAppealRecommendation] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Appeal Recommendations */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendations
-- Item: spUpdateAppealRecommendation
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR AppealRecommendation
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateAppealRecommendation]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateAppealRecommendation];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateAppealRecommendation]
    @ID uniqueidentifier,
    @SubjectKind nvarchar(10) = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @PropertyID_Clear bit = 0,
    @PropertyID uniqueidentifier = NULL,
    @AssessmentYear int = NULL,
    @MethodologyVersion nvarchar(40) = NULL,
    @IsCurrent bit = NULL,
    @CurrentAV_Clear bit = 0,
    @CurrentAV decimal(18, 2) = NULL,
    @PriorAVAsDetermined_Clear bit = 0,
    @PriorAVAsDetermined decimal(18, 2) = NULL,
    @UnitOfComparison_Clear bit = 0,
    @UnitOfComparison nvarchar(10) = NULL,
    @Denominator_Clear bit = 0,
    @Denominator decimal(14, 2) = NULL,
    @DenominatorSource_Clear bit = 0,
    @DenominatorSource nvarchar(20) = NULL,
    @DenominatorIsFallback bit = NULL,
    @ValueSignalCount tinyint = NULL,
    @IncreaseFlag bit = NULL,
    @FloorSupport bit = NULL,
    @PeerOutOfLine bit = NULL,
    @OwnSaleContrary bit = NULL,
    @Verdict nvarchar(16) = NULL,
    @NotAvailableReason_Clear bit = 0,
    @NotAvailableReason nvarchar(60) = NULL,
    @ConfidenceTier_Clear bit = 0,
    @ConfidenceTier nvarchar(8) = NULL,
    @FloorValue_Clear bit = 0,
    @FloorValue decimal(18, 2) = NULL,
    @AskValue_Clear bit = 0,
    @AskValue decimal(18, 2) = NULL,
    @AskPolicy nvarchar(16) = NULL,
    @AskBasis_Clear bit = 0,
    @AskBasis nvarchar(20) = NULL,
    @EstSavingsAtAsk_Clear bit = 0,
    @EstSavingsAtAsk decimal(14, 2) = NULL,
    @EstSavingsAtFloor_Clear bit = 0,
    @EstSavingsAtFloor decimal(14, 2) = NULL,
    @EffectiveTaxRate_Clear bit = 0,
    @EffectiveTaxRate decimal(9, 6) = NULL,
    @GroupingStatus nvarchar(20) = NULL,
    @GroupingVersion_Clear bit = 0,
    @GroupingVersion datetime2 = NULL,
    @AlreadyAppealed bit = NULL,
    @ExistingRep_Clear bit = 0,
    @ExistingRep nvarchar(200) = NULL,
    @Exempt bit = NULL,
    @BelowSavingsFloor bit = NULL,
    @RunStamp datetime2 = NULL,
    @GeneratedAt datetime2 = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealRecommendation]
    SET
        [SubjectKind] = ISNULL(@SubjectKind, [SubjectKind]),
        [ParcelID] = CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, [ParcelID]) END,
        [PropertyID] = CASE WHEN @PropertyID_Clear = 1 THEN NULL ELSE ISNULL(@PropertyID, [PropertyID]) END,
        [AssessmentYear] = ISNULL(@AssessmentYear, [AssessmentYear]),
        [MethodologyVersion] = ISNULL(@MethodologyVersion, [MethodologyVersion]),
        [IsCurrent] = ISNULL(@IsCurrent, [IsCurrent]),
        [CurrentAV] = CASE WHEN @CurrentAV_Clear = 1 THEN NULL ELSE ISNULL(@CurrentAV, [CurrentAV]) END,
        [PriorAVAsDetermined] = CASE WHEN @PriorAVAsDetermined_Clear = 1 THEN NULL ELSE ISNULL(@PriorAVAsDetermined, [PriorAVAsDetermined]) END,
        [UnitOfComparison] = CASE WHEN @UnitOfComparison_Clear = 1 THEN NULL ELSE ISNULL(@UnitOfComparison, [UnitOfComparison]) END,
        [Denominator] = CASE WHEN @Denominator_Clear = 1 THEN NULL ELSE ISNULL(@Denominator, [Denominator]) END,
        [DenominatorSource] = CASE WHEN @DenominatorSource_Clear = 1 THEN NULL ELSE ISNULL(@DenominatorSource, [DenominatorSource]) END,
        [DenominatorIsFallback] = ISNULL(@DenominatorIsFallback, [DenominatorIsFallback]),
        [ValueSignalCount] = ISNULL(@ValueSignalCount, [ValueSignalCount]),
        [IncreaseFlag] = ISNULL(@IncreaseFlag, [IncreaseFlag]),
        [FloorSupport] = ISNULL(@FloorSupport, [FloorSupport]),
        [PeerOutOfLine] = ISNULL(@PeerOutOfLine, [PeerOutOfLine]),
        [OwnSaleContrary] = ISNULL(@OwnSaleContrary, [OwnSaleContrary]),
        [Verdict] = ISNULL(@Verdict, [Verdict]),
        [NotAvailableReason] = CASE WHEN @NotAvailableReason_Clear = 1 THEN NULL ELSE ISNULL(@NotAvailableReason, [NotAvailableReason]) END,
        [ConfidenceTier] = CASE WHEN @ConfidenceTier_Clear = 1 THEN NULL ELSE ISNULL(@ConfidenceTier, [ConfidenceTier]) END,
        [FloorValue] = CASE WHEN @FloorValue_Clear = 1 THEN NULL ELSE ISNULL(@FloorValue, [FloorValue]) END,
        [AskValue] = CASE WHEN @AskValue_Clear = 1 THEN NULL ELSE ISNULL(@AskValue, [AskValue]) END,
        [AskPolicy] = ISNULL(@AskPolicy, [AskPolicy]),
        [AskBasis] = CASE WHEN @AskBasis_Clear = 1 THEN NULL ELSE ISNULL(@AskBasis, [AskBasis]) END,
        [EstSavingsAtAsk] = CASE WHEN @EstSavingsAtAsk_Clear = 1 THEN NULL ELSE ISNULL(@EstSavingsAtAsk, [EstSavingsAtAsk]) END,
        [EstSavingsAtFloor] = CASE WHEN @EstSavingsAtFloor_Clear = 1 THEN NULL ELSE ISNULL(@EstSavingsAtFloor, [EstSavingsAtFloor]) END,
        [EffectiveTaxRate] = CASE WHEN @EffectiveTaxRate_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveTaxRate, [EffectiveTaxRate]) END,
        [GroupingStatus] = ISNULL(@GroupingStatus, [GroupingStatus]),
        [GroupingVersion] = CASE WHEN @GroupingVersion_Clear = 1 THEN NULL ELSE ISNULL(@GroupingVersion, [GroupingVersion]) END,
        [AlreadyAppealed] = ISNULL(@AlreadyAppealed, [AlreadyAppealed]),
        [ExistingRep] = CASE WHEN @ExistingRep_Clear = 1 THEN NULL ELSE ISNULL(@ExistingRep, [ExistingRep]) END,
        [Exempt] = ISNULL(@Exempt, [Exempt]),
        [BelowSavingsFloor] = ISNULL(@BelowSavingsFloor, [BelowSavingsFloor]),
        [RunStamp] = ISNULL(@RunStamp, [RunStamp]),
        [GeneratedAt] = ISNULL(@GeneratedAt, [GeneratedAt])
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwAppealRecommendations] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwAppealRecommendations]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealRecommendation] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the AppealRecommendation table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateAppealRecommendation]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateAppealRecommendation];
GO
CREATE TRIGGER [indiana_tax].trgUpdateAppealRecommendation
ON [indiana_tax].[AppealRecommendation]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealRecommendation]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[AppealRecommendation] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Appeal Recommendations */

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealRecommendation] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Appeal Recommendations */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendations
-- Item: spDeleteAppealRecommendation
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR AppealRecommendation
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteAppealRecommendation]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteAppealRecommendation];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteAppealRecommendation]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[AppealRecommendation]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteAppealRecommendation] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Appeal Recommendations */

GRANT EXECUTE ON [indiana_tax].[spDeleteAppealRecommendation] TO [cdp_Developer], [cdp_Integration];

/* Index for Foreign Keys for AppealTriageLine */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Triage Lines
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key AppealTriageID in table AppealTriageLine
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealTriageLine_AppealTriageID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealTriageLine]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealTriageLine_AppealTriageID ON [indiana_tax].[AppealTriageLine] ([AppealTriageID]);

/* Index for Foreign Keys for AppealTriage */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Triages
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key AppealRecommendationID in table AppealTriage
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealTriage_AppealRecommendationID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealTriage]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealTriage_AppealRecommendationID ON [indiana_tax].[AppealTriage] ([AppealRecommendationID]);

/* Base View SQL for Appeal Triage Lines */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Triage Lines
-- Item: vwAppealTriageLines
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Appeal Triage Lines
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  AppealTriageLine
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwAppealTriageLines]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwAppealTriageLines];
GO

CREATE VIEW [indiana_tax].[vwAppealTriageLines]
AS
SELECT
    a.*
FROM
    [indiana_tax].[AppealTriageLine] AS a
GO
GRANT SELECT ON [indiana_tax].[vwAppealTriageLines] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Appeal Triage Lines */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Triage Lines
-- Item: Permissions for vwAppealTriageLines
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwAppealTriageLines] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Appeal Triage Lines */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Triage Lines
-- Item: spCreateAppealTriageLine
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR AppealTriageLine
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateAppealTriageLine]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateAppealTriageLine];
GO

CREATE PROCEDURE [indiana_tax].[spCreateAppealTriageLine]
    @ID uniqueidentifier = NULL,
    @AppealTriageID uniqueidentifier,
    @Side nvarchar(8),
    @Code nvarchar(24),
    @Grade tinyint,
    @Tested bit,
    @SourceSignal_Clear bit = 0,
    @SourceSignal nvarchar(4) = NULL,
    @IndicatedValue_Clear bit = 0,
    @IndicatedValue decimal(18, 2) = NULL,
    @RatioToAV_Clear bit = 0,
    @RatioToAV decimal(9, 4) = NULL,
    @ThinSimilarity bit = NULL,
    @BelowBand bit = NULL,
    @Note nvarchar(400)
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[AppealTriageLine]
            (
                [ID],
                [AppealTriageID],
                [Side],
                [Code],
                [Grade],
                [Tested],
                [SourceSignal],
                [IndicatedValue],
                [RatioToAV],
                [ThinSimilarity],
                [BelowBand],
                [Note]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @AppealTriageID,
                @Side,
                @Code,
                @Grade,
                @Tested,
                CASE WHEN @SourceSignal_Clear = 1 THEN NULL ELSE ISNULL(@SourceSignal, NULL) END,
                CASE WHEN @IndicatedValue_Clear = 1 THEN NULL ELSE ISNULL(@IndicatedValue, NULL) END,
                CASE WHEN @RatioToAV_Clear = 1 THEN NULL ELSE ISNULL(@RatioToAV, NULL) END,
                ISNULL(@ThinSimilarity, 0),
                ISNULL(@BelowBand, 0),
                @Note
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[AppealTriageLine]
            (
                [AppealTriageID],
                [Side],
                [Code],
                [Grade],
                [Tested],
                [SourceSignal],
                [IndicatedValue],
                [RatioToAV],
                [ThinSimilarity],
                [BelowBand],
                [Note]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @AppealTriageID,
                @Side,
                @Code,
                @Grade,
                @Tested,
                CASE WHEN @SourceSignal_Clear = 1 THEN NULL ELSE ISNULL(@SourceSignal, NULL) END,
                CASE WHEN @IndicatedValue_Clear = 1 THEN NULL ELSE ISNULL(@IndicatedValue, NULL) END,
                CASE WHEN @RatioToAV_Clear = 1 THEN NULL ELSE ISNULL(@RatioToAV, NULL) END,
                ISNULL(@ThinSimilarity, 0),
                ISNULL(@BelowBand, 0),
                @Note
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwAppealTriageLines] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateAppealTriageLine] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Appeal Triage Lines */

GRANT EXECUTE ON [indiana_tax].[spCreateAppealTriageLine] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Appeal Triage Lines */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Triage Lines
-- Item: spUpdateAppealTriageLine
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR AppealTriageLine
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateAppealTriageLine]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateAppealTriageLine];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateAppealTriageLine]
    @ID uniqueidentifier,
    @AppealTriageID uniqueidentifier = NULL,
    @Side nvarchar(8) = NULL,
    @Code nvarchar(24) = NULL,
    @Grade tinyint = NULL,
    @Tested bit = NULL,
    @SourceSignal_Clear bit = 0,
    @SourceSignal nvarchar(4) = NULL,
    @IndicatedValue_Clear bit = 0,
    @IndicatedValue decimal(18, 2) = NULL,
    @RatioToAV_Clear bit = 0,
    @RatioToAV decimal(9, 4) = NULL,
    @ThinSimilarity bit = NULL,
    @BelowBand bit = NULL,
    @Note nvarchar(400) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealTriageLine]
    SET
        [AppealTriageID] = ISNULL(@AppealTriageID, [AppealTriageID]),
        [Side] = ISNULL(@Side, [Side]),
        [Code] = ISNULL(@Code, [Code]),
        [Grade] = ISNULL(@Grade, [Grade]),
        [Tested] = ISNULL(@Tested, [Tested]),
        [SourceSignal] = CASE WHEN @SourceSignal_Clear = 1 THEN NULL ELSE ISNULL(@SourceSignal, [SourceSignal]) END,
        [IndicatedValue] = CASE WHEN @IndicatedValue_Clear = 1 THEN NULL ELSE ISNULL(@IndicatedValue, [IndicatedValue]) END,
        [RatioToAV] = CASE WHEN @RatioToAV_Clear = 1 THEN NULL ELSE ISNULL(@RatioToAV, [RatioToAV]) END,
        [ThinSimilarity] = ISNULL(@ThinSimilarity, [ThinSimilarity]),
        [BelowBand] = ISNULL(@BelowBand, [BelowBand]),
        [Note] = ISNULL(@Note, [Note])
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwAppealTriageLines] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwAppealTriageLines]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealTriageLine] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the AppealTriageLine table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateAppealTriageLine]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateAppealTriageLine];
GO
CREATE TRIGGER [indiana_tax].trgUpdateAppealTriageLine
ON [indiana_tax].[AppealTriageLine]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealTriageLine]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[AppealTriageLine] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Appeal Triage Lines */

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealTriageLine] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for Appeal Triages */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Triages
-- Item: vwAppealTriages
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Appeal Triages
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  AppealTriage
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwAppealTriages]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwAppealTriages];
GO

CREATE VIEW [indiana_tax].[vwAppealTriages]
AS
SELECT
    a.*
FROM
    [indiana_tax].[AppealTriage] AS a
GO
GRANT SELECT ON [indiana_tax].[vwAppealTriages] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Appeal Triages */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Triages
-- Item: Permissions for vwAppealTriages
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwAppealTriages] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Appeal Triages */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Triages
-- Item: spCreateAppealTriage
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR AppealTriage
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateAppealTriage]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateAppealTriage];
GO

CREATE PROCEDURE [indiana_tax].[spCreateAppealTriage]
    @ID uniqueidentifier = NULL,
    @AppealRecommendationID uniqueidentifier,
    @TriageVersion nvarchar(40),
    @CalibrationFittedAt_Clear bit = 0,
    @CalibrationFittedAt datetime2 = NULL,
    @StrengthScore tinyint,
    @StrengthMax tinyint,
    @TestedStrength tinyint,
    @AgainstScore tinyint,
    @AgainstLevel nvarchar(10),
    @BoardSimilarCount_Clear bit = 0,
    @BoardSimilarCount int = NULL,
    @LikelihoodSoFar_Clear bit = 0,
    @LikelihoodSoFar decimal(5, 4) = NULL,
    @LikelihoodDecided_Clear bit = 0,
    @LikelihoodDecided decimal(5, 4) = NULL,
    @IssueValue_Clear bit = 0,
    @IssueValue decimal(18, 2) = NULL,
    @IssueBasis_Clear bit = 0,
    @IssueBasis nvarchar(24) = NULL,
    @TaxAtIssue_Clear bit = 0,
    @TaxAtIssue decimal(14, 2) = NULL,
    @AchievedShare_Clear bit = 0,
    @AchievedShare decimal(6, 4) = NULL,
    @ExpectedSavingsLow_Clear bit = 0,
    @ExpectedSavingsLow decimal(14, 2) = NULL,
    @ExpectedSavingsBase_Clear bit = 0,
    @ExpectedSavingsBase decimal(14, 2) = NULL,
    @TriageRank_Clear bit = 0,
    @TriageRank int = NULL,
    @GeneratedAt datetime2,
    @WorkableRank_Clear bit = 0,
    @WorkableRank int = NULL,
    @NotWorkableReason_Clear bit = 0,
    @NotWorkableReason nvarchar(20) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[AppealTriage]
            (
                [ID],
                [AppealRecommendationID],
                [TriageVersion],
                [CalibrationFittedAt],
                [StrengthScore],
                [StrengthMax],
                [TestedStrength],
                [AgainstScore],
                [AgainstLevel],
                [BoardSimilarCount],
                [LikelihoodSoFar],
                [LikelihoodDecided],
                [IssueValue],
                [IssueBasis],
                [TaxAtIssue],
                [AchievedShare],
                [ExpectedSavingsLow],
                [ExpectedSavingsBase],
                [TriageRank],
                [GeneratedAt],
                [WorkableRank],
                [NotWorkableReason]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @AppealRecommendationID,
                @TriageVersion,
                CASE WHEN @CalibrationFittedAt_Clear = 1 THEN NULL ELSE ISNULL(@CalibrationFittedAt, NULL) END,
                @StrengthScore,
                @StrengthMax,
                @TestedStrength,
                @AgainstScore,
                @AgainstLevel,
                CASE WHEN @BoardSimilarCount_Clear = 1 THEN NULL ELSE ISNULL(@BoardSimilarCount, NULL) END,
                CASE WHEN @LikelihoodSoFar_Clear = 1 THEN NULL ELSE ISNULL(@LikelihoodSoFar, NULL) END,
                CASE WHEN @LikelihoodDecided_Clear = 1 THEN NULL ELSE ISNULL(@LikelihoodDecided, NULL) END,
                CASE WHEN @IssueValue_Clear = 1 THEN NULL ELSE ISNULL(@IssueValue, NULL) END,
                CASE WHEN @IssueBasis_Clear = 1 THEN NULL ELSE ISNULL(@IssueBasis, NULL) END,
                CASE WHEN @TaxAtIssue_Clear = 1 THEN NULL ELSE ISNULL(@TaxAtIssue, NULL) END,
                CASE WHEN @AchievedShare_Clear = 1 THEN NULL ELSE ISNULL(@AchievedShare, NULL) END,
                CASE WHEN @ExpectedSavingsLow_Clear = 1 THEN NULL ELSE ISNULL(@ExpectedSavingsLow, NULL) END,
                CASE WHEN @ExpectedSavingsBase_Clear = 1 THEN NULL ELSE ISNULL(@ExpectedSavingsBase, NULL) END,
                CASE WHEN @TriageRank_Clear = 1 THEN NULL ELSE ISNULL(@TriageRank, NULL) END,
                @GeneratedAt,
                CASE WHEN @WorkableRank_Clear = 1 THEN NULL ELSE ISNULL(@WorkableRank, NULL) END,
                CASE WHEN @NotWorkableReason_Clear = 1 THEN NULL ELSE ISNULL(@NotWorkableReason, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[AppealTriage]
            (
                [AppealRecommendationID],
                [TriageVersion],
                [CalibrationFittedAt],
                [StrengthScore],
                [StrengthMax],
                [TestedStrength],
                [AgainstScore],
                [AgainstLevel],
                [BoardSimilarCount],
                [LikelihoodSoFar],
                [LikelihoodDecided],
                [IssueValue],
                [IssueBasis],
                [TaxAtIssue],
                [AchievedShare],
                [ExpectedSavingsLow],
                [ExpectedSavingsBase],
                [TriageRank],
                [GeneratedAt],
                [WorkableRank],
                [NotWorkableReason]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @AppealRecommendationID,
                @TriageVersion,
                CASE WHEN @CalibrationFittedAt_Clear = 1 THEN NULL ELSE ISNULL(@CalibrationFittedAt, NULL) END,
                @StrengthScore,
                @StrengthMax,
                @TestedStrength,
                @AgainstScore,
                @AgainstLevel,
                CASE WHEN @BoardSimilarCount_Clear = 1 THEN NULL ELSE ISNULL(@BoardSimilarCount, NULL) END,
                CASE WHEN @LikelihoodSoFar_Clear = 1 THEN NULL ELSE ISNULL(@LikelihoodSoFar, NULL) END,
                CASE WHEN @LikelihoodDecided_Clear = 1 THEN NULL ELSE ISNULL(@LikelihoodDecided, NULL) END,
                CASE WHEN @IssueValue_Clear = 1 THEN NULL ELSE ISNULL(@IssueValue, NULL) END,
                CASE WHEN @IssueBasis_Clear = 1 THEN NULL ELSE ISNULL(@IssueBasis, NULL) END,
                CASE WHEN @TaxAtIssue_Clear = 1 THEN NULL ELSE ISNULL(@TaxAtIssue, NULL) END,
                CASE WHEN @AchievedShare_Clear = 1 THEN NULL ELSE ISNULL(@AchievedShare, NULL) END,
                CASE WHEN @ExpectedSavingsLow_Clear = 1 THEN NULL ELSE ISNULL(@ExpectedSavingsLow, NULL) END,
                CASE WHEN @ExpectedSavingsBase_Clear = 1 THEN NULL ELSE ISNULL(@ExpectedSavingsBase, NULL) END,
                CASE WHEN @TriageRank_Clear = 1 THEN NULL ELSE ISNULL(@TriageRank, NULL) END,
                @GeneratedAt,
                CASE WHEN @WorkableRank_Clear = 1 THEN NULL ELSE ISNULL(@WorkableRank, NULL) END,
                CASE WHEN @NotWorkableReason_Clear = 1 THEN NULL ELSE ISNULL(@NotWorkableReason, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwAppealTriages] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateAppealTriage] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Appeal Triages */

GRANT EXECUTE ON [indiana_tax].[spCreateAppealTriage] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Appeal Triages */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Triages
-- Item: spUpdateAppealTriage
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR AppealTriage
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateAppealTriage]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateAppealTriage];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateAppealTriage]
    @ID uniqueidentifier,
    @AppealRecommendationID uniqueidentifier = NULL,
    @TriageVersion nvarchar(40) = NULL,
    @CalibrationFittedAt_Clear bit = 0,
    @CalibrationFittedAt datetime2 = NULL,
    @StrengthScore tinyint = NULL,
    @StrengthMax tinyint = NULL,
    @TestedStrength tinyint = NULL,
    @AgainstScore tinyint = NULL,
    @AgainstLevel nvarchar(10) = NULL,
    @BoardSimilarCount_Clear bit = 0,
    @BoardSimilarCount int = NULL,
    @LikelihoodSoFar_Clear bit = 0,
    @LikelihoodSoFar decimal(5, 4) = NULL,
    @LikelihoodDecided_Clear bit = 0,
    @LikelihoodDecided decimal(5, 4) = NULL,
    @IssueValue_Clear bit = 0,
    @IssueValue decimal(18, 2) = NULL,
    @IssueBasis_Clear bit = 0,
    @IssueBasis nvarchar(24) = NULL,
    @TaxAtIssue_Clear bit = 0,
    @TaxAtIssue decimal(14, 2) = NULL,
    @AchievedShare_Clear bit = 0,
    @AchievedShare decimal(6, 4) = NULL,
    @ExpectedSavingsLow_Clear bit = 0,
    @ExpectedSavingsLow decimal(14, 2) = NULL,
    @ExpectedSavingsBase_Clear bit = 0,
    @ExpectedSavingsBase decimal(14, 2) = NULL,
    @TriageRank_Clear bit = 0,
    @TriageRank int = NULL,
    @GeneratedAt datetime2 = NULL,
    @WorkableRank_Clear bit = 0,
    @WorkableRank int = NULL,
    @NotWorkableReason_Clear bit = 0,
    @NotWorkableReason nvarchar(20) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealTriage]
    SET
        [AppealRecommendationID] = ISNULL(@AppealRecommendationID, [AppealRecommendationID]),
        [TriageVersion] = ISNULL(@TriageVersion, [TriageVersion]),
        [CalibrationFittedAt] = CASE WHEN @CalibrationFittedAt_Clear = 1 THEN NULL ELSE ISNULL(@CalibrationFittedAt, [CalibrationFittedAt]) END,
        [StrengthScore] = ISNULL(@StrengthScore, [StrengthScore]),
        [StrengthMax] = ISNULL(@StrengthMax, [StrengthMax]),
        [TestedStrength] = ISNULL(@TestedStrength, [TestedStrength]),
        [AgainstScore] = ISNULL(@AgainstScore, [AgainstScore]),
        [AgainstLevel] = ISNULL(@AgainstLevel, [AgainstLevel]),
        [BoardSimilarCount] = CASE WHEN @BoardSimilarCount_Clear = 1 THEN NULL ELSE ISNULL(@BoardSimilarCount, [BoardSimilarCount]) END,
        [LikelihoodSoFar] = CASE WHEN @LikelihoodSoFar_Clear = 1 THEN NULL ELSE ISNULL(@LikelihoodSoFar, [LikelihoodSoFar]) END,
        [LikelihoodDecided] = CASE WHEN @LikelihoodDecided_Clear = 1 THEN NULL ELSE ISNULL(@LikelihoodDecided, [LikelihoodDecided]) END,
        [IssueValue] = CASE WHEN @IssueValue_Clear = 1 THEN NULL ELSE ISNULL(@IssueValue, [IssueValue]) END,
        [IssueBasis] = CASE WHEN @IssueBasis_Clear = 1 THEN NULL ELSE ISNULL(@IssueBasis, [IssueBasis]) END,
        [TaxAtIssue] = CASE WHEN @TaxAtIssue_Clear = 1 THEN NULL ELSE ISNULL(@TaxAtIssue, [TaxAtIssue]) END,
        [AchievedShare] = CASE WHEN @AchievedShare_Clear = 1 THEN NULL ELSE ISNULL(@AchievedShare, [AchievedShare]) END,
        [ExpectedSavingsLow] = CASE WHEN @ExpectedSavingsLow_Clear = 1 THEN NULL ELSE ISNULL(@ExpectedSavingsLow, [ExpectedSavingsLow]) END,
        [ExpectedSavingsBase] = CASE WHEN @ExpectedSavingsBase_Clear = 1 THEN NULL ELSE ISNULL(@ExpectedSavingsBase, [ExpectedSavingsBase]) END,
        [TriageRank] = CASE WHEN @TriageRank_Clear = 1 THEN NULL ELSE ISNULL(@TriageRank, [TriageRank]) END,
        [GeneratedAt] = ISNULL(@GeneratedAt, [GeneratedAt]),
        [WorkableRank] = CASE WHEN @WorkableRank_Clear = 1 THEN NULL ELSE ISNULL(@WorkableRank, [WorkableRank]) END,
        [NotWorkableReason] = CASE WHEN @NotWorkableReason_Clear = 1 THEN NULL ELSE ISNULL(@NotWorkableReason, [NotWorkableReason]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwAppealTriages] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwAppealTriages]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealTriage] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the AppealTriage table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateAppealTriage]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateAppealTriage];
GO
CREATE TRIGGER [indiana_tax].trgUpdateAppealTriage
ON [indiana_tax].[AppealTriage]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealTriage]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[AppealTriage] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Appeal Triages */

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealTriage] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Appeal Triage Lines */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Triage Lines
-- Item: spDeleteAppealTriageLine
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR AppealTriageLine
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteAppealTriageLine]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteAppealTriageLine];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteAppealTriageLine]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[AppealTriageLine]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteAppealTriageLine] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Appeal Triage Lines */

GRANT EXECUTE ON [indiana_tax].[spDeleteAppealTriageLine] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Appeal Triages */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Triages
-- Item: spDeleteAppealTriage
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR AppealTriage
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteAppealTriage]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteAppealTriage];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteAppealTriage]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[AppealTriage]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteAppealTriage] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Appeal Triages */

GRANT EXECUTE ON [indiana_tax].[spDeleteAppealTriage] TO [cdp_Developer], [cdp_Integration];

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Contains'
               WHERE ID = '2E703110-8F1B-4BD4-B3FC-77CDCBCB411D'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Contains'
               WHERE ID = '6A097969-FBD5-4D66-9A8E-AC11FF122774'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = '75A32DCA-BF3D-4152-B1B1-B33FACBF0D4D'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'BF84637E-B717-4A6C-9943-E7C79806319F'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '75A32DCA-BF3D-4152-B1B1-B33FACBF0D4D'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'C289E0BD-44CC-488E-9EAE-35A6C243A2FB'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'AC2D24BB-3738-4A03-BF94-12F2695FF255'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '75A32DCA-BF3D-4152-B1B1-B33FACBF0D4D'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'AC2D24BB-3738-4A03-BF94-12F2695FF255'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '75A32DCA-BF3D-4152-B1B1-B33FACBF0D4D'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '5CE5B789-6D44-42C9-90C1-8312574E2F06'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '50AEADB3-46D4-4423-A5DB-549F0EF0A7DE'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'EDDE02D7-D790-426D-AB80-7DBD29A306E0'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '6C1745C9-3ADE-4DD6-B158-A1439F0B98C1'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'E25EF251-BA3F-452B-9842-AF8EC3762097'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'BF6DA72B-7DA3-4FFB-AEDA-3F7412CB74C3'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'D6C3878B-2AC0-4029-9C3D-C7C5BC2C4CA1'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'F89619A6-DCBD-43DA-B288-518832C4C8B7'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '50AEADB3-46D4-4423-A5DB-549F0EF0A7DE'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '886A6A37-ED20-493A-BF6D-526131E1613B'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '473D5CFB-842E-4C0C-8E74-DAD7F8557816'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'F89619A6-DCBD-43DA-B288-518832C4C8B7'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '50AEADB3-46D4-4423-A5DB-549F0EF0A7DE'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '886A6A37-ED20-493A-BF6D-526131E1613B'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '473D5CFB-842E-4C0C-8E74-DAD7F8557816'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 14 fields */

-- UPDATE Entity Field Category Info Appeal Triage Lines.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C591680B-13AC-4D37-8AEB-A188169BCF23' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triage Lines.AppealTriageID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   DisplayName = 'Appeal Triage',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C6F3B3C5-DE5F-4168-8B14-9C7C21948C14' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triage Lines.Side 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Evidence Assessment',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BF84637E-B717-4A6C-9943-E7C79806319F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triage Lines.Code 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Evidence Assessment',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '75A32DCA-BF3D-4152-B1B1-B33FACBF0D4D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triage Lines.Grade 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Evidence Assessment',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C289E0BD-44CC-488E-9EAE-35A6C243A2FB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triage Lines.Tested 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Evidence Assessment',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1F07F4EE-1E83-48AF-ADD8-D3520F11D722' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triage Lines.SourceSignal 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Evidence Source',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9E0D72C2-9969-4187-9A13-CE72309CAAD1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triage Lines.IndicatedValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Evidence Source',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '24E75CB0-B3DA-4C1C-9773-DCE7683E4FA7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triage Lines.RatioToAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Evidence Source',
   GeneratedFormSection = 'Category',
   DisplayName = 'Ratio to AV',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B6E9A2CA-DB0D-498D-8AAC-662C53B00E7E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triage Lines.ThinSimilarity 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Grade Modifiers',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AFD133DD-BD14-4EC7-AFA3-4E051A156623' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triage Lines.BelowBand 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Grade Modifiers',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4AB9794A-8647-40D8-BB8A-1DD61DC8373E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triage Lines.Note 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Evidence Source',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AC2D24BB-3738-4A03-BF94-12F2695FF255' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triage Lines.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '09CC3180-3958-4B28-BA79-059296926340' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triage Lines.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F7F64AA3-AE98-42C2-BF7E-3CFBCF04B492' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-balance-scale */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-balance-scale', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '97BF1BD2-6432-4374-9596-9306C3F4045C';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('f6220fc1-2635-44fb-a568-effe60068c71', '97BF1BD2-6432-4374-9596-9306C3F4045C', 'FieldCategoryInfo', '{"Evidence Assessment":{"icon":"fa fa-gavel","description":"Classification and grading of evidence lines as Support or Against with numerical strength ratings"},"Evidence Source":{"icon":"fa fa-link","description":"Origin signal and value information that generated the evidence, including narrative explanation"},"Grade Modifiers":{"icon":"fa fa-asterisk","description":"Flags indicating constraints or limitations applied to the grade due to data quality or calculation rules"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed identifiers, relationships, and audit timestamps"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('b996c8fc-a0b8-49d2-9a38-b971151726c2', '97BF1BD2-6432-4374-9596-9306C3F4045C', 'FieldCategoryIcons', '{"Evidence Assessment":"fa fa-gavel","Evidence Source":"fa fa-link","Grade Modifiers":"fa fa-asterisk","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=false for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 0, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '97BF1BD2-6432-4374-9596-9306C3F4045C';

/* Set categories for 24 fields */

-- UPDATE Entity Field Category Info Appeal Triages.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0A7C9B0E-227C-4F24-A14A-A7489030CF66' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.AppealRecommendationID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Assessment',
   GeneratedFormSection = 'Category',
   DisplayName = 'Appeal Recommendation',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F25D05F1-089F-4B0F-B748-1255BD0F8DB0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.TriageVersion 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Assessment',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F89619A6-DCBD-43DA-B288-518832C4C8B7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.CalibrationFittedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Assessment',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F6E4A24D-FA1E-4A4E-9854-F5FAD7A740D5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.StrengthScore 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Strength Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5CE5B789-6D44-42C9-90C1-8312574E2F06' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.StrengthMax 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Strength Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Strength Maximum',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A354F81E-AD90-420D-9392-06FA333CAC80' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.TestedStrength 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Strength Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '098F21D3-D855-4A62-AAA5-5456AEA3AF99' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.AgainstScore 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Strength Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '97239A69-93ED-41B0-A748-21032D7CED10' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.AgainstLevel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Strength Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '50AEADB3-46D4-4423-A5DB-549F0EF0A7DE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.BoardSimilarCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Strength Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2B7EF2ED-FECA-4A48-B10D-6A149241CE5B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.LikelihoodSoFar 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Success Likelihood',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C97BD90E-9299-4FF0-8D77-ABF6F3EAAC59' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.LikelihoodDecided 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Success Likelihood',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'EDDE02D7-D790-426D-AB80-7DBD29A306E0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.IssueValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Financial Impact',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '784810C4-FC1E-4DA1-8C45-BFB2B7834CE4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.IssueBasis 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Financial Impact',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '886A6A37-ED20-493A-BF6D-526131E1613B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.TaxAtIssue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Financial Impact',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6C1745C9-3ADE-4DD6-B158-A1439F0B98C1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.AchievedShare 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Financial Impact',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7D9369E7-D2EA-4FB0-9A4F-9CA602B15C3C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.ExpectedSavingsLow 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Expected Savings',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '30181678-D3EE-4908-A07C-1588C942D9AE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.ExpectedSavingsBase 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Expected Savings',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E25EF251-BA3F-452B-9842-AF8EC3762097' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.TriageRank 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Triage Ranking',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BF6DA72B-7DA3-4FFB-AEDA-3F7412CB74C3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.GeneratedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1E3F153F-C7A3-46D2-9CFD-7C99218013FB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.WorkableRank 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Triage Ranking',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D6C3878B-2AC0-4029-9C3D-C7C5BC2C4CA1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.NotWorkableReason 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Triage Ranking',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '473D5CFB-842E-4C0C-8E74-DAD7F8557816' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '223980CD-53C9-47D6-AB8D-893DFB748554' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Triages.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1F29282A-CCB1-4FDA-9BC4-664427AFBF86' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-gavel */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-gavel', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '3502C03C-C795-4E52-BDD1-141B41A726DF';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('efd49256-d84b-494f-a694-2620d0eef771', '3502C03C-C795-4E52-BDD1-141B41A726DF', 'FieldCategoryInfo', '{"Appeal Assessment":{"icon":"fa fa-file-alt","description":"Triage metadata linking to appeal recommendation and rule version used"},"Strength Analysis":{"icon":"fa fa-chart-line","description":"Grades and weights of supporting evidence, contrary evidence, and similar board decisions"},"Success Likelihood":{"icon":"fa fa-percent","description":"Probability estimates of reduction approval based on tested strength and calibration"},"Financial Impact":{"icon":"fa fa-dollar-sign","description":"Assessment values, tax at issue, and historical reduction achievement rates"},"Expected Savings":{"icon":"fa fa-calculator","description":"Conservative and primary savings estimates combining likelihood and tax impact"},"Triage Ranking":{"icon":"fa fa-sort-numeric-down","description":"Priority ranking by expected savings and workability status"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('40268729-9fa6-45f0-a7ed-c6e4dc69f849', '3502C03C-C795-4E52-BDD1-141B41A726DF', 'FieldCategoryIcons', '{"Appeal Assessment":"fa fa-file-alt","Strength Analysis":"fa fa-chart-line","Success Likelihood":"fa fa-percent","Financial Impact":"fa fa-dollar-sign","Expected Savings":"fa fa-calculator","Triage Ranking":"fa fa-sort-numeric-down","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '3502C03C-C795-4E52-BDD1-141B41A726DF';

/* Set categories for 39 fields */

-- UPDATE Entity Field Category Info Appeal Recommendations.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D36178A9-BE15-41E3-8ABA-994D654F9286' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.SubjectKind 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '82566216-36B5-486A-87C4-8EA944D1EEE0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5DA3FB6B-C2BB-4631-B84A-86EB339008F4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.PropertyID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7B7BD624-2819-4C0D-ACDC-D0D9FAD5A244' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3B447C2F-2045-4307-8FD7-708DA6946928' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.MethodologyVersion 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3B268226-3411-4D95-AC21-EABB8974894E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.IsCurrent 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Is Current',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3A8C743F-F243-405C-AF16-5D87AC57DE6D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Display',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2E703110-8F1B-4BD4-B3FC-77CDCBCB411D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.CurrentAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C8F1055A-89CB-4AF5-84CF-EAE449B656FE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.PriorAVAsDetermined 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '488E00A0-4DFE-45E7-94C2-8F393C092989' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.UnitOfComparison 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0DE0D626-BB9A-4EF1-AE8C-9FBBCEF658C5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.Denominator 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8C167E71-B35F-4E9D-8BAD-03B8E738FAF9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.DenominatorSource 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '71A6088B-8382-4EEF-99F2-BEEABEBF19AD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.DenominatorIsFallback 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A858CFA6-14B1-49FF-9380-6490C3BA2848' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.ValueSignalCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5E7E00DD-E6DD-456B-AF33-9B03E3989476' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.IncreaseFlag 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7C719951-1441-4233-94E7-704C4014E712' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.FloorSupport 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6BEA06C4-1320-4605-A4B4-17C81883060B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.PeerOutOfLine 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4C265896-3883-4043-8ED2-E24948C2126D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.OwnSaleContrary 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AE38E36A-EB87-4972-BB15-CB4442068757' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.Verdict 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DD149791-D02E-43D5-A9AD-7628D5DA6DC4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.NotAvailableReason 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D3B30128-6B07-47B3-96AE-068C22EAD751' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.ConfidenceTier 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D412626F-751F-44F7-A1B7-12BF6E980514' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.FloorValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F2FBA8FF-0C41-48AE-9DDC-58ADACC7A7AA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.AskValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A48578E1-2B65-4240-AAD9-38C126CB744A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.AskPolicy 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1826970A-AE2B-4F20-AD92-6DF87139F37B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.AskBasis 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E894CCFB-C162-47E3-9762-3310825BC8F4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.EstSavingsAtAsk 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7BEAF931-37A6-46B3-8F68-770AD339D06D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.EstSavingsAtFloor 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5787B0C7-94E9-4615-A6D3-275AD1870EFE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.EffectiveTaxRate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C7AF0316-5A1E-4ABD-9CEB-0F8F317C5404' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.GroupingStatus 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3CF4424D-82F5-44F7-8BAC-0D64AE748E0E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.GroupingVersion 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '58AE8FFE-CD3C-45C6-8F1D-F3AC83298A9F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.AlreadyAppealed 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '55E9CD80-1D4D-43F9-B0F7-7369A7ACB144' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.ExistingRep 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Existing Rep',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9ADD4883-E629-4EA1-9905-185560BC19BE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.Exempt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8127FE50-3A5B-4264-B436-6650B0DCBB6B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.BelowSavingsFloor 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '359EA202-0222-4576-9EFA-71F0B411AFA8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.RunStamp 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E940D1E6-8099-4B68-BEE2-AC8FA3332080' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.GeneratedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B939ADC8-DA98-4DC3-B655-05747611041A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D9AD157C-3BDB-4F7A-B0B8-5D2EAB2AEF62' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendations.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D1BAE6BF-2FA0-45AE-96C8-2DC44F15560E' AND AutoUpdateCategory = 1;

