/* SQL generated to create new entity Appeal Recommendation Notes */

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
         '3d5f6f6b-70d5-4669-af45-65d559924290',
         'Appeal Recommendation Notes',
         NULL,
         'The practitioner''s note on one appeal-recommendation subject for one assessment year, written on the Appeal Recommendation screen. Keyed like the loader keys a subject, so it survives every rebuild of the recommendations. Never an input to a figure, a grade or a verdict.',
         NULL,
         'AppealRecommendationNote',
         'vwAppealRecommendationNotes',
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

/* SQL generated to add new entity Appeal Recommendation Notes to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '3d5f6f6b-70d5-4669-af45-65d559924290', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Recommendation Notes for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('3d5f6f6b-70d5-4669-af45-65d559924290', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Recommendation Notes for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('3d5f6f6b-70d5-4669-af45-65d559924290', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Recommendation Notes for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('3d5f6f6b-70d5-4669-af45-65d559924290', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealRecommendationNote */
ALTER TABLE [indiana_tax].[AppealRecommendationNote] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealRecommendationNote */
UPDATE [indiana_tax].[AppealRecommendationNote] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealRecommendationNote */
ALTER TABLE [indiana_tax].[AppealRecommendationNote] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealRecommendationNote */
ALTER TABLE [indiana_tax].[AppealRecommendationNote] ADD CONSTRAINT [DF_indiana_tax_AppealRecommendationNote___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealRecommendationNote */
ALTER TABLE [indiana_tax].[AppealRecommendationNote] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealRecommendationNote */
UPDATE [indiana_tax].[AppealRecommendationNote] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealRecommendationNote */
ALTER TABLE [indiana_tax].[AppealRecommendationNote] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealRecommendationNote */
ALTER TABLE [indiana_tax].[AppealRecommendationNote] ADD CONSTRAINT [DF_indiana_tax_AppealRecommendationNote___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 9 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '28c76aca-6e6a-4968-9d2e-53036aeb8df2' OR (EntityID = '3D5F6F6B-70D5-4669-AF45-65D559924290' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '28c76aca-6e6a-4968-9d2e-53036aeb8df2',
            '3D5F6F6B-70D5-4669-AF45-65D559924290', -- Entity: Appeal Recommendation Notes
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4a2f983c-3950-4078-ac53-a4f5e687a048' OR (EntityID = '3D5F6F6B-70D5-4669-AF45-65D559924290' AND Name = 'SubjectKind')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4a2f983c-3950-4078-ac53-a4f5e687a048',
            '3D5F6F6B-70D5-4669-AF45-65D559924290', -- Entity: Appeal Recommendation Notes
            100002,
            'SubjectKind',
            'Subject Kind',
            'Parcel (a standalone parcel or a provisional group, keyed by its lead parcel) or Property (a confirmed property).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '77415bd7-c4b2-4a80-badb-d786118634c7' OR (EntityID = '3D5F6F6B-70D5-4669-AF45-65D559924290' AND Name = 'ParcelID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '77415bd7-c4b2-4a80-badb-d786118634c7',
            '3D5F6F6B-70D5-4669-AF45-65D559924290', -- Entity: Appeal Recommendation Notes
            100003,
            'ParcelID',
            'Parcel ID',
            'The subject''s lead parcel, for SubjectKind Parcel; the same parcel AppealRecommendation.ParcelID names.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '75d2bcd3-878e-416f-b750-37242144af9f' OR (EntityID = '3D5F6F6B-70D5-4669-AF45-65D559924290' AND Name = 'PropertyID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '75d2bcd3-878e-416f-b750-37242144af9f',
            '3D5F6F6B-70D5-4669-AF45-65D559924290', -- Entity: Appeal Recommendation Notes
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '469cdd6f-fdd2-4dec-a2fb-5beb20de4537' OR (EntityID = '3D5F6F6B-70D5-4669-AF45-65D559924290' AND Name = 'AssessmentYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '469cdd6f-fdd2-4dec-a2fb-5beb20de4537',
            '3D5F6F6B-70D5-4669-AF45-65D559924290', -- Entity: Appeal Recommendation Notes
            100005,
            'AssessmentYear',
            'Assessment Year',
            'The assessment year (January 1 valuation date) the note is about.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '64702863-bcdf-4b69-8e43-89e5f4cc8f7f' OR (EntityID = '3D5F6F6B-70D5-4669-AF45-65D559924290' AND Name = 'Note')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '64702863-bcdf-4b69-8e43-89e5f4cc8f7f',
            '3D5F6F6B-70D5-4669-AF45-65D559924290', -- Entity: Appeal Recommendation Notes
            100006,
            'Note',
            'Note',
            'The note, as the practitioner wrote it.',
            'nvarchar',
            4000,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b18a20a9-930d-441c-b63d-13a059b68bb6' OR (EntityID = '3D5F6F6B-70D5-4669-AF45-65D559924290' AND Name = 'MemberParcelIDs')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b18a20a9-930d-441c-b63d-13a059b68bb6',
            '3D5F6F6B-70D5-4669-AF45-65D559924290', -- Entity: Appeal Recommendation Notes
            100007,
            'MemberParcelIDs',
            'Member Parcel I Ds',
            'The subject''s member parcel IDs when the note was saved, semicolon-separated, so a note whose group later changes can be re-attached.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5d812867-55dc-44df-99af-4781758f530d' OR (EntityID = '3D5F6F6B-70D5-4669-AF45-65D559924290' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5d812867-55dc-44df-99af-4781758f530d',
            '3D5F6F6B-70D5-4669-AF45-65D559924290', -- Entity: Appeal Recommendation Notes
            100008,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e207d565-9c4a-4568-a604-1c860d472e03' OR (EntityID = '3D5F6F6B-70D5-4669-AF45-65D559924290' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e207d565-9c4a-4568-a604-1c860d472e03',
            '3D5F6F6B-70D5-4669-AF45-65D559924290', -- Entity: Appeal Recommendation Notes
            100009,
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


/* Create Entity Relationship: Properties -> Appeal Recommendation Notes (One To Many via PropertyID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'a92754c4-767e-4fbb-8b76-3072bf3ec660'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('a92754c4-767e-4fbb-8b76-3072bf3ec660', '60CE2DDA-DDB0-4445-BE61-4303D0174B8C', '3D5F6F6B-70D5-4669-AF45-65D559924290', 'PropertyID', 'One To Many', 1, 1, 5, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Parcels -> Appeal Recommendation Notes (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '58601d96-6c67-45e7-adc6-81490ff8c8da'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('58601d96-6c67-45e7-adc6-81490ff8c8da', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', '3D5F6F6B-70D5-4669-AF45-65D559924290', 'ParcelID', 'One To Many', 1, 1, 39, GETUTCDATE(), GETUTCDATE())
   END;

/* SQL generated to add entity Appeal Recommendation List to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                    ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                    ('49E87630-494F-460F-8CF4-724B96F0F8B3', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add permission for entity Appeal Recommendation List for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                 ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                 ('BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add permission for entity Appeal Recommendation List for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                 ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                 ('BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add permission for entity Appeal Recommendation List for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                 ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                 ('BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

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

/* SQL text to update virtual entity field ID for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=1,
                                    Type='uniqueidentifier',
                                    AllowsNull=0,
                                    
                                    Length=16,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = 'BDF5B03E-F36B-1410-8D3F-00F6C896F66E';

/* SQL text to add virtual entity field AssessmentYear for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '09c255e2-f8eb-4afc-a917-533516ec6e14', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'AssessmentYear', 'int', 0,
                                       4, 10, 0,
                                       2, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field SubjectKind for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '2842d3df-90cb-43bf-8a81-a026359c5ae6', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'SubjectKind', 'nvarchar', 0,
                                       20, 0, 0,
                                       3, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field SubjectParcelID for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '4b7094c5-f089-42da-bf03-c9be1729b283', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'SubjectParcelID', 'uniqueidentifier', 1,
                                       16, 0, 0,
                                       4, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field PropertyID for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'd718da4a-8a34-483f-936f-4529912d0f1f', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'PropertyID', 'uniqueidentifier', 1,
                                       16, 0, 0,
                                       5, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field GroupingStatus for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '34645ce1-a97f-483a-adf4-d6ec1c603000', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'GroupingStatus', 'nvarchar', 0,
                                       40, 0, 0,
                                       6, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Verdict for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '9cbc6bce-64b6-44d7-b38a-cacdaf97dc5d', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'Verdict', 'nvarchar', 0,
                                       32, 0, 0,
                                       7, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field NotAvailableReason for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'ab8b061b-2c90-407e-ac29-50e1cfb9198f', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'NotAvailableReason', 'nvarchar', 1,
                                       120, 0, 0,
                                       8, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field ConfidenceTier for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '95fa9405-b17c-4ecb-93bc-836677df2de6', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'ConfidenceTier', 'nvarchar', 1,
                                       16, 0, 0,
                                       9, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field MethodologyVersion for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'd72b68ea-34db-4533-8b08-d87b5806cb5a', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'MethodologyVersion', 'nvarchar', 0,
                                       80, 0, 0,
                                       10, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field CurrentAV for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '95c1cf91-e8fa-4a25-ad04-6ed3f58fdef3', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'CurrentAV', 'decimal', 1,
                                       9, 18, 2,
                                       11, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field PriorAVAsDetermined for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '7089528c-3079-41b2-b7bd-b2c3ff6aa943', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'PriorAVAsDetermined', 'decimal', 1,
                                       9, 18, 2,
                                       12, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field ChangePct for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'da32a566-b4dd-4049-9e66-d333c069af94', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'ChangePct', 'decimal', 1,
                                       5, 9, 4,
                                       13, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field UnitOfComparison for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'cf4c6ca9-ba2f-479e-8672-89f0eb4aaa04', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'UnitOfComparison', 'nvarchar', 1,
                                       20, 0, 0,
                                       14, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Denominator for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '82a5153e-6806-435c-acde-e20923ddafd3', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'Denominator', 'decimal', 1,
                                       9, 14, 2,
                                       15, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field DenominatorIsFallback for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '46651a86-e7af-4159-abb6-76365b3a8ab7', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'DenominatorIsFallback', 'bit', 0,
                                       1, 1, 0,
                                       16, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AVPerUnit for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '24451925-b8d4-42cb-a0cc-b021afe0c136', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'AVPerUnit', 'decimal', 1,
                                       9, 18, 2,
                                       17, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AskValue for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'adbd2920-d984-4754-8e96-14e5caa75ec7', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'AskValue', 'decimal', 1,
                                       9, 18, 2,
                                       18, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field FloorValue for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '16cd5301-ef83-4c40-9a4e-8d4082d73cd6', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'FloorValue', 'decimal', 1,
                                       9, 18, 2,
                                       19, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field EstSavingsAtAsk for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'b2590201-538c-419d-a4d5-0c19c6a4e6b1', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'EstSavingsAtAsk', 'decimal', 1,
                                       9, 14, 2,
                                       20, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Exempt for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '937c9f55-2541-4663-9137-f0fb61a61922', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'Exempt', 'bit', 0,
                                       1, 1, 0,
                                       21, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AlreadyAppealed for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '6450096e-5f20-4df5-8e63-1570344ce8d7', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'AlreadyAppealed', 'bit', 0,
                                       1, 1, 0,
                                       22, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field ExistingRep for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'a6df5f36-2ace-4967-a905-07cb1ade0347', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'ExistingRep', 'nvarchar', 1,
                                       400, 0, 0,
                                       23, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field LeadParcelID for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'efd7d236-22dc-4798-81b3-1db011a8ae6a', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'LeadParcelID', 'uniqueidentifier', 1,
                                       16, 0, 0,
                                       24, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field LeadParcelNumber for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'bc727e1d-58da-4efa-bfd6-a61e81589dec', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'LeadParcelNumber', 'nvarchar', 1,
                                       60, 0, 0,
                                       25, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Address for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'c25c7807-e5ce-433a-8306-0ca2770d5fdc', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'Address', 'nvarchar', 1,
                                       600, 0, 0,
                                       26, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxpayerName for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '53becb9f-bf43-45de-b370-834bf0972ce4', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'TaxpayerName', 'nvarchar', 1,
                                       600, 0, 0,
                                       27, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field EntityName for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '71c30882-c4c2-4253-b406-d9ba6bc3217a', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'EntityName', 'nvarchar', 1,
                                       600, 0, 0,
                                       28, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Neighborhood for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'ef45313c-c7fa-4f50-93f2-c5f5ab5223ee', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'Neighborhood', 'nvarchar', 1,
                                       64, 0, 0,
                                       29, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field YearBuilt for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '23295269-7764-4874-b842-8c6124b5e62b', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'YearBuilt', 'smallint', 1,
                                       2, 5, 0,
                                       30, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field EffectiveYear for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'f25105cd-f140-4c24-8fcd-806e7927032c', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'EffectiveYear', 'smallint', 1,
                                       2, 5, 0,
                                       31, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field PropertyTypeGroup for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '0cfbe571-81c1-4ae4-9e0a-250832723427', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'PropertyTypeGroup', 'nvarchar', 1,
                                       40, 0, 0,
                                       32, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field PropertyClassLabel for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'e2b1c05b-b80f-4c28-8eb1-7f3789034b0c', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'PropertyClassLabel', 'nvarchar', 1,
                                       240, 0, 0,
                                       33, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field MemberCount for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '44f8e728-5529-4071-97cb-137283fdb70f', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'MemberCount', 'int', 1,
                                       4, 10, 0,
                                       34, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field OwnerCount for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'd5e6613e-495b-40e4-93f5-69f6de1164a9', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'OwnerCount', 'int', 1,
                                       4, 10, 0,
                                       35, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field EntityCount for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '1db10397-366c-4d52-b303-8bc54dd0ddc3', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'EntityCount', 'int', 1,
                                       4, 10, 0,
                                       36, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AcresTotal for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '83b903b5-2a89-499b-903a-c55dc78d1395', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'AcresTotal', 'decimal', 1,
                                       17, 38, 4,
                                       37, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AllParcelNumbers for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'bb44d3c0-fa2b-4bb8-bf67-762b49018cf3', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'AllParcelNumbers', 'nvarchar', 1,
                                       -1, 0, 0,
                                       38, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field PropertyName for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'd523ce37-3c19-4677-b184-45ff37bf8540', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'PropertyName', 'nvarchar', 1,
                                       400, 0, 0,
                                       39, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field StrengthScore for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '3709e288-10ff-4f5c-86dd-8ca4a6ab5400', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'StrengthScore', 'tinyint', 1,
                                       1, 3, 0,
                                       40, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field StrengthMax for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '26eab131-b857-4961-ac3f-ddb611db450f', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'StrengthMax', 'tinyint', 1,
                                       1, 3, 0,
                                       41, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AgainstScore for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '60b7ee5d-cb04-4e55-8d76-c2c408288200', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'AgainstScore', 'tinyint', 1,
                                       1, 3, 0,
                                       42, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AgainstLevel for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '65703918-fbe8-4481-8bb4-e2a911ecb6d7', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'AgainstLevel', 'nvarchar', 1,
                                       20, 0, 0,
                                       43, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field LikelihoodDecided for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '454ec8df-a54e-449c-9f2d-eff3ef30074d', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'LikelihoodDecided', 'decimal', 1,
                                       5, 5, 4,
                                       44, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxAtIssue for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '79b835ae-0a6a-4a99-bbf1-1f436e2794d8', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'TaxAtIssue', 'decimal', 1,
                                       9, 14, 2,
                                       45, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field ExpectedSavingsBase for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'ea8c987d-ae55-441f-bb32-1d23928e5a53', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'ExpectedSavingsBase', 'decimal', 1,
                                       9, 14, 2,
                                       46, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field NotWorkableReason for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '94dbd8c1-c6d7-4382-afae-8ae1d9b05054', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'NotWorkableReason', 'nvarchar', 1,
                                       40, 0, 0,
                                       47, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field IsWorkable for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'd64f1530-d74e-4b37-9e6d-9ac3677b2615', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'IsWorkable', 'int', 0,
                                       4, 10, 0,
                                       48, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field NoteID for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'cc47ac97-a5a5-4809-bd58-7642a0527470', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'NoteID', 'uniqueidentifier', 1,
                                       16, 0, 0,
                                       49, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Note for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '07bb1082-9ea6-43fd-ab35-6a8ee008bac6', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'Note', 'nvarchar', 1,
                                       4000, 0, 0,
                                       50, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field WorkOrder for entity Appeal Recommendation List */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '62800ca7-3bfb-4bb2-8c01-46c7608cd6cd', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'WorkOrder', 'int', 1,
                                       4, 10, 0,
                                       51, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to update virtual entity updated date for Appeal Recommendation List */
UPDATE [${flyway:defaultSchema}].[Entity] SET [__mj_UpdatedAt]=GETUTCDATE() WHERE ID='BBF5B03E-F36B-1410-8D3F-00F6C896F66E';

/* Set LLM-identified PKs for Appeal Recommendation List: ID */
UPDATE [${flyway:defaultSchema}].[EntityField]
                        SET IsPrimaryKey=0, IsUnique=0
                        WHERE EntityID='BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND IsPrimaryKey=1 AND IsSoftPrimaryKey=0;
UPDATE [${flyway:defaultSchema}].[EntityField]
                         SET IsPrimaryKey=1, IsUnique=1, IsSoftPrimaryKey=1
                         WHERE EntityID='BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name='ID';

/* Set LLM-generated descriptions for Appeal Recommendation List (1 fields) */
UPDATE [${flyway:defaultSchema}].[EntityField]
                         SET Description='Unique identifier for this appeal recommendation record'
                         WHERE EntityID='BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name='ID';

/* Set categories for 51 fields */

-- UPDATE Entity Field Category Info Appeal Recommendation List.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Recommendation Identity',
   GeneratedFormSection = 'Category',
   DisplayName = 'Recommendation ID'
WHERE 
   ID = 'BDF5B03E-F36B-1410-8D3F-00F6C896F66E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Recommendation Identity',
   GeneratedFormSection = 'Category',
   DisplayName = 'Assessment Year'
WHERE 
   ID = '09C255E2-F8EB-4AFC-A917-533516EC6E14' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.SubjectKind 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Subject Classification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Subject Kind'
WHERE 
   ID = '2842D3DF-90CB-43BF-8A81-A026359C5AE6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.SubjectParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Subject Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Subject Parcel'
WHERE 
   ID = '4B7094C5-F089-42DA-BF03-C9BE1729B283' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.PropertyID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Subject Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Subject Property'
WHERE 
   ID = 'D718DA4A-8A34-483F-936F-4529912D0F1F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.GroupingStatus 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Subject Classification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Grouping Status'
WHERE 
   ID = '34645CE1-A97F-483A-ADF4-D6EC1C603000' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.Verdict 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Recommendation Verdict',
   GeneratedFormSection = 'Category',
   DisplayName = 'Verdict'
WHERE 
   ID = '9CBC6BCE-64B6-44D7-B38A-CACDAF97DC5D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.NotAvailableReason 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Recommendation Verdict',
   GeneratedFormSection = 'Category',
   DisplayName = 'Not Available Reason'
WHERE 
   ID = 'AB8B061B-2C90-407E-AC29-50E1CFB9198F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.ConfidenceTier 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Recommendation Verdict',
   GeneratedFormSection = 'Category',
   DisplayName = 'Confidence Tier'
WHERE 
   ID = '95FA9405-B17C-4ECB-93BC-836677DF2DE6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.MethodologyVersion 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Recommendation Methodology',
   GeneratedFormSection = 'Category',
   DisplayName = 'Methodology Version'
WHERE 
   ID = 'D72B68EA-34DB-4533-8B08-D87B5806CB5A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.CurrentAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment and Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Current Assessed Value'
WHERE 
   ID = '95C1CF91-E8FA-4A25-AD04-6ED3F58FDEF3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.PriorAVAsDetermined 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment and Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Prior AV (As Determined)'
WHERE 
   ID = '7089528C-3079-41B2-B7BD-B2C3FF6AA943' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.ChangePct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment and Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Change %'
WHERE 
   ID = 'DA32A566-B4DD-4049-9E66-D333C069AF94' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.UnitOfComparison 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment and Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Unit of Comparison'
WHERE 
   ID = 'CF4C6CA9-BA2F-479E-8672-89F0EB4AAA04' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.Denominator 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment and Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Denominator'
WHERE 
   ID = '82A5153E-6806-435C-ACDE-E20923DDAFD3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.DenominatorIsFallback 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment and Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Denominator Is Fallback'
WHERE 
   ID = '46651A86-E7AF-4159-ABB6-76365B3A8AB7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.AVPerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment and Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Per Unit'
WHERE 
   ID = '24451925-B8D4-42CB-A0CC-B021AFE0C136' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.AskValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Ask and Savings Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Ask Value'
WHERE 
   ID = 'ADBD2920-D984-4754-8E96-14E5CAA75EC7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.FloorValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Ask and Savings Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Floor Value'
WHERE 
   ID = '16CD5301-EF83-4C40-9A4E-8D4082D73CD6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.EstSavingsAtAsk 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Ask and Savings Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Estimated Savings At Ask'
WHERE 
   ID = 'B2590201-538C-419D-A4D5-0C19C6A4E6B1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.Exempt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Gates and Flags',
   GeneratedFormSection = 'Category',
   DisplayName = 'Exempt'
WHERE 
   ID = '937C9F55-2541-4663-9137-F0FB61A61922' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.AlreadyAppealed 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Gates and Flags',
   GeneratedFormSection = 'Category',
   DisplayName = 'Already Appealed'
WHERE 
   ID = '6450096E-5F20-4DF5-8E63-1570344CE8D7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.ExistingRep 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Gates and Flags',
   GeneratedFormSection = 'Category',
   DisplayName = 'Existing Representative'
WHERE 
   ID = 'A6DF5F36-2ACE-4967-A905-07CB1ADE0347' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.LeadParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Lead Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Lead Parcel ID'
WHERE 
   ID = 'EFD7D236-22DC-4798-81B3-1DB011A8AE6A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.LeadParcelNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Lead Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Lead Parcel Number'
WHERE 
   ID = 'BC727E1D-58DA-4EFA-BFD6-A61E81589DEC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.Address 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Lead Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Address',
   ExtendedType = 'Geo'
WHERE 
   ID = 'C25C7807-E5CE-433A-8306-0CA2770D5FDC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.TaxpayerName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Lead Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Taxpayer Name'
WHERE 
   ID = '53BECB9F-BF43-45DE-B370-834BF0972CE4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.EntityName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Lead Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Entity Name'
WHERE 
   ID = '71C30882-C4C2-4253-B406-D9BA6BC3217A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.Neighborhood 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Lead Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Neighborhood'
WHERE 
   ID = 'EF45313C-C7FA-4F50-93F2-C5F5AB5223EE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.YearBuilt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Lead Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Year Built'
WHERE 
   ID = '23295269-7764-4874-B842-8C6124B5E62B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.EffectiveYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Lead Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Effective Year'
WHERE 
   ID = 'F25105CD-F140-4C24-8FCD-806E7927032C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.PropertyTypeGroup 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Lead Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Property Type Group'
WHERE 
   ID = '0CFBE571-81C1-4AE4-9E0A-250832723427' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.PropertyClassLabel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Lead Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Property Class'
WHERE 
   ID = 'E2B1C05B-B80F-4C28-8EB1-7F3789034B0C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.MemberCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Group Summary',
   GeneratedFormSection = 'Category',
   DisplayName = 'Member Count'
WHERE 
   ID = '44F8E728-5529-4071-97CB-137283FDB70F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.OwnerCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Group Summary',
   GeneratedFormSection = 'Category',
   DisplayName = 'Owner Count'
WHERE 
   ID = 'D5E6613E-495B-40E4-93F5-69F6DE1164A9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.EntityCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Group Summary',
   GeneratedFormSection = 'Category',
   DisplayName = 'Entity Count'
WHERE 
   ID = '1DB10397-366C-4D52-B303-8BC54DD0DDC3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.AcresTotal 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Group Summary',
   GeneratedFormSection = 'Category',
   DisplayName = 'Total Acres'
WHERE 
   ID = '83B903B5-2A89-499B-903A-C55DC78D1395' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.AllParcelNumbers 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Group Summary',
   GeneratedFormSection = 'Category',
   DisplayName = 'All Parcel Numbers'
WHERE 
   ID = 'BB44D3C0-FA2B-4BB8-BF67-762B49018CF3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.PropertyName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Subject Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Property Name'
WHERE 
   ID = 'D523CE37-3C19-4677-B184-45FF37BF8540' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.StrengthScore 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Triage Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Strength Score'
WHERE 
   ID = '3709E288-10FF-4F5C-86DD-8CA4A6AB5400' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.StrengthMax 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Triage Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Strength Max'
WHERE 
   ID = '26EAB131-B857-4961-AC3F-DDB611DB450F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.AgainstScore 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Triage Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Against Score'
WHERE 
   ID = '60B7EE5D-CB04-4E55-8D76-C2C408288200' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.AgainstLevel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Triage Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Against Level'
WHERE 
   ID = '65703918-FBE8-4481-8BB4-E2A911ECB6D7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.LikelihoodDecided 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Triage Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Likelihood (Decided)'
WHERE 
   ID = '454EC8DF-A54E-449C-9F2D-EFF3EF30074D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.TaxAtIssue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Triage Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax At Issue'
WHERE 
   ID = '79B835AE-0A6A-4A99-BBF1-1F436E2794D8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.ExpectedSavingsBase 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Triage Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Expected Savings (Base)'
WHERE 
   ID = 'EA8C987D-AE55-441F-BB32-1D23928E5A53' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.NotWorkableReason 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Triage Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Not Workable Reason'
WHERE 
   ID = '94DBD8C1-C6D7-4382-AFAE-8AE1D9B05054' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.IsWorkable 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Triage Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Is Workable'
WHERE 
   ID = 'D64F1530-D74E-4B37-9E6D-9AC3677B2615' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.NoteID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Notes and Documentation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Note ID'
WHERE 
   ID = 'CC47AC97-A5A5-4809-BD58-7642A0527470' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.Note 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Notes and Documentation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Note'
WHERE 
   ID = '07BB1082-9EA6-43FD-AB35-6A8EE008BAC6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation List.WorkOrder 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Recommendation Ranking',
   GeneratedFormSection = 'Category',
   DisplayName = 'Work Order'
WHERE 
   ID = '62800CA7-3BFB-4BB2-8C01-46C7608CD6CD' AND AutoUpdateCategory = 1;

/* Set entity icon to fa-solid fa-clipboard-list */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa-solid fa-clipboard-list', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('0d97ba70-8a91-4af8-8b28-89c6d0a48503', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'FieldCategoryInfo', '{"Recommendation Identity":{"icon":"fa-solid fa-id-card","description":"Fields that identify the recommendation record and its assessment context"},"Subject Classification":{"icon":"fa-solid fa-sitemap","description":"Fields that classify and describe what was analyzed (parcel vs property)"},"Subject Identification":{"icon":"fa-solid fa-map-pin","description":"Fields that reference the specific parcel or property being analyzed"},"Assessment and Valuation":{"icon":"fa-solid fa-dollar-sign","description":"Fields containing assessed values, units of comparison, and valuation metrics"},"Ask and Savings Analysis":{"icon":"fa-solid fa-chart-bar","description":"Fields for the recommended ask value and estimated tax savings"},"Appeal Gates and Flags":{"icon":"fa-solid fa-flag","description":"Fields indicating appeal eligibility barriers and representation status"},"Lead Property Details":{"icon":"fa-solid fa-building","description":"Details of the lead (highest-value) member parcel in the recommendation"},"Group Summary":{"icon":"fa-solid fa-layer-group","description":"Aggregate statistics across all member parcels in the recommendation"},"Triage Analysis":{"icon":"fa-solid fa-magnifying-glass","description":"Triage scoring, likelihood, workability, and priority ranking fields"},"Notes and Documentation":{"icon":"fa-solid fa-note-sticky","description":"Practitioner notes and documentation attached to the recommendation"},"Recommendation Methodology":{"icon":"fa-solid fa-cogs","description":"Methodology version and technical parameters used to generate the recommendation"},"Recommendation Verdict":{"icon":"fa-solid fa-gavel","description":"The final verdict, confidence tier, and reasons for not-available verdicts"},"Recommendation Ranking":{"icon":"fa-solid fa-ranking-star","description":"Work order and prioritization for actionable recommendations"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('3efe1d36-9c9b-4468-8bdc-659bac0e883c', 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', 'FieldCategoryIcons', '{"Recommendation Identity":"fa-solid fa-id-card","Subject Classification":"fa-solid fa-sitemap","Subject Identification":"fa-solid fa-map-pin","Assessment and Valuation":"fa-solid fa-dollar-sign","Ask and Savings Analysis":"fa-solid fa-chart-bar","Appeal Gates and Flags":"fa-solid fa-flag","Lead Property Details":"fa-solid fa-building","Group Summary":"fa-solid fa-layer-group","Triage Analysis":"fa-solid fa-magnifying-glass","Notes and Documentation":"fa-solid fa-note-sticky","Recommendation Methodology":"fa-solid fa-cogs","Recommendation Verdict":"fa-solid fa-gavel","Recommendation Ranking":"fa-solid fa-ranking-star"}', GETUTCDATE(), GETUTCDATE());

/* Update entity timestamp for Appeal Recommendation List after LLM decoration */
UPDATE [${flyway:defaultSchema}].[Entity] SET [__mj_UpdatedAt]=GETUTCDATE() WHERE ID='BBF5B03E-F36B-1410-8D3F-00F6C896F66E';

/* Index for Foreign Keys for AppealRecommendationNote */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendation Notes
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table AppealRecommendationNote
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealRecommendationNote_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealRecommendationNote]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealRecommendationNote_ParcelID ON [indiana_tax].[AppealRecommendationNote] ([ParcelID]);

-- Index for foreign key PropertyID in table AppealRecommendationNote
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealRecommendationNote_PropertyID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealRecommendationNote]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealRecommendationNote_PropertyID ON [indiana_tax].[AppealRecommendationNote] ([PropertyID]);

/* SQL text to update entity field related entity name field map for entity field ID 77415BD7-C4B2-4A80-BADB-D786118634C7 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='77415BD7-C4B2-4A80-BADB-D786118634C7', @RelatedEntityNameFieldMap='Parcel';

/* SQL text to update entity field related entity name field map for entity field ID 75D2BCD3-878E-416F-B750-37242144AF9F */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='75D2BCD3-878E-416F-B750-37242144AF9F', @RelatedEntityNameFieldMap='Property';

/* Base View SQL for Appeal Recommendation Notes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendation Notes
-- Item: vwAppealRecommendationNotes
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Appeal Recommendation Notes
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  AppealRecommendationNote
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwAppealRecommendationNotes]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwAppealRecommendationNotes];
GO

CREATE VIEW [indiana_tax].[vwAppealRecommendationNotes]
AS
SELECT
    a.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    indianataxProperty_PropertyID.[Name] AS [Property]
FROM
    [indiana_tax].[AppealRecommendationNote] AS a
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [a].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[Property] AS indianataxProperty_PropertyID
  ON
    [a].[PropertyID] = indianataxProperty_PropertyID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwAppealRecommendationNotes] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Appeal Recommendation Notes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendation Notes
-- Item: Permissions for vwAppealRecommendationNotes
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwAppealRecommendationNotes] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Appeal Recommendation Notes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendation Notes
-- Item: spCreateAppealRecommendationNote
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR AppealRecommendationNote
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateAppealRecommendationNote]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateAppealRecommendationNote];
GO

CREATE PROCEDURE [indiana_tax].[spCreateAppealRecommendationNote]
    @ID uniqueidentifier = NULL,
    @SubjectKind nvarchar(10),
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @PropertyID_Clear bit = 0,
    @PropertyID uniqueidentifier = NULL,
    @AssessmentYear int,
    @Note nvarchar(2000),
    @MemberParcelIDs_Clear bit = 0,
    @MemberParcelIDs nvarchar(400) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[AppealRecommendationNote]
            (
                [ID],
                [SubjectKind],
                [ParcelID],
                [PropertyID],
                [AssessmentYear],
                [Note],
                [MemberParcelIDs]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @SubjectKind,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @PropertyID_Clear = 1 THEN NULL ELSE ISNULL(@PropertyID, NULL) END,
                @AssessmentYear,
                @Note,
                CASE WHEN @MemberParcelIDs_Clear = 1 THEN NULL ELSE ISNULL(@MemberParcelIDs, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[AppealRecommendationNote]
            (
                [SubjectKind],
                [ParcelID],
                [PropertyID],
                [AssessmentYear],
                [Note],
                [MemberParcelIDs]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @SubjectKind,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @PropertyID_Clear = 1 THEN NULL ELSE ISNULL(@PropertyID, NULL) END,
                @AssessmentYear,
                @Note,
                CASE WHEN @MemberParcelIDs_Clear = 1 THEN NULL ELSE ISNULL(@MemberParcelIDs, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwAppealRecommendationNotes] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateAppealRecommendationNote] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Appeal Recommendation Notes */

GRANT EXECUTE ON [indiana_tax].[spCreateAppealRecommendationNote] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Appeal Recommendation Notes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendation Notes
-- Item: spUpdateAppealRecommendationNote
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR AppealRecommendationNote
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateAppealRecommendationNote]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateAppealRecommendationNote];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateAppealRecommendationNote]
    @ID uniqueidentifier,
    @SubjectKind nvarchar(10) = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @PropertyID_Clear bit = 0,
    @PropertyID uniqueidentifier = NULL,
    @AssessmentYear int = NULL,
    @Note nvarchar(2000) = NULL,
    @MemberParcelIDs_Clear bit = 0,
    @MemberParcelIDs nvarchar(400) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealRecommendationNote]
    SET
        [SubjectKind] = ISNULL(@SubjectKind, [SubjectKind]),
        [ParcelID] = CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, [ParcelID]) END,
        [PropertyID] = CASE WHEN @PropertyID_Clear = 1 THEN NULL ELSE ISNULL(@PropertyID, [PropertyID]) END,
        [AssessmentYear] = ISNULL(@AssessmentYear, [AssessmentYear]),
        [Note] = ISNULL(@Note, [Note]),
        [MemberParcelIDs] = CASE WHEN @MemberParcelIDs_Clear = 1 THEN NULL ELSE ISNULL(@MemberParcelIDs, [MemberParcelIDs]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwAppealRecommendationNotes] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwAppealRecommendationNotes]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealRecommendationNote] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the AppealRecommendationNote table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateAppealRecommendationNote]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateAppealRecommendationNote];
GO
CREATE TRIGGER [indiana_tax].trgUpdateAppealRecommendationNote
ON [indiana_tax].[AppealRecommendationNote]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealRecommendationNote]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[AppealRecommendationNote] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Appeal Recommendation Notes */

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealRecommendationNote] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Appeal Recommendation Notes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendation Notes
-- Item: spDeleteAppealRecommendationNote
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR AppealRecommendationNote
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteAppealRecommendationNote]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteAppealRecommendationNote];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteAppealRecommendationNote]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[AppealRecommendationNote]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteAppealRecommendationNote] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Appeal Recommendation Notes */

GRANT EXECUTE ON [indiana_tax].[spDeleteAppealRecommendationNote] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '65ca0d7c-8dde-4abb-a409-cebd92acb4c3' OR (EntityID = '3D5F6F6B-70D5-4669-AF45-65D559924290' AND Name = 'Parcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '65ca0d7c-8dde-4abb-a409-cebd92acb4c3',
            '3D5F6F6B-70D5-4669-AF45-65D559924290', -- Entity: Appeal Recommendation Notes
            100019,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e927701e-582f-40e1-840d-69020c97773e' OR (EntityID = '3D5F6F6B-70D5-4669-AF45-65D559924290' AND Name = 'Property')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e927701e-582f-40e1-840d-69020c97773e',
            '3D5F6F6B-70D5-4669-AF45-65D559924290', -- Entity: Appeal Recommendation Notes
            100020,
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

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '4A2F983C-3950-4078-AC53-A4F5E687A048'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '469CDD6F-FDD2-4DEC-A2FB-5BEB20DE4537'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '64702863-BCDF-4B69-8E43-89E5F4CC8F7F'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '65CA0D7C-8DDE-4ABB-A409-CEBD92ACB4C3'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'E927701E-582F-40E1-840D-69020C97773E'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '64702863-BCDF-4B69-8E43-89E5F4CC8F7F'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '65CA0D7C-8DDE-4ABB-A409-CEBD92ACB4C3'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'E927701E-582F-40E1-840D-69020C97773E'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '65CA0D7C-8DDE-4ABB-A409-CEBD92ACB4C3'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'E927701E-582F-40E1-840D-69020C97773E'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 11 fields */

-- UPDATE Entity Field Category Info Appeal Recommendation Notes.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '28C76ACA-6E6A-4968-9D2E-53036AEB8DF2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Notes.SubjectKind 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Subject',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4A2F983C-3950-4078-AC53-A4F5E687A048' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Notes.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Subject',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '77415BD7-C4B2-4A80-BADB-D786118634C7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Notes.PropertyID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Subject',
   GeneratedFormSection = 'Category',
   DisplayName = 'Property',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '75D2BCD3-878E-416F-B750-37242144AF9F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Notes.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '469CDD6F-FDD2-4DEC-A2FB-5BEB20DE4537' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Notes.Note 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '64702863-BCDF-4B69-8E43-89E5F4CC8F7F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Notes.MemberParcelIDs 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Subject',
   GeneratedFormSection = 'Category',
   DisplayName = 'Member Parcel IDs',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B18A20A9-930D-441C-B63D-13A059B68BB6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Notes.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Subject',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Reference',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '65CA0D7C-8DDE-4ABB-A409-CEBD92ACB4C3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Notes.Property 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Subject',
   GeneratedFormSection = 'Category',
   DisplayName = 'Property Reference',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E927701E-582F-40E1-840D-69020C97773E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Notes.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5D812867-55DC-44DF-99AF-4781758F530D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Notes.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E207D565-9C4A-4568-A604-1C860D472E03' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-sticky-note */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-sticky-note', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '3D5F6F6B-70D5-4669-AF45-65D559924290';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('d5a3b947-06a5-4f83-b08a-28e6dec1cf3d', '3D5F6F6B-70D5-4669-AF45-65D559924290', 'FieldCategoryInfo', '{"Appeal Subject":{"icon":"fa fa-bullseye","description":"Identifies the subject of the appeal recommendation (parcel or property) and tracks member groupings"},"Appeal Details":{"icon":"fa fa-align-left","description":"Assessment year and practitioner notes for the appeal recommendation"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('3fd72f74-62a8-4c67-896b-baeb833548b5', '3D5F6F6B-70D5-4669-AF45-65D559924290', 'FieldCategoryIcons', '{"Appeal Subject":"fa fa-bullseye","Appeal Details":"fa fa-align-left","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=false for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 0, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '3D5F6F6B-70D5-4669-AF45-65D559924290';

/* Generated Validation Functions for Appeal Recommendation Notes */
-- CHECK constraint for Appeal Recommendation Notes @ Table Level was newly set or modified since the last generation of the validation function, the code was regenerated and updating the GeneratedCode table with the new generated validation function
INSERT INTO [${flyway:defaultSchema}].[GeneratedCode] ([CategoryID], [GeneratedByModelID], [GeneratedAt], [Language], [Status], [Source], [Code], [Description], [Name], [LinkedEntityID], [LinkedRecordPrimaryKey])
                      VALUES ((SELECT [ID] FROM [${flyway:defaultSchema}].[vwGeneratedCodeCategories] WHERE [Name]='CodeGen: Validators'), '4FD92457-0BA8-486F-978A-E5947154F4F4', GETUTCDATE(), 'TypeScript', 'Approved', '([SubjectKind]=''Parcel'' AND [ParcelID] IS NOT NULL AND [PropertyID] IS NULL OR [SubjectKind]=''Property'' AND [PropertyID] IS NOT NULL AND [ParcelID] IS NULL)', 'public ValidateSubjectKindWithParcelAndPropertyID(result: ValidationResult) {
	if (this.SubjectKind === ''Parcel'') {
		if (this.ParcelID == null || this.PropertyID != null) {
			result.Errors.push(new ValidationErrorInfo(
				"SubjectKind",
				"When subject kind is ''Parcel'', Parcel ID must be provided and Property ID must be empty.",
				this.SubjectKind,
				ValidationErrorType.Failure
			));
		}
	}
	else if (this.SubjectKind === ''Property'') {
		if (this.PropertyID == null || this.ParcelID != null) {
			result.Errors.push(new ValidationErrorInfo(
				"SubjectKind",
				"When subject kind is ''Property'', Property ID must be provided and Parcel ID must be empty.",
				this.SubjectKind,
				ValidationErrorType.Failure
			));
		}
	}
}', 'A record must reference either a Parcel or a Property, but not both. If the subject kind is ''Parcel'', then a Parcel ID must be provided and Property ID must be empty. If the subject kind is ''Property'', then a Property ID must be provided and Parcel ID must be empty. This ensures data integrity by preventing ambiguous references and maintaining a one-to-one relationship between the subject kind and its corresponding identifier.', 'ValidateSubjectKindWithParcelAndPropertyID', 'E0238F34-2837-EF11-86D4-6045BDEE16E6', '3D5F6F6B-70D5-4669-AF45-65D559924290');

