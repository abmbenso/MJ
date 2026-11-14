/* SQL generated to create new entity PTABOA Form 115s */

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
         '3a8d7277-b5bf-46f2-a83e-3decd46a1fc0',
         'PTABOA Form 115s',
         NULL,
         'One Form 115 (Notification of Final Assessment Determination) instance read from a monthly Marion PTABOA approval or withdrawal batch PDF. Keyed per form instance (SourceDocumentID, FormIndex); petition and parcel are indexed, not unique. Matched to PTABOAAppeal listings by petition number and local parcel number, then by parcel and assessment year.',
         NULL,
         'PTABOAForm115',
         'vwPTABOAForm115s',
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

/* SQL generated to add new entity PTABOA Form 115s to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '3a8d7277-b5bf-46f2-a83e-3decd46a1fc0', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity PTABOA Form 115s for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('3a8d7277-b5bf-46f2-a83e-3decd46a1fc0', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity PTABOA Form 115s for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('3a8d7277-b5bf-46f2-a83e-3decd46a1fc0', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity PTABOA Form 115s for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('3a8d7277-b5bf-46f2-a83e-3decd46a1fc0', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity PTABOA Minutes Exceptions */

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
         '6f83e2cf-587f-4256-a57a-c5a84fac1d8c',
         'PTABOA Minutes Exceptions',
         NULL,
         'One item a Marion PTABOA board-minutes sentence carves out of the agenda''s agreements: a parcel, a page range of the agenda, or a group of parcels named in a ''With exception to ...'' sentence, a tie vote, or a ''were tabled'' sentence. Tabled items make the agenda''s agreement provisional; previously-voted items never do. A sentence that tables without naming anything has one row with no target.',
         NULL,
         'PTABOAMinutesException',
         'vwPTABOAMinutesExceptions',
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

/* SQL generated to add new entity PTABOA Minutes Exceptions to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '6f83e2cf-587f-4256-a57a-c5a84fac1d8c', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity PTABOA Minutes Exceptions for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('6f83e2cf-587f-4256-a57a-c5a84fac1d8c', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity PTABOA Minutes Exceptions for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('6f83e2cf-587f-4256-a57a-c5a84fac1d8c', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity PTABOA Minutes Exceptions for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('6f83e2cf-587f-4256-a57a-c5a84fac1d8c', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.PTABOAForm115 */
ALTER TABLE [indiana_tax].[PTABOAForm115] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.PTABOAForm115 */
UPDATE [indiana_tax].[PTABOAForm115] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.PTABOAForm115 */
ALTER TABLE [indiana_tax].[PTABOAForm115] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.PTABOAForm115 */
ALTER TABLE [indiana_tax].[PTABOAForm115] ADD CONSTRAINT [DF_indiana_tax_PTABOAForm115___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.PTABOAForm115 */
ALTER TABLE [indiana_tax].[PTABOAForm115] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.PTABOAForm115 */
UPDATE [indiana_tax].[PTABOAForm115] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.PTABOAForm115 */
ALTER TABLE [indiana_tax].[PTABOAForm115] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.PTABOAForm115 */
ALTER TABLE [indiana_tax].[PTABOAForm115] ADD CONSTRAINT [DF_indiana_tax_PTABOAForm115___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.PTABOAMinutesException */
ALTER TABLE [indiana_tax].[PTABOAMinutesException] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.PTABOAMinutesException */
UPDATE [indiana_tax].[PTABOAMinutesException] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.PTABOAMinutesException */
ALTER TABLE [indiana_tax].[PTABOAMinutesException] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.PTABOAMinutesException */
ALTER TABLE [indiana_tax].[PTABOAMinutesException] ADD CONSTRAINT [DF_indiana_tax_PTABOAMinutesException___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.PTABOAMinutesException */
ALTER TABLE [indiana_tax].[PTABOAMinutesException] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.PTABOAMinutesException */
UPDATE [indiana_tax].[PTABOAMinutesException] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.PTABOAMinutesException */
ALTER TABLE [indiana_tax].[PTABOAMinutesException] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.PTABOAMinutesException */
ALTER TABLE [indiana_tax].[PTABOAMinutesException] ADD CONSTRAINT [DF_indiana_tax_PTABOAMinutesException___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 38 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2a45cabb-4ff0-4cef-9a6e-2ab2a75862f5' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2a45cabb-4ff0-4cef-9a6e-2ab2a75862f5',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '41074b38-23e7-4095-963b-67605f72a60e' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = 'SourceDocumentID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '41074b38-23e7-4095-963b-67605f72a60e',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100002,
            'SourceDocumentID',
            'Source Document ID',
            'The batch PDF (SourceDocument, document type PTABOAFinalDeterminationApproval or PTABOAFinalDeterminationWithdrawal) the form was read from.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4d1077cd-c82c-4484-a99c-9861bf49eb2d' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = 'FormIndex')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4d1077cd-c82c-4484-a99c-9861bf49eb2d',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100003,
            'FormIndex',
            'Form Index',
            '0-based position of the form within its batch PDF.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9ef1cf70-4ddb-4aac-9fba-e82c6fce9149' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = 'BatchKind')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9ef1cf70-4ddb-4aac-9fba-e82c6fce9149',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100004,
            'BatchKind',
            'Batch Kind',
            'Approval or Withdrawal: the kind of batch the form came in. A withdrawal form never produces a board value.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '129633a2-1419-47b7-a857-813905003a7c' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = 'BatchMonth')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '129633a2-1419-47b7-a857-813905003a7c',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100005,
            'BatchMonth',
            'Batch Month',
            'The month the batch covers (first day of the month).',
            'date',
            3,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bf5f2edd-3dad-4a7d-b322-fc985a8a52e8' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = 'PetitionNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bf5f2edd-3dad-4a7d-b322-fc985a8a52e8',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100006,
            'PetitionNumber',
            'Petition Number',
            'The petition number printed on the form (for example 49-xxx-yy-0-4-nnnnn); NULL if none is printed.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0b1bc883-8a7a-46af-9e73-02e1f135ccf2' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = 'LocalParcelNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0b1bc883-8a7a-46af-9e73-02e1f135ccf2',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100007,
            'LocalParcelNumber',
            'Local Parcel Number',
            'The local parcel number printed on the form, as the county writes it.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '884f2af0-d8b1-4131-8652-5fcd0d868783' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = 'ParcelID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '884f2af0-d8b1-4131-8652-5fcd0d868783',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100008,
            'ParcelID',
            'Parcel ID',
            'The parcel the local parcel number resolves to, when it does; NULL otherwise.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6166491a-8ed2-4a18-9a5c-890e2413cd1a' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = 'AssessmentYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6166491a-8ed2-4a18-9a5c-890e2413cd1a',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100009,
            'AssessmentYear',
            'Assessment Year',
            'The assessment year printed on the form; NULL if not read.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0f0cd08d-2e1c-481c-8a8d-a7fd9d7533ca' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = 'LandAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0f0cd08d-2e1c-481c-8a8d-a7fd9d7533ca',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100010,
            'LandAV',
            'Land AV',
            'Land assessed value in Section IV/V of the form as printed; NULL if not printed.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7e7945f8-3b7c-4bcd-a4bb-1d4833fc9608' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = 'ImprovementAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7e7945f8-3b7c-4bcd-a4bb-1d4833fc9608',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100011,
            'ImprovementAV',
            'Improvement AV',
            'Improvement assessed value as printed; NULL if not printed.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2918e642-0178-40d9-b7b0-0379e62f0610' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = 'DeductionsAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2918e642-0178-40d9-b7b0-0379e62f0610',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100012,
            'DeductionsAV',
            'Deductions AV',
            'Deductions as printed; NULL if not printed.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '22a4e414-6a3b-4d43-8a64-66c58f587c80' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = 'TotalAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '22a4e414-6a3b-4d43-8a64-66c58f587c80',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100013,
            'TotalAV',
            'Total AV',
            'Total assessed value as printed; NULL if not printed.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2b866d9e-7384-425d-9913-f55229cf9575' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = 'TaxpayerName')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2b866d9e-7384-425d-9913-f55229cf9575',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100014,
            'TaxpayerName',
            'Taxpayer Name',
            'The taxpayer name printed on the form.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '28ca207f-6a3d-4099-80e9-76ca1cf67b05' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = 'AuthorizedRep')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '28ca207f-6a3d-4099-80e9-76ca1cf67b05',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100015,
            'AuthorizedRep',
            'Authorized Rep',
            'The authorized representative named on the form, if any.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'edab67dc-7b1b-4702-b657-85287c03c9ec' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = 'MeetingDate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'edab67dc-7b1b-4702-b657-85287c03c9ec',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100016,
            'MeetingDate',
            'Meeting Date',
            'The date of the PTABOA meeting the form reports; NULL if not read.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e1d6e0de-c02b-4766-9031-df41885b4416' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = 'ResultOf')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e1d6e0de-c02b-4766-9031-df41885b4416',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100017,
            'ResultOf',
            'Result Of',
            'The forms stated result (the Result of line) as printed.',
            'nvarchar',
            800,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ba92ce1a-f8d2-4d44-bb22-4ff076edb12c' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = 'SectionVText')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ba92ce1a-f8d2-4d44-bb22-4ff076edb12c',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100018,
            'SectionVText',
            'Section V Text',
            'The full text of Section V (the determination), kept so a reversal or special result can be read without reopening the PDF.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd8dd6567-9df2-4b16-a386-61fb5f8bef0a' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = 'IsReversal')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd8dd6567-9df2-4b16-a386-61fb5f8bef0a',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100019,
            'IsReversal',
            'Is Reversal',
            '1 when an approval forms Section V contains "original assessed value" (case-insensitive): the board reversed to the original assessed value.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '380c60a4-4972-4f40-8902-c7a3ff9df811' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '380c60a4-4972-4f40-8902-c7a3ff9df811',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100020,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd137b3ef-5ba4-40b1-90fc-38f3445a7afe' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd137b3ef-5ba4-40b1-90fc-38f3445a7afe',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100021,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '11298bc0-8fee-4b37-8ffc-cbfbd561e171' OR (EntityID = 'A2CADC30-2DC1-49BC-97BF-52E52C009AAA' AND Name = 'PTABOAForm115ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '11298bc0-8fee-4b37-8ffc-cbfbd561e171',
            'A2CADC30-2DC1-49BC-97BF-52E52C009AAA', -- Entity: Appeal Outcomes
            100049,
            'PTABOAForm115ID',
            'PTABOA Form 115ID',
            'The Form 115 this outcome rests on. For an outcome of its own (no listing claims the form) it is the only source and is unique; NULL for outcomes from a listing, an IBTR appeal or a card valuation column.',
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
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1c328cb2-a5ce-4c07-99d9-b593a6ab4d58' OR (EntityID = '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1c328cb2-a5ce-4c07-99d9-b593a6ab4d58',
            '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C', -- Entity: PTABOA Minutes Exceptions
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'aedc7459-0226-4729-b181-62167f5658ac' OR (EntityID = '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C' AND Name = 'SourceDocumentID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'aedc7459-0226-4729-b181-62167f5658ac',
            '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C', -- Entity: PTABOA Minutes Exceptions
            100002,
            'SourceDocumentID',
            'Source Document ID',
            'The minutes PDF (SourceDocument, document type PTABOAMinutes) the sentence was read from.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4195f27c-7c79-46dd-aaf3-03b0575737f9' OR (EntityID = '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C' AND Name = 'MeetingDate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4195f27c-7c79-46dd-aaf3-03b0575737f9',
            '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C', -- Entity: PTABOA Minutes Exceptions
            100003,
            'MeetingDate',
            'Meeting Date',
            'The date of the PTABOA meeting the minutes record.',
            'date',
            3,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '143d384c-bd5c-45e5-8f39-22c482892ac3' OR (EntityID = '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C' AND Name = 'SentenceIndex')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '143d384c-bd5c-45e5-8f39-22c482892ac3',
            '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C', -- Entity: PTABOA Minutes Exceptions
            100004,
            'SentenceIndex',
            'Sentence Index',
            '0-based position of the sentence within the minutes.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '41e9e8e5-13a1-4e09-b046-8068c70b9a48' OR (EntityID = '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C' AND Name = 'ItemIndex')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '41e9e8e5-13a1-4e09-b046-8068c70b9a48',
            '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C', -- Entity: PTABOA Minutes Exceptions
            100005,
            'ItemIndex',
            'Item Index',
            '0-based position of the item within the sentence (a sentence can name several parcels, pages or groups).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '87769ea7-41b5-4851-b3de-b72be0600473' OR (EntityID = '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C' AND Name = 'ExceptionKind')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '87769ea7-41b5-4851-b3de-b72be0600473',
            '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C', -- Entity: PTABOA Minutes Exceptions
            100006,
            'ExceptionKind',
            'Exception Kind',
            'Tabled (the item was tabled; its agreement is provisional) or PreviouslyVoted (the item was voted earlier; never demotes).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7a9a4160-4361-4f62-9525-8deb351d198d' OR (EntityID = '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C' AND Name = 'LocalParcelNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7a9a4160-4361-4f62-9525-8deb351d198d',
            '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C', -- Entity: PTABOA Minutes Exceptions
            100007,
            'LocalParcelNumber',
            'Local Parcel Number',
            'The local parcel number the item names; NULL unless the item is a parcel. At most one of LocalParcelNumber, PageFrom and GroupName is set; none when the sentence names nothing.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '85ba1fd9-0d31-492f-8087-f162cd7d5733' OR (EntityID = '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C' AND Name = 'PageFrom')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '85ba1fd9-0d31-492f-8087-f162cd7d5733',
            '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C', -- Entity: PTABOA Minutes Exceptions
            100008,
            'PageFrom',
            'Page From',
            'First agenda page of a named page range; NULL unless the item is a page range.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2d536bcd-a0ae-4b7b-8986-59fa0a8c41a5' OR (EntityID = '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C' AND Name = 'PageTo')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2d536bcd-a0ae-4b7b-8986-59fa0a8c41a5',
            '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C', -- Entity: PTABOA Minutes Exceptions
            100009,
            'PageTo',
            'Page To',
            'Last agenda page of a named page range (equal to PageFrom for a single page); NULL unless the item is a page range.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd00386f4-66b3-448f-97fe-e8e89231a96b' OR (EntityID = '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C' AND Name = 'GroupName')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd00386f4-66b3-448f-97fe-e8e89231a96b',
            '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C', -- Entity: PTABOA Minutes Exceptions
            100010,
            'GroupName',
            'Group Name',
            'The group named, for example all parcels associated with a named property; matched case-insensitively against the listing petitioner name. NULL unless the item is a group.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1be89f24-f1e3-420e-8102-12e5283b89f9' OR (EntityID = '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C' AND Name = 'SentenceText')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1be89f24-f1e3-420e-8102-12e5283b89f9',
            '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C', -- Entity: PTABOA Minutes Exceptions
            100011,
            'SentenceText',
            'Sentence Text',
            'The minutes sentence the item was read from, verbatim.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '820eb5a1-9897-417f-a739-b87c56fceeab' OR (EntityID = '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '820eb5a1-9897-417f-a739-b87c56fceeab',
            '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C', -- Entity: PTABOA Minutes Exceptions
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0575cec4-6537-40ea-b27a-e351308407ef' OR (EntityID = '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0575cec4-6537-40ea-b27a-e351308407ef',
            '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C', -- Entity: PTABOA Minutes Exceptions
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ddcf400d-64b1-4be0-a72b-096933b0a91b' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'SourcePage')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ddcf400d-64b1-4be0-a72b-096933b0a91b',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
            100050,
            'SourcePage',
            'Source Page',
            'The page of the agenda PDF the listing appears on (the agenda parser''s source_page). Used to match a minutes exception that names a page range. NULL if not read.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1d25554f-ad70-4d43-b753-d1b133aecead' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'PetitionerName')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1d25554f-ad70-4d43-b753-d1b133aecead',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
            100051,
            'PetitionerName',
            'Petitioner Name',
            'The petitioner as the agenda names it (the agenda parser''s petitioner_name). Used to match a minutes exception that names a group. NULL if not read.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '14b1eed0-ead9-46f2-91a1-21ff43477aa9' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'PTABOAForm115ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '14b1eed0-ead9-46f2-91a1-21ff43477aa9',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
            100052,
            'PTABOAForm115ID',
            'PTABOA Form 115ID',
            'The Form 115 matched to this listing (latest listing of the case on the parcel only), whose printed values stamp the FinalDetermination columns. NULL when no form is matched.',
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
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0',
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

/* SQL text to insert entity field value with ID 1e4b9be5-b8f2-42e5-9ea1-160c66092928 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('1e4b9be5-b8f2-42e5-9ea1-160c66092928', '9EF1CF70-4DDB-4AAC-9FBA-E82C6FCE9149', 1, 'Approval', 'Approval', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 0badd736-23a3-44e1-8789-f320a62e4c90 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('0badd736-23a3-44e1-8789-f320a62e4c90', '9EF1CF70-4DDB-4AAC-9FBA-E82C6FCE9149', 2, 'Withdrawal', 'Withdrawal', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 9EF1CF70-4DDB-4AAC-9FBA-E82C6FCE9149 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='9EF1CF70-4DDB-4AAC-9FBA-E82C6FCE9149';

/* SQL text to insert entity field value with ID 335505fd-9d71-4a87-a0f7-8fd8d21a133b */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('335505fd-9d71-4a87-a0f7-8fd8d21a133b', '87769EA7-41B5-4851-B3DE-B72BE0600473', 1, 'PreviouslyVoted', 'PreviouslyVoted', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 58f4e3d1-e173-4b51-841c-2ff7b9a8e880 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('58f4e3d1-e173-4b51-841c-2ff7b9a8e880', '87769EA7-41B5-4851-B3DE-B72BE0600473', 2, 'Tabled', 'Tabled', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 87769EA7-41B5-4851-B3DE-B72BE0600473 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='87769EA7-41B5-4851-B3DE-B72BE0600473';

/* SQL text to insert entity field value with ID 983fecd8-26cb-4905-ab0f-270dd990fce8 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('983fecd8-26cb-4905-ab0f-270dd990fce8', '87A89E7B-9AF6-4231-B9BC-CED6EFAB3A89', 15, 'PTABOAMinutes', 'PTABOAMinutes', GETUTCDATE(), GETUTCDATE());

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=16 WHERE ID='59F7518E-4B47-4445-BEE0-44EC6024CEA5';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=17 WHERE ID='665D9FB7-5DDD-4DB1-816C-5A9043FA286F';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=18 WHERE ID='B035527C-561F-4884-8C1F-943ECBD7D1EE';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=19 WHERE ID='1CD799F8-E71B-48D8-8BAC-8ADFEA01A441';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=20 WHERE ID='906F415E-A30F-4349-81BE-C9D85C14A5FD';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=21 WHERE ID='E858C2C5-EB97-41AE-933C-FCA80E47D19F';


/* Create Entity Relationship: Source Documents -> PTABOA Form 115s (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '4835fd30-fb0b-4aa8-a621-dcc9deb82f9d'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('4835fd30-fb0b-4aa8-a621-dcc9deb82f9d', '30AF9254-9D7A-442A-A064-0B4448E21AB1', '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', 'SourceDocumentID', 'One To Many', 1, 1, 49, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Source Documents -> PTABOA Minutes Exceptions (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '759aabf6-cb65-4434-86ca-98edc33aa593'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('759aabf6-cb65-4434-86ca-98edc33aa593', '30AF9254-9D7A-442A-A064-0B4448E21AB1', '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C', 'SourceDocumentID', 'One To Many', 1, 1, 50, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: PTABOA Form 115s -> PTABOA Appeals (One To Many via PTABOAForm115ID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'fdc6daf6-7954-429c-bfe3-d691f23e3b00'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('fdc6daf6-7954-429c-bfe3-d691f23e3b00', '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', 'PTABOAForm115ID', 'One To Many', 1, 1, 1, GETUTCDATE(), GETUTCDATE())
   END;
                    
/* Create Entity Relationship: PTABOA Form 115s -> Appeal Outcomes (One To Many via PTABOAForm115ID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '54678b8f-cb79-47e4-96c6-4a2d4539c679'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('54678b8f-cb79-47e4-96c6-4a2d4539c679', '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', 'A2CADC30-2DC1-49BC-97BF-52E52C009AAA', 'PTABOAForm115ID', 'One To Many', 1, 1, 2, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Parcels -> PTABOA Form 115s (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'ebf0ac5e-c1ce-4f5f-98bb-57e73b590a3e'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('ebf0ac5e-c1ce-4f5f-98bb-57e73b590a3e', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', 'ParcelID', 'One To Many', 1, 1, 43, GETUTCDATE(), GETUTCDATE())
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

/* Index for Foreign Keys for AppealOutcome */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Outcomes
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table AppealOutcome
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealOutcome_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealOutcome]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealOutcome_ParcelID ON [indiana_tax].[AppealOutcome] ([ParcelID]);

-- Index for foreign key SourceDocumentID in table AppealOutcome
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealOutcome_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealOutcome]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealOutcome_SourceDocumentID ON [indiana_tax].[AppealOutcome] ([SourceDocumentID]);

-- Index for foreign key PTABOAAppealID in table AppealOutcome
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealOutcome_PTABOAAppealID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealOutcome]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealOutcome_PTABOAAppealID ON [indiana_tax].[AppealOutcome] ([PTABOAAppealID]);

-- Index for foreign key IBTRAppealID in table AppealOutcome
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealOutcome_IBTRAppealID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealOutcome]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealOutcome_IBTRAppealID ON [indiana_tax].[AppealOutcome] ([IBTRAppealID]);

-- Index for foreign key CardValuationColumnID in table AppealOutcome
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealOutcome_CardValuationColumnID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealOutcome]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealOutcome_CardValuationColumnID ON [indiana_tax].[AppealOutcome] ([CardValuationColumnID]);

-- Index for foreign key PTABOAForm115ID in table AppealOutcome
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealOutcome_PTABOAForm115ID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealOutcome]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealOutcome_PTABOAForm115ID ON [indiana_tax].[AppealOutcome] ([PTABOAForm115ID]);

/* Base View SQL for Appeal Outcomes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Outcomes
-- Item: vwAppealOutcomes
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Appeal Outcomes
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  AppealOutcome
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwAppealOutcomes]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwAppealOutcomes];
GO

CREATE VIEW [indiana_tax].[vwAppealOutcomes]
AS
SELECT
    a.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    indianataxSourceDocument_SourceDocumentID.[Title] AS [SourceDocument],
    indianataxPTABOAAppeal_PTABOAAppealID.[CaseNumber] AS [PTABOAAppeal],
    indianataxIBTRAppeal_IBTRAppealID.[PetitionNumber] AS [IBTRAppeal]
FROM
    [indiana_tax].[AppealOutcome] AS a
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [a].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[SourceDocument] AS indianataxSourceDocument_SourceDocumentID
  ON
    [a].[SourceDocumentID] = indianataxSourceDocument_SourceDocumentID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[PTABOAAppeal] AS indianataxPTABOAAppeal_PTABOAAppealID
  ON
    [a].[PTABOAAppealID] = indianataxPTABOAAppeal_PTABOAAppealID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[IBTRAppeal] AS indianataxIBTRAppeal_IBTRAppealID
  ON
    [a].[IBTRAppealID] = indianataxIBTRAppeal_IBTRAppealID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwAppealOutcomes] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Appeal Outcomes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Outcomes
-- Item: Permissions for vwAppealOutcomes
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwAppealOutcomes] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Appeal Outcomes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Outcomes
-- Item: spCreateAppealOutcome
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR AppealOutcome
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateAppealOutcome]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateAppealOutcome];
GO

CREATE PROCEDURE [indiana_tax].[spCreateAppealOutcome]
    @ID uniqueidentifier = NULL,
    @ParcelID uniqueidentifier,
    @AssessmentYear int,
    @Level nvarchar(20),
    @Kind nvarchar(20),
    @Certainty nvarchar(20),
    @OriginalTotalAV_Clear bit = 0,
    @OriginalTotalAV decimal(18, 2) = NULL,
    @DeterminedLandAV_Clear bit = 0,
    @DeterminedLandAV decimal(18, 2) = NULL,
    @DeterminedImprovementAV_Clear bit = 0,
    @DeterminedImprovementAV decimal(18, 2) = NULL,
    @DeterminedTotalAV_Clear bit = 0,
    @DeterminedTotalAV decimal(18, 2) = NULL,
    @DecidedAt_Clear bit = 0,
    @DecidedAt date = NULL,
    @CaseNumber_Clear bit = 0,
    @CaseNumber nvarchar(60) = NULL,
    @DispositionText_Clear bit = 0,
    @DispositionText nvarchar(200) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @PTABOAAppealID_Clear bit = 0,
    @PTABOAAppealID uniqueidentifier = NULL,
    @IBTRAppealID_Clear bit = 0,
    @IBTRAppealID uniqueidentifier = NULL,
    @CardValuationColumnID_Clear bit = 0,
    @CardValuationColumnID uniqueidentifier = NULL,
    @IsCurrent bit = NULL,
    @Agenda115Differs bit = NULL,
    @RebuiltAt datetime2,
    @PTABOAForm115ID_Clear bit = 0,
    @PTABOAForm115ID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[AppealOutcome]
            (
                [ID],
                [ParcelID],
                [AssessmentYear],
                [Level],
                [Kind],
                [Certainty],
                [OriginalTotalAV],
                [DeterminedLandAV],
                [DeterminedImprovementAV],
                [DeterminedTotalAV],
                [DecidedAt],
                [CaseNumber],
                [DispositionText],
                [SourceDocumentID],
                [PTABOAAppealID],
                [IBTRAppealID],
                [CardValuationColumnID],
                [IsCurrent],
                [Agenda115Differs],
                [RebuiltAt],
                [PTABOAForm115ID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ParcelID,
                @AssessmentYear,
                @Level,
                @Kind,
                @Certainty,
                CASE WHEN @OriginalTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalTotalAV, NULL) END,
                CASE WHEN @DeterminedLandAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedLandAV, NULL) END,
                CASE WHEN @DeterminedImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedImprovementAV, NULL) END,
                CASE WHEN @DeterminedTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedTotalAV, NULL) END,
                CASE WHEN @DecidedAt_Clear = 1 THEN NULL ELSE ISNULL(@DecidedAt, NULL) END,
                CASE WHEN @CaseNumber_Clear = 1 THEN NULL ELSE ISNULL(@CaseNumber, NULL) END,
                CASE WHEN @DispositionText_Clear = 1 THEN NULL ELSE ISNULL(@DispositionText, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @PTABOAAppealID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAAppealID, NULL) END,
                CASE WHEN @IBTRAppealID_Clear = 1 THEN NULL ELSE ISNULL(@IBTRAppealID, NULL) END,
                CASE WHEN @CardValuationColumnID_Clear = 1 THEN NULL ELSE ISNULL(@CardValuationColumnID, NULL) END,
                ISNULL(@IsCurrent, 0),
                ISNULL(@Agenda115Differs, 0),
                @RebuiltAt,
                CASE WHEN @PTABOAForm115ID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAForm115ID, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[AppealOutcome]
            (
                [ParcelID],
                [AssessmentYear],
                [Level],
                [Kind],
                [Certainty],
                [OriginalTotalAV],
                [DeterminedLandAV],
                [DeterminedImprovementAV],
                [DeterminedTotalAV],
                [DecidedAt],
                [CaseNumber],
                [DispositionText],
                [SourceDocumentID],
                [PTABOAAppealID],
                [IBTRAppealID],
                [CardValuationColumnID],
                [IsCurrent],
                [Agenda115Differs],
                [RebuiltAt],
                [PTABOAForm115ID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                @AssessmentYear,
                @Level,
                @Kind,
                @Certainty,
                CASE WHEN @OriginalTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalTotalAV, NULL) END,
                CASE WHEN @DeterminedLandAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedLandAV, NULL) END,
                CASE WHEN @DeterminedImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedImprovementAV, NULL) END,
                CASE WHEN @DeterminedTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedTotalAV, NULL) END,
                CASE WHEN @DecidedAt_Clear = 1 THEN NULL ELSE ISNULL(@DecidedAt, NULL) END,
                CASE WHEN @CaseNumber_Clear = 1 THEN NULL ELSE ISNULL(@CaseNumber, NULL) END,
                CASE WHEN @DispositionText_Clear = 1 THEN NULL ELSE ISNULL(@DispositionText, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @PTABOAAppealID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAAppealID, NULL) END,
                CASE WHEN @IBTRAppealID_Clear = 1 THEN NULL ELSE ISNULL(@IBTRAppealID, NULL) END,
                CASE WHEN @CardValuationColumnID_Clear = 1 THEN NULL ELSE ISNULL(@CardValuationColumnID, NULL) END,
                ISNULL(@IsCurrent, 0),
                ISNULL(@Agenda115Differs, 0),
                @RebuiltAt,
                CASE WHEN @PTABOAForm115ID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAForm115ID, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwAppealOutcomes] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateAppealOutcome] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Appeal Outcomes */

GRANT EXECUTE ON [indiana_tax].[spCreateAppealOutcome] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Appeal Outcomes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Outcomes
-- Item: spUpdateAppealOutcome
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR AppealOutcome
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateAppealOutcome]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateAppealOutcome];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateAppealOutcome]
    @ID uniqueidentifier,
    @ParcelID uniqueidentifier = NULL,
    @AssessmentYear int = NULL,
    @Level nvarchar(20) = NULL,
    @Kind nvarchar(20) = NULL,
    @Certainty nvarchar(20) = NULL,
    @OriginalTotalAV_Clear bit = 0,
    @OriginalTotalAV decimal(18, 2) = NULL,
    @DeterminedLandAV_Clear bit = 0,
    @DeterminedLandAV decimal(18, 2) = NULL,
    @DeterminedImprovementAV_Clear bit = 0,
    @DeterminedImprovementAV decimal(18, 2) = NULL,
    @DeterminedTotalAV_Clear bit = 0,
    @DeterminedTotalAV decimal(18, 2) = NULL,
    @DecidedAt_Clear bit = 0,
    @DecidedAt date = NULL,
    @CaseNumber_Clear bit = 0,
    @CaseNumber nvarchar(60) = NULL,
    @DispositionText_Clear bit = 0,
    @DispositionText nvarchar(200) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @PTABOAAppealID_Clear bit = 0,
    @PTABOAAppealID uniqueidentifier = NULL,
    @IBTRAppealID_Clear bit = 0,
    @IBTRAppealID uniqueidentifier = NULL,
    @CardValuationColumnID_Clear bit = 0,
    @CardValuationColumnID uniqueidentifier = NULL,
    @IsCurrent bit = NULL,
    @Agenda115Differs bit = NULL,
    @RebuiltAt datetime2 = NULL,
    @PTABOAForm115ID_Clear bit = 0,
    @PTABOAForm115ID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealOutcome]
    SET
        [ParcelID] = ISNULL(@ParcelID, [ParcelID]),
        [AssessmentYear] = ISNULL(@AssessmentYear, [AssessmentYear]),
        [Level] = ISNULL(@Level, [Level]),
        [Kind] = ISNULL(@Kind, [Kind]),
        [Certainty] = ISNULL(@Certainty, [Certainty]),
        [OriginalTotalAV] = CASE WHEN @OriginalTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalTotalAV, [OriginalTotalAV]) END,
        [DeterminedLandAV] = CASE WHEN @DeterminedLandAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedLandAV, [DeterminedLandAV]) END,
        [DeterminedImprovementAV] = CASE WHEN @DeterminedImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedImprovementAV, [DeterminedImprovementAV]) END,
        [DeterminedTotalAV] = CASE WHEN @DeterminedTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedTotalAV, [DeterminedTotalAV]) END,
        [DecidedAt] = CASE WHEN @DecidedAt_Clear = 1 THEN NULL ELSE ISNULL(@DecidedAt, [DecidedAt]) END,
        [CaseNumber] = CASE WHEN @CaseNumber_Clear = 1 THEN NULL ELSE ISNULL(@CaseNumber, [CaseNumber]) END,
        [DispositionText] = CASE WHEN @DispositionText_Clear = 1 THEN NULL ELSE ISNULL(@DispositionText, [DispositionText]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END,
        [PTABOAAppealID] = CASE WHEN @PTABOAAppealID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAAppealID, [PTABOAAppealID]) END,
        [IBTRAppealID] = CASE WHEN @IBTRAppealID_Clear = 1 THEN NULL ELSE ISNULL(@IBTRAppealID, [IBTRAppealID]) END,
        [CardValuationColumnID] = CASE WHEN @CardValuationColumnID_Clear = 1 THEN NULL ELSE ISNULL(@CardValuationColumnID, [CardValuationColumnID]) END,
        [IsCurrent] = ISNULL(@IsCurrent, [IsCurrent]),
        [Agenda115Differs] = ISNULL(@Agenda115Differs, [Agenda115Differs]),
        [RebuiltAt] = ISNULL(@RebuiltAt, [RebuiltAt]),
        [PTABOAForm115ID] = CASE WHEN @PTABOAForm115ID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAForm115ID, [PTABOAForm115ID]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwAppealOutcomes] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwAppealOutcomes]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealOutcome] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the AppealOutcome table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateAppealOutcome]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateAppealOutcome];
GO
CREATE TRIGGER [indiana_tax].trgUpdateAppealOutcome
ON [indiana_tax].[AppealOutcome]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealOutcome]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[AppealOutcome] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Appeal Outcomes */

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealOutcome] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Appeal Outcomes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Outcomes
-- Item: spDeleteAppealOutcome
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR AppealOutcome
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteAppealOutcome]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteAppealOutcome];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteAppealOutcome]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[AppealOutcome]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteAppealOutcome] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Appeal Outcomes */

GRANT EXECUTE ON [indiana_tax].[spDeleteAppealOutcome] TO [cdp_Developer], [cdp_Integration];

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

-- Index for foreign key FinalDeterminationSourceDocumentID in table PTABOAAppeal
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_PTABOAAppeal_FinalDeterminationSourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[PTABOAAppeal]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_PTABOAAppeal_FinalDeterminationSourceDocumentID ON [indiana_tax].[PTABOAAppeal] ([FinalDeterminationSourceDocumentID]);

-- Index for foreign key PTABOAForm115ID in table PTABOAAppeal
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_PTABOAAppeal_PTABOAForm115ID' 
    AND object_id = OBJECT_ID('[indiana_tax].[PTABOAAppeal]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_PTABOAAppeal_PTABOAForm115ID ON [indiana_tax].[PTABOAAppeal] ([PTABOAForm115ID]);

/* Index for Foreign Keys for PTABOAForm115 */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Form 115s
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key SourceDocumentID in table PTABOAForm115
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_PTABOAForm115_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[PTABOAForm115]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_PTABOAForm115_SourceDocumentID ON [indiana_tax].[PTABOAForm115] ([SourceDocumentID]);

-- Index for foreign key ParcelID in table PTABOAForm115
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_PTABOAForm115_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[PTABOAForm115]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_PTABOAForm115_ParcelID ON [indiana_tax].[PTABOAForm115] ([ParcelID]);

/* SQL text to update entity field related entity name field map for entity field ID 41074B38-23E7-4095-963B-67605F72A60E */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='41074B38-23E7-4095-963B-67605F72A60E', @RelatedEntityNameFieldMap='SourceDocument';

/* Index for Foreign Keys for PTABOAMinutesException */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Minutes Exceptions
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key SourceDocumentID in table PTABOAMinutesException
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_PTABOAMinutesException_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[PTABOAMinutesException]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_PTABOAMinutesException_SourceDocumentID ON [indiana_tax].[PTABOAMinutesException] ([SourceDocumentID]);

/* SQL text to update entity field related entity name field map for entity field ID AEDC7459-0226-4729-B181-62167F5658AC */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='AEDC7459-0226-4729-B181-62167F5658AC', @RelatedEntityNameFieldMap='SourceDocument';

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
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    indianataxSourceDocument_SourceDocumentID.[Title] AS [SourceDocument],
    indianataxSourceDocument_FinalDeterminationSourceDocumentID.[Title] AS [FinalDeterminationSourceDocument]
FROM
    [indiana_tax].[PTABOAAppeal] AS p
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [p].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[SourceDocument] AS indianataxSourceDocument_SourceDocumentID
  ON
    [p].[SourceDocumentID] = indianataxSourceDocument_SourceDocumentID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[SourceDocument] AS indianataxSourceDocument_FinalDeterminationSourceDocumentID
  ON
    [p].[FinalDeterminationSourceDocumentID] = indianataxSourceDocument_FinalDeterminationSourceDocumentID.[ID]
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
    @SourceDocumentID uniqueidentifier = NULL,
    @CaseNumber_Clear bit = 0,
    @CaseNumber nvarchar(50) = NULL,
    @TaxRepresentative_Clear bit = 0,
    @TaxRepresentative nvarchar(200) = NULL,
    @BeforeLandAV_Clear bit = 0,
    @BeforeLandAV decimal(14, 2) = NULL,
    @BeforeImprovementAV_Clear bit = 0,
    @BeforeImprovementAV decimal(14, 2) = NULL,
    @BeforeTotalAV_Clear bit = 0,
    @BeforeTotalAV decimal(14, 2) = NULL,
    @AfterLandAV_Clear bit = 0,
    @AfterLandAV decimal(14, 2) = NULL,
    @AfterImprovementAV_Clear bit = 0,
    @AfterImprovementAV decimal(14, 2) = NULL,
    @AfterTotalAV_Clear bit = 0,
    @AfterTotalAV decimal(14, 2) = NULL,
    @RecordKind_Clear bit = 0,
    @RecordKind nvarchar(20) = NULL,
    @AppealType_Clear bit = 0,
    @AppealType nvarchar(20) = NULL,
    @FinalDeterminationSourceDocumentID_Clear bit = 0,
    @FinalDeterminationSourceDocumentID uniqueidentifier = NULL,
    @FinalDeterminationLandAV_Clear bit = 0,
    @FinalDeterminationLandAV decimal(14, 2) = NULL,
    @FinalDeterminationImprovementAV_Clear bit = 0,
    @FinalDeterminationImprovementAV decimal(14, 2) = NULL,
    @FinalDeterminationTotalAV_Clear bit = 0,
    @FinalDeterminationTotalAV decimal(14, 2) = NULL,
    @SourcePage_Clear bit = 0,
    @SourcePage int = NULL,
    @PetitionerName_Clear bit = 0,
    @PetitionerName nvarchar(200) = NULL,
    @PTABOAForm115ID_Clear bit = 0,
    @PTABOAForm115ID uniqueidentifier = NULL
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
                [SourceDocumentID],
                [CaseNumber],
                [TaxRepresentative],
                [BeforeLandAV],
                [BeforeImprovementAV],
                [BeforeTotalAV],
                [AfterLandAV],
                [AfterImprovementAV],
                [AfterTotalAV],
                [RecordKind],
                [AppealType],
                [FinalDeterminationSourceDocumentID],
                [FinalDeterminationLandAV],
                [FinalDeterminationImprovementAV],
                [FinalDeterminationTotalAV],
                [SourcePage],
                [PetitionerName],
                [PTABOAForm115ID]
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
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @CaseNumber_Clear = 1 THEN NULL ELSE ISNULL(@CaseNumber, NULL) END,
                CASE WHEN @TaxRepresentative_Clear = 1 THEN NULL ELSE ISNULL(@TaxRepresentative, NULL) END,
                CASE WHEN @BeforeLandAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeLandAV, NULL) END,
                CASE WHEN @BeforeImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeImprovementAV, NULL) END,
                CASE WHEN @BeforeTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeTotalAV, NULL) END,
                CASE WHEN @AfterLandAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterLandAV, NULL) END,
                CASE WHEN @AfterImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterImprovementAV, NULL) END,
                CASE WHEN @AfterTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterTotalAV, NULL) END,
                CASE WHEN @RecordKind_Clear = 1 THEN NULL ELSE ISNULL(@RecordKind, NULL) END,
                CASE WHEN @AppealType_Clear = 1 THEN NULL ELSE ISNULL(@AppealType, NULL) END,
                CASE WHEN @FinalDeterminationSourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationSourceDocumentID, NULL) END,
                CASE WHEN @FinalDeterminationLandAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationLandAV, NULL) END,
                CASE WHEN @FinalDeterminationImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationImprovementAV, NULL) END,
                CASE WHEN @FinalDeterminationTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationTotalAV, NULL) END,
                CASE WHEN @SourcePage_Clear = 1 THEN NULL ELSE ISNULL(@SourcePage, NULL) END,
                CASE WHEN @PetitionerName_Clear = 1 THEN NULL ELSE ISNULL(@PetitionerName, NULL) END,
                CASE WHEN @PTABOAForm115ID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAForm115ID, NULL) END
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
                [SourceDocumentID],
                [CaseNumber],
                [TaxRepresentative],
                [BeforeLandAV],
                [BeforeImprovementAV],
                [BeforeTotalAV],
                [AfterLandAV],
                [AfterImprovementAV],
                [AfterTotalAV],
                [RecordKind],
                [AppealType],
                [FinalDeterminationSourceDocumentID],
                [FinalDeterminationLandAV],
                [FinalDeterminationImprovementAV],
                [FinalDeterminationTotalAV],
                [SourcePage],
                [PetitionerName],
                [PTABOAForm115ID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, NULL) END,
                CASE WHEN @HearingDate_Clear = 1 THEN NULL ELSE ISNULL(@HearingDate, NULL) END,
                CASE WHEN @DecisionStatus_Clear = 1 THEN NULL ELSE ISNULL(@DecisionStatus, NULL) END,
                CASE WHEN @Circumstances_Clear = 1 THEN NULL ELSE ISNULL(@Circumstances, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @CaseNumber_Clear = 1 THEN NULL ELSE ISNULL(@CaseNumber, NULL) END,
                CASE WHEN @TaxRepresentative_Clear = 1 THEN NULL ELSE ISNULL(@TaxRepresentative, NULL) END,
                CASE WHEN @BeforeLandAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeLandAV, NULL) END,
                CASE WHEN @BeforeImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeImprovementAV, NULL) END,
                CASE WHEN @BeforeTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeTotalAV, NULL) END,
                CASE WHEN @AfterLandAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterLandAV, NULL) END,
                CASE WHEN @AfterImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterImprovementAV, NULL) END,
                CASE WHEN @AfterTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterTotalAV, NULL) END,
                CASE WHEN @RecordKind_Clear = 1 THEN NULL ELSE ISNULL(@RecordKind, NULL) END,
                CASE WHEN @AppealType_Clear = 1 THEN NULL ELSE ISNULL(@AppealType, NULL) END,
                CASE WHEN @FinalDeterminationSourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationSourceDocumentID, NULL) END,
                CASE WHEN @FinalDeterminationLandAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationLandAV, NULL) END,
                CASE WHEN @FinalDeterminationImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationImprovementAV, NULL) END,
                CASE WHEN @FinalDeterminationTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationTotalAV, NULL) END,
                CASE WHEN @SourcePage_Clear = 1 THEN NULL ELSE ISNULL(@SourcePage, NULL) END,
                CASE WHEN @PetitionerName_Clear = 1 THEN NULL ELSE ISNULL(@PetitionerName, NULL) END,
                CASE WHEN @PTABOAForm115ID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAForm115ID, NULL) END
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
    @SourceDocumentID uniqueidentifier = NULL,
    @CaseNumber_Clear bit = 0,
    @CaseNumber nvarchar(50) = NULL,
    @TaxRepresentative_Clear bit = 0,
    @TaxRepresentative nvarchar(200) = NULL,
    @BeforeLandAV_Clear bit = 0,
    @BeforeLandAV decimal(14, 2) = NULL,
    @BeforeImprovementAV_Clear bit = 0,
    @BeforeImprovementAV decimal(14, 2) = NULL,
    @BeforeTotalAV_Clear bit = 0,
    @BeforeTotalAV decimal(14, 2) = NULL,
    @AfterLandAV_Clear bit = 0,
    @AfterLandAV decimal(14, 2) = NULL,
    @AfterImprovementAV_Clear bit = 0,
    @AfterImprovementAV decimal(14, 2) = NULL,
    @AfterTotalAV_Clear bit = 0,
    @AfterTotalAV decimal(14, 2) = NULL,
    @RecordKind_Clear bit = 0,
    @RecordKind nvarchar(20) = NULL,
    @AppealType_Clear bit = 0,
    @AppealType nvarchar(20) = NULL,
    @FinalDeterminationSourceDocumentID_Clear bit = 0,
    @FinalDeterminationSourceDocumentID uniqueidentifier = NULL,
    @FinalDeterminationLandAV_Clear bit = 0,
    @FinalDeterminationLandAV decimal(14, 2) = NULL,
    @FinalDeterminationImprovementAV_Clear bit = 0,
    @FinalDeterminationImprovementAV decimal(14, 2) = NULL,
    @FinalDeterminationTotalAV_Clear bit = 0,
    @FinalDeterminationTotalAV decimal(14, 2) = NULL,
    @SourcePage_Clear bit = 0,
    @SourcePage int = NULL,
    @PetitionerName_Clear bit = 0,
    @PetitionerName nvarchar(200) = NULL,
    @PTABOAForm115ID_Clear bit = 0,
    @PTABOAForm115ID uniqueidentifier = NULL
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
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END,
        [CaseNumber] = CASE WHEN @CaseNumber_Clear = 1 THEN NULL ELSE ISNULL(@CaseNumber, [CaseNumber]) END,
        [TaxRepresentative] = CASE WHEN @TaxRepresentative_Clear = 1 THEN NULL ELSE ISNULL(@TaxRepresentative, [TaxRepresentative]) END,
        [BeforeLandAV] = CASE WHEN @BeforeLandAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeLandAV, [BeforeLandAV]) END,
        [BeforeImprovementAV] = CASE WHEN @BeforeImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeImprovementAV, [BeforeImprovementAV]) END,
        [BeforeTotalAV] = CASE WHEN @BeforeTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeTotalAV, [BeforeTotalAV]) END,
        [AfterLandAV] = CASE WHEN @AfterLandAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterLandAV, [AfterLandAV]) END,
        [AfterImprovementAV] = CASE WHEN @AfterImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterImprovementAV, [AfterImprovementAV]) END,
        [AfterTotalAV] = CASE WHEN @AfterTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterTotalAV, [AfterTotalAV]) END,
        [RecordKind] = CASE WHEN @RecordKind_Clear = 1 THEN NULL ELSE ISNULL(@RecordKind, [RecordKind]) END,
        [AppealType] = CASE WHEN @AppealType_Clear = 1 THEN NULL ELSE ISNULL(@AppealType, [AppealType]) END,
        [FinalDeterminationSourceDocumentID] = CASE WHEN @FinalDeterminationSourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationSourceDocumentID, [FinalDeterminationSourceDocumentID]) END,
        [FinalDeterminationLandAV] = CASE WHEN @FinalDeterminationLandAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationLandAV, [FinalDeterminationLandAV]) END,
        [FinalDeterminationImprovementAV] = CASE WHEN @FinalDeterminationImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationImprovementAV, [FinalDeterminationImprovementAV]) END,
        [FinalDeterminationTotalAV] = CASE WHEN @FinalDeterminationTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationTotalAV, [FinalDeterminationTotalAV]) END,
        [SourcePage] = CASE WHEN @SourcePage_Clear = 1 THEN NULL ELSE ISNULL(@SourcePage, [SourcePage]) END,
        [PetitionerName] = CASE WHEN @PetitionerName_Clear = 1 THEN NULL ELSE ISNULL(@PetitionerName, [PetitionerName]) END,
        [PTABOAForm115ID] = CASE WHEN @PTABOAForm115ID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAForm115ID, [PTABOAForm115ID]) END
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

/* SQL text to update entity field related entity name field map for entity field ID 884F2AF0-D8B1-4131-8652-5FCD0D868783 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='884F2AF0-D8B1-4131-8652-5FCD0D868783', @RelatedEntityNameFieldMap='Parcel';

/* Base View SQL for PTABOA Minutes Exceptions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Minutes Exceptions
-- Item: vwPTABOAMinutesExceptions
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      PTABOA Minutes Exceptions
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  PTABOAMinutesException
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwPTABOAMinutesExceptions]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwPTABOAMinutesExceptions];
GO

CREATE VIEW [indiana_tax].[vwPTABOAMinutesExceptions]
AS
SELECT
    p.*,
    indianataxSourceDocument_SourceDocumentID.[Title] AS [SourceDocument]
FROM
    [indiana_tax].[PTABOAMinutesException] AS p
INNER JOIN
    [indiana_tax].[SourceDocument] AS indianataxSourceDocument_SourceDocumentID
  ON
    [p].[SourceDocumentID] = indianataxSourceDocument_SourceDocumentID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwPTABOAMinutesExceptions] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for PTABOA Minutes Exceptions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Minutes Exceptions
-- Item: Permissions for vwPTABOAMinutesExceptions
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwPTABOAMinutesExceptions] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for PTABOA Minutes Exceptions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Minutes Exceptions
-- Item: spCreatePTABOAMinutesException
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR PTABOAMinutesException
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreatePTABOAMinutesException]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreatePTABOAMinutesException];
GO

CREATE PROCEDURE [indiana_tax].[spCreatePTABOAMinutesException]
    @ID uniqueidentifier = NULL,
    @SourceDocumentID uniqueidentifier,
    @MeetingDate date,
    @SentenceIndex int,
    @ItemIndex int,
    @ExceptionKind nvarchar(20),
    @LocalParcelNumber_Clear bit = 0,
    @LocalParcelNumber nvarchar(20) = NULL,
    @PageFrom_Clear bit = 0,
    @PageFrom int = NULL,
    @PageTo_Clear bit = 0,
    @PageTo int = NULL,
    @GroupName_Clear bit = 0,
    @GroupName nvarchar(200) = NULL,
    @SentenceText nvarchar(MAX)
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[PTABOAMinutesException]
            (
                [ID],
                [SourceDocumentID],
                [MeetingDate],
                [SentenceIndex],
                [ItemIndex],
                [ExceptionKind],
                [LocalParcelNumber],
                [PageFrom],
                [PageTo],
                [GroupName],
                [SentenceText]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @SourceDocumentID,
                @MeetingDate,
                @SentenceIndex,
                @ItemIndex,
                @ExceptionKind,
                CASE WHEN @LocalParcelNumber_Clear = 1 THEN NULL ELSE ISNULL(@LocalParcelNumber, NULL) END,
                CASE WHEN @PageFrom_Clear = 1 THEN NULL ELSE ISNULL(@PageFrom, NULL) END,
                CASE WHEN @PageTo_Clear = 1 THEN NULL ELSE ISNULL(@PageTo, NULL) END,
                CASE WHEN @GroupName_Clear = 1 THEN NULL ELSE ISNULL(@GroupName, NULL) END,
                @SentenceText
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[PTABOAMinutesException]
            (
                [SourceDocumentID],
                [MeetingDate],
                [SentenceIndex],
                [ItemIndex],
                [ExceptionKind],
                [LocalParcelNumber],
                [PageFrom],
                [PageTo],
                [GroupName],
                [SentenceText]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @SourceDocumentID,
                @MeetingDate,
                @SentenceIndex,
                @ItemIndex,
                @ExceptionKind,
                CASE WHEN @LocalParcelNumber_Clear = 1 THEN NULL ELSE ISNULL(@LocalParcelNumber, NULL) END,
                CASE WHEN @PageFrom_Clear = 1 THEN NULL ELSE ISNULL(@PageFrom, NULL) END,
                CASE WHEN @PageTo_Clear = 1 THEN NULL ELSE ISNULL(@PageTo, NULL) END,
                CASE WHEN @GroupName_Clear = 1 THEN NULL ELSE ISNULL(@GroupName, NULL) END,
                @SentenceText
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwPTABOAMinutesExceptions] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreatePTABOAMinutesException] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for PTABOA Minutes Exceptions */

GRANT EXECUTE ON [indiana_tax].[spCreatePTABOAMinutesException] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for PTABOA Minutes Exceptions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Minutes Exceptions
-- Item: spUpdatePTABOAMinutesException
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR PTABOAMinutesException
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdatePTABOAMinutesException]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdatePTABOAMinutesException];
GO

CREATE PROCEDURE [indiana_tax].[spUpdatePTABOAMinutesException]
    @ID uniqueidentifier,
    @SourceDocumentID uniqueidentifier = NULL,
    @MeetingDate date = NULL,
    @SentenceIndex int = NULL,
    @ItemIndex int = NULL,
    @ExceptionKind nvarchar(20) = NULL,
    @LocalParcelNumber_Clear bit = 0,
    @LocalParcelNumber nvarchar(20) = NULL,
    @PageFrom_Clear bit = 0,
    @PageFrom int = NULL,
    @PageTo_Clear bit = 0,
    @PageTo int = NULL,
    @GroupName_Clear bit = 0,
    @GroupName nvarchar(200) = NULL,
    @SentenceText nvarchar(MAX) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[PTABOAMinutesException]
    SET
        [SourceDocumentID] = ISNULL(@SourceDocumentID, [SourceDocumentID]),
        [MeetingDate] = ISNULL(@MeetingDate, [MeetingDate]),
        [SentenceIndex] = ISNULL(@SentenceIndex, [SentenceIndex]),
        [ItemIndex] = ISNULL(@ItemIndex, [ItemIndex]),
        [ExceptionKind] = ISNULL(@ExceptionKind, [ExceptionKind]),
        [LocalParcelNumber] = CASE WHEN @LocalParcelNumber_Clear = 1 THEN NULL ELSE ISNULL(@LocalParcelNumber, [LocalParcelNumber]) END,
        [PageFrom] = CASE WHEN @PageFrom_Clear = 1 THEN NULL ELSE ISNULL(@PageFrom, [PageFrom]) END,
        [PageTo] = CASE WHEN @PageTo_Clear = 1 THEN NULL ELSE ISNULL(@PageTo, [PageTo]) END,
        [GroupName] = CASE WHEN @GroupName_Clear = 1 THEN NULL ELSE ISNULL(@GroupName, [GroupName]) END,
        [SentenceText] = ISNULL(@SentenceText, [SentenceText])
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwPTABOAMinutesExceptions] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwPTABOAMinutesExceptions]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdatePTABOAMinutesException] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the PTABOAMinutesException table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdatePTABOAMinutesException]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdatePTABOAMinutesException];
GO
CREATE TRIGGER [indiana_tax].trgUpdatePTABOAMinutesException
ON [indiana_tax].[PTABOAMinutesException]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[PTABOAMinutesException]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[PTABOAMinutesException] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for PTABOA Minutes Exceptions */

GRANT EXECUTE ON [indiana_tax].[spUpdatePTABOAMinutesException] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for PTABOA Minutes Exceptions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Minutes Exceptions
-- Item: spDeletePTABOAMinutesException
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR PTABOAMinutesException
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeletePTABOAMinutesException]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeletePTABOAMinutesException];
GO

CREATE PROCEDURE [indiana_tax].[spDeletePTABOAMinutesException]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[PTABOAMinutesException]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeletePTABOAMinutesException] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for PTABOA Minutes Exceptions */

GRANT EXECUTE ON [indiana_tax].[spDeletePTABOAMinutesException] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for PTABOA Form 115s */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Form 115s
-- Item: vwPTABOAForm115s
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      PTABOA Form 115s
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  PTABOAForm115
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwPTABOAForm115s]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwPTABOAForm115s];
GO

CREATE VIEW [indiana_tax].[vwPTABOAForm115s]
AS
SELECT
    p.*,
    indianataxSourceDocument_SourceDocumentID.[Title] AS [SourceDocument],
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel]
FROM
    [indiana_tax].[PTABOAForm115] AS p
INNER JOIN
    [indiana_tax].[SourceDocument] AS indianataxSourceDocument_SourceDocumentID
  ON
    [p].[SourceDocumentID] = indianataxSourceDocument_SourceDocumentID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [p].[ParcelID] = indianataxParcel_ParcelID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwPTABOAForm115s] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for PTABOA Form 115s */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Form 115s
-- Item: Permissions for vwPTABOAForm115s
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwPTABOAForm115s] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for PTABOA Form 115s */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Form 115s
-- Item: spCreatePTABOAForm115
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR PTABOAForm115
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreatePTABOAForm115]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreatePTABOAForm115];
GO

CREATE PROCEDURE [indiana_tax].[spCreatePTABOAForm115]
    @ID uniqueidentifier = NULL,
    @SourceDocumentID uniqueidentifier,
    @FormIndex int,
    @BatchKind nvarchar(12),
    @BatchMonth date,
    @PetitionNumber_Clear bit = 0,
    @PetitionNumber nvarchar(50) = NULL,
    @LocalParcelNumber nvarchar(20),
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @AssessmentYear_Clear bit = 0,
    @AssessmentYear smallint = NULL,
    @LandAV_Clear bit = 0,
    @LandAV decimal(18, 2) = NULL,
    @ImprovementAV_Clear bit = 0,
    @ImprovementAV decimal(18, 2) = NULL,
    @DeductionsAV_Clear bit = 0,
    @DeductionsAV decimal(18, 2) = NULL,
    @TotalAV_Clear bit = 0,
    @TotalAV decimal(18, 2) = NULL,
    @TaxpayerName_Clear bit = 0,
    @TaxpayerName nvarchar(300) = NULL,
    @AuthorizedRep_Clear bit = 0,
    @AuthorizedRep nvarchar(300) = NULL,
    @MeetingDate_Clear bit = 0,
    @MeetingDate date = NULL,
    @ResultOf_Clear bit = 0,
    @ResultOf nvarchar(400) = NULL,
    @SectionVText_Clear bit = 0,
    @SectionVText nvarchar(MAX) = NULL,
    @IsReversal bit
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[PTABOAForm115]
            (
                [ID],
                [SourceDocumentID],
                [FormIndex],
                [BatchKind],
                [BatchMonth],
                [PetitionNumber],
                [LocalParcelNumber],
                [ParcelID],
                [AssessmentYear],
                [LandAV],
                [ImprovementAV],
                [DeductionsAV],
                [TotalAV],
                [TaxpayerName],
                [AuthorizedRep],
                [MeetingDate],
                [ResultOf],
                [SectionVText],
                [IsReversal]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @SourceDocumentID,
                @FormIndex,
                @BatchKind,
                @BatchMonth,
                CASE WHEN @PetitionNumber_Clear = 1 THEN NULL ELSE ISNULL(@PetitionNumber, NULL) END,
                @LocalParcelNumber,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, NULL) END,
                CASE WHEN @LandAV_Clear = 1 THEN NULL ELSE ISNULL(@LandAV, NULL) END,
                CASE WHEN @ImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementAV, NULL) END,
                CASE WHEN @DeductionsAV_Clear = 1 THEN NULL ELSE ISNULL(@DeductionsAV, NULL) END,
                CASE WHEN @TotalAV_Clear = 1 THEN NULL ELSE ISNULL(@TotalAV, NULL) END,
                CASE WHEN @TaxpayerName_Clear = 1 THEN NULL ELSE ISNULL(@TaxpayerName, NULL) END,
                CASE WHEN @AuthorizedRep_Clear = 1 THEN NULL ELSE ISNULL(@AuthorizedRep, NULL) END,
                CASE WHEN @MeetingDate_Clear = 1 THEN NULL ELSE ISNULL(@MeetingDate, NULL) END,
                CASE WHEN @ResultOf_Clear = 1 THEN NULL ELSE ISNULL(@ResultOf, NULL) END,
                CASE WHEN @SectionVText_Clear = 1 THEN NULL ELSE ISNULL(@SectionVText, NULL) END,
                @IsReversal
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[PTABOAForm115]
            (
                [SourceDocumentID],
                [FormIndex],
                [BatchKind],
                [BatchMonth],
                [PetitionNumber],
                [LocalParcelNumber],
                [ParcelID],
                [AssessmentYear],
                [LandAV],
                [ImprovementAV],
                [DeductionsAV],
                [TotalAV],
                [TaxpayerName],
                [AuthorizedRep],
                [MeetingDate],
                [ResultOf],
                [SectionVText],
                [IsReversal]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @SourceDocumentID,
                @FormIndex,
                @BatchKind,
                @BatchMonth,
                CASE WHEN @PetitionNumber_Clear = 1 THEN NULL ELSE ISNULL(@PetitionNumber, NULL) END,
                @LocalParcelNumber,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, NULL) END,
                CASE WHEN @LandAV_Clear = 1 THEN NULL ELSE ISNULL(@LandAV, NULL) END,
                CASE WHEN @ImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementAV, NULL) END,
                CASE WHEN @DeductionsAV_Clear = 1 THEN NULL ELSE ISNULL(@DeductionsAV, NULL) END,
                CASE WHEN @TotalAV_Clear = 1 THEN NULL ELSE ISNULL(@TotalAV, NULL) END,
                CASE WHEN @TaxpayerName_Clear = 1 THEN NULL ELSE ISNULL(@TaxpayerName, NULL) END,
                CASE WHEN @AuthorizedRep_Clear = 1 THEN NULL ELSE ISNULL(@AuthorizedRep, NULL) END,
                CASE WHEN @MeetingDate_Clear = 1 THEN NULL ELSE ISNULL(@MeetingDate, NULL) END,
                CASE WHEN @ResultOf_Clear = 1 THEN NULL ELSE ISNULL(@ResultOf, NULL) END,
                CASE WHEN @SectionVText_Clear = 1 THEN NULL ELSE ISNULL(@SectionVText, NULL) END,
                @IsReversal
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwPTABOAForm115s] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreatePTABOAForm115] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for PTABOA Form 115s */

GRANT EXECUTE ON [indiana_tax].[spCreatePTABOAForm115] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for PTABOA Form 115s */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Form 115s
-- Item: spUpdatePTABOAForm115
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR PTABOAForm115
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdatePTABOAForm115]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdatePTABOAForm115];
GO

CREATE PROCEDURE [indiana_tax].[spUpdatePTABOAForm115]
    @ID uniqueidentifier,
    @SourceDocumentID uniqueidentifier = NULL,
    @FormIndex int = NULL,
    @BatchKind nvarchar(12) = NULL,
    @BatchMonth date = NULL,
    @PetitionNumber_Clear bit = 0,
    @PetitionNumber nvarchar(50) = NULL,
    @LocalParcelNumber nvarchar(20) = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @AssessmentYear_Clear bit = 0,
    @AssessmentYear smallint = NULL,
    @LandAV_Clear bit = 0,
    @LandAV decimal(18, 2) = NULL,
    @ImprovementAV_Clear bit = 0,
    @ImprovementAV decimal(18, 2) = NULL,
    @DeductionsAV_Clear bit = 0,
    @DeductionsAV decimal(18, 2) = NULL,
    @TotalAV_Clear bit = 0,
    @TotalAV decimal(18, 2) = NULL,
    @TaxpayerName_Clear bit = 0,
    @TaxpayerName nvarchar(300) = NULL,
    @AuthorizedRep_Clear bit = 0,
    @AuthorizedRep nvarchar(300) = NULL,
    @MeetingDate_Clear bit = 0,
    @MeetingDate date = NULL,
    @ResultOf_Clear bit = 0,
    @ResultOf nvarchar(400) = NULL,
    @SectionVText_Clear bit = 0,
    @SectionVText nvarchar(MAX) = NULL,
    @IsReversal bit = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[PTABOAForm115]
    SET
        [SourceDocumentID] = ISNULL(@SourceDocumentID, [SourceDocumentID]),
        [FormIndex] = ISNULL(@FormIndex, [FormIndex]),
        [BatchKind] = ISNULL(@BatchKind, [BatchKind]),
        [BatchMonth] = ISNULL(@BatchMonth, [BatchMonth]),
        [PetitionNumber] = CASE WHEN @PetitionNumber_Clear = 1 THEN NULL ELSE ISNULL(@PetitionNumber, [PetitionNumber]) END,
        [LocalParcelNumber] = ISNULL(@LocalParcelNumber, [LocalParcelNumber]),
        [ParcelID] = CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, [ParcelID]) END,
        [AssessmentYear] = CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, [AssessmentYear]) END,
        [LandAV] = CASE WHEN @LandAV_Clear = 1 THEN NULL ELSE ISNULL(@LandAV, [LandAV]) END,
        [ImprovementAV] = CASE WHEN @ImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementAV, [ImprovementAV]) END,
        [DeductionsAV] = CASE WHEN @DeductionsAV_Clear = 1 THEN NULL ELSE ISNULL(@DeductionsAV, [DeductionsAV]) END,
        [TotalAV] = CASE WHEN @TotalAV_Clear = 1 THEN NULL ELSE ISNULL(@TotalAV, [TotalAV]) END,
        [TaxpayerName] = CASE WHEN @TaxpayerName_Clear = 1 THEN NULL ELSE ISNULL(@TaxpayerName, [TaxpayerName]) END,
        [AuthorizedRep] = CASE WHEN @AuthorizedRep_Clear = 1 THEN NULL ELSE ISNULL(@AuthorizedRep, [AuthorizedRep]) END,
        [MeetingDate] = CASE WHEN @MeetingDate_Clear = 1 THEN NULL ELSE ISNULL(@MeetingDate, [MeetingDate]) END,
        [ResultOf] = CASE WHEN @ResultOf_Clear = 1 THEN NULL ELSE ISNULL(@ResultOf, [ResultOf]) END,
        [SectionVText] = CASE WHEN @SectionVText_Clear = 1 THEN NULL ELSE ISNULL(@SectionVText, [SectionVText]) END,
        [IsReversal] = ISNULL(@IsReversal, [IsReversal])
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwPTABOAForm115s] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwPTABOAForm115s]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdatePTABOAForm115] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the PTABOAForm115 table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdatePTABOAForm115]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdatePTABOAForm115];
GO
CREATE TRIGGER [indiana_tax].trgUpdatePTABOAForm115
ON [indiana_tax].[PTABOAForm115]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[PTABOAForm115]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[PTABOAForm115] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for PTABOA Form 115s */

GRANT EXECUTE ON [indiana_tax].[spUpdatePTABOAForm115] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for PTABOA Form 115s */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Form 115s
-- Item: spDeletePTABOAForm115
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR PTABOAForm115
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeletePTABOAForm115]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeletePTABOAForm115];
GO

CREATE PROCEDURE [indiana_tax].[spDeletePTABOAForm115]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[PTABOAForm115]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeletePTABOAForm115] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for PTABOA Form 115s */

GRANT EXECUTE ON [indiana_tax].[spDeletePTABOAForm115] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 3 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'dff13326-fca4-4d50-9049-aa16614d7933' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = 'SourceDocument')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'dff13326-fca4-4d50-9049-aa16614d7933',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100043,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a0574c8f-722e-4829-a76f-c63c3799ebfc' OR (EntityID = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0' AND Name = 'Parcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a0574c8f-722e-4829-a76f-c63c3799ebfc',
            '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', -- Entity: PTABOA Form 115s
            100044,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '99ca09d8-0ca3-4ffb-86a6-5225c24546ba' OR (EntityID = '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C' AND Name = 'SourceDocument')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '99ca09d8-0ca3-4ffb-86a6-5225c24546ba',
            '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C', -- Entity: PTABOA Minutes Exceptions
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

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = 'BF5F2EDD-3DAD-4A7D-B322-FC985A8A52E8'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '9EF1CF70-4DDB-4AAC-9FBA-E82C6FCE9149'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '129633A2-1419-47B7-A857-813905003A7C'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'BF5F2EDD-3DAD-4A7D-B322-FC985A8A52E8'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '0B1BC883-8A7A-46AF-9E73-02E1F135CCF2'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '6166491A-8ED2-4A18-9A5C-890E2413CD1A'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '22A4E414-6A3B-4D43-8A64-66C58F587C80'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'E1D6E0DE-C02B-4766-9031-DF41885B4416'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'BF5F2EDD-3DAD-4A7D-B322-FC985A8A52E8'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '0B1BC883-8A7A-46AF-9E73-02E1F135CCF2'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '2B866D9E-7384-425D-9913-F55229CF9575'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'BF5F2EDD-3DAD-4A7D-B322-FC985A8A52E8'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '0B1BC883-8A7A-46AF-9E73-02E1F135CCF2'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '2B866D9E-7384-425D-9913-F55229CF9575'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = '7A9A4160-4361-4F62-9525-8DEB351D198D'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '4195F27C-7C79-46DD-AAF3-03B0575737F9'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '87769EA7-41B5-4851-B3DE-B72BE0600473'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '7A9A4160-4361-4F62-9525-8DEB351D198D'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '85BA1FD9-0D31-492F-8087-F162CD7D5733'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '2D536BCD-A0AE-4B7B-8986-59FA0A8C41A5'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'D00386F4-66B3-448F-97FE-E8E89231A96B'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '1BE89F24-F1E3-420E-8102-12E5283B89F9'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '87769EA7-41B5-4851-B3DE-B72BE0600473'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '7A9A4160-4361-4F62-9525-8DEB351D198D'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'D00386F4-66B3-448F-97FE-E8E89231A96B'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '7A9A4160-4361-4F62-9525-8DEB351D198D'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'D00386F4-66B3-448F-97FE-E8E89231A96B'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '4195F27C-7C79-46DD-AAF3-03B0575737F9'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '87769EA7-41B5-4851-B3DE-B72BE0600473'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'F4998A88-33F4-43D7-845A-BB0E4C788928'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '8519AA4D-E05F-4DDA-852C-FB772211B39D'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'A24E0DDC-90C7-40FD-BF76-196BA3948ABC'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '8519AA4D-E05F-4DDA-852C-FB772211B39D'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '8519AA4D-E05F-4DDA-852C-FB772211B39D'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '0246094B-BDB3-495B-8BF9-7E18618C0D16'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '48A66BB4-5DAC-41DD-91C2-8AD7430EE4AB'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '1D25554F-AD70-4D43-B753-D1B133AECEAD'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '48A66BB4-5DAC-41DD-91C2-8AD7430EE4AB'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 14 fields */

-- UPDATE Entity Field Category Info PTABOA Minutes Exceptions.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1C328CB2-A5CE-4C07-99D9-B593A6AB4D58' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Minutes Exceptions.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Document Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AEDC7459-0226-4729-B181-62167F5658AC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Minutes Exceptions.MeetingDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Document Reference',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4195F27C-7C79-46DD-AAF3-03B0575737F9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Minutes Exceptions.SentenceIndex 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Exception Position',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '143D384C-BD5C-45E5-8F39-22C482892AC3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Minutes Exceptions.ItemIndex 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Exception Position',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '41E9E8E5-13A1-4E09-B046-8068C70B9A48' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Minutes Exceptions.ExceptionKind 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Exception Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '87769EA7-41B5-4851-B3DE-B72BE0600473' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Minutes Exceptions.LocalParcelNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Exception Target',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7A9A4160-4361-4F62-9525-8DEB351D198D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Minutes Exceptions.PageFrom 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Exception Target',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '85BA1FD9-0D31-492F-8087-F162CD7D5733' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Minutes Exceptions.PageTo 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Exception Target',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2D536BCD-A0AE-4B7B-8986-59FA0A8C41A5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Minutes Exceptions.GroupName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Exception Target',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D00386F4-66B3-448F-97FE-E8E89231A96B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Minutes Exceptions.SentenceText 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Exception Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1BE89F24-F1E3-420E-8102-12E5283B89F9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Minutes Exceptions.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '820EB5A1-9897-417F-A739-B87C56FCEEAB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Minutes Exceptions.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0575CEC4-6537-40EA-B27A-E351308407EF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Minutes Exceptions.SourceDocument 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Document Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '99CA09D8-0CA3-4FFB-86A6-5225C24546BA' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-file-alt */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-file-alt', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('4647edb3-e349-497a-885c-9da2962d760b', '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C', 'FieldCategoryInfo', '{"Document Reference":{"icon":"fa fa-file-pdf","description":"Source document and meeting information for the exception"},"Exception Position":{"icon":"fa fa-map-marker-alt","description":"Location of the exception within the minutes document structure"},"Exception Details":{"icon":"fa fa-exclamation-triangle","description":"Exception type classification and full sentence text"},"Exception Target":{"icon":"fa fa-bullseye","description":"Identifies what the exception applies to: parcel, page range, or group"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('92c4949d-f479-4202-91ee-0e11e9731996', '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C', 'FieldCategoryIcons', '{"Document Reference":"fa fa-file-pdf","Exception Position":"fa fa-map-marker-alt","Exception Details":"fa fa-exclamation-triangle","Exception Target":"fa fa-bullseye","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C';

/* Set categories for 27 fields */

-- UPDATE Entity Field Category Info Appeal Outcomes.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '467FD33C-77DC-4E9B-80B0-F4FB1AC18606' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AC894816-9980-4DB0-87DF-DEF58B1FE6FD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '13EC653D-849F-482B-A91F-C9E5DE7002EB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.Level 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '563C9122-6230-41EA-8713-DCB322428668' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.Kind 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Appeal Kind',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D9D0D5D5-BED3-4F60-BA0E-D84BAF50DCE5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.Certainty 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Certainty',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '245BE293-7A97-48F3-9B79-F70ECDD40493' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.OriginalTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '546D25AD-26B4-4A33-91A5-763EFC370529' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.DeterminedLandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B2E87A66-E198-4974-BFA4-92D84B71B673' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.DeterminedImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8C18B57C-5BC4-4335-9ED9-DCAD9F812A07' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.DeterminedTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0C119DBF-2355-4DC6-BE74-3C3C80B0D1E4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.DecidedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '43A4D08C-AF83-4D36-8D64-E7EED360BD31' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.CaseNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0246094B-BDB3-495B-8BF9-7E18618C0D16' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.DispositionText 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Disposition',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A24E0DDC-90C7-40FD-BF76-196BA3948ABC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '203026FC-CB18-4AEB-8B15-1011D10D6177' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.PTABOAAppealID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B2DD73B8-0DC4-447C-9A94-5F3C5BE7B160' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.IBTRAppealID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8CF6AF75-E27B-46E8-B7CB-D46DA19335FE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.CardValuationColumnID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '23BA54B4-2717-4756-829C-A2A07C65CEC6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.IsCurrent 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F4998A88-33F4-43D7-845A-BB0E4C788928' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.Agenda115Differs 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Agenda 115 Differs',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1C9F8A69-59C5-4BD1-9B3B-06ACAF0CA140' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.RebuiltAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8ED351EB-E893-4253-9A58-CB2B142ED051' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '742CF01D-9BF4-46AD-AB35-F6E3E36CEDB8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DB32CA1D-6665-4137-9BF0-4E980C4B59FA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.PTABOAForm115ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'PTABOA Form 115',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '11298BC0-8FEE-4B37-8FFC-CBFBD561E171' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Number',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8519AA4D-E05F-4DDA-852C-FB772211B39D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.SourceDocument 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B7D9139C-7FAC-473E-825F-2BB10DC3F2DB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.PTABOAAppeal 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'PTABOA Appeal Display',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '36C36805-4FF8-48A5-864E-357C7E9ED090' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Outcomes.IBTRAppeal 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'IBTR Appeal Display',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '438C823C-F620-47B1-A5D4-BBDBDB48981C' AND AutoUpdateCategory = 1;

/* Set categories for 23 fields */

-- UPDATE Entity Field Category Info PTABOA Form 115s.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2A45CABB-4FF0-4CEF-9A6E-2AB2A75862F5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '41074B38-23E7-4095-963B-67605F72A60E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.FormIndex 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4D1077CD-C82C-4484-A99C-9861BF49EB2D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.SourceDocument 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DFF13326-FCA4-4D50-9049-AA16614D7933' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '380C60A4-4972-4F40-8902-C7A3FF9DF811' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D137B3EF-5BA4-40B1-90FC-38F3445A7AFE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.BatchKind 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Batch Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9EF1CF70-4DDB-4AAC-9FBA-E82C6FCE9149' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.BatchMonth 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Batch Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '129633A2-1419-47B7-A857-813905003A7C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.PetitionNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = 'BF5F2EDD-3DAD-4A7D-B322-FC985A8A52E8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.LocalParcelNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '0B1BC883-8A7A-46AF-9E73-02E1F135CCF2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '884F2AF0-D8B1-4131-8652-5FCD0D868783' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A0574C8F-722E-4829-A76F-C63C3799EBFC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6166491A-8ED2-4A18-9A5C-890E2413CD1A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.MeetingDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Board Action',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'EDAB67DC-7B1B-4702-B657-85287C03C9EC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.ResultOf 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Board Action',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E1D6E0DE-C02B-4766-9031-DF41885B4416' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.IsReversal 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Board Action',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D8DD6567-9DF2-4B16-A386-61FB5F8BEF0A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.SectionVText 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Board Action',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BA92CE1A-F8D2-4D44-BB22-4FF076EDB12C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.TaxpayerName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Owner Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2B866D9E-7384-425D-9913-F55229CF9575' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.AuthorizedRep 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Owner Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Authorized Representative',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '28CA207F-6A3D-4099-80E9-76CA1CF67B05' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.LandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0F0CD08D-2E1C-481C-8A8D-A7FD9D7533CA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.ImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7E7945F8-3B7C-4BCD-A4BB-1D4833FC9608' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.DeductionsAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2918E642-0178-40D9-B7B0-0379E62F0610' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Form 115s.TotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '22A4E414-6A3B-4D43-8A64-66C58F587C80' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-file-invoice */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-file-invoice', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('86137e1b-f3bd-4950-aaf4-b0d422cc0764', '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', 'FieldCategoryInfo', '{"Batch Information":{"icon":"fa fa-folder-open","description":"Batch processing details including type (Approval/Withdrawal) and reporting month"},"Appeal Identification":{"icon":"fa fa-search","description":"Identifiers linking the form to petition, parcel, and assessment year"},"Board Action":{"icon":"fa fa-gavel","description":"PTABOA board meeting date, determination result, and reversal status"},"Property Owner Information":{"icon":"fa fa-user-circle","description":"Taxpayer name and authorized representative details"},"Assessed Values":{"icon":"fa fa-dollar-sign","description":"Land, improvement, deduction, and total assessed values from board determination"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('5246da18-46d0-47ee-8882-00b535c5c640', '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0', 'FieldCategoryIcons', '{"Batch Information":"fa fa-folder-open","Appeal Identification":"fa fa-search","Board Action":"fa fa-gavel","Property Owner Information":"fa fa-user-circle","Assessed Values":"fa fa-dollar-sign","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '3A8D7277-B5BF-46F2-A83E-3DECD46A1FC0';

/* Set categories for 29 fields */

-- UPDATE Entity Field Category Info PTABOA Appeals.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9C17574E-FEC3-4CE5-B836-C6CA713F662C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '639E7CA5-E3A4-42A0-854F-1D8C14B8B0D4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.CaseNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = '2EF669ED-1802-4B0F-B856-25BE6E3AE3EF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9F89642B-FB3E-4E18-967A-886B25BD41A8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8E50BFE2-BB2C-46E3-B397-B58DD7100DF3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.HearingDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1A2DB095-143A-43DF-B4A6-A393F8433519' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '52BE5110-B8CE-4AEE-A5BA-F9D12A12867E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.SourceDocument 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '92D1E30F-BE88-4F7E-8F24-3BEE0AF7D14B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.SourcePage 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DDCF400D-64B1-4BE0-A72B-096933B0A91B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.PetitionerName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1D25554F-AD70-4D43-B753-D1B133AECEAD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.TaxRepresentative 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D2887EBA-2A35-4B9B-BF69-A3868F1B14FB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.RecordKind 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '48A66BB4-5DAC-41DD-91C2-8AD7430EE4AB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.AppealType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = '524D0E76-812D-4AAE-866F-45578AB9884E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.Circumstances 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9883E952-0B69-45E0-8A04-64CBD74C5D28' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.DecisionStatus 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E2C7328B-A782-4BCF-85FE-26DF8A07D931' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.FinalDeterminationSourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '60CF2C90-975E-47FC-93EB-2DFE12F85113' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.FinalDeterminationSourceDocument 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AE10ADF0-D957-43DD-A92E-C5CE89981067' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.PTABOAForm115ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Final Determination',
   GeneratedFormSection = 'Category',
   DisplayName = 'PTABOA Form 115 ID',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '14B1EED0-EAD9-46F2-91A1-21FF43477AA9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.BeforeLandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BF954779-C52B-44B9-B795-BDFD4508DBF1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.BeforeImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F89DA061-4C70-4E39-943A-69CC5CF24173' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.BeforeTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DB01BBB9-46F9-4F51-8F79-FF72F21D790F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.AfterLandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9EBBBEAB-FB75-4C62-BC38-187A861232E3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.AfterImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '21377FDD-8AE0-4ACA-BFED-B13FFE1ECDDB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.AfterTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B328240D-492E-45E6-B69B-828AB353D98F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.FinalDeterminationLandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '43C82E54-2C8C-4DEB-882C-6081ABD1BABC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.FinalDeterminationImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C54CA082-3251-4101-A1F1-1068BC2BC8ED' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.FinalDeterminationTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A41D7FA0-E004-4F30-B49C-D859DBA4F66C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '08E23A0F-C536-4EF9-891C-C2AD4E8A28EB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeals.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B410C024-812B-4B17-B876-1EE48AD40C09' AND AutoUpdateCategory = 1;

/* Update FieldCategoryInfo setting for entity */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Appeal Timeline":{"icon":"fa fa-calendar-alt","description":"Assessment year and hearing date information for the appeal timeline"},"Appeal Type Classification":{"icon":"fa fa-tag","description":"Categorization of appeal type (valuation vs. exemption) and Indiana form classification"},"Appeal Notes":{"icon":"fa fa-align-left","description":"Free-text circumstances and contextual notes about the appeal"},"Final Determination":{"icon":"fa fa-file-contract","description":"Reference information for the official Form 115 final determination document and confirmation"},"Assessed Values - Before Appeal":{"icon":"fa fa-arrow-left","description":"Land, improvement, and total assessed values prior to appeal decision"},"Assessed Values - After Appeal":{"icon":"fa fa-arrow-right","description":"Land, improvement, and total assessed values resulting from appeal decision"},"Final Determination Values":{"icon":"fa fa-check-circle","description":"Final assessed values from the ratified Form 115 official determination"}}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND [Name] = 'FieldCategoryInfo';

/* Update FieldCategoryIcons setting (legacy) */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Appeal Timeline":"fa fa-calendar-alt","Appeal Type Classification":"fa fa-tag","Appeal Notes":"fa fa-align-left","Final Determination":"fa fa-file-contract","Assessed Values - Before Appeal":"fa fa-arrow-left","Assessed Values - After Appeal":"fa fa-arrow-right","Final Determination Values":"fa fa-check-circle"}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND [Name] = 'FieldCategoryIcons';

/* Generated Validation Functions for Appeal Outcomes */
-- CHECK constraint for Appeal Outcomes @ Table Level was newly set or modified since the last generation of the validation function, the code was regenerated and updating the GeneratedCode table with the new generated validation function
INSERT INTO [${flyway:defaultSchema}].[GeneratedCode] ([CategoryID], [GeneratedByModelID], [GeneratedAt], [Language], [Status], [Source], [Code], [Description], [Name], [LinkedEntityID], [LinkedRecordPrimaryKey])
                      VALUES ((SELECT [ID] FROM [${flyway:defaultSchema}].[vwGeneratedCodeCategories] WHERE [Name]='CodeGen: Validators'), '4FD92457-0BA8-486F-978A-E5947154F4F4', GETUTCDATE(), 'TypeScript', 'Approved', '(((case when [PTABOAAppealID] IS NULL then (0) else (1) end+case when [IBTRAppealID] IS NULL then (0) else (1) end)+case when [CardValuationColumnID] IS NULL then (0) else (1) end)=(1) OR ((case when [PTABOAAppealID] IS NULL then (0) else (1) end+case when [IBTRAppealID] IS NULL then (0) else (1) end)+case when [CardValuationColumnID] IS NULL then (0) else (1) end)=(0) AND [PTABOAForm115ID] IS NOT NULL)', 'public ValidateAppealAndValuationSourceRequired(result: ValidationResult) {
	const ptaboaAppealPopulated = this.PTABOAAppealID != null ? 1 : 0;
	const ibtrAppealPopulated = this.IBTRAppealID != null ? 1 : 0;
	const cardValuationPopulated = this.CardValuationColumnID != null ? 1 : 0;
	const appealSourceCount = ptaboaAppealPopulated + ibtrAppealPopulated + cardValuationPopulated;
	
	const hasExactlyOneAppealSource = appealSourceCount === 1;
	const hasNoAppealSourceButHasForm115 = appealSourceCount === 0 && this.PTABOAForm115ID != null;
	
	if (!hasExactlyOneAppealSource && !hasNoAppealSourceButHasForm115) {
		result.Errors.push(new ValidationErrorInfo(
			"PTABOAAppealID, IBTRAppealID, CardValuationColumnID, PTABOAForm115ID",
			"Valuation record must have exactly one of the following: PTABOAAppealID, IBTRAppealID, or CardValuationColumnID. If none of these are provided, PTABOAForm115ID must be populated.",
			null,
			ValidationErrorType.Failure
		));
	}
}', 'Exactly one of the three appeal or valuation fields (PTABOAAppealID, IBTRAppealID, or CardValuationColumnID) must be populated, OR if none of those three are populated, the PTABOAForm115ID must be populated. This ensures that every valuation record is linked to at least one source of appeal or form data for audit and tracking purposes.', 'ValidateAppealAndValuationSourceRequired', 'E0238F34-2837-EF11-86D4-6045BDEE16E6', 'A2CADC30-2DC1-49BC-97BF-52E52C009AAA');

/* Generated Validation Functions for PTABOA Minutes Exceptions */
-- CHECK constraint for PTABOA Minutes Exceptions @ Table Level was newly set or modified since the last generation of the validation function, the code was regenerated and updating the GeneratedCode table with the new generated validation function
INSERT INTO [${flyway:defaultSchema}].[GeneratedCode] ([CategoryID], [GeneratedByModelID], [GeneratedAt], [Language], [Status], [Source], [Code], [Description], [Name], [LinkedEntityID], [LinkedRecordPrimaryKey])
                      VALUES ((SELECT [ID] FROM [${flyway:defaultSchema}].[vwGeneratedCodeCategories] WHERE [Name]='CodeGen: Validators'), '4FD92457-0BA8-486F-978A-E5947154F4F4', GETUTCDATE(), 'TypeScript', 'Approved', '(((case when [LocalParcelNumber] IS NULL then (0) else (1) end+case when [PageFrom] IS NULL then (0) else (1) end)+case when [GroupName] IS NULL then (0) else (1) end)<=(1))', 'public ValidateAtMostOneLocationReferenceField(result: ValidationResult) {
	let filledFieldCount = 0;
	
	if (this.LocalParcelNumber != null) {
		filledFieldCount++;
	}
	
	if (this.PageFrom != null) {
		filledFieldCount++;
	}
	
	if (this.GroupName != null) {
		filledFieldCount++;
	}
	
	if (filledFieldCount > 1) {
		result.Errors.push(new ValidationErrorInfo(
			"LocationReference",
			"Only one of the following fields can be specified: LocalParcelNumber, PageFrom, or GroupName. Please provide only one location reference.",
			"Multiple fields populated",
			ValidationErrorType.Failure
		));
	}
}', 'At most one of the following fields can have a value: LocalParcelNumber, PageFrom, or GroupName. The constraint ensures that a document item record cannot specify multiple location references simultaneously - it must use either a parcel number, a page reference, or a group name, but not a combination of these.', 'ValidateAtMostOneLocationReferenceField', 'E0238F34-2837-EF11-86D4-6045BDEE16E6', '6F83E2CF-587F-4256-A57A-C5A84FAC1D8C');

