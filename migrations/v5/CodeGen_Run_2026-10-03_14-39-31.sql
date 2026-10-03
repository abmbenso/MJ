/* SQL generated to create new entity Appeal Filings */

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
         '3a6b1112-13af-4cea-bd20-cb592d83e13f',
         'Appeal Filings',
         NULL,
         'One row per row of a county list of appealed parcels, as received. Shown beside the appeal recommendation through vwParcelAppealStatus; never an input to the recommendation, the triage or any figure.',
         NULL,
         'AppealFiling',
         'vwAppealFilings',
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

/* SQL generated to add new entity Appeal Filings to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '3a6b1112-13af-4cea-bd20-cb592d83e13f', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Filings for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('3a6b1112-13af-4cea-bd20-cb592d83e13f', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Filings for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('3a6b1112-13af-4cea-bd20-cb592d83e13f', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Filings for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('3a6b1112-13af-4cea-bd20-cb592d83e13f', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealFiling */
ALTER TABLE [indiana_tax].[AppealFiling] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealFiling */
UPDATE [indiana_tax].[AppealFiling] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealFiling */
ALTER TABLE [indiana_tax].[AppealFiling] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealFiling */
ALTER TABLE [indiana_tax].[AppealFiling] ADD CONSTRAINT [DF_indiana_tax_AppealFiling___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealFiling */
ALTER TABLE [indiana_tax].[AppealFiling] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealFiling */
UPDATE [indiana_tax].[AppealFiling] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealFiling */
ALTER TABLE [indiana_tax].[AppealFiling] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealFiling */
ALTER TABLE [indiana_tax].[AppealFiling] ADD CONSTRAINT [DF_indiana_tax_AppealFiling___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 13 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '64e44299-ea7c-4003-8e34-a0b4a4efb5a7' OR (EntityID = '3A6B1112-13AF-4CEA-BD20-CB592D83E13F' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '64e44299-ea7c-4003-8e34-a0b4a4efb5a7',
            '3A6B1112-13AF-4CEA-BD20-CB592D83E13F', -- Entity: Appeal Filings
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0cdd44b6-ab37-423b-b9f3-8502050d43ea' OR (EntityID = '3A6B1112-13AF-4CEA-BD20-CB592D83E13F' AND Name = 'SourceDocumentID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0cdd44b6-ab37-423b-b9f3-8502050d43ea',
            '3A6B1112-13AF-4CEA-BD20-CB592D83E13F', -- Entity: Appeal Filings
            100002,
            'SourceDocumentID',
            'Source Document ID',
            'The county file (DocumentType APRAResponse) the row was read from.',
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
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a49db786-2700-4d0e-a53c-88e6f4cf2770' OR (EntityID = '3A6B1112-13AF-4CEA-BD20-CB592D83E13F' AND Name = 'AssessmentYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a49db786-2700-4d0e-a53c-88e6f4cf2770',
            '3A6B1112-13AF-4CEA-BD20-CB592D83E13F', -- Entity: Appeal Filings
            100003,
            'AssessmentYear',
            'Assessment Year',
            'The assessment year (January 1 valuation date) the list covers.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2ab80d9a-cd18-4716-b7e4-8d33edb827fa' OR (EntityID = '3A6B1112-13AF-4CEA-BD20-CB592D83E13F' AND Name = 'RowNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2ab80d9a-cd18-4716-b7e4-8d33edb827fa',
            '3A6B1112-13AF-4CEA-BD20-CB592D83E13F', -- Entity: Appeal Filings
            100004,
            'RowNumber',
            'Row Number',
            'The row''s line in the file (header = 1).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '213599dc-c273-420b-a0ab-95c2283a61f4' OR (EntityID = '3A6B1112-13AF-4CEA-BD20-CB592D83E13F' AND Name = 'LocalParcelNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '213599dc-c273-420b-a0ab-95c2283a61f4',
            '3A6B1112-13AF-4CEA-BD20-CB592D83E13F', -- Entity: Appeal Filings
            100005,
            'LocalParcelNumber',
            'Local Parcel Number',
            'The parcel or account number as the county wrote it (Marion: the 7-digit local number; letter-prefixed values are personal-property accounts).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8fad8d3a-d3a9-45c2-94b9-0f608ac133e6' OR (EntityID = '3A6B1112-13AF-4CEA-BD20-CB592D83E13F' AND Name = 'ParcelID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '8fad8d3a-d3a9-45c2-94b9-0f608ac133e6',
            '3A6B1112-13AF-4CEA-BD20-CB592D83E13F', -- Entity: Appeal Filings
            100006,
            'ParcelID',
            'Parcel ID',
            'The matched parcel (Marion Parcel.GISParcelNumber); NULL for accounts not in indiana_tax.Parcel (residential, exempt, utility, personal property).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '415a89a0-6aa7-4fa5-bd0f-831cb9f9dec5' OR (EntityID = '3A6B1112-13AF-4CEA-BD20-CB592D83E13F' AND Name = 'AppealType')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '415a89a0-6aa7-4fa5-bd0f-831cb9f9dec5',
            '3A6B1112-13AF-4CEA-BD20-CB592D83E13F', -- Entity: Appeal Filings
            100007,
            'AppealType',
            'Appeal Type',
            'The form as written: Form 130 SUBJ, Form 130 OBJ, Form 136, Form 136 CO/U.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '47f3def0-c5dd-4d35-bd5c-2b8bf617dfd6' OR (EntityID = '3A6B1112-13AF-4CEA-BD20-CB592D83E13F' AND Name = 'FormKind')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '47f3def0-c5dd-4d35-bd5c-2b8bf617dfd6',
            '3A6B1112-13AF-4CEA-BD20-CB592D83E13F', -- Entity: Appeal Filings
            100008,
            'FormKind',
            'Form Kind',
            'Valuation (Form 130) or Exemption (Form 136): an exemption application is not an appeal of value.',
            'nvarchar',
            24,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ea7deb75-92c7-4f87-a7bd-c696807690e6' OR (EntityID = '3A6B1112-13AF-4CEA-BD20-CB592D83E13F' AND Name = 'ListStatus')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ea7deb75-92c7-4f87-a7bd-c696807690e6',
            '3A6B1112-13AF-4CEA-BD20-CB592D83E13F', -- Entity: Appeal Filings
            100009,
            'ListStatus',
            'List Status',
            'The county''s status code: A open, I closed, D a superseded or duplicate entry (read from a cross-check against the board record; the county sent no code list).',
            'nchar',
            2,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'aa4c6ed4-b9ae-41bb-9070-b9b32026139e' OR (EntityID = '3A6B1112-13AF-4CEA-BD20-CB592D83E13F' AND Name = 'AssessmentBefore')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'aa4c6ed4-b9ae-41bb-9070-b9b32026139e',
            '3A6B1112-13AF-4CEA-BD20-CB592D83E13F', -- Entity: Appeal Filings
            100010,
            'AssessmentBefore',
            'Assessment Before',
            'The value appealed (the as-noticed value).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3252eafe-476c-4830-abf9-2475bca0b9dc' OR (EntityID = '3A6B1112-13AF-4CEA-BD20-CB592D83E13F' AND Name = 'AssessmentAfter')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3252eafe-476c-4830-abf9-2475bca0b9dc',
            '3A6B1112-13AF-4CEA-BD20-CB592D83E13F', -- Entity: Appeal Filings
            100011,
            'AssessmentAfter',
            'Assessment After',
            'The value now entered on the appeal; equal to AssessmentBefore when no change is entered.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '82b703b4-fae8-4a0f-97e1-f14fef292da7' OR (EntityID = '3A6B1112-13AF-4CEA-BD20-CB592D83E13F' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '82b703b4-fae8-4a0f-97e1-f14fef292da7',
            '3A6B1112-13AF-4CEA-BD20-CB592D83E13F', -- Entity: Appeal Filings
            100012,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '888444ec-2985-4b60-9cc9-0fdb1da551d0' OR (EntityID = '3A6B1112-13AF-4CEA-BD20-CB592D83E13F' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '888444ec-2985-4b60-9cc9-0fdb1da551d0',
            '3A6B1112-13AF-4CEA-BD20-CB592D83E13F', -- Entity: Appeal Filings
            100013,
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

/* SQL text to insert entity field value with ID b0abd8a7-5ef3-42b6-a219-65991c21a237 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('b0abd8a7-5ef3-42b6-a219-65991c21a237', '47F3DEF0-C5DD-4D35-BD5C-2B8BF617DFD6', 1, 'Exemption', 'Exemption', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID a5a2375e-0835-42fb-a231-31be1f02c194 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('a5a2375e-0835-42fb-a231-31be1f02c194', '47F3DEF0-C5DD-4D35-BD5C-2B8BF617DFD6', 2, 'Valuation', 'Valuation', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 47F3DEF0-C5DD-4D35-BD5C-2B8BF617DFD6 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='47F3DEF0-C5DD-4D35-BD5C-2B8BF617DFD6';

/* SQL text to insert entity field value with ID 6ce90176-5e39-439a-bb9e-0e98aee0dbd1 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('6ce90176-5e39-439a-bb9e-0e98aee0dbd1', 'EA7DEB75-92C7-4F87-A7BD-C696807690E6', 1, 'A', 'A', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 16cd9984-b468-42c4-984a-41bb11199d82 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('16cd9984-b468-42c4-984a-41bb11199d82', 'EA7DEB75-92C7-4F87-A7BD-C696807690E6', 2, 'D', 'D', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 5c55fb35-386f-43e6-83f2-ba5c8cb598f8 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('5c55fb35-386f-43e6-83f2-ba5c8cb598f8', 'EA7DEB75-92C7-4F87-A7BD-C696807690E6', 3, 'I', 'I', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID EA7DEB75-92C7-4F87-A7BD-C696807690E6 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='EA7DEB75-92C7-4F87-A7BD-C696807690E6';


/* Create Entity Relationship: Source Documents -> Appeal Filings (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'ef8168f0-eb84-4bb2-af96-3a07f1ee39a0'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('ef8168f0-eb84-4bb2-af96-3a07f1ee39a0', '30AF9254-9D7A-442A-A064-0B4448E21AB1', '3A6B1112-13AF-4CEA-BD20-CB592D83E13F', 'SourceDocumentID', 'One To Many', 1, 1, 48, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Parcels -> Appeal Filings (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'c9f6c1f1-9547-4696-89e4-caf346e5f3bc'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('c9f6c1f1-9547-4696-89e4-caf346e5f3bc', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', '3A6B1112-13AF-4CEA-BD20-CB592D83E13F', 'ParcelID', 'One To Many', 1, 1, 41, GETUTCDATE(), GETUTCDATE())
   END;

/* SQL generated to add entity Parcel Appeal Statuses to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                    ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                    ('49E87630-494F-460F-8CF4-724B96F0F8B3', '79D4E13E-F36B-1410-8D3F-00F6C896F66E', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add permission for entity Parcel Appeal Statuses for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                 ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                 ('79D4E13E-F36B-1410-8D3F-00F6C896F66E', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add permission for entity Parcel Appeal Statuses for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                 ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                 ('79D4E13E-F36B-1410-8D3F-00F6C896F66E', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add permission for entity Parcel Appeal Statuses for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                 ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                 ('79D4E13E-F36B-1410-8D3F-00F6C896F66E', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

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

/* SQL text to update virtual entity field Role for entity Parcel Source Documents */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=4,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=80,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = '63D04C99-A5CD-4793-93AB-9879ACF2985E';

/* SQL text to update virtual entity updated date for Parcel Source Documents */
UPDATE [${flyway:defaultSchema}].[Entity] SET [__mj_UpdatedAt]=GETUTCDATE() WHERE ID='2402E13E-F36B-1410-8D3F-00F6C896F66E';

/* SQL text to update virtual entity field ID for entity Parcel Appeal Statuses */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=1,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=100,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = '7DD4E13E-F36B-1410-8D3F-00F6C896F66E';

/* SQL text to add virtual entity field ParcelID for entity Parcel Appeal Statuses */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '6df07106-1399-4206-af0d-d9425745af12', '79D4E13E-F36B-1410-8D3F-00F6C896F66E', 'ParcelID', 'uniqueidentifier', 1,
                                       16, 0, 0,
                                       2, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AssessmentYear for entity Parcel Appeal Statuses */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '9c992d5f-448a-43f4-9052-1cf9f6e80cb0', '79D4E13E-F36B-1410-8D3F-00F6C896F66E', 'AssessmentYear', 'int', 0,
                                       4, 10, 0,
                                       3, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field GISParcelNumber for entity Parcel Appeal Statuses */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'a20b4d48-0cef-4035-9c4e-d3f7a6297e19', '79D4E13E-F36B-1410-8D3F-00F6C896F66E', 'GISParcelNumber', 'nvarchar', 1,
                                       60, 0, 0,
                                       4, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field StatusCode for entity Parcel Appeal Statuses */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '160ed4d5-7ae3-419d-a7b0-b61b65fad06e', '79D4E13E-F36B-1410-8D3F-00F6C896F66E', 'StatusCode', 'varchar', 0,
                                       22, 0, 0,
                                       5, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field StatusText for entity Parcel Appeal Statuses */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'b4655200-9791-4a1a-ad6e-7b99e7970b16', '79D4E13E-F36B-1410-8D3F-00F6C896F66E', 'StatusText', 'nvarchar', 0,
                                       418, 0, 0,
                                       6, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field ChangePct for entity Parcel Appeal Statuses */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '18356ac5-4e93-4fe5-b1f9-eeb822e50d19', '79D4E13E-F36B-1410-8D3F-00F6C896F66E', 'ChangePct', 'decimal', 1,
                                       5, 9, 4,
                                       7, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Source for entity Parcel Appeal Statuses */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '376939c3-3192-484b-9ab3-946da4a99664', '79D4E13E-F36B-1410-8D3F-00F6C896F66E', 'Source', 'nvarchar', 1,
                                       40, 0, 0,
                                       8, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field ListAsOf for entity Parcel Appeal Statuses */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '76494be4-552a-4f85-a14e-1f2ede0b0668', '79D4E13E-F36B-1410-8D3F-00F6C896F66E', 'ListAsOf', 'date', 1,
                                       3, 10, 0,
                                       9, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field ListDisagrees for entity Parcel Appeal Statuses */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '1db9b43e-7b0a-4645-aed5-9fd9c53daddd', '79D4E13E-F36B-1410-8D3F-00F6C896F66E', 'ListDisagrees', 'bit', 1,
                                       1, 1, 0,
                                       10, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field ExemptionFiled for entity Parcel Appeal Statuses */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'db45c8da-76cc-4399-b0b7-fd49e6ee3926', '79D4E13E-F36B-1410-8D3F-00F6C896F66E', 'ExemptionFiled', 'bit', 1,
                                       1, 1, 0,
                                       11, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field BoardSourceDocumentID for entity Parcel Appeal Statuses */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'f5ead6f0-450c-4aa7-9081-c2212ec8aa42', '79D4E13E-F36B-1410-8D3F-00F6C896F66E', 'BoardSourceDocumentID', 'uniqueidentifier', 1,
                                       16, 0, 0,
                                       12, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field ListSourceDocumentID for entity Parcel Appeal Statuses */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '39786789-3dd7-4a87-9f10-1a00cced81d4', '79D4E13E-F36B-1410-8D3F-00F6C896F66E', 'ListSourceDocumentID', 'uniqueidentifier', 1,
                                       16, 0, 0,
                                       13, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field BoardOriginal for entity Parcel Appeal Statuses */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '6b1aba68-a429-45dd-83af-370150f87486', '79D4E13E-F36B-1410-8D3F-00F6C896F66E', 'BoardOriginal', 'decimal', 1,
                                       9, 18, 2,
                                       14, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field BoardDetermined for entity Parcel Appeal Statuses */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'aef18d0f-c88f-4baa-9f7e-232fdc491f33', '79D4E13E-F36B-1410-8D3F-00F6C896F66E', 'BoardDetermined', 'decimal', 1,
                                       9, 18, 2,
                                       15, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field ListBefore for entity Parcel Appeal Statuses */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '04354648-f8eb-46ce-a640-a3d54f2549b3', '79D4E13E-F36B-1410-8D3F-00F6C896F66E', 'ListBefore', 'decimal', 1,
                                       9, 18, 2,
                                       16, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field ListAfter for entity Parcel Appeal Statuses */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '897f8954-d937-4be2-8f56-6b7ce9722cfc', '79D4E13E-F36B-1410-8D3F-00F6C896F66E', 'ListAfter', 'decimal', 1,
                                       9, 18, 2,
                                       17, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to update virtual entity updated date for Parcel Appeal Statuses */
UPDATE [${flyway:defaultSchema}].[Entity] SET [__mj_UpdatedAt]=GETUTCDATE() WHERE ID='79D4E13E-F36B-1410-8D3F-00F6C896F66E';

/* Set LLM-identified PKs for Parcel Appeal Statuses: ID */
UPDATE [${flyway:defaultSchema}].[EntityField]
                        SET IsPrimaryKey=0, IsUnique=0
                        WHERE EntityID='79D4E13E-F36B-1410-8D3F-00F6C896F66E' AND IsPrimaryKey=1 AND IsSoftPrimaryKey=0;
UPDATE [${flyway:defaultSchema}].[EntityField]
                         SET IsPrimaryKey=1, IsUnique=1, IsSoftPrimaryKey=1
                         WHERE EntityID='79D4E13E-F36B-1410-8D3F-00F6C896F66E' AND Name='ID';

/* Set LLM-generated descriptions for Parcel Appeal Statuses (1 fields) */
UPDATE [${flyway:defaultSchema}].[EntityField]
                         SET Description='Composite key combining ParcelID and AssessmentYear, uniquely identifies an appeal status record'
                         WHERE EntityID='79D4E13E-F36B-1410-8D3F-00F6C896F66E' AND Name='ID';

/* Set categories for 17 fields */

-- UPDATE Entity Field Category Info Parcel Appeal Statuses.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Appeal Status ID'
WHERE 
   ID = '7DD4E13E-F36B-1410-8D3F-00F6C896F66E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Appeal Statuses.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel'
WHERE 
   ID = '6DF07106-1399-4206-AF0D-D9425745AF12' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Appeal Statuses.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'Assessment Year'
WHERE 
   ID = '9C992D5F-448A-43F4-9052-1CF9F6E80CB0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Appeal Statuses.GISParcelNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'GIS Parcel Number'
WHERE 
   ID = 'A20B4D48-0CEF-4035-9C4E-D3F7A6297E19' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Appeal Statuses.StatusCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Status',
   GeneratedFormSection = 'Category',
   DisplayName = 'Status Code',
   ExtendedType = 'Code'
WHERE 
   ID = '160ED4D5-7AE3-419D-A7B0-B61B65FAD06E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Appeal Statuses.StatusText 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Status',
   GeneratedFormSection = 'Category',
   DisplayName = 'Status'
WHERE 
   ID = 'B4655200-9791-4A1A-AD6E-7B99E7970B16' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Appeal Statuses.ChangePct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Change Percentage'
WHERE 
   ID = '18356AC5-4E93-4FE5-B1F9-EEB822E50D19' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Appeal Statuses.Source 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source',
   ExtendedType = 'Code'
WHERE 
   ID = '376939C3-3192-484B-9AB3-946DA4A99664' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Appeal Statuses.ListAsOf 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Timeline',
   GeneratedFormSection = 'Category',
   DisplayName = 'List Date'
WHERE 
   ID = '76494BE4-552A-4F85-A14E-1F2EDE0B0668' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Appeal Statuses.ListDisagrees 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Quality',
   GeneratedFormSection = 'Category',
   DisplayName = 'List Disagrees'
WHERE 
   ID = '1DB9B43E-7B0A-4645-AED5-9FD9C53DADDD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Appeal Statuses.ExemptionFiled 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Exemption Filed'
WHERE 
   ID = 'DB45C8DA-76CC-4399-B0B7-FD49E6EE3926' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Appeal Statuses.BoardSourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Document Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'Board Source Document'
WHERE 
   ID = 'F5EAD6F0-450C-4AA7-9081-C2212EC8AA42' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Appeal Statuses.ListSourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Document Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'List Source Document'
WHERE 
   ID = '39786789-3DD7-4A87-9F10-1A00CCED81D4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Appeal Statuses.BoardOriginal 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Board Original Value'
WHERE 
   ID = '6B1ABA68-A429-45DD-83AF-370150F87486' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Appeal Statuses.BoardDetermined 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Board Determined Value'
WHERE 
   ID = 'AEF18D0F-C88F-4BAA-9F7E-232FDC491F33' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Appeal Statuses.ListBefore 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'List Original Value'
WHERE 
   ID = '04354648-F8EB-46CE-A640-A3D54F2549B3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Appeal Statuses.ListAfter 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'List Entered Value'
WHERE 
   ID = '897F8954-D937-4BE2-8F56-6B7CE9722CFC' AND AutoUpdateCategory = 1;

/* Set entity icon to fa-solid fa-scale-balanced */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa-solid fa-scale-balanced', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '79D4E13E-F36B-1410-8D3F-00F6C896F66E';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('de3d8812-dc2b-467b-a292-435e0aa9370e', '79D4E13E-F36B-1410-8D3F-00F6C896F66E', 'FieldCategoryInfo', '{"Identification":{"icon":"fa-solid fa-fingerprint","description":"Fields that uniquely identify or reference the appeal status record and related parcel"},"Appeal Reference":{"icon":"fa-solid fa-link","description":"Fields that provide context about the appeal, its year, and data source"},"Appeal Status":{"icon":"fa-solid fa-circle-info","description":"Fields describing the current state and outcome of the appeal"},"Valuation Details":{"icon":"fa-solid fa-dollar-sign","description":"Fields containing assessed values before and after appeal, and calculated changes"},"Appeal Timeline":{"icon":"fa-solid fa-calendar","description":"Fields recording dates and timing information for appeals"},"Data Quality":{"icon":"fa-solid fa-exclamation-triangle","description":"Flags indicating data inconsistencies or data quality issues"},"Appeal Details":{"icon":"fa-solid fa-file-invoice","description":"Fields describing specific appeal forms and requests (exemptions, etc.)"},"Document Reference":{"icon":"fa-solid fa-file","description":"References to source documents backing the appeal information"},"Parcel Identification":{"icon":"fa-solid fa-location-dot","description":"Fields identifying the property location via GIS and parcel numbering systems"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('723db2c6-2fb8-4288-b71c-1a1a2dd27aa9', '79D4E13E-F36B-1410-8D3F-00F6C896F66E', 'FieldCategoryIcons', '{"Identification":"fa-solid fa-fingerprint","Appeal Reference":"fa-solid fa-link","Appeal Status":"fa-solid fa-circle-info","Valuation Details":"fa-solid fa-dollar-sign","Appeal Timeline":"fa-solid fa-calendar","Data Quality":"fa-solid fa-exclamation-triangle","Appeal Details":"fa-solid fa-file-invoice","Document Reference":"fa-solid fa-file","Parcel Identification":"fa-solid fa-location-dot"}', GETUTCDATE(), GETUTCDATE());

/* Update entity timestamp for Parcel Appeal Statuses after LLM decoration */
UPDATE [${flyway:defaultSchema}].[Entity] SET [__mj_UpdatedAt]=GETUTCDATE() WHERE ID='79D4E13E-F36B-1410-8D3F-00F6C896F66E';

/* Index for Foreign Keys for AppealFiling */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Filings
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key SourceDocumentID in table AppealFiling
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealFiling_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealFiling]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealFiling_SourceDocumentID ON [indiana_tax].[AppealFiling] ([SourceDocumentID]);

-- Index for foreign key ParcelID in table AppealFiling
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealFiling_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealFiling]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealFiling_ParcelID ON [indiana_tax].[AppealFiling] ([ParcelID]);

/* SQL text to update entity field related entity name field map for entity field ID 0CDD44B6-AB37-423B-B9F3-8502050D43EA */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='0CDD44B6-AB37-423B-B9F3-8502050D43EA', @RelatedEntityNameFieldMap='SourceDocument';

/* SQL text to update entity field related entity name field map for entity field ID 8FAD8D3A-D3A9-45C2-94B9-0F608AC133E6 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='8FAD8D3A-D3A9-45C2-94B9-0F608AC133E6', @RelatedEntityNameFieldMap='Parcel';

/* Base View SQL for Appeal Filings */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Filings
-- Item: vwAppealFilings
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Appeal Filings
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  AppealFiling
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwAppealFilings]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwAppealFilings];
GO

CREATE VIEW [indiana_tax].[vwAppealFilings]
AS
SELECT
    a.*,
    indianataxSourceDocument_SourceDocumentID.[Title] AS [SourceDocument],
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel]
FROM
    [indiana_tax].[AppealFiling] AS a
INNER JOIN
    [indiana_tax].[SourceDocument] AS indianataxSourceDocument_SourceDocumentID
  ON
    [a].[SourceDocumentID] = indianataxSourceDocument_SourceDocumentID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [a].[ParcelID] = indianataxParcel_ParcelID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwAppealFilings] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Appeal Filings */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Filings
-- Item: Permissions for vwAppealFilings
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwAppealFilings] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Appeal Filings */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Filings
-- Item: spCreateAppealFiling
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR AppealFiling
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateAppealFiling]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateAppealFiling];
GO

CREATE PROCEDURE [indiana_tax].[spCreateAppealFiling]
    @ID uniqueidentifier = NULL,
    @SourceDocumentID uniqueidentifier,
    @AssessmentYear int,
    @RowNumber int,
    @LocalParcelNumber nvarchar(40),
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @AppealType nvarchar(40),
    @FormKind nvarchar(12),
    @ListStatus nchar(1),
    @AssessmentBefore_Clear bit = 0,
    @AssessmentBefore decimal(18, 2) = NULL,
    @AssessmentAfter_Clear bit = 0,
    @AssessmentAfter decimal(18, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[AppealFiling]
            (
                [ID],
                [SourceDocumentID],
                [AssessmentYear],
                [RowNumber],
                [LocalParcelNumber],
                [ParcelID],
                [AppealType],
                [FormKind],
                [ListStatus],
                [AssessmentBefore],
                [AssessmentAfter]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @SourceDocumentID,
                @AssessmentYear,
                @RowNumber,
                @LocalParcelNumber,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                @AppealType,
                @FormKind,
                @ListStatus,
                CASE WHEN @AssessmentBefore_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentBefore, NULL) END,
                CASE WHEN @AssessmentAfter_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentAfter, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[AppealFiling]
            (
                [SourceDocumentID],
                [AssessmentYear],
                [RowNumber],
                [LocalParcelNumber],
                [ParcelID],
                [AppealType],
                [FormKind],
                [ListStatus],
                [AssessmentBefore],
                [AssessmentAfter]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @SourceDocumentID,
                @AssessmentYear,
                @RowNumber,
                @LocalParcelNumber,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                @AppealType,
                @FormKind,
                @ListStatus,
                CASE WHEN @AssessmentBefore_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentBefore, NULL) END,
                CASE WHEN @AssessmentAfter_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentAfter, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwAppealFilings] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateAppealFiling] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Appeal Filings */

GRANT EXECUTE ON [indiana_tax].[spCreateAppealFiling] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Appeal Filings */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Filings
-- Item: spUpdateAppealFiling
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR AppealFiling
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateAppealFiling]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateAppealFiling];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateAppealFiling]
    @ID uniqueidentifier,
    @SourceDocumentID uniqueidentifier = NULL,
    @AssessmentYear int = NULL,
    @RowNumber int = NULL,
    @LocalParcelNumber nvarchar(40) = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @AppealType nvarchar(40) = NULL,
    @FormKind nvarchar(12) = NULL,
    @ListStatus nchar(1) = NULL,
    @AssessmentBefore_Clear bit = 0,
    @AssessmentBefore decimal(18, 2) = NULL,
    @AssessmentAfter_Clear bit = 0,
    @AssessmentAfter decimal(18, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealFiling]
    SET
        [SourceDocumentID] = ISNULL(@SourceDocumentID, [SourceDocumentID]),
        [AssessmentYear] = ISNULL(@AssessmentYear, [AssessmentYear]),
        [RowNumber] = ISNULL(@RowNumber, [RowNumber]),
        [LocalParcelNumber] = ISNULL(@LocalParcelNumber, [LocalParcelNumber]),
        [ParcelID] = CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, [ParcelID]) END,
        [AppealType] = ISNULL(@AppealType, [AppealType]),
        [FormKind] = ISNULL(@FormKind, [FormKind]),
        [ListStatus] = ISNULL(@ListStatus, [ListStatus]),
        [AssessmentBefore] = CASE WHEN @AssessmentBefore_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentBefore, [AssessmentBefore]) END,
        [AssessmentAfter] = CASE WHEN @AssessmentAfter_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentAfter, [AssessmentAfter]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwAppealFilings] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwAppealFilings]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealFiling] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the AppealFiling table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateAppealFiling]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateAppealFiling];
GO
CREATE TRIGGER [indiana_tax].trgUpdateAppealFiling
ON [indiana_tax].[AppealFiling]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealFiling]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[AppealFiling] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Appeal Filings */

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealFiling] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Appeal Filings */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Filings
-- Item: spDeleteAppealFiling
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR AppealFiling
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteAppealFiling]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteAppealFiling];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteAppealFiling]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[AppealFiling]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteAppealFiling] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Appeal Filings */

GRANT EXECUTE ON [indiana_tax].[spDeleteAppealFiling] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4c314a47-a7d9-420f-a150-5dc69825ab7d' OR (EntityID = '3A6B1112-13AF-4CEA-BD20-CB592D83E13F' AND Name = 'SourceDocument')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4c314a47-a7d9-420f-a150-5dc69825ab7d',
            '3A6B1112-13AF-4CEA-BD20-CB592D83E13F', -- Entity: Appeal Filings
            100027,
            'SourceDocument',
            'Source Document',
            NULL,
            'nvarchar',
            1000,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '83954d50-6873-47d3-8efd-566c47166fea' OR (EntityID = '3A6B1112-13AF-4CEA-BD20-CB592D83E13F' AND Name = 'Parcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '83954d50-6873-47d3-8efd-566c47166fea',
            '3A6B1112-13AF-4CEA-BD20-CB592D83E13F', -- Entity: Appeal Filings
            100028,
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
               WHERE ID = '213599DC-C273-420B-A0AB-95C2283A61F4'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'A49DB786-2700-4D0E-A53C-88E6F4CF2770'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '213599DC-C273-420B-A0AB-95C2283A61F4'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '415A89A0-6AA7-4FA5-BD0F-831CB9F9DEC5'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '47F3DEF0-C5DD-4D35-BD5C-2B8BF617DFD6'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'EA7DEB75-92C7-4F87-A7BD-C696807690E6'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'AA4C6ED4-B9AE-41BB-9070-B9B32026139E'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '3252EAFE-476C-4830-ABF9-2475BCA0B9DC'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '213599DC-C273-420B-A0AB-95C2283A61F4'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '415A89A0-6AA7-4FA5-BD0F-831CB9F9DEC5'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '213599DC-C273-420B-A0AB-95C2283A61F4'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '415A89A0-6AA7-4FA5-BD0F-831CB9F9DEC5'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 15 fields */

-- UPDATE Entity Field Category Info Appeal Filings.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Filing Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '64E44299-EA7C-4003-8E34-A0B4A4EFB5A7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Filings.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Filing Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0CDD44B6-AB37-423B-B9F3-8502050D43EA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Filings.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Filing Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A49DB786-2700-4D0E-A53C-88E6F4CF2770' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Filings.RowNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Filing Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2AB80D9A-CD18-4716-B7E4-8D33EDB827FA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Filings.LocalParcelNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '213599DC-C273-420B-A0AB-95C2283A61F4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Filings.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8FAD8D3A-D3A9-45C2-94B9-0F608AC133E6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Filings.AppealType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Classification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '415A89A0-6AA7-4FA5-BD0F-831CB9F9DEC5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Filings.FormKind 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Classification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '47F3DEF0-C5DD-4D35-BD5C-2B8BF617DFD6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Filings.ListStatus 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Classification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'EA7DEB75-92C7-4F87-A7BD-C696807690E6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Filings.AssessmentBefore 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AA4C6ED4-B9AE-41BB-9070-B9B32026139E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Filings.AssessmentAfter 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3252EAFE-476C-4830-ABF9-2475BCA0B9DC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Filings.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '82B703B4-FAE8-4A0F-97E1-F14FEF292DA7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Filings.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '888444EC-2985-4B60-9CC9-0FDB1DA551D0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Filings.SourceDocument 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Filing Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4C314A47-A7D9-420F-A150-5DC69825AB7D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Filings.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '83954D50-6873-47D3-8EFD-566C47166FEA' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-file-alt */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-file-alt', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '3A6B1112-13AF-4CEA-BD20-CB592D83E13F';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('7bbeb1be-6d29-4d88-9bc3-24eee9e99f05', '3A6B1112-13AF-4CEA-BD20-CB592D83E13F', 'FieldCategoryInfo', '{"Appeal Filing Details":{"icon":"fa fa-file-alt","description":"Core appeal filing information including ID, source document, year, and file row tracking"},"Property Identification":{"icon":"fa fa-map-marker-alt","description":"Property and parcel identification including local parcel number and GIS parcel reference"},"Appeal Classification":{"icon":"fa fa-list","description":"Appeal type, form classification, and current status from county records"},"Valuation Details":{"icon":"fa fa-dollar-sign","description":"Assessed property values before and after appeal determination"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields for record lifecycle"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('bcb5cbd3-fd8c-4e6c-b32a-d8f6884efe08', '3A6B1112-13AF-4CEA-BD20-CB592D83E13F', 'FieldCategoryIcons', '{"Appeal Filing Details":"fa fa-file-alt","Property Identification":"fa fa-map-marker-alt","Appeal Classification":"fa fa-list","Valuation Details":"fa fa-dollar-sign","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '3A6B1112-13AF-4CEA-BD20-CB592D83E13F';

