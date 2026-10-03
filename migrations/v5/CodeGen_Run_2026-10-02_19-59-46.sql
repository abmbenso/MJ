/* SQL generated to create new entity PTABOA Appeal Basis */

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
         'c2710f57-cc60-43f6-9d50-377f10a99693',
         'PTABOA Appeal Basis',
         NULL,
         'The board''s stated basis for each Marion PTABOA agenda appeal, read from the agenda note by core classifyBoardNote: one row per appeal and basis, in the order the note states them; NONE where it states none. Informational; never an input to a grade, the likelihood or the verdict. Rebuilt by Indiana_Tax_Expert/scripts/build-board-note-basis.js.',
         NULL,
         'PTABOAAppealBasis',
         'vwPTABOAAppealBasis',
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

/* SQL generated to add new entity PTABOA Appeal Basis to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', 'c2710f57-cc60-43f6-9d50-377f10a99693', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity PTABOA Appeal Basis for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('c2710f57-cc60-43f6-9d50-377f10a99693', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity PTABOA Appeal Basis for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('c2710f57-cc60-43f6-9d50-377f10a99693', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity PTABOA Appeal Basis for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('c2710f57-cc60-43f6-9d50-377f10a99693', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.PTABOAAppealBasis */
ALTER TABLE [indiana_tax].[PTABOAAppealBasis] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.PTABOAAppealBasis */
UPDATE [indiana_tax].[PTABOAAppealBasis] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.PTABOAAppealBasis */
ALTER TABLE [indiana_tax].[PTABOAAppealBasis] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.PTABOAAppealBasis */
ALTER TABLE [indiana_tax].[PTABOAAppealBasis] ADD CONSTRAINT [DF_indiana_tax_PTABOAAppealBasis___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.PTABOAAppealBasis */
ALTER TABLE [indiana_tax].[PTABOAAppealBasis] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.PTABOAAppealBasis */
UPDATE [indiana_tax].[PTABOAAppealBasis] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.PTABOAAppealBasis */
ALTER TABLE [indiana_tax].[PTABOAAppealBasis] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.PTABOAAppealBasis */
ALTER TABLE [indiana_tax].[PTABOAAppealBasis] ADD CONSTRAINT [DF_indiana_tax_PTABOAAppealBasis___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 10 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e795a9cf-209e-47b2-806b-ac1019c92cc5' OR (EntityID = 'C2710F57-CC60-43F6-9D50-377F10A99693' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e795a9cf-209e-47b2-806b-ac1019c92cc5',
            'C2710F57-CC60-43F6-9D50-377F10A99693', -- Entity: PTABOA Appeal Basis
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd312d9e4-36c1-48df-9b6c-ff6720a4648b' OR (EntityID = 'C2710F57-CC60-43F6-9D50-377F10A99693' AND Name = 'PTABOAAppealID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd312d9e4-36c1-48df-9b6c-ff6720a4648b',
            'C2710F57-CC60-43F6-9D50-377F10A99693', -- Entity: PTABOA Appeal Basis
            100002,
            'PTABOAAppealID',
            'PTABOA Appeal ID',
            'The agenda appeal whose note states this basis.',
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
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '62c6963e-4787-4386-8d6b-940aef41aa89' OR (EntityID = 'C2710F57-CC60-43F6-9D50-377F10A99693' AND Name = 'Basis')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '62c6963e-4787-4386-8d6b-940aef41aa89',
            'C2710F57-CC60-43F6-9D50-377F10A99693', -- Entity: PTABOA Appeal Basis
            100003,
            'Basis',
            'Basis',
            'SALES (comparable sales), OWN_SALE, COMPARABLES (comparable assessments), INCOME, APPRAISAL, CONDITION, VACANCY, LAND, FACTOR (a market factor or adjustment removed), RECORD (a record correction), BURDEN (the 5% rule), PRIOR (a prior value or settlement), ASSESSOR (the assessor''s own correction before the hearing), or NONE.',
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
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '56b37963-c455-4145-a231-1bb6a7ba366d' OR (EntityID = 'C2710F57-CC60-43F6-9D50-377F10A99693' AND Name = 'Position')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '56b37963-c455-4145-a231-1bb6a7ba366d',
            'C2710F57-CC60-43F6-9D50-377F10A99693', -- Entity: PTABOA Appeal Basis
            100004,
            'Position',
            'Position',
            'The basis''s place in the note, from 1 (first stated).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd6a9fb69-917e-464a-8cbf-ca5fe0310fd7' OR (EntityID = 'C2710F57-CC60-43F6-9D50-377F10A99693' AND Name = 'IsPrimary')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd6a9fb69-917e-464a-8cbf-ca5fe0310fd7',
            'C2710F57-CC60-43F6-9D50-377F10A99693', -- Entity: PTABOA Appeal Basis
            100005,
            'IsPrimary',
            'Is Primary',
            '1 for the first basis the note states.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7fe7a836-a053-4068-9681-a80210b1bffb' OR (EntityID = 'C2710F57-CC60-43F6-9D50-377F10A99693' AND Name = 'RuleVersion')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7fe7a836-a053-4068-9681-a80210b1bffb',
            'C2710F57-CC60-43F6-9D50-377F10A99693', -- Entity: PTABOA Appeal Basis
            100006,
            'RuleVersion',
            'Rule Version',
            'The classifier version that read the note (core BOARD_BASIS_VERSION).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '663b3453-9c16-4e98-952d-c38c66f6a595' OR (EntityID = 'C2710F57-CC60-43F6-9D50-377F10A99693' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '663b3453-9c16-4e98-952d-c38c66f6a595',
            'C2710F57-CC60-43F6-9D50-377F10A99693', -- Entity: PTABOA Appeal Basis
            100007,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8302fbb3-90f4-42cc-a007-a2ed78a884a4' OR (EntityID = 'C2710F57-CC60-43F6-9D50-377F10A99693' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '8302fbb3-90f4-42cc-a007-a2ed78a884a4',
            'C2710F57-CC60-43F6-9D50-377F10A99693', -- Entity: PTABOA Appeal Basis
            100008,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4cc0d139-8c33-46df-80fe-17d802cb930f' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'BasisCodes')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4cc0d139-8c33-46df-80fe-17d802cb930f',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100043,
            'BasisCodes',
            'Basis Codes',
            'For a board decision read from a Marion PTABOA agenda: the bases its note states, comma-separated in order (PTABOAAppealBasis codes; NONE where it states none). NULL for other evidence and for decisions from another record.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4ab3936a-cd1c-4bee-9309-e72f5daba0a5' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'BasisText')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4ab3936a-cd1c-4bee-9309-e72f5daba0a5',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100044,
            'BasisText',
            'Basis Text',
            'For a board decision read from a Marion PTABOA agenda: the note''s own reason, without its boilerplate, as the board wrote it. NULL otherwise.',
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

/* SQL text to insert entity field value with ID 95616ac1-ddcf-490d-afb3-2ff494e663ef */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('95616ac1-ddcf-490d-afb3-2ff494e663ef', '62C6963E-4787-4386-8D6B-940AEF41AA89', 1, 'APPRAISAL', 'APPRAISAL', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 6363d1fc-bc6e-44c8-9504-6c64dcf55371 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('6363d1fc-bc6e-44c8-9504-6c64dcf55371', '62C6963E-4787-4386-8D6B-940AEF41AA89', 2, 'ASSESSOR', 'ASSESSOR', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 9441875f-952f-4498-82a5-3072ef738899 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('9441875f-952f-4498-82a5-3072ef738899', '62C6963E-4787-4386-8D6B-940AEF41AA89', 3, 'BURDEN', 'BURDEN', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID a9d77cf1-05ac-4df9-be41-2a0e3bacc309 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('a9d77cf1-05ac-4df9-be41-2a0e3bacc309', '62C6963E-4787-4386-8D6B-940AEF41AA89', 4, 'COMPARABLES', 'COMPARABLES', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 87a00463-b670-4f7b-b8c5-e220319495f2 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('87a00463-b670-4f7b-b8c5-e220319495f2', '62C6963E-4787-4386-8D6B-940AEF41AA89', 5, 'CONDITION', 'CONDITION', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 5656f5ff-4e58-49b3-815c-0f118875f976 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('5656f5ff-4e58-49b3-815c-0f118875f976', '62C6963E-4787-4386-8D6B-940AEF41AA89', 6, 'FACTOR', 'FACTOR', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 15b3aad1-6877-460e-9499-d20aa2c46a57 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('15b3aad1-6877-460e-9499-d20aa2c46a57', '62C6963E-4787-4386-8D6B-940AEF41AA89', 7, 'INCOME', 'INCOME', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID e4335c44-c533-46bf-a387-5d9808f19a35 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('e4335c44-c533-46bf-a387-5d9808f19a35', '62C6963E-4787-4386-8D6B-940AEF41AA89', 8, 'LAND', 'LAND', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 66bcae6a-fc75-433f-8811-bd4bcdf1b628 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('66bcae6a-fc75-433f-8811-bd4bcdf1b628', '62C6963E-4787-4386-8D6B-940AEF41AA89', 9, 'NONE', 'NONE', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 00a40fc7-3dd8-49a3-9e95-812214871ea4 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('00a40fc7-3dd8-49a3-9e95-812214871ea4', '62C6963E-4787-4386-8D6B-940AEF41AA89', 10, 'OWN_SALE', 'OWN_SALE', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 9908e19f-f7ac-4cfb-826c-ec0ffe3938e9 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('9908e19f-f7ac-4cfb-826c-ec0ffe3938e9', '62C6963E-4787-4386-8D6B-940AEF41AA89', 11, 'PRIOR', 'PRIOR', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID eec6515b-ba44-447a-93bd-848aa2bfe93a */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('eec6515b-ba44-447a-93bd-848aa2bfe93a', '62C6963E-4787-4386-8D6B-940AEF41AA89', 12, 'RECORD', 'RECORD', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID fcc68030-2a24-4f43-abc0-a26c6cd95428 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('fcc68030-2a24-4f43-abc0-a26c6cd95428', '62C6963E-4787-4386-8D6B-940AEF41AA89', 13, 'SALES', 'SALES', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 942e7945-4e2b-42a4-b336-1b83341037d3 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('942e7945-4e2b-42a4-b336-1b83341037d3', '62C6963E-4787-4386-8D6B-940AEF41AA89', 14, 'VACANCY', 'VACANCY', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 62C6963E-4787-4386-8D6B-940AEF41AA89 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='62C6963E-4787-4386-8D6B-940AEF41AA89';


/* Create Entity Relationship: PTABOA Appeals -> PTABOA Appeal Basis (One To Many via PTABOAAppealID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '74ae423a-3793-4820-9dc0-7632ccaadd45'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('74ae423a-3793-4820-9dc0-7632ccaadd45', 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', 'C2710F57-CC60-43F6-9D50-377F10A99693', 'PTABOAAppealID', 'One To Many', 1, 1, 3, GETUTCDATE(), GETUTCDATE())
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

/* Index for Foreign Keys for AppealRecommendationEvidence */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendation Evidences
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key AppealRecommendationID in table AppealRecommendationEvidence
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealRecommendationEvidence_AppealRecommendationID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealRecommendationEvidence]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealRecommendationEvidence_AppealRecommendationID ON [indiana_tax].[AppealRecommendationEvidence] ([AppealRecommendationID]);

-- Index for foreign key ParcelID in table AppealRecommendationEvidence
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealRecommendationEvidence_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealRecommendationEvidence]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealRecommendationEvidence_ParcelID ON [indiana_tax].[AppealRecommendationEvidence] ([ParcelID]);

-- Index for foreign key SourceDocumentID in table AppealRecommendationEvidence
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealRecommendationEvidence_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealRecommendationEvidence]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealRecommendationEvidence_SourceDocumentID ON [indiana_tax].[AppealRecommendationEvidence] ([SourceDocumentID]);

/* Base View SQL for Appeal Recommendation Evidences */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendation Evidences
-- Item: vwAppealRecommendationEvidences
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Appeal Recommendation Evidences
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  AppealRecommendationEvidence
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwAppealRecommendationEvidences]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwAppealRecommendationEvidences];
GO

CREATE VIEW [indiana_tax].[vwAppealRecommendationEvidences]
AS
SELECT
    a.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    indianataxSourceDocument_SourceDocumentID.[Title] AS [SourceDocument]
FROM
    [indiana_tax].[AppealRecommendationEvidence] AS a
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [a].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[SourceDocument] AS indianataxSourceDocument_SourceDocumentID
  ON
    [a].[SourceDocumentID] = indianataxSourceDocument_SourceDocumentID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwAppealRecommendationEvidences] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Appeal Recommendation Evidences */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendation Evidences
-- Item: Permissions for vwAppealRecommendationEvidences
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwAppealRecommendationEvidences] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Appeal Recommendation Evidences */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendation Evidences
-- Item: spCreateAppealRecommendationEvidence
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR AppealRecommendationEvidence
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateAppealRecommendationEvidence]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateAppealRecommendationEvidence];
GO

CREATE PROCEDURE [indiana_tax].[spCreateAppealRecommendationEvidence]
    @ID uniqueidentifier = NULL,
    @AppealRecommendationID uniqueidentifier,
    @SignalCode nvarchar(4),
    @SortOrder int,
    @Kind nvarchar(24),
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @Label_Clear bit = 0,
    @Label nvarchar(200) = NULL,
    @EventDate_Clear bit = 0,
    @EventDate date = NULL,
    @EventYear_Clear bit = 0,
    @EventYear int = NULL,
    @Amount_Clear bit = 0,
    @Amount decimal(18, 2) = NULL,
    @Denominator_Clear bit = 0,
    @Denominator decimal(14, 2) = NULL,
    @PerUnit_Clear bit = 0,
    @PerUnit decimal(14, 2) = NULL,
    @AdjustedPerUnit_Clear bit = 0,
    @AdjustedPerUnit decimal(14, 2) = NULL,
    @UnitOfComparison_Clear bit = 0,
    @UnitOfComparison nvarchar(10) = NULL,
    @IsSimilar_Clear bit = 0,
    @IsSimilar bit = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @RefID_Clear bit = 0,
    @RefID uniqueidentifier = NULL,
    @Note_Clear bit = 0,
    @Note nvarchar(200) = NULL,
    @BasisCodes_Clear bit = 0,
    @BasisCodes nvarchar(100) = NULL,
    @BasisText_Clear bit = 0,
    @BasisText nvarchar(400) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[AppealRecommendationEvidence]
            (
                [ID],
                [AppealRecommendationID],
                [SignalCode],
                [SortOrder],
                [Kind],
                [ParcelID],
                [Label],
                [EventDate],
                [EventYear],
                [Amount],
                [Denominator],
                [PerUnit],
                [AdjustedPerUnit],
                [UnitOfComparison],
                [IsSimilar],
                [SourceDocumentID],
                [RefID],
                [Note],
                [BasisCodes],
                [BasisText]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @AppealRecommendationID,
                @SignalCode,
                @SortOrder,
                @Kind,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @Label_Clear = 1 THEN NULL ELSE ISNULL(@Label, NULL) END,
                CASE WHEN @EventDate_Clear = 1 THEN NULL ELSE ISNULL(@EventDate, NULL) END,
                CASE WHEN @EventYear_Clear = 1 THEN NULL ELSE ISNULL(@EventYear, NULL) END,
                CASE WHEN @Amount_Clear = 1 THEN NULL ELSE ISNULL(@Amount, NULL) END,
                CASE WHEN @Denominator_Clear = 1 THEN NULL ELSE ISNULL(@Denominator, NULL) END,
                CASE WHEN @PerUnit_Clear = 1 THEN NULL ELSE ISNULL(@PerUnit, NULL) END,
                CASE WHEN @AdjustedPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AdjustedPerUnit, NULL) END,
                CASE WHEN @UnitOfComparison_Clear = 1 THEN NULL ELSE ISNULL(@UnitOfComparison, NULL) END,
                CASE WHEN @IsSimilar_Clear = 1 THEN NULL ELSE ISNULL(@IsSimilar, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @RefID_Clear = 1 THEN NULL ELSE ISNULL(@RefID, NULL) END,
                CASE WHEN @Note_Clear = 1 THEN NULL ELSE ISNULL(@Note, NULL) END,
                CASE WHEN @BasisCodes_Clear = 1 THEN NULL ELSE ISNULL(@BasisCodes, NULL) END,
                CASE WHEN @BasisText_Clear = 1 THEN NULL ELSE ISNULL(@BasisText, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[AppealRecommendationEvidence]
            (
                [AppealRecommendationID],
                [SignalCode],
                [SortOrder],
                [Kind],
                [ParcelID],
                [Label],
                [EventDate],
                [EventYear],
                [Amount],
                [Denominator],
                [PerUnit],
                [AdjustedPerUnit],
                [UnitOfComparison],
                [IsSimilar],
                [SourceDocumentID],
                [RefID],
                [Note],
                [BasisCodes],
                [BasisText]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @AppealRecommendationID,
                @SignalCode,
                @SortOrder,
                @Kind,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @Label_Clear = 1 THEN NULL ELSE ISNULL(@Label, NULL) END,
                CASE WHEN @EventDate_Clear = 1 THEN NULL ELSE ISNULL(@EventDate, NULL) END,
                CASE WHEN @EventYear_Clear = 1 THEN NULL ELSE ISNULL(@EventYear, NULL) END,
                CASE WHEN @Amount_Clear = 1 THEN NULL ELSE ISNULL(@Amount, NULL) END,
                CASE WHEN @Denominator_Clear = 1 THEN NULL ELSE ISNULL(@Denominator, NULL) END,
                CASE WHEN @PerUnit_Clear = 1 THEN NULL ELSE ISNULL(@PerUnit, NULL) END,
                CASE WHEN @AdjustedPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AdjustedPerUnit, NULL) END,
                CASE WHEN @UnitOfComparison_Clear = 1 THEN NULL ELSE ISNULL(@UnitOfComparison, NULL) END,
                CASE WHEN @IsSimilar_Clear = 1 THEN NULL ELSE ISNULL(@IsSimilar, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @RefID_Clear = 1 THEN NULL ELSE ISNULL(@RefID, NULL) END,
                CASE WHEN @Note_Clear = 1 THEN NULL ELSE ISNULL(@Note, NULL) END,
                CASE WHEN @BasisCodes_Clear = 1 THEN NULL ELSE ISNULL(@BasisCodes, NULL) END,
                CASE WHEN @BasisText_Clear = 1 THEN NULL ELSE ISNULL(@BasisText, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwAppealRecommendationEvidences] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateAppealRecommendationEvidence] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Appeal Recommendation Evidences */

GRANT EXECUTE ON [indiana_tax].[spCreateAppealRecommendationEvidence] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Appeal Recommendation Evidences */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendation Evidences
-- Item: spUpdateAppealRecommendationEvidence
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR AppealRecommendationEvidence
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateAppealRecommendationEvidence]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateAppealRecommendationEvidence];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateAppealRecommendationEvidence]
    @ID uniqueidentifier,
    @AppealRecommendationID uniqueidentifier = NULL,
    @SignalCode nvarchar(4) = NULL,
    @SortOrder int = NULL,
    @Kind nvarchar(24) = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @Label_Clear bit = 0,
    @Label nvarchar(200) = NULL,
    @EventDate_Clear bit = 0,
    @EventDate date = NULL,
    @EventYear_Clear bit = 0,
    @EventYear int = NULL,
    @Amount_Clear bit = 0,
    @Amount decimal(18, 2) = NULL,
    @Denominator_Clear bit = 0,
    @Denominator decimal(14, 2) = NULL,
    @PerUnit_Clear bit = 0,
    @PerUnit decimal(14, 2) = NULL,
    @AdjustedPerUnit_Clear bit = 0,
    @AdjustedPerUnit decimal(14, 2) = NULL,
    @UnitOfComparison_Clear bit = 0,
    @UnitOfComparison nvarchar(10) = NULL,
    @IsSimilar_Clear bit = 0,
    @IsSimilar bit = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @RefID_Clear bit = 0,
    @RefID uniqueidentifier = NULL,
    @Note_Clear bit = 0,
    @Note nvarchar(200) = NULL,
    @BasisCodes_Clear bit = 0,
    @BasisCodes nvarchar(100) = NULL,
    @BasisText_Clear bit = 0,
    @BasisText nvarchar(400) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealRecommendationEvidence]
    SET
        [AppealRecommendationID] = ISNULL(@AppealRecommendationID, [AppealRecommendationID]),
        [SignalCode] = ISNULL(@SignalCode, [SignalCode]),
        [SortOrder] = ISNULL(@SortOrder, [SortOrder]),
        [Kind] = ISNULL(@Kind, [Kind]),
        [ParcelID] = CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, [ParcelID]) END,
        [Label] = CASE WHEN @Label_Clear = 1 THEN NULL ELSE ISNULL(@Label, [Label]) END,
        [EventDate] = CASE WHEN @EventDate_Clear = 1 THEN NULL ELSE ISNULL(@EventDate, [EventDate]) END,
        [EventYear] = CASE WHEN @EventYear_Clear = 1 THEN NULL ELSE ISNULL(@EventYear, [EventYear]) END,
        [Amount] = CASE WHEN @Amount_Clear = 1 THEN NULL ELSE ISNULL(@Amount, [Amount]) END,
        [Denominator] = CASE WHEN @Denominator_Clear = 1 THEN NULL ELSE ISNULL(@Denominator, [Denominator]) END,
        [PerUnit] = CASE WHEN @PerUnit_Clear = 1 THEN NULL ELSE ISNULL(@PerUnit, [PerUnit]) END,
        [AdjustedPerUnit] = CASE WHEN @AdjustedPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AdjustedPerUnit, [AdjustedPerUnit]) END,
        [UnitOfComparison] = CASE WHEN @UnitOfComparison_Clear = 1 THEN NULL ELSE ISNULL(@UnitOfComparison, [UnitOfComparison]) END,
        [IsSimilar] = CASE WHEN @IsSimilar_Clear = 1 THEN NULL ELSE ISNULL(@IsSimilar, [IsSimilar]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END,
        [RefID] = CASE WHEN @RefID_Clear = 1 THEN NULL ELSE ISNULL(@RefID, [RefID]) END,
        [Note] = CASE WHEN @Note_Clear = 1 THEN NULL ELSE ISNULL(@Note, [Note]) END,
        [BasisCodes] = CASE WHEN @BasisCodes_Clear = 1 THEN NULL ELSE ISNULL(@BasisCodes, [BasisCodes]) END,
        [BasisText] = CASE WHEN @BasisText_Clear = 1 THEN NULL ELSE ISNULL(@BasisText, [BasisText]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwAppealRecommendationEvidences] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwAppealRecommendationEvidences]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealRecommendationEvidence] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the AppealRecommendationEvidence table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateAppealRecommendationEvidence]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateAppealRecommendationEvidence];
GO
CREATE TRIGGER [indiana_tax].trgUpdateAppealRecommendationEvidence
ON [indiana_tax].[AppealRecommendationEvidence]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealRecommendationEvidence]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[AppealRecommendationEvidence] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Appeal Recommendation Evidences */

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealRecommendationEvidence] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Appeal Recommendation Evidences */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendation Evidences
-- Item: spDeleteAppealRecommendationEvidence
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR AppealRecommendationEvidence
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteAppealRecommendationEvidence]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteAppealRecommendationEvidence];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteAppealRecommendationEvidence]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[AppealRecommendationEvidence]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteAppealRecommendationEvidence] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Appeal Recommendation Evidences */

GRANT EXECUTE ON [indiana_tax].[spDeleteAppealRecommendationEvidence] TO [cdp_Developer], [cdp_Integration];

/* Index for Foreign Keys for PTABOAAppealBasis */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeal Basis
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key PTABOAAppealID in table PTABOAAppealBasis
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_PTABOAAppealBasis_PTABOAAppealID' 
    AND object_id = OBJECT_ID('[indiana_tax].[PTABOAAppealBasis]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_PTABOAAppealBasis_PTABOAAppealID ON [indiana_tax].[PTABOAAppealBasis] ([PTABOAAppealID]);

/* SQL text to update entity field related entity name field map for entity field ID D312D9E4-36C1-48DF-9B6C-FF6720A4648B */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='D312D9E4-36C1-48DF-9B6C-FF6720A4648B', @RelatedEntityNameFieldMap='PTABOAAppeal';

/* Base View SQL for PTABOA Appeal Basis */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeal Basis
-- Item: vwPTABOAAppealBasis
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      PTABOA Appeal Basis
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  PTABOAAppealBasis
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwPTABOAAppealBasis]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwPTABOAAppealBasis];
GO

CREATE VIEW [indiana_tax].[vwPTABOAAppealBasis]
AS
SELECT
    p.*,
    indianataxPTABOAAppeal_PTABOAAppealID.[CaseNumber] AS [PTABOAAppeal]
FROM
    [indiana_tax].[PTABOAAppealBasis] AS p
INNER JOIN
    [indiana_tax].[PTABOAAppeal] AS indianataxPTABOAAppeal_PTABOAAppealID
  ON
    [p].[PTABOAAppealID] = indianataxPTABOAAppeal_PTABOAAppealID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwPTABOAAppealBasis] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for PTABOA Appeal Basis */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeal Basis
-- Item: Permissions for vwPTABOAAppealBasis
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwPTABOAAppealBasis] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for PTABOA Appeal Basis */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeal Basis
-- Item: spCreatePTABOAAppealBasis
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR PTABOAAppealBasis
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreatePTABOAAppealBasis]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreatePTABOAAppealBasis];
GO

CREATE PROCEDURE [indiana_tax].[spCreatePTABOAAppealBasis]
    @ID uniqueidentifier = NULL,
    @PTABOAAppealID uniqueidentifier,
    @Basis nvarchar(12),
    @Position int,
    @IsPrimary bit,
    @RuleVersion nvarchar(40)
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[PTABOAAppealBasis]
            (
                [ID],
                [PTABOAAppealID],
                [Basis],
                [Position],
                [IsPrimary],
                [RuleVersion]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @PTABOAAppealID,
                @Basis,
                @Position,
                @IsPrimary,
                @RuleVersion
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[PTABOAAppealBasis]
            (
                [PTABOAAppealID],
                [Basis],
                [Position],
                [IsPrimary],
                [RuleVersion]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @PTABOAAppealID,
                @Basis,
                @Position,
                @IsPrimary,
                @RuleVersion
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwPTABOAAppealBasis] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreatePTABOAAppealBasis] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for PTABOA Appeal Basis */

GRANT EXECUTE ON [indiana_tax].[spCreatePTABOAAppealBasis] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for PTABOA Appeal Basis */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeal Basis
-- Item: spUpdatePTABOAAppealBasis
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR PTABOAAppealBasis
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdatePTABOAAppealBasis]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdatePTABOAAppealBasis];
GO

CREATE PROCEDURE [indiana_tax].[spUpdatePTABOAAppealBasis]
    @ID uniqueidentifier,
    @PTABOAAppealID uniqueidentifier = NULL,
    @Basis nvarchar(12) = NULL,
    @Position int = NULL,
    @IsPrimary bit = NULL,
    @RuleVersion nvarchar(40) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[PTABOAAppealBasis]
    SET
        [PTABOAAppealID] = ISNULL(@PTABOAAppealID, [PTABOAAppealID]),
        [Basis] = ISNULL(@Basis, [Basis]),
        [Position] = ISNULL(@Position, [Position]),
        [IsPrimary] = ISNULL(@IsPrimary, [IsPrimary]),
        [RuleVersion] = ISNULL(@RuleVersion, [RuleVersion])
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwPTABOAAppealBasis] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwPTABOAAppealBasis]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdatePTABOAAppealBasis] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the PTABOAAppealBasis table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdatePTABOAAppealBasis]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdatePTABOAAppealBasis];
GO
CREATE TRIGGER [indiana_tax].trgUpdatePTABOAAppealBasis
ON [indiana_tax].[PTABOAAppealBasis]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[PTABOAAppealBasis]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[PTABOAAppealBasis] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for PTABOA Appeal Basis */

GRANT EXECUTE ON [indiana_tax].[spUpdatePTABOAAppealBasis] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for PTABOA Appeal Basis */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeal Basis
-- Item: spDeletePTABOAAppealBasis
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR PTABOAAppealBasis
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeletePTABOAAppealBasis]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeletePTABOAAppealBasis];
GO

CREATE PROCEDURE [indiana_tax].[spDeletePTABOAAppealBasis]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[PTABOAAppealBasis]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeletePTABOAAppealBasis] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for PTABOA Appeal Basis */

GRANT EXECUTE ON [indiana_tax].[spDeletePTABOAAppealBasis] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 1 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd210ef21-f9e2-491a-b11d-b35852ad3735' OR (EntityID = 'C2710F57-CC60-43F6-9D50-377F10A99693' AND Name = 'PTABOAAppeal')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd210ef21-f9e2-491a-b11d-b35852ad3735',
            'C2710F57-CC60-43F6-9D50-377F10A99693', -- Entity: PTABOA Appeal Basis
            100017,
            'PTABOAAppeal',
            'PTABOA Appeal',
            NULL,
            'nvarchar',
            100,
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
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = 'DBFD4384-95E8-49B5-8316-688420CE5DDF'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = '62C6963E-4787-4386-8D6B-940AEF41AA89'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '62C6963E-4787-4386-8D6B-940AEF41AA89'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '56B37963-C455-4145-A231-1BB6A7BA366D'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'D6A9FB69-917E-464A-8CBF-CA5FE0310FD7'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '62C6963E-4787-4386-8D6B-940AEF41AA89'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '62C6963E-4787-4386-8D6B-940AEF41AA89'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 9 fields */

-- UPDATE Entity Field Category Info PTABOA Appeal Basis.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E795A9CF-209E-47B2-806B-AC1019C92CC5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeal Basis.PTABOAAppealID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'PTABOA Appeal',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D312D9E4-36C1-48DF-9B6C-FF6720A4648B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeal Basis.Basis 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Basis Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '62C6963E-4787-4386-8D6B-940AEF41AA89' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeal Basis.Position 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Basis Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '56B37963-C455-4145-A231-1BB6A7BA366D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeal Basis.IsPrimary 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Basis Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D6A9FB69-917E-464A-8CBF-CA5FE0310FD7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeal Basis.RuleVersion 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Classification Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7FE7A836-A053-4068-9681-A80210B1BFFB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeal Basis.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '663B3453-9C16-4E98-952D-C38C66F6A595' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeal Basis.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8302FBB3-90F4-42CC-A007-A2ED78A884A4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info PTABOA Appeal Basis.PTABOAAppeal 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'PTABOA Appeal Details',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D210EF21-F9E2-491A-B11D-B35852AD3735' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-list */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-list', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = 'C2710F57-CC60-43F6-9D50-377F10A99693';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('decbdce2-6c53-462e-af27-e18e5007ac17', 'C2710F57-CC60-43F6-9D50-377F10A99693', 'FieldCategoryInfo', '{"Appeal Reference":{"icon":"fa fa-link","description":"References to the parent PTABOA appeal and related entity data"},"Appeal Basis Details":{"icon":"fa fa-file-alt","description":"The classified basis type, position in note, and primary flag for this appeal argument"},"Classification Information":{"icon":"fa fa-cog","description":"Metadata about the classifier version and processing pipeline"},"System Metadata":{"icon":"fa fa-database","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('5c16cc7e-c8b3-4e3f-8446-f843f63ffc23', 'C2710F57-CC60-43F6-9D50-377F10A99693', 'FieldCategoryIcons', '{"Appeal Reference":"fa fa-link","Appeal Basis Details":"fa fa-file-alt","Classification Information":"fa fa-cog","System Metadata":"fa fa-database"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=false for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 0, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = 'C2710F57-CC60-43F6-9D50-377F10A99693';

/* Set categories for 24 fields */

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '92E684D5-253F-4FE0-8AD3-7C61609F5AA9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.AppealRecommendationID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B8F73D96-F12A-451D-A112-548CC76310EA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.SignalCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = 'DBFD4384-95E8-49B5-8316-688420CE5DDF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.SortOrder 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3E5BD55F-F844-40F1-AAF7-1B7AAF8059D5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.Kind 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1433E59D-5B1B-499A-AFBE-512D9155253B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D1AC3579-E8C9-4B3D-800F-57F17620CBAF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.Label 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E8B27E66-4881-492C-8397-DD67ADA8CDB2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B639478C-022E-4590-A16B-C5077A28912F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.EventDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CDE709A0-F871-40A8-A91D-31985659A434' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.EventYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E8D4EACC-2137-404A-93D7-E2DE19C5ABFF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.Amount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '77FA4C19-9215-498B-BFF9-195151FB8648' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.Denominator 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B4AD6071-CF24-47A8-863C-EE34631E6B20' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.PerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '97ECCF46-FF69-4070-8210-7B0D04181911' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.AdjustedPerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '60F74E59-3718-4EED-9D18-5E39CFB99D74' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.UnitOfComparison 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3EFA5ACC-2028-418E-BB68-7F350F7ED381' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.IsSimilar 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DC97D7CF-D1AB-4D6E-8C91-4199AFECBF9C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '73CBBC8D-7CF4-400F-8B28-653AB6040A52' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.SourceDocument 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F8F1A7F1-81C2-4234-B02C-FC910E338BD1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.RefID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0C3BD109-67A6-4853-82A4-63AC7489F7A6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.Note 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '25076342-0D51-4C1E-8C4B-E3F9B5BAFE75' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.BasisCodes 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Board Decision Details',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = '4CC0D139-8C33-46DF-80FE-17D802CB930F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.BasisText 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Board Decision Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4AB3936A-CD1C-4BEE-9309-E72F5DABA0A5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '96C6DC29-70C8-4002-82FC-84667B97FBA4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '523C5E0C-CA84-4CB5-8C65-F5833BA3D473' AND AutoUpdateCategory = 1;

/* Update FieldCategoryInfo setting for entity */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Board Decision Details":{"icon":"fa fa-gavel","description":"Board decision basis codes and written reasoning for property value determinations"}}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND [Name] = 'FieldCategoryInfo';

/* Update FieldCategoryIcons setting (legacy) */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Board Decision Details":"fa fa-gavel"}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND [Name] = 'FieldCategoryIcons';

/* Generated Validation Functions for PTABOA Appeal Basis */
-- CHECK constraint for PTABOA Appeal Basis @ Table Level was newly set or modified since the last generation of the validation function, the code was regenerated and updating the GeneratedCode table with the new generated validation function
INSERT INTO [${flyway:defaultSchema}].[GeneratedCode] ([CategoryID], [GeneratedByModelID], [GeneratedAt], [Language], [Status], [Source], [Code], [Description], [Name], [LinkedEntityID], [LinkedRecordPrimaryKey])
                      VALUES ((SELECT [ID] FROM [${flyway:defaultSchema}].[vwGeneratedCodeCategories] WHERE [Name]='CodeGen: Validators'), '4FD92457-0BA8-486F-978A-E5947154F4F4', GETUTCDATE(), 'TypeScript', 'Approved', '([Position]=(1) AND [IsPrimary]=(1) OR [Position]>(1) AND [IsPrimary]=(0))', 'public ValidatePositionAndPrimaryStatus(result: ValidationResult) {
	const isPositionOne = this.Position === 1;
	const isPrimary = this.IsPrimary;
	
	const isValid = (isPositionOne && isPrimary) || (!isPrimary && this.Position > 1);
	
	if (!isValid) {
		result.Errors.push(new ValidationErrorInfo(
			"Position",
			"Primary basis must be in position 1. Non-primary bases must be in position 2 or higher.",
			this.Position,
			ValidationErrorType.Failure
		));
	}
}', 'The primary appeal basis must be in position 1, and any non-primary basis must be in position 2 or higher. This ensures there is exactly one primary basis per appeal and all additional bases are ordered sequentially after it.', 'ValidatePositionAndPrimaryStatus', 'E0238F34-2837-EF11-86D4-6045BDEE16E6', 'C2710F57-CC60-43F6-9D50-377F10A99693');

