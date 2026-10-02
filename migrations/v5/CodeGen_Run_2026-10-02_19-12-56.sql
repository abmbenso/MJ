/* SQL generated to create new entity Appeal Recommendation Evidences */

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
         'b5b6e23d-6be5-40ff-872c-fcd11868182c',
         'Appeal Recommendation Evidences',
         NULL,
         'The evidence behind each signal of an appeal recommendation, as the rule counted it: comparable assessments (S1, S2), selected sales (S3, S4), the board decisions closest to the subject (S7, 15 at most), the subject''s own sale (S10) and its own board determination (S11). Written by Indiana_Tax_Expert/scripts/build-appeal-recommendations.js with the recommendation; deleted with it. Practitioner only: sale prices here are mostly confidential under IC 6-1.1-35-9.',
         NULL,
         'AppealRecommendationEvidence',
         'vwAppealRecommendationEvidences',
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

/* SQL generated to add new entity Appeal Recommendation Evidences to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', 'b5b6e23d-6be5-40ff-872c-fcd11868182c', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Recommendation Evidences for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('b5b6e23d-6be5-40ff-872c-fcd11868182c', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Recommendation Evidences for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('b5b6e23d-6be5-40ff-872c-fcd11868182c', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Recommendation Evidences for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('b5b6e23d-6be5-40ff-872c-fcd11868182c', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealRecommendationEvidence */
ALTER TABLE [indiana_tax].[AppealRecommendationEvidence] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealRecommendationEvidence */
UPDATE [indiana_tax].[AppealRecommendationEvidence] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealRecommendationEvidence */
ALTER TABLE [indiana_tax].[AppealRecommendationEvidence] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealRecommendationEvidence */
ALTER TABLE [indiana_tax].[AppealRecommendationEvidence] ADD CONSTRAINT [DF_indiana_tax_AppealRecommendationEvidence___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealRecommendationEvidence */
ALTER TABLE [indiana_tax].[AppealRecommendationEvidence] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealRecommendationEvidence */
UPDATE [indiana_tax].[AppealRecommendationEvidence] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealRecommendationEvidence */
ALTER TABLE [indiana_tax].[AppealRecommendationEvidence] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealRecommendationEvidence */
ALTER TABLE [indiana_tax].[AppealRecommendationEvidence] ADD CONSTRAINT [DF_indiana_tax_AppealRecommendationEvidence___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 20 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '92e684d5-253f-4fe0-8ad3-7c61609f5aa9' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '92e684d5-253f-4fe0-8ad3-7c61609f5aa9',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b8f73d96-f12a-451d-a112-548cc76310ea' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'AppealRecommendationID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b8f73d96-f12a-451d-a112-548cc76310ea',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100002,
            'AppealRecommendationID',
            'Appeal Recommendation ID',
            'The recommendation whose signal read this item. Deleted with it.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'dbfd4384-95e8-49b5-8316-688420ce5ddf' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'SignalCode')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'dbfd4384-95e8-49b5-8316-688420ce5ddf',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100003,
            'SignalCode',
            'Signal Code',
            'The signal that read the item: S1, S2, S3, S4, S7, S10 or S11.',
            'nvarchar',
            8,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3e5bd55f-f844-40f1-aaf7-1b7aaf8059d5' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'SortOrder')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3e5bd55f-f844-40f1-aaf7-1b7aaf8059d5',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100004,
            'SortOrder',
            'Sort Order',
            'The item''s place in its signal''s list, from 1: the comparable set''s own order for S1 and S2, the sales grid''s order for S3 and S4, closest first for S7.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1433e59d-5b1b-499a-afbe-512d9155253b' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'Kind')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1433e59d-5b1b-499a-afbe-512d9155253b',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100005,
            'Kind',
            'Kind',
            'assessment-comp (a comparable parcel''s assessment), sale-comp (a comparable sale), board-decision (a county board reduction on like property), own-sale, own-determination.',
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
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd1ac3579-e8c9-4b3d-800f-57f17620cbaf' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'ParcelID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd1ac3579-e8c9-4b3d-800f-57f17620cbaf',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100006,
            'ParcelID',
            'Parcel ID',
            'The comparable or decided parcel, where the item is a parcel in the database. NULL for a sale matched to no parcel.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e8b27e66-4881-492c-8397-dd67ada8cdb2' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'Label')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e8b27e66-4881-492c-8397-dd67ada8cdb2',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100007,
            'Label',
            'Label',
            'The item''s address or parcel number as it stood at the build.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cde709a0-f871-40a8-a91d-31985659a434' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'EventDate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'cde709a0-f871-40a8-a91d-31985659a434',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100008,
            'EventDate',
            'Event Date',
            'The sale date (sale-comp, own-sale) or the date the board decided (board-decision, own-determination), where known.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e8d4eacc-2137-404a-93d7-e2de19c5abff' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'EventYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e8d4eacc-2137-404a-93d7-e2de19c5abff',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100009,
            'EventYear',
            'Event Year',
            'The assessment year of a board decision or determination.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '77fa4c19-9215-498b-bff9-195151fb8648' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'Amount')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '77fa4c19-9215-498b-bff9-195151fb8648',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100010,
            'Amount',
            'Amount',
            'The dollar figure: the comparable''s assessed value (assessment-comp), the sale price (sale-comp, own-sale), or the value the board determined (board-decision, own-determination).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b4ad6071-cf24-47a8-863c-ee34631e6b20' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'Denominator')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b4ad6071-cf24-47a8-863c-ee34631e6b20',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100011,
            'Denominator',
            'Denominator',
            'The item''s size in UnitOfComparison (square feet, units, keys or acres).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '97eccf46-ff69-4070-8210-7b0d04181911' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'PerUnit')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '97eccf46-ff69-4070-8210-7b0d04181911',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100012,
            'PerUnit',
            'Per Unit',
            'The item''s value per unit as the signal read it: assessed value per unit, unadjusted sale price per unit, or determined value per unit.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '60f74e59-3718-4eed-9d18-5e39cfb99d74' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'AdjustedPerUnit')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '60f74e59-3718-4eed-9d18-5e39cfb99d74',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100013,
            'AdjustedPerUnit',
            'Adjusted Per Unit',
            'S4 only: the sale''s per-unit price after the grid''s size, age, grade and time adjustments.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3efa5acc-2028-418e-bb68-7f350f7ed381' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'UnitOfComparison')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3efa5acc-2028-418e-bb68-7f350f7ed381',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100014,
            'UnitOfComparison',
            'Unit Of Comparison',
            'The unit PerUnit is in: $/SF, $/unit, $/key or $/acre.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'dc97d7cf-d1ab-4d6e-8c91-4199afecbf9c' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'IsSimilar')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'dc97d7cf-d1ab-4d6e-8c91-4199afecbf9c',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100015,
            'IsSimilar',
            'Is Similar',
            'S7 only: 1 when the decided property is within half to twice the subject''s size and 15 years of its effective year (the triage similarity test); 0 otherwise. NULL for every other signal.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '73cbbc8d-7cf4-400f-8b28-653ab6040a52' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'SourceDocumentID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '73cbbc8d-7cf4-400f-8b28-653ab6040a52',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100016,
            'SourceDocumentID',
            'Source Document ID',
            'The document the item was read from (a sale''s disclosure, a board agenda or determination), where one is on file.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0c3bd109-67a6-4853-82a4-63ac7489f7a6' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'RefID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0c3bd109-67a6-4853-82a4-63ac7489f7a6',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100017,
            'RefID',
            'Ref ID',
            'The row the item was read from: ComparableAssessmentMember.ID (S1, S2), ValuationComp.ID (S3, S4), AppealOutcome.ID (S7, S11) or SaleConveyance.ID (S10). Not a foreign key: those rows are rebuilt.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '25076342-0d51-4c1e-8c4b-e3f9b5bafe75' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'Note')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '25076342-0d51-4c1e-8c4b-e3f9b5bafe75',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100018,
            'Note',
            'Note',
            'A short remark where one is needed: the member parcel a sale grid belongs to, or why a decision is not similar.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '96c6dc29-70c8-4002-82fc-84667b97fba4' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '96c6dc29-70c8-4002-82fc-84667b97fba4',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100019,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '523c5e0c-ca84-4cb5-8c65-f5833ba3d473' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '523c5e0c-ca84-4cb5-8c65-f5833ba3d473',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100020,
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

/* SQL text to insert entity field value with ID e4ad8ec7-c6d6-4599-91cc-09d9cc01c7c6 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('e4ad8ec7-c6d6-4599-91cc-09d9cc01c7c6', 'DBFD4384-95E8-49B5-8316-688420CE5DDF', 1, 'S1', 'S1', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 70f74ee9-6c08-412d-a99d-b138dceebcd6 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('70f74ee9-6c08-412d-a99d-b138dceebcd6', 'DBFD4384-95E8-49B5-8316-688420CE5DDF', 2, 'S10', 'S10', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID a54fabb9-2312-4493-a30d-2c339f26a11e */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('a54fabb9-2312-4493-a30d-2c339f26a11e', 'DBFD4384-95E8-49B5-8316-688420CE5DDF', 3, 'S11', 'S11', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 16cd7012-ae8c-4b4b-b0df-c6d4a4d7d359 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('16cd7012-ae8c-4b4b-b0df-c6d4a4d7d359', 'DBFD4384-95E8-49B5-8316-688420CE5DDF', 4, 'S2', 'S2', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID fcbbde01-5bd7-4a70-8a7c-2eba5f4b55ba */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('fcbbde01-5bd7-4a70-8a7c-2eba5f4b55ba', 'DBFD4384-95E8-49B5-8316-688420CE5DDF', 5, 'S3', 'S3', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID d6e88aa7-de02-4f68-8425-6f2318473d28 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('d6e88aa7-de02-4f68-8425-6f2318473d28', 'DBFD4384-95E8-49B5-8316-688420CE5DDF', 6, 'S4', 'S4', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 6608b1cd-c2e4-43d0-9ee7-2f872715ae07 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('6608b1cd-c2e4-43d0-9ee7-2f872715ae07', 'DBFD4384-95E8-49B5-8316-688420CE5DDF', 7, 'S7', 'S7', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID DBFD4384-95E8-49B5-8316-688420CE5DDF */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='DBFD4384-95E8-49B5-8316-688420CE5DDF';

/* SQL text to insert entity field value with ID 3950d8d5-1e4c-4587-aaee-f7c4915f5836 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('3950d8d5-1e4c-4587-aaee-f7c4915f5836', '1433E59D-5B1B-499A-AFBE-512D9155253B', 1, 'assessment-comp', 'assessment-comp', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 23fafd4d-bc16-4c30-9474-56c06cb57fff */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('23fafd4d-bc16-4c30-9474-56c06cb57fff', '1433E59D-5B1B-499A-AFBE-512D9155253B', 2, 'board-decision', 'board-decision', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 845dd018-2d62-41b7-8d0a-9a6f13286372 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('845dd018-2d62-41b7-8d0a-9a6f13286372', '1433E59D-5B1B-499A-AFBE-512D9155253B', 3, 'own-determination', 'own-determination', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 01d3001e-31c9-4ae8-84f9-5cc10895c4ed */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('01d3001e-31c9-4ae8-84f9-5cc10895c4ed', '1433E59D-5B1B-499A-AFBE-512D9155253B', 4, 'own-sale', 'own-sale', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID acb306c6-908a-4836-9abc-794859ca7c67 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('acb306c6-908a-4836-9abc-794859ca7c67', '1433E59D-5B1B-499A-AFBE-512D9155253B', 5, 'sale-comp', 'sale-comp', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 1433E59D-5B1B-499A-AFBE-512D9155253B */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='1433E59D-5B1B-499A-AFBE-512D9155253B';


/* Create Entity Relationship: Source Documents -> Appeal Recommendation Evidences (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'bb6fc149-28a2-4299-aad2-94b31e23c079'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('bb6fc149-28a2-4299-aad2-94b31e23c079', '30AF9254-9D7A-442A-A064-0B4448E21AB1', 'B5B6E23D-6BE5-40FF-872C-FCD11868182C', 'SourceDocumentID', 'One To Many', 1, 1, 47, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Appeal Recommendations -> Appeal Recommendation Evidences (One To Many via AppealRecommendationID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'fc452d84-d4b0-4e7a-b64d-786685953491'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('fc452d84-d4b0-4e7a-b64d-786685953491', '39DD9AEC-F3C1-425C-85EA-3261C47173D2', 'B5B6E23D-6BE5-40FF-872C-FCD11868182C', 'AppealRecommendationID', 'One To Many', 1, 1, 4, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Parcels -> Appeal Recommendation Evidences (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '218b3563-1239-44e9-9dfb-d82d5d61be2b'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('218b3563-1239-44e9-9dfb-d82d5d61be2b', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', 'B5B6E23D-6BE5-40FF-872C-FCD11868182C', 'ParcelID', 'One To Many', 1, 1, 38, GETUTCDATE(), GETUTCDATE())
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

/* SQL text to update entity field related entity name field map for entity field ID D1AC3579-E8C9-4B3D-800F-57F17620CBAF */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='D1AC3579-E8C9-4B3D-800F-57F17620CBAF', @RelatedEntityNameFieldMap='Parcel';

/* SQL text to update entity field related entity name field map for entity field ID 73CBBC8D-7CF4-400F-8B28-653AB6040A52 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='73CBBC8D-7CF4-400F-8B28-653AB6040A52', @RelatedEntityNameFieldMap='SourceDocument';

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
    @Note nvarchar(200) = NULL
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
                [Note]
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
                CASE WHEN @Note_Clear = 1 THEN NULL ELSE ISNULL(@Note, NULL) END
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
                [Note]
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
                CASE WHEN @Note_Clear = 1 THEN NULL ELSE ISNULL(@Note, NULL) END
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
    @Note nvarchar(200) = NULL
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
        [Note] = CASE WHEN @Note_Clear = 1 THEN NULL ELSE ISNULL(@Note, [Note]) END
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

/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b639478c-022e-4590-a16b-c5077a28912f' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'Parcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b639478c-022e-4590-a16b-c5077a28912f',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100041,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f8f1a7f1-81c2-4234-b02c-fc910e338bd1' OR (EntityID = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C' AND Name = 'SourceDocument')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f8f1a7f1-81c2-4234-b02c-fc910e338bd1',
            'B5B6E23D-6BE5-40FF-872C-FCD11868182C', -- Entity: Appeal Recommendation Evidences
            100042,
            'SourceDocument',
            'Source Document',
            NULL,
            'nvarchar',
            1000,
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
               WHERE ID = 'E8B27E66-4881-492C-8397-DD67ADA8CDB2'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'DBFD4384-95E8-49B5-8316-688420CE5DDF'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '3E5BD55F-F844-40F1-AAF7-1B7AAF8059D5'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '1433E59D-5B1B-499A-AFBE-512D9155253B'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'E8B27E66-4881-492C-8397-DD67ADA8CDB2'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'CDE709A0-F871-40A8-A91D-31985659A434'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '77FA4C19-9215-498B-BFF9-195151FB8648'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '97ECCF46-FF69-4070-8210-7B0D04181911'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'DBFD4384-95E8-49B5-8316-688420CE5DDF'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '1433E59D-5B1B-499A-AFBE-512D9155253B'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'E8B27E66-4881-492C-8397-DD67ADA8CDB2'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'DBFD4384-95E8-49B5-8316-688420CE5DDF'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '1433E59D-5B1B-499A-AFBE-512D9155253B'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 22 fields */

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '92E684D5-253F-4FE0-8AD3-7C61609F5AA9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.AppealRecommendationID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Recommendation Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'Appeal Recommendation',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B8F73D96-F12A-451D-A112-548CC76310EA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.SignalCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Evidence Classification',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = 'DBFD4384-95E8-49B5-8316-688420CE5DDF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.SortOrder 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Evidence Classification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3E5BD55F-F844-40F1-AAF7-1B7AAF8059D5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.Kind 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Evidence Classification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Evidence Kind',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1433E59D-5B1B-499A-AFBE-512D9155253B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D1AC3579-E8C9-4B3D-800F-57F17620CBAF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.Label 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E8B27E66-4881-492C-8397-DD67ADA8CDB2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.EventDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Event Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CDE709A0-F871-40A8-A91D-31985659A434' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.EventYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Event Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E8D4EACC-2137-404A-93D7-E2DE19C5ABFF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.Amount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '77FA4C19-9215-498B-BFF9-195151FB8648' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.Denominator 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B4AD6071-CF24-47A8-863C-EE34631E6B20' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.PerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '97ECCF46-FF69-4070-8210-7B0D04181911' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.AdjustedPerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '60F74E59-3718-4EED-9D18-5E39CFB99D74' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.UnitOfComparison 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Unit of Comparison',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3EFA5ACC-2028-418E-BB68-7F350F7ED381' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.IsSimilar 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Evidence Classification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DC97D7CF-D1AB-4D6E-8C91-4199AFECBF9C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source Documentation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '73CBBC8D-7CF4-400F-8B28-653AB6040A52' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.RefID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source Documentation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Reference ID',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0C3BD109-67A6-4853-82A4-63AC7489F7A6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.Note 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source Documentation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '25076342-0D51-4C1E-8C4B-E3F9B5BAFE75' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Number',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B639478C-022E-4590-A16B-C5077A28912F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.SourceDocument 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source Documentation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document Reference',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F8F1A7F1-81C2-4234-B02C-FC910E338BD1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '96C6DC29-70C8-4002-82FC-84667B97FBA4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Evidences.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '523C5E0C-CA84-4CB5-8C65-F5833BA3D473' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-file-alt */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-file-alt', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('19e017d9-23bd-42e0-90eb-b1e5a39d5a06', 'B5B6E23D-6BE5-40FF-872C-FCD11868182C', 'FieldCategoryInfo', '{"Recommendation Reference":{"icon":"fa fa-link","description":"Reference linking evidence to the parent appeal recommendation record"},"Evidence Classification":{"icon":"fa fa-tag","description":"Classification metadata identifying signal type, evidence kind, and similarity indicators"},"Parcel Information":{"icon":"fa fa-map-marker-alt","description":"Parcel identification including database reference and human-readable label"},"Event Details":{"icon":"fa fa-calendar","description":"Timeline information for the evidence event (sale date, decision date, assessment year)"},"Valuation Details":{"icon":"fa fa-dollar-sign","description":"Monetary values and unit-based comparisons used in valuation analysis"},"Source Documentation":{"icon":"fa fa-file-invoice","description":"Audit trail including source document references and explanatory notes"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('8483a991-2831-4cfd-be23-41201b302a84', 'B5B6E23D-6BE5-40FF-872C-FCD11868182C', 'FieldCategoryIcons', '{"Recommendation Reference":"fa fa-link","Evidence Classification":"fa fa-tag","Parcel Information":"fa fa-map-marker-alt","Event Details":"fa fa-calendar","Valuation Details":"fa fa-dollar-sign","Source Documentation":"fa fa-file-invoice","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=false for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 0, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = 'B5B6E23D-6BE5-40FF-872C-FCD11868182C';

