/* SQL generated to create new entity Appeal Rec Notes */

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
         '3af2631a-c17d-4db0-a857-865cdb96cf6f',
         'Appeal Rec Notes',
         NULL,
         'Appeal Rec Notes: the one-to-two sentence rep note per subject and year for the appeal recommendation (appeal review part 3).',
         NULL,
         'AppealRecNote',
         'vwAppealRecNotes',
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

/* SQL generated to add new entity Appeal Rec Notes to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '3af2631a-c17d-4db0-a857-865cdb96cf6f', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Rec Notes for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('3af2631a-c17d-4db0-a857-865cdb96cf6f', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Rec Notes for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('3af2631a-c17d-4db0-a857-865cdb96cf6f', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Rec Notes for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('3af2631a-c17d-4db0-a857-865cdb96cf6f', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealRecNote */
ALTER TABLE [indiana_tax].[AppealRecNote] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealRecNote */
UPDATE [indiana_tax].[AppealRecNote] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealRecNote */
ALTER TABLE [indiana_tax].[AppealRecNote] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealRecNote */
ALTER TABLE [indiana_tax].[AppealRecNote] ADD CONSTRAINT [DF_indiana_tax_AppealRecNote___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealRecNote */
ALTER TABLE [indiana_tax].[AppealRecNote] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealRecNote */
UPDATE [indiana_tax].[AppealRecNote] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealRecNote */
ALTER TABLE [indiana_tax].[AppealRecNote] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealRecNote */
ALTER TABLE [indiana_tax].[AppealRecNote] ADD CONSTRAINT [DF_indiana_tax_AppealRecNote___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 23 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '976b06c7-aad6-4d26-84fb-14194e4167af' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'RecNoteID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '976b06c7-aad6-4d26-84fb-14194e4167af',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100153,
            'RecNoteID',
            'Rec Note ID',
            NULL,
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
            NULL,
            NULL,
            0,
            0,
            0,
            0,
            0,
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f381f946-f8cf-4cb8-8a20-dc4d1cb2d411' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'RecNoteText')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f381f946-f8cf-4cb8-8a20-dc4d1cb2d411',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100154,
            'RecNoteText',
            'Rec Note Text',
            NULL,
            'nvarchar',
            1200,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b2178f9b-17ae-4368-bb8b-0ac5678ee4f7' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'RecNoteOrigin')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b2178f9b-17ae-4368-bb8b-0ac5678ee4f7',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100155,
            'RecNoteOrigin',
            'Rec Note Origin',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1472acf9-92ea-4ae1-b038-bc966a53f21d' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'RecNoteFactsChangedSinceEdit')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1472acf9-92ea-4ae1-b038-bc966a53f21d',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100156,
            'RecNoteFactsChangedSinceEdit',
            'Rec Note Facts Changed Since Edit',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2d72ab93-74e2-47e6-9a57-b4751274e5b0' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2d72ab93-74e2-47e6-9a57-b4751274e5b0',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'fd9cdcfc-0217-4ca8-8496-57f6de16442e' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = 'SubjectKind')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'fd9cdcfc-0217-4ca8-8496-57f6de16442e',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
            100002,
            'SubjectKind',
            'Subject Kind',
            'Parcel (a standalone parcel or a provisional group, keyed by its lead parcel) or Property (a confirmed property); keyed like AppealRecommendationNote so a note survives recommendation rebuilds.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'acefd433-898d-4ce3-8a13-b7f12d1d2c1b' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = 'ParcelID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'acefd433-898d-4ce3-8a13-b7f12d1d2c1b',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
            100003,
            'ParcelID',
            'Parcel ID',
            'The subject''s lead parcel, for SubjectKind Parcel.',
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
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1f17c680-55c8-4297-af45-22730aafcb37' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = 'PropertyID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1f17c680-55c8-4297-af45-22730aafcb37',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
            100004,
            'PropertyID',
            'Property ID',
            'The confirmed property, for SubjectKind Property.',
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
            '60CE2DDA-DDB0-4445-BE61-4303D0174B8C',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5699ac58-2ccb-422e-84ad-ef9d8ac32d75' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = 'AssessmentYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5699ac58-2ccb-422e-84ad-ef9d8ac32d75',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
            100005,
            'AssessmentYear',
            'Assessment Year',
            'The assessment year the note is about.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '20051f3f-e60d-4f60-b853-704972247542' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = 'NoteText')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '20051f3f-e60d-4f60-b853-704972247542',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
            100006,
            'NoteText',
            'Note Text',
            'The note shown in the Appeal Rec Notes column: one to two sentences opening with the Auto Rec word (Yes / Maybe / No / Not read).',
            'nvarchar',
            1200,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7bc93584-1ee6-4587-b0f3-f41261dbde00' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = 'Origin')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7bc93584-1ee6-4587-b0f3-f41261dbde00',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
            100007,
            'Origin',
            'Origin',
            'drafted (a writing-model draft that passed the checker), template (the fallback sentence built from the fact sheet) or edited (a rep''s words).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7a33366e-2ee0-44e0-ba3b-5741d3a9cd08' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = 'DraftText')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7a33366e-2ee0-44e0-ba3b-5741d3a9cd08',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
            100008,
            'DraftText',
            'Draft Text',
            'The last machine note (drafted or template), kept under an edit so the rep can revert to it.',
            'nvarchar',
            1200,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a25847ec-fc6b-481c-96fc-1696afc31b7e' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = 'DraftOrigin')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a25847ec-fc6b-481c-96fc-1696afc31b7e',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
            100009,
            'DraftOrigin',
            'Draft Origin',
            'drafted or template: the origin of DraftText, restored by Revert.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b2f6b8ab-2bf4-4c6d-b5b5-f0f161875568' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = 'FactSheet')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b2f6b8ab-2bf4-4c6d-b5b5-f0f161875568',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
            100010,
            'FactSheet',
            'Fact Sheet',
            'The fact sheet the note was built from (JSON: items with id, kind, text, values, source documents). Never a sale price, the ask, savings at the ask or the floor value (IC 6-1.1-35-9; spec §9.2).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '60299009-08e2-46c7-860c-e49110b95e69' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = 'FactSheetHash')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '60299009-08e2-46c7-860c-e49110b95e69',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
            100011,
            'FactSheetHash',
            'Fact Sheet Hash',
            'SHA-256 of the canonical fact sheet; a changed hash redrafts the note (an edited note is flagged instead).',
            'char',
            64,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c4797a3d-38ba-487a-a67d-d132c831cb7a' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = 'AppealRecommendationID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c4797a3d-38ba-487a-a67d-d132c831cb7a',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
            100012,
            'AppealRecommendationID',
            'Appeal Recommendation ID',
            'The recommendation the note was written for.',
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
            NULL,
            NULL,
            0,
            0,
            0,
            0,
            0,
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'fe7d743b-d827-4da3-9ec5-541adb2492fb' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = 'RuleVersion')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'fe7d743b-d827-4da3-9ec5-541adb2492fb',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
            100013,
            'RuleVersion',
            'Rule Version',
            'The recommendation rule version (MethodologyVersion) the note was written against.',
            'nvarchar',
            120,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3cb7f0b0-3c28-435c-88e9-9df162b61828' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = 'AIPromptRunID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3cb7f0b0-3c28-435c-88e9-9df162b61828',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
            100014,
            'AIPromptRunID',
            'AI Prompt Run ID',
            'The last MJ: AI Prompt Runs row for this draft (model, tokens, cost); null for a template-only subject.',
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
            NULL,
            NULL,
            0,
            0,
            0,
            0,
            0,
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bfc4e891-939d-457b-9a7a-eff7f631a93c' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = 'CheckResult')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bfc4e891-939d-457b-9a7a-eff7f631a93c',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
            100015,
            'CheckResult',
            'Check Result',
            'The checker''s failures when the note fell back to the template; null when a draft passed or no model was called.',
            'nvarchar',
            2000,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '82a9ac77-0955-401f-b1da-3b9fdd193716' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = 'FactsChangedSinceEdit')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '82a9ac77-0955-401f-b1da-3b9fdd193716',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
            100016,
            'FactsChangedSinceEdit',
            'Facts Changed Since Edit',
            '1 when the facts changed after a rep edited the note: the reps text is kept and the fresh draft is in DraftText.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '596b9463-739f-41fc-945a-706ee29cab11' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = 'EditedByUserID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '596b9463-739f-41fc-945a-706ee29cab11',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
            100017,
            'EditedByUserID',
            'Edited By User ID',
            'The user who edited the note (Origin edited).',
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
            'E1238F34-2837-EF11-86D4-6045BDEE16E6',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a5b3d83b-79cf-47cf-96e2-4770537a7c93' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a5b3d83b-79cf-47cf-96e2-4770537a7c93',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
            100018,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '89943aad-5013-407e-b6e4-46826eb8fd2a' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '89943aad-5013-407e-b6e4-46826eb8fd2a',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
            100019,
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

/* SQL text to insert entity field value with ID 2696303f-c2ad-437a-9308-3a7c35e04a1e */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('2696303f-c2ad-437a-9308-3a7c35e04a1e', '7BC93584-1EE6-4587-B0F3-F41261DBDE00', 1, 'drafted', 'drafted', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 521905d3-5ac0-491d-b80b-e28c3a345afb */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('521905d3-5ac0-491d-b80b-e28c3a345afb', '7BC93584-1EE6-4587-B0F3-F41261DBDE00', 2, 'edited', 'edited', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 1b62b655-6a97-4322-bf60-2bde7453d19e */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('1b62b655-6a97-4322-bf60-2bde7453d19e', '7BC93584-1EE6-4587-B0F3-F41261DBDE00', 3, 'template', 'template', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 7BC93584-1EE6-4587-B0F3-F41261DBDE00 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='7BC93584-1EE6-4587-B0F3-F41261DBDE00';

/* SQL text to insert entity field value with ID 5d177d1b-ca3c-4f04-8efb-09e0d8fd65f8 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('5d177d1b-ca3c-4f04-8efb-09e0d8fd65f8', 'A25847EC-FC6B-481C-96FC-1696AFC31B7E', 1, 'drafted', 'drafted', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID c8cbeb01-3446-49cf-8110-25d21edfc3f2 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('c8cbeb01-3446-49cf-8110-25d21edfc3f2', 'A25847EC-FC6B-481C-96FC-1696AFC31B7E', 2, 'template', 'template', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID A25847EC-FC6B-481C-96FC-1696AFC31B7E */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='A25847EC-FC6B-481C-96FC-1696AFC31B7E';


/* Create Entity Relationship: Properties -> Appeal Rec Notes (One To Many via PropertyID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '4afb62fc-a240-4a8b-bb07-8e2a139b0c29'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('4afb62fc-a240-4a8b-bb07-8e2a139b0c29', '60CE2DDA-DDB0-4445-BE61-4303D0174B8C', '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', 'PropertyID', 'One To Many', 1, 1, 7, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: MJ: Users -> Appeal Rec Notes (One To Many via EditedByUserID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '6c6eb17c-022c-4846-bfc6-7d7a28d78a69'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('6c6eb17c-022c-4846-bfc6-7d7a28d78a69', 'E1238F34-2837-EF11-86D4-6045BDEE16E6', '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', 'EditedByUserID', 'One To Many', 1, 1, 113, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Parcels -> Appeal Rec Notes (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '29d98d39-3179-4e5d-b83b-39d60c5de1fe'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('29d98d39-3179-4e5d-b83b-39d60c5de1fe', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', 'ParcelID', 'One To Many', 1, 1, 42, GETUTCDATE(), GETUTCDATE())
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

/* SQL text to update virtual entity field RecNoteID for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=77,
                                    Type='uniqueidentifier',
                                    AllowsNull=1,
                                    
                                    Length=16,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = '976B06C7-AAD6-4D26-84FB-14194E4167AF';

/* SQL text to update virtual entity field RecNoteText for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=78,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=1200,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = 'F381F946-F8CF-4CB8-8A20-DC4D1CB2D411';

/* SQL text to update virtual entity field RecNoteOrigin for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=79,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=20,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = 'B2178F9B-17AE-4368-BB8B-0AC5678EE4F7';

/* SQL text to update virtual entity field RecNoteFactsChangedSinceEdit for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=80,
                                    Type='bit',
                                    AllowsNull=1,
                                    
                                    Length=1,
                                    Precision=1,
                                    Scale=0
                                  WHERE
                                    ID = '1472ACF9-92EA-4AE1-B038-BC966A53F21D';

/* SQL text to update virtual entity updated date for Appeal Recommendation List */
UPDATE [${flyway:defaultSchema}].[Entity] SET [__mj_UpdatedAt]=GETUTCDATE() WHERE ID='BBF5B03E-F36B-1410-8D3F-00F6C896F66E';

/* Index for Foreign Keys for AppealRecNote */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Rec Notes
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table AppealRecNote
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealRecNote_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealRecNote]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealRecNote_ParcelID ON [indiana_tax].[AppealRecNote] ([ParcelID]);

-- Index for foreign key PropertyID in table AppealRecNote
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealRecNote_PropertyID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealRecNote]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealRecNote_PropertyID ON [indiana_tax].[AppealRecNote] ([PropertyID]);

-- Index for foreign key EditedByUserID in table AppealRecNote
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealRecNote_EditedByUserID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealRecNote]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealRecNote_EditedByUserID ON [indiana_tax].[AppealRecNote] ([EditedByUserID]);

/* SQL text to update entity field related entity name field map for entity field ID ACEFD433-898D-4CE3-8A13-B7F12D1D2C1B */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='ACEFD433-898D-4CE3-8A13-B7F12D1D2C1B', @RelatedEntityNameFieldMap='Parcel';

/* SQL text to update entity field related entity name field map for entity field ID 1F17C680-55C8-4297-AF45-22730AAFCB37 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='1F17C680-55C8-4297-AF45-22730AAFCB37', @RelatedEntityNameFieldMap='Property';

/* SQL text to update entity field related entity name field map for entity field ID 596B9463-739F-41FC-945A-706EE29CAB11 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='596B9463-739F-41FC-945A-706EE29CAB11', @RelatedEntityNameFieldMap='EditedByUser';

/* Base View SQL for Appeal Rec Notes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Rec Notes
-- Item: vwAppealRecNotes
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Appeal Rec Notes
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  AppealRecNote
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwAppealRecNotes]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwAppealRecNotes];
GO

CREATE VIEW [indiana_tax].[vwAppealRecNotes]
AS
SELECT
    a.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    indianataxProperty_PropertyID.[Name] AS [Property],
    MJUser_EditedByUserID.[Name] AS [EditedByUser]
FROM
    [indiana_tax].[AppealRecNote] AS a
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [a].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[Property] AS indianataxProperty_PropertyID
  ON
    [a].[PropertyID] = indianataxProperty_PropertyID.[ID]
LEFT OUTER JOIN
    [${flyway:defaultSchema}].[User] AS MJUser_EditedByUserID
  ON
    [a].[EditedByUserID] = MJUser_EditedByUserID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwAppealRecNotes] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Appeal Rec Notes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Rec Notes
-- Item: Permissions for vwAppealRecNotes
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwAppealRecNotes] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Appeal Rec Notes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Rec Notes
-- Item: spCreateAppealRecNote
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR AppealRecNote
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateAppealRecNote]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateAppealRecNote];
GO

CREATE PROCEDURE [indiana_tax].[spCreateAppealRecNote]
    @ID uniqueidentifier = NULL,
    @SubjectKind nvarchar(10),
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @PropertyID_Clear bit = 0,
    @PropertyID uniqueidentifier = NULL,
    @AssessmentYear int,
    @NoteText nvarchar(600),
    @Origin nvarchar(10),
    @DraftText_Clear bit = 0,
    @DraftText nvarchar(600) = NULL,
    @DraftOrigin_Clear bit = 0,
    @DraftOrigin nvarchar(10) = NULL,
    @FactSheet nvarchar(MAX),
    @FactSheetHash char(64),
    @AppealRecommendationID uniqueidentifier,
    @RuleVersion nvarchar(60),
    @AIPromptRunID_Clear bit = 0,
    @AIPromptRunID uniqueidentifier = NULL,
    @CheckResult_Clear bit = 0,
    @CheckResult nvarchar(1000) = NULL,
    @FactsChangedSinceEdit bit = NULL,
    @EditedByUserID_Clear bit = 0,
    @EditedByUserID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[AppealRecNote]
            (
                [ID],
                [SubjectKind],
                [ParcelID],
                [PropertyID],
                [AssessmentYear],
                [NoteText],
                [Origin],
                [DraftText],
                [DraftOrigin],
                [FactSheet],
                [FactSheetHash],
                [AppealRecommendationID],
                [RuleVersion],
                [AIPromptRunID],
                [CheckResult],
                [FactsChangedSinceEdit],
                [EditedByUserID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @SubjectKind,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @PropertyID_Clear = 1 THEN NULL ELSE ISNULL(@PropertyID, NULL) END,
                @AssessmentYear,
                @NoteText,
                @Origin,
                CASE WHEN @DraftText_Clear = 1 THEN NULL ELSE ISNULL(@DraftText, NULL) END,
                CASE WHEN @DraftOrigin_Clear = 1 THEN NULL ELSE ISNULL(@DraftOrigin, NULL) END,
                @FactSheet,
                @FactSheetHash,
                @AppealRecommendationID,
                @RuleVersion,
                CASE WHEN @AIPromptRunID_Clear = 1 THEN NULL ELSE ISNULL(@AIPromptRunID, NULL) END,
                CASE WHEN @CheckResult_Clear = 1 THEN NULL ELSE ISNULL(@CheckResult, NULL) END,
                ISNULL(@FactsChangedSinceEdit, 0),
                CASE WHEN @EditedByUserID_Clear = 1 THEN NULL ELSE ISNULL(@EditedByUserID, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[AppealRecNote]
            (
                [SubjectKind],
                [ParcelID],
                [PropertyID],
                [AssessmentYear],
                [NoteText],
                [Origin],
                [DraftText],
                [DraftOrigin],
                [FactSheet],
                [FactSheetHash],
                [AppealRecommendationID],
                [RuleVersion],
                [AIPromptRunID],
                [CheckResult],
                [FactsChangedSinceEdit],
                [EditedByUserID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @SubjectKind,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @PropertyID_Clear = 1 THEN NULL ELSE ISNULL(@PropertyID, NULL) END,
                @AssessmentYear,
                @NoteText,
                @Origin,
                CASE WHEN @DraftText_Clear = 1 THEN NULL ELSE ISNULL(@DraftText, NULL) END,
                CASE WHEN @DraftOrigin_Clear = 1 THEN NULL ELSE ISNULL(@DraftOrigin, NULL) END,
                @FactSheet,
                @FactSheetHash,
                @AppealRecommendationID,
                @RuleVersion,
                CASE WHEN @AIPromptRunID_Clear = 1 THEN NULL ELSE ISNULL(@AIPromptRunID, NULL) END,
                CASE WHEN @CheckResult_Clear = 1 THEN NULL ELSE ISNULL(@CheckResult, NULL) END,
                ISNULL(@FactsChangedSinceEdit, 0),
                CASE WHEN @EditedByUserID_Clear = 1 THEN NULL ELSE ISNULL(@EditedByUserID, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwAppealRecNotes] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateAppealRecNote] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Appeal Rec Notes */

GRANT EXECUTE ON [indiana_tax].[spCreateAppealRecNote] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Appeal Rec Notes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Rec Notes
-- Item: spUpdateAppealRecNote
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR AppealRecNote
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateAppealRecNote]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateAppealRecNote];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateAppealRecNote]
    @ID uniqueidentifier,
    @SubjectKind nvarchar(10) = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @PropertyID_Clear bit = 0,
    @PropertyID uniqueidentifier = NULL,
    @AssessmentYear int = NULL,
    @NoteText nvarchar(600) = NULL,
    @Origin nvarchar(10) = NULL,
    @DraftText_Clear bit = 0,
    @DraftText nvarchar(600) = NULL,
    @DraftOrigin_Clear bit = 0,
    @DraftOrigin nvarchar(10) = NULL,
    @FactSheet nvarchar(MAX) = NULL,
    @FactSheetHash char(64) = NULL,
    @AppealRecommendationID uniqueidentifier = NULL,
    @RuleVersion nvarchar(60) = NULL,
    @AIPromptRunID_Clear bit = 0,
    @AIPromptRunID uniqueidentifier = NULL,
    @CheckResult_Clear bit = 0,
    @CheckResult nvarchar(1000) = NULL,
    @FactsChangedSinceEdit bit = NULL,
    @EditedByUserID_Clear bit = 0,
    @EditedByUserID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealRecNote]
    SET
        [SubjectKind] = ISNULL(@SubjectKind, [SubjectKind]),
        [ParcelID] = CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, [ParcelID]) END,
        [PropertyID] = CASE WHEN @PropertyID_Clear = 1 THEN NULL ELSE ISNULL(@PropertyID, [PropertyID]) END,
        [AssessmentYear] = ISNULL(@AssessmentYear, [AssessmentYear]),
        [NoteText] = ISNULL(@NoteText, [NoteText]),
        [Origin] = ISNULL(@Origin, [Origin]),
        [DraftText] = CASE WHEN @DraftText_Clear = 1 THEN NULL ELSE ISNULL(@DraftText, [DraftText]) END,
        [DraftOrigin] = CASE WHEN @DraftOrigin_Clear = 1 THEN NULL ELSE ISNULL(@DraftOrigin, [DraftOrigin]) END,
        [FactSheet] = ISNULL(@FactSheet, [FactSheet]),
        [FactSheetHash] = ISNULL(@FactSheetHash, [FactSheetHash]),
        [AppealRecommendationID] = ISNULL(@AppealRecommendationID, [AppealRecommendationID]),
        [RuleVersion] = ISNULL(@RuleVersion, [RuleVersion]),
        [AIPromptRunID] = CASE WHEN @AIPromptRunID_Clear = 1 THEN NULL ELSE ISNULL(@AIPromptRunID, [AIPromptRunID]) END,
        [CheckResult] = CASE WHEN @CheckResult_Clear = 1 THEN NULL ELSE ISNULL(@CheckResult, [CheckResult]) END,
        [FactsChangedSinceEdit] = ISNULL(@FactsChangedSinceEdit, [FactsChangedSinceEdit]),
        [EditedByUserID] = CASE WHEN @EditedByUserID_Clear = 1 THEN NULL ELSE ISNULL(@EditedByUserID, [EditedByUserID]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwAppealRecNotes] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwAppealRecNotes]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealRecNote] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the AppealRecNote table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateAppealRecNote]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateAppealRecNote];
GO
CREATE TRIGGER [indiana_tax].trgUpdateAppealRecNote
ON [indiana_tax].[AppealRecNote]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealRecNote]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[AppealRecNote] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Appeal Rec Notes */

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealRecNote] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Appeal Rec Notes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Rec Notes
-- Item: spDeleteAppealRecNote
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR AppealRecNote
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteAppealRecNote]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteAppealRecNote];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteAppealRecNote]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[AppealRecNote]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteAppealRecNote] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Appeal Rec Notes */

GRANT EXECUTE ON [indiana_tax].[spDeleteAppealRecNote] TO [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Appeal Recommendation List */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendation List
-- Item: Permissions for vwAppealRecommendationList
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwAppealRecommendationList] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* SQL text to insert 3 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '241a10ab-a03a-416c-a9ca-571ff6d9c4f8' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = 'Parcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '241a10ab-a03a-416c-a9ca-571ff6d9c4f8',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
            100039,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '043f1f09-8b04-46be-81e6-55e2bd639b85' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = 'Property')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '043f1f09-8b04-46be-81e6-55e2bd639b85',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
            100040,
            'Property',
            'Property',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b9dfe5be-c672-45c7-9e34-7b3644b7f20d' OR (EntityID = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F' AND Name = 'EditedByUser')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b9dfe5be-c672-45c7-9e34-7b3644b7f20d',
            '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', -- Entity: Appeal Rec Notes
            100041,
            'EditedByUser',
            'Edited By User',
            NULL,
            'nvarchar',
            200,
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
               WHERE ID = '20051F3F-E60D-4F60-B853-704972247542'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'FD9CDCFC-0217-4CA8-8496-57F6DE16442E'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '5699AC58-2CCB-422E-84AD-EF9D8AC32D75'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '20051F3F-E60D-4F60-B853-704972247542'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '7BC93584-1EE6-4587-B0F3-F41261DBDE00'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '20051F3F-E60D-4F60-B853-704972247542'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

/* Set categories for 22 fields */

-- UPDATE Entity Field Category Info Appeal Rec Notes.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2D72AB93-74E2-47E6-9A57-B4751274E5B0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Rec Notes.SubjectKind 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Subject',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FD9CDCFC-0217-4CA8-8496-57F6DE16442E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Rec Notes.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Subject',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'ACEFD433-898D-4CE3-8A13-B7F12D1D2C1B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Rec Notes.PropertyID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Subject',
   GeneratedFormSection = 'Category',
   DisplayName = 'Property',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1F17C680-55C8-4297-AF45-22730AAFCB37' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Rec Notes.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Subject',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5699AC58-2CCB-422E-84AD-EF9D8AC32D75' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Rec Notes.NoteText 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Recommendation Note',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '20051F3F-E60D-4F60-B853-704972247542' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Rec Notes.Origin 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Note Generation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7BC93584-1EE6-4587-B0F3-F41261DBDE00' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Rec Notes.DraftText 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Note Generation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7A33366E-2EE0-44E0-BA3B-5741D3A9CD08' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Rec Notes.DraftOrigin 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Note Generation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A25847EC-FC6B-481C-96FC-1696AFC31B7E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Rec Notes.FactSheet 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Note Generation',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = 'B2F6B8AB-2BF4-4C6D-B5B5-F0F161875568' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Rec Notes.FactSheetHash 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Note Generation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '60299009-08E2-46C7-860C-E49110B95E69' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Rec Notes.AppealRecommendationID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Recommendation Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'Appeal Recommendation',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C4797A3D-38BA-487A-A67D-D132C831CB7A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Rec Notes.RuleVersion 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Recommendation Reference',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FE7D743B-D827-4DA3-9EC5-541ADB2492FB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Rec Notes.AIPromptRunID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Recommendation Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'AI Prompt Run',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3CB7F0B0-3C28-435C-88E9-9DF162B61828' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Rec Notes.CheckResult 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Note Generation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BFC4E891-939D-457B-9A7A-EFF7F631A93C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Rec Notes.FactsChangedSinceEdit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Note Generation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '82A9AC77-0955-401F-B1DA-3B9FDD193716' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Rec Notes.EditedByUserID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Edit History',
   GeneratedFormSection = 'Category',
   DisplayName = 'Edited By User',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '596B9463-739F-41FC-945A-706EE29CAB11' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Rec Notes.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A5B3D83B-79CF-47CF-96E2-4770537A7C93' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Rec Notes.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '89943AAD-5013-407E-B6E4-46826EB8FD2A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Rec Notes.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Subject',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Reference',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '241A10AB-A03A-416C-A9CA-571FF6D9C4F8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Rec Notes.Property 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Subject',
   GeneratedFormSection = 'Category',
   DisplayName = 'Property Reference',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '043F1F09-8B04-46BE-81E6-55E2BD639B85' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Rec Notes.EditedByUser 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Edit History',
   GeneratedFormSection = 'Category',
   DisplayName = 'Edited By',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B9DFE5BE-C672-45C7-9E34-7B3644B7F20D' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-sticky-note */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-sticky-note', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('50c47bfe-d998-4a7f-9e88-4b3cb7deb7d1', '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', 'FieldCategoryInfo', '{"Appeal Subject":{"icon":"fa fa-home","description":"Identifies the parcel or property subject and assessment year for this note"},"Recommendation Note":{"icon":"fa fa-file-alt","description":"The primary recommendation note text displayed to users"},"Note Generation":{"icon":"fa fa-cogs","description":"Tracks how the note was generated (draft, template, or edited) and the underlying facts"},"Recommendation Reference":{"icon":"fa fa-link","description":"References to the appeal recommendation record and methodology used"},"Edit History":{"icon":"fa fa-user-edit","description":"Tracks user edits and modifications to the note"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('78bfea13-398b-4b42-8db8-5309d5a043bc', '3AF2631A-C17D-4DB0-A857-865CDB96CF6F', 'FieldCategoryIcons', '{"Appeal Subject":"fa fa-home","Recommendation Note":"fa fa-file-alt","Note Generation":"fa fa-cogs","Recommendation Reference":"fa fa-link","Edit History":"fa fa-user-edit","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '3AF2631A-C17D-4DB0-A857-865CDB96CF6F';

/* Generated Validation Functions for Appeal Rec Notes */
-- CHECK constraint for Appeal Rec Notes @ Table Level was newly set or modified since the last generation of the validation function, the code was regenerated and updating the GeneratedCode table with the new generated validation function
INSERT INTO [${flyway:defaultSchema}].[GeneratedCode] ([CategoryID], [GeneratedByModelID], [GeneratedAt], [Language], [Status], [Source], [Code], [Description], [Name], [LinkedEntityID], [LinkedRecordPrimaryKey])
                      VALUES ((SELECT [ID] FROM [${flyway:defaultSchema}].[vwGeneratedCodeCategories] WHERE [Name]='CodeGen: Validators'), '4FD92457-0BA8-486F-978A-E5947154F4F4', GETUTCDATE(), 'TypeScript', 'Approved', '([Origin]<>''edited'' OR [EditedByUserID] IS NOT NULL)', 'public ValidateEditedByUserIDRequiredWhenOriginEdited(result: ValidationResult) {
	if (this.Origin != null && this.Origin === ''edited'' && this.EditedByUserID == null) {
		result.Errors.push(new ValidationErrorInfo(
			"EditedByUserID",
			"When the origin is ''edited'', the edited by user ID must be specified to identify who made the edit.",
			this.EditedByUserID,
			ValidationErrorType.Failure
		));
	}
}', 'If the origin is not ''edited'', the edited by user ID field can be null. However, if the origin is ''edited'', the edited by user ID must be populated to track which user made the edit.', 'ValidateEditedByUserIDRequiredWhenOriginEdited', 'E0238F34-2837-EF11-86D4-6045BDEE16E6', '3AF2631A-C17D-4DB0-A857-865CDB96CF6F');

            -- CHECK constraint for Appeal Rec Notes @ Table Level was newly set or modified since the last generation of the validation function, the code was regenerated and updating the GeneratedCode table with the new generated validation function
INSERT INTO [${flyway:defaultSchema}].[GeneratedCode] ([CategoryID], [GeneratedByModelID], [GeneratedAt], [Language], [Status], [Source], [Code], [Description], [Name], [LinkedEntityID], [LinkedRecordPrimaryKey])
                      VALUES ((SELECT [ID] FROM [${flyway:defaultSchema}].[vwGeneratedCodeCategories] WHERE [Name]='CodeGen: Validators'), '4FD92457-0BA8-486F-978A-E5947154F4F4', GETUTCDATE(), 'TypeScript', 'Approved', '([SubjectKind]=''Parcel'' AND [ParcelID] IS NOT NULL AND [PropertyID] IS NULL OR [SubjectKind]=''Property'' AND [PropertyID] IS NOT NULL AND [ParcelID] IS NULL)', 'public ValidateSubjectKindWithParcelAndPropertyID(result: ValidationResult) {
	const isParcel = this.SubjectKind === ''Parcel'';
	const isProperty = this.SubjectKind === ''Property'';
	const hasParcelID = this.ParcelID != null;
	const hasPropertyID = this.PropertyID != null;

	if (isParcel && (!hasParcelID || hasPropertyID)) {
		result.Errors.push(new ValidationErrorInfo(
			"SubjectKind",
			"Parcel subjects must have a ParcelID and cannot have a PropertyID.",
			this.SubjectKind,
			ValidationErrorType.Failure
		));
	}

	if (isProperty && (!hasPropertyID || hasParcelID)) {
		result.Errors.push(new ValidationErrorInfo(
			"SubjectKind",
			"Property subjects must have a PropertyID and cannot have a ParcelID.",
			this.SubjectKind,
			ValidationErrorType.Failure
		));
	}

	if (!isParcel && !isProperty) {
		result.Errors.push(new ValidationErrorInfo(
			"SubjectKind",
			"SubjectKind must be either ''Parcel'' or ''Property''.",
			this.SubjectKind,
			ValidationErrorType.Failure
		));
	}
}', 'Each subject must be either a Parcel with a ParcelID and no PropertyID, or a Property with a PropertyID and no ParcelID. A subject cannot be both types simultaneously, and it must be one of these two types.', 'ValidateSubjectKindWithParcelAndPropertyID', 'E0238F34-2837-EF11-86D4-6045BDEE16E6', '3AF2631A-C17D-4DB0-A857-865CDB96CF6F');

