/* SQL generated to create new entity Appeal Recommendation Decisions */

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
         '5bce9ea8-22c3-4377-bbb3-3b896c983fc6',
         'Appeal Recommendation Decisions',
         NULL,
         'The practitioner''s own Yes / No / Maybe (the Rep Rec) on one appeal-recommendation subject and year, apart from the rule''s (the Auto Rec). Keyed like the loader keys a subject, so it survives every rebuild. Never an input to a figure, a grade or a verdict.',
         NULL,
         'AppealRecommendationDecision',
         'vwAppealRecommendationDecisions',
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

/* SQL generated to add new entity Appeal Recommendation Decisions to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '5bce9ea8-22c3-4377-bbb3-3b896c983fc6', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Recommendation Decisions for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('5bce9ea8-22c3-4377-bbb3-3b896c983fc6', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Recommendation Decisions for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('5bce9ea8-22c3-4377-bbb3-3b896c983fc6', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Recommendation Decisions for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('5bce9ea8-22c3-4377-bbb3-3b896c983fc6', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealRecommendationDecision */
ALTER TABLE [indiana_tax].[AppealRecommendationDecision] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealRecommendationDecision */
UPDATE [indiana_tax].[AppealRecommendationDecision] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealRecommendationDecision */
ALTER TABLE [indiana_tax].[AppealRecommendationDecision] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealRecommendationDecision */
ALTER TABLE [indiana_tax].[AppealRecommendationDecision] ADD CONSTRAINT [DF_indiana_tax_AppealRecommendationDecision___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealRecommendationDecision */
ALTER TABLE [indiana_tax].[AppealRecommendationDecision] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealRecommendationDecision */
UPDATE [indiana_tax].[AppealRecommendationDecision] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealRecommendationDecision */
ALTER TABLE [indiana_tax].[AppealRecommendationDecision] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealRecommendationDecision */
ALTER TABLE [indiana_tax].[AppealRecommendationDecision] ADD CONSTRAINT [DF_indiana_tax_AppealRecommendationDecision___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 36 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '03337387-3c73-444a-ad8d-4244e0068c8b' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'LeadGISParcelNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '03337387-3c73-444a-ad8d-4244e0068c8b',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100111,
            'LeadGISParcelNumber',
            'Lead GIS Parcel Number',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '24d939b2-fd44-449c-8f91-6e2e78cec1db' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'AllGISParcelNumbers')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '24d939b2-fd44-449c-8f91-6e2e78cec1db',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100112,
            'AllGISParcelNumbers',
            'All GIS Parcel Numbers',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ef22196f-d0f6-4676-b3ba-b47977f45b19' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'PropertySubClass')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ef22196f-d0f6-4676-b3ba-b47977f45b19',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100113,
            'PropertySubClass',
            'Property Sub Class',
            NULL,
            'nvarchar',
            128,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '15cb34d4-9989-47e3-8739-c7d800763cd2' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'DecisionID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '15cb34d4-9989-47e3-8739-c7d800763cd2',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100114,
            'DecisionID',
            'Decision ID',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '020aac0a-cc23-47ce-9b06-e22968936bae' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'Decision')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '020aac0a-cc23-47ce-9b06-e22968936bae',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100115,
            'Decision',
            'Decision',
            'The practitioner''s own call (Rep Rec): Yes, No or Maybe; NULL when undecided.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f4651c45-95f9-4f3f-b84e-0af6a3741eb1' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'DecisionReason')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f4651c45-95f9-4f3f-b84e-0af6a3741eb1',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100116,
            'DecisionReason',
            'Decision Reason',
            NULL,
            'nvarchar',
            80,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '24fde721-03de-4904-90e2-8f459f6a7bd4' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'DecisionRuleVerdict')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '24fde721-03de-4904-90e2-8f459f6a7bd4',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100117,
            'DecisionRuleVerdict',
            'Decision Rule Verdict',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b4d5a324-d00b-45d8-86d3-ea92fe830137' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'DecidedBy')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b4d5a324-d00b-45d8-86d3-ea92fe830137',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100118,
            'DecidedBy',
            'Decided By',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6678c050-8d69-4aed-904d-dc6a76907870' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'DecisionDiffers')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6678c050-8d69-4aed-904d-dc6a76907870',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100119,
            'DecisionDiffers',
            'Decision Differs',
            '1 when the Rep Rec differs from the Auto Rec''s current label (Appeal = Yes, Consider = Maybe, No = No).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5ed1c8cb-5500-40a1-9e85-309c2c33bb5f' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'DecisionRuleChanged')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5ed1c8cb-5500-40a1-9e85-309c2c33bb5f',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100120,
            'DecisionRuleChanged',
            'Decision Rule Changed',
            '1 when the rule''s verdict has changed since the Rep Rec was made.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0b9f3c4c-0e10-4477-ac25-670216fc6bd1' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'DisplayName')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0b9f3c4c-0e10-4477-ac25-670216fc6bd1',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100121,
            'DisplayName',
            'Display Name',
            'The confirmed property''s name, else the CoStar property name, else NULL.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '81d5f4db-c92d-40e7-b98f-0b44538e1289' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'CoStarPropertyName')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '81d5f4db-c92d-40e7-b98f-0b44538e1289',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100122,
            'CoStarPropertyName',
            'Co Star Property Name',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c0f26f5c-37bc-4815-891f-b2086a930d9d' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'CoStarType')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c0f26f5c-37bc-4815-891f-b2086a930d9d',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100123,
            'CoStarType',
            'Co Star Type',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'becaeb15-c882-4162-92f0-0cb1ef4c78b2' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'CoStarSecondaryType')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'becaeb15-c882-4162-92f0-0cb1ef4c78b2',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100124,
            'CoStarSecondaryType',
            'Co Star Secondary Type',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a41aa3d3-4605-4ba3-834b-36140007a09c' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'ClassMappedType')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a41aa3d3-4605-4ba3-834b-36140007a09c',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100125,
            'ClassMappedType',
            'Class Mapped Type',
            NULL,
            'nvarchar',
            80,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '35b76212-254e-4d4a-8895-70679f27046b' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'ClassMappedSecondaryType')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '35b76212-254e-4d4a-8895-70679f27046b',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100126,
            'ClassMappedSecondaryType',
            'Class Mapped Secondary Type',
            NULL,
            'nvarchar',
            120,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '131f8e65-74c4-4892-9c20-bd355dc729fa' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'ClassMappedNeedsReview')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '131f8e65-74c4-4892-9c20-bd355dc729fa',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100127,
            'ClassMappedNeedsReview',
            'Class Mapped Needs Review',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cb68d149-28c7-48c4-a5de-ac73750deef8' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'DisplayType')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'cb68d149-28c7-48c4-a5de-ac73750deef8',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100128,
            'DisplayType',
            'Display Type',
            'The CoStar property type where a member matched CoStar with a type, else the class code''s mapped type (PropertyClassMap.MappedType). Display only; never a comparable-pool key.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e2e1d4aa-6c3c-4b67-82b8-843a9c0dd1e9' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'DisplaySecondaryType')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e2e1d4aa-6c3c-4b67-82b8-843a9c0dd1e9',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100129,
            'DisplaySecondaryType',
            'Display Secondary Type',
            NULL,
            'nvarchar',
            120,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '448f75d0-2bc2-4c6d-91ca-282847673cb8' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'TypeSource')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '448f75d0-2bc2-4c6d-91ca-282847673cb8',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100130,
            'TypeSource',
            'Type Source',
            'CoStar or Class code: where DisplayType and DisplaySecondaryType come from.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '73d1551e-4c17-4607-8910-42362a3ac46b' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'TypeDisagrees')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '73d1551e-4c17-4607-8910-42362a3ac46b',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100131,
            'TypeDisagrees',
            'Type Disagrees',
            '1 when CoStar''s type and the class code''s mapped type name different kinds of property (first word compared).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f87853c5-230d-431b-823d-ab3ee5e7dc45' OR (EntityID = '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7' AND Name = 'MappedType')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f87853c5-230d-431b-823d-ab3ee5e7dc45',
            '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7', -- Entity: Property Class Maps
            100015,
            'MappedType',
            'Mapped Type',
            'The class code expressed as a CoStar-style property type (Multifamily, Industrial, Office, Retail, Hospitality, Health Care, Specialty, Flex, Sports & Entertainment, Land, Residential, Other). Display only; never a comparable-pool key.',
            'nvarchar',
            80,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '107f047a-3fe0-4407-b374-18e53afaec7c' OR (EntityID = '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7' AND Name = 'MappedSecondaryType')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '107f047a-3fe0-4407-b374-18e53afaec7c',
            '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7', -- Entity: Property Class Maps
            100016,
            'MappedSecondaryType',
            'Mapped Secondary Type',
            'The class code expressed as a CoStar-style secondary type (Apartments, Warehouse, Low-Rise, Hotel, Self-Storage ...); NULL where none fits.',
            'nvarchar',
            120,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '24257098-9b90-4de8-aa6b-4a7fc43b14fa' OR (EntityID = '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7' AND Name = 'MappedNeedsReview')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '24257098-9b90-4de8-aa6b-4a7fc43b14fa',
            '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7', -- Entity: Property Class Maps
            100017,
            'MappedNeedsReview',
            'Mapped Needs Review',
            '1 where the mapping is a judgment call the practitioner should confirm.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1660e656-a8a4-4097-94e3-6f2cdbca29d5' OR (EntityID = '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1660e656-a8a4-4097-94e3-6f2cdbca29d5',
            '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6', -- Entity: Appeal Recommendation Decisions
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'dce927e0-e710-4ea8-a8f1-5cf276b623a3' OR (EntityID = '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6' AND Name = 'SubjectKind')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'dce927e0-e710-4ea8-a8f1-5cf276b623a3',
            '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6', -- Entity: Appeal Recommendation Decisions
            100002,
            'SubjectKind',
            'Subject Kind',
            'Parcel (a standalone parcel or a provisional group, keyed by AppealRecommendation.ParcelID) or Property (a confirmed property).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1d33d2b9-4103-4033-91d6-8e76037a7dcf' OR (EntityID = '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6' AND Name = 'ParcelID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1d33d2b9-4103-4033-91d6-8e76037a7dcf',
            '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6', -- Entity: Appeal Recommendation Decisions
            100003,
            'ParcelID',
            'Parcel ID',
            'AppealRecommendation.ParcelID of the subject, for SubjectKind Parcel.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'de8747b0-65a5-4aa8-a5a3-8e0a4094c988' OR (EntityID = '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6' AND Name = 'PropertyID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'de8747b0-65a5-4aa8-a5a3-8e0a4094c988',
            '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6', -- Entity: Appeal Recommendation Decisions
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cefcb067-0b66-436e-bb6e-8192acc71fdf' OR (EntityID = '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6' AND Name = 'AssessmentYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'cefcb067-0b66-436e-bb6e-8192acc71fdf',
            '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6', -- Entity: Appeal Recommendation Decisions
            100005,
            'AssessmentYear',
            'Assessment Year',
            'The assessment year the call is for.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '20f18cd0-2009-45a8-ad18-6f41835a9df4' OR (EntityID = '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6' AND Name = 'Decision')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '20f18cd0-2009-45a8-ad18-6f41835a9df4',
            '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6', -- Entity: Appeal Recommendation Decisions
            100006,
            'Decision',
            'Decision',
            'Yes, No or Maybe.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1b71583a-f3b0-4f32-9235-44df0d1f8ba9' OR (EntityID = '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6' AND Name = 'ReasonCode')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1b71583a-f3b0-4f32-9235-44df0d1f8ba9',
            '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6', -- Entity: Appeal Recommendation Decisions
            100007,
            'ReasonCode',
            'Reason Code',
            'Why the call differs from the rule, when it does: owner-information, condition-or-vacancy, recent-sale, value-already-agreed, data-error, evidence-stronger-than-rule, evidence-weaker-than-rule, client-relationship, other. NULL for a bulk call or a call that agrees.',
            'nvarchar',
            80,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'be1d386d-e040-402b-8f9c-0fe683047252' OR (EntityID = '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6' AND Name = 'RuleVerdictAtDecision')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'be1d386d-e040-402b-8f9c-0fe683047252',
            '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6', -- Entity: Appeal Recommendation Decisions
            100008,
            'RuleVerdictAtDecision',
            'Rule Verdict At Decision',
            'The rule''s verdict when the call was made (Appeal, Consider, No, not-available).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3b057941-1f61-4553-9745-73946fc2eb35' OR (EntityID = '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6' AND Name = 'RuleVersionAtDecision')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3b057941-1f61-4553-9745-73946fc2eb35',
            '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6', -- Entity: Appeal Recommendation Decisions
            100009,
            'RuleVersionAtDecision',
            'Rule Version At Decision',
            'The rule version (MethodologyVersion) when the call was made.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '40cb27cc-6863-4ab6-a121-eea1309f6bf8' OR (EntityID = '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6' AND Name = 'DecidedByUserID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '40cb27cc-6863-4ab6-a121-eea1309f6bf8',
            '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6', -- Entity: Appeal Recommendation Decisions
            100010,
            'DecidedByUserID',
            'Decided By User ID',
            'The user who made the call.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a978d9f3-7ba4-464c-b9ad-7cc097c0bbf2' OR (EntityID = '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a978d9f3-7ba4-464c-b9ad-7cc097c0bbf2',
            '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6', -- Entity: Appeal Recommendation Decisions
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '60e20dc9-1c01-4927-ae78-3d9b2f20966c' OR (EntityID = '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '60e20dc9-1c01-4927-ae78-3d9b2f20966c',
            '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6', -- Entity: Appeal Recommendation Decisions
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

/* SQL text to insert entity field value with ID ef4da852-3b15-4f35-910b-1e670df67736 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('ef4da852-3b15-4f35-910b-1e670df67736', '20F18CD0-2009-45A8-AD18-6F41835A9DF4', 1, 'Maybe', 'Maybe', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 3bf06e58-c968-464e-a81e-8a3487086871 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('3bf06e58-c968-464e-a81e-8a3487086871', '20F18CD0-2009-45A8-AD18-6F41835A9DF4', 2, 'No', 'No', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 3b287224-aebb-4ed2-8af8-8848138adfa4 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('3b287224-aebb-4ed2-8af8-8848138adfa4', '20F18CD0-2009-45A8-AD18-6F41835A9DF4', 3, 'Yes', 'Yes', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 20F18CD0-2009-45A8-AD18-6F41835A9DF4 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='20F18CD0-2009-45A8-AD18-6F41835A9DF4';

/* SQL text to insert entity field value with ID 9be48e08-83e9-4b5b-b5bc-a280c4a56f4e */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('9be48e08-83e9-4b5b-b5bc-a280c4a56f4e', '1B71583A-F3B0-4F32-9235-44DF0D1F8BA9', 1, 'client-relationship', 'client-relationship', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 96291d3c-82a1-4cd7-80bf-2a1bf811514c */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('96291d3c-82a1-4cd7-80bf-2a1bf811514c', '1B71583A-F3B0-4F32-9235-44DF0D1F8BA9', 2, 'condition-or-vacancy', 'condition-or-vacancy', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 389ca734-2a11-4e3d-9875-c7a5cffb3d4d */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('389ca734-2a11-4e3d-9875-c7a5cffb3d4d', '1B71583A-F3B0-4F32-9235-44DF0D1F8BA9', 3, 'data-error', 'data-error', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 22bb2145-9bf2-4b23-8790-c190abd34910 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('22bb2145-9bf2-4b23-8790-c190abd34910', '1B71583A-F3B0-4F32-9235-44DF0D1F8BA9', 4, 'evidence-stronger-than-rule', 'evidence-stronger-than-rule', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 7e61e6f4-49b6-4caf-9411-e22dfe90f37e */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('7e61e6f4-49b6-4caf-9411-e22dfe90f37e', '1B71583A-F3B0-4F32-9235-44DF0D1F8BA9', 5, 'evidence-weaker-than-rule', 'evidence-weaker-than-rule', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 2c54a5c0-b090-4e47-ae83-f476fab87f68 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('2c54a5c0-b090-4e47-ae83-f476fab87f68', '1B71583A-F3B0-4F32-9235-44DF0D1F8BA9', 6, 'other', 'other', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID b26430d4-1f52-4928-9b20-2f11d4291153 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('b26430d4-1f52-4928-9b20-2f11d4291153', '1B71583A-F3B0-4F32-9235-44DF0D1F8BA9', 7, 'owner-information', 'owner-information', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 7cad3c52-211f-4dec-839a-77ea1fb4b9e2 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('7cad3c52-211f-4dec-839a-77ea1fb4b9e2', '1B71583A-F3B0-4F32-9235-44DF0D1F8BA9', 8, 'recent-sale', 'recent-sale', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 44d785e7-b7b0-4f89-a435-a4c5720b1052 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('44d785e7-b7b0-4f89-a435-a4c5720b1052', '1B71583A-F3B0-4F32-9235-44DF0D1F8BA9', 9, 'value-already-agreed', 'value-already-agreed', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 1B71583A-F3B0-4F32-9235-44DF0D1F8BA9 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='1B71583A-F3B0-4F32-9235-44DF0D1F8BA9';


/* Create Entity Relationship: Properties -> Appeal Recommendation Decisions (One To Many via PropertyID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'fe551cf5-5def-470e-8937-d33b9f9ff4d7'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('fe551cf5-5def-470e-8937-d33b9f9ff4d7', '60CE2DDA-DDB0-4445-BE61-4303D0174B8C', '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6', 'PropertyID', 'One To Many', 1, 1, 6, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: MJ: Users -> Appeal Recommendation Decisions (One To Many via DecidedByUserID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '494283cf-5cc5-474c-a206-5b2be7391686'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('494283cf-5cc5-474c-a206-5b2be7391686', 'E1238F34-2837-EF11-86D4-6045BDEE16E6', '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6', 'DecidedByUserID', 'One To Many', 1, 1, 112, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Parcels -> Appeal Recommendation Decisions (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '0abf172e-6862-41b0-9e5a-387fb8bb765a'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('0abf172e-6862-41b0-9e5a-387fb8bb765a', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6', 'ParcelID', 'One To Many', 1, 1, 40, GETUTCDATE(), GETUTCDATE())
   END;

/* SQL generated to add entity Parcel Source Documents to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                    ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                    ('49E87630-494F-460F-8CF4-724B96F0F8B3', '2402E13E-F36B-1410-8D3F-00F6C896F66E', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add permission for entity Parcel Source Documents for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                 ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                 ('2402E13E-F36B-1410-8D3F-00F6C896F66E', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add permission for entity Parcel Source Documents for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                 ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                 ('2402E13E-F36B-1410-8D3F-00F6C896F66E', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add permission for entity Parcel Source Documents for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                 ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                 ('2402E13E-F36B-1410-8D3F-00F6C896F66E', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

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

/* SQL text to update virtual entity field LeadGISParcelNumber for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=56,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=60,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = '03337387-3C73-444A-AD8D-4244E0068C8B';

/* SQL text to update virtual entity field AllGISParcelNumbers for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=57,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=-1,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = '24D939B2-FD44-449C-8F91-6E2E78CEC1DB';

/* SQL text to update virtual entity field PropertySubClass for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=58,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=128,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = 'EF22196F-D0F6-4676-B3BA-B47977F45B19';

/* SQL text to update virtual entity field DecisionID for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=59,
                                    Type='uniqueidentifier',
                                    AllowsNull=1,
                                    
                                    Length=16,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = '15CB34D4-9989-47E3-8739-C7D800763CD2';

/* SQL text to update virtual entity field Decision for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=60,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=20,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = '020AAC0A-CC23-47CE-9B06-E22968936BAE';

/* SQL text to update virtual entity field DecisionReason for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=61,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=80,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = 'F4651C45-95F9-4F3F-B84E-0AF6A3741EB1';

/* SQL text to update virtual entity field DecisionRuleVerdict for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=62,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=40,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = '24FDE721-03DE-4904-90E2-8F459F6A7BD4';

/* SQL text to update virtual entity field DecidedBy for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=63,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=200,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = 'B4D5A324-D00B-45D8-86D3-EA92FE830137';

/* SQL text to update virtual entity field DecisionDiffers for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=64,
                                    Type='bit',
                                    AllowsNull=1,
                                    
                                    Length=1,
                                    Precision=1,
                                    Scale=0
                                  WHERE
                                    ID = '6678C050-8D69-4AED-904D-DC6A76907870';

/* SQL text to update virtual entity field DecisionRuleChanged for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=65,
                                    Type='bit',
                                    AllowsNull=1,
                                    
                                    Length=1,
                                    Precision=1,
                                    Scale=0
                                  WHERE
                                    ID = '5ED1C8CB-5500-40A1-9E85-309C2C33BB5F';

/* SQL text to update virtual entity field DisplayName for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=66,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=400,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = '0B9F3C4C-0E10-4477-AC25-670216FC6BD1';

/* SQL text to update virtual entity field CoStarPropertyName for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=67,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=400,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = '81D5F4DB-C92D-40E7-B98F-0B44538E1289';

/* SQL text to update virtual entity field CoStarType for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=68,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=100,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = 'C0F26F5C-37BC-4815-891F-B2086A930D9D';

/* SQL text to update virtual entity field CoStarSecondaryType for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=69,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=100,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = 'BECAEB15-C882-4162-92F0-0CB1EF4C78B2';

/* SQL text to update virtual entity field ClassMappedType for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=70,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=80,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = 'A41AA3D3-4605-4BA3-834B-36140007A09C';

/* SQL text to update virtual entity field ClassMappedSecondaryType for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=71,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=120,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = '35B76212-254E-4D4A-8895-70679F27046B';

/* SQL text to update virtual entity field ClassMappedNeedsReview for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=72,
                                    Type='bit',
                                    AllowsNull=1,
                                    
                                    Length=1,
                                    Precision=1,
                                    Scale=0
                                  WHERE
                                    ID = '131F8E65-74C4-4892-9C20-BD355DC729FA';

/* SQL text to update virtual entity field DisplayType for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=73,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=100,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = 'CB68D149-28C7-48C4-A5DE-AC73750DEEF8';

/* SQL text to update virtual entity field DisplaySecondaryType for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=74,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=120,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = 'E2E1D4AA-6C3C-4B67-82B8-843A9C0DD1E9';

/* SQL text to update virtual entity field TypeSource for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=75,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=20,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = '448F75D0-2BC2-4C6D-91CA-282847673CB8';

/* SQL text to update virtual entity field TypeDisagrees for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=76,
                                    Type='bit',
                                    AllowsNull=1,
                                    
                                    Length=1,
                                    Precision=1,
                                    Scale=0
                                  WHERE
                                    ID = '73D1551E-4C17-4607-8910-42362A3AC46B';

/* SQL text to update virtual entity updated date for Appeal Recommendation List */
UPDATE [${flyway:defaultSchema}].[Entity] SET [__mj_UpdatedAt]=GETUTCDATE() WHERE ID='BBF5B03E-F36B-1410-8D3F-00F6C896F66E';

/* SQL text to update virtual entity field ID for entity Parcel Source Documents */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=1,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=280,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = '2502E13E-F36B-1410-8D3F-00F6C896F66E';

/* SQL text to add virtual entity field ParcelID for entity Parcel Source Documents */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '9947e363-78ff-464f-852e-34d3d706d467', '2402E13E-F36B-1410-8D3F-00F6C896F66E', 'ParcelID', 'uniqueidentifier', 1,
                                       16, 0, 0,
                                       2, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field SourceDocumentID for entity Parcel Source Documents */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '0d6a2485-7578-452d-9f72-c49932bc5560', '2402E13E-F36B-1410-8D3F-00F6C896F66E', 'SourceDocumentID', 'uniqueidentifier', 1,
                                       16, 0, 0,
                                       3, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Role for entity Parcel Source Documents */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '63d04c99-a5cd-4793-93ab-9879acf2985e', '2402E13E-F36B-1410-8D3F-00F6C896F66E', 'Role', 'nvarchar', 0,
                                       28, 0, 0,
                                       4, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field RoleYear for entity Parcel Source Documents */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'ea9a9c9b-282c-4748-b740-b2888dce43a9', '2402E13E-F36B-1410-8D3F-00F6C896F66E', 'RoleYear', 'int', 1,
                                       4, 10, 0,
                                       5, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field DocumentType for entity Parcel Source Documents */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '71265aed-fbcc-46b0-b18e-9767d1c779a7', '2402E13E-F36B-1410-8D3F-00F6C896F66E', 'DocumentType', 'nvarchar', 0,
                                       100, 0, 0,
                                       6, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Title for entity Parcel Source Documents */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '73882b79-0add-4862-9812-589be4f93837', '2402E13E-F36B-1410-8D3F-00F6C896F66E', 'Title', 'nvarchar', 0,
                                       1000, 0, 0,
                                       7, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field DocumentDate for entity Parcel Source Documents */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '9e638130-ad32-46bc-aef7-142a061d76bb', '2402E13E-F36B-1410-8D3F-00F6C896F66E', 'DocumentDate', 'date', 1,
                                       3, 10, 0,
                                       8, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field SourceURL for entity Parcel Source Documents */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'd41b9248-e997-48f7-bf8b-d97bf0656e8d', '2402E13E-F36B-1410-8D3F-00F6C896F66E', 'SourceURL', 'nvarchar', 1,
                                       2000, 0, 0,
                                       9, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to update virtual entity updated date for Parcel Source Documents */
UPDATE [${flyway:defaultSchema}].[Entity] SET [__mj_UpdatedAt]=GETUTCDATE() WHERE ID='2402E13E-F36B-1410-8D3F-00F6C896F66E';

/* Set LLM-identified PKs for Parcel Source Documents: ID */
UPDATE [${flyway:defaultSchema}].[EntityField]
                        SET IsPrimaryKey=0, IsUnique=0
                        WHERE EntityID='2402E13E-F36B-1410-8D3F-00F6C896F66E' AND IsPrimaryKey=1 AND IsSoftPrimaryKey=0;
UPDATE [${flyway:defaultSchema}].[EntityField]
                         SET IsPrimaryKey=1, IsUnique=1, IsSoftPrimaryKey=1
                         WHERE EntityID='2402E13E-F36B-1410-8D3F-00F6C896F66E' AND Name='ID';

/* Set LLM-generated descriptions for Parcel Source Documents (1 fields) */
UPDATE [${flyway:defaultSchema}].[EntityField]
                         SET Description='Composite unique identifier combining Role, ParcelID, SourceDocumentID, and RoleYear to uniquely identify each parcel-document relationship'
                         WHERE EntityID='2402E13E-F36B-1410-8D3F-00F6C896F66E' AND Name='ID';

/* Set categories for 9 fields */

-- UPDATE Entity Field Category Info Parcel Source Documents.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'ID'
WHERE 
   ID = '2502E13E-F36B-1410-8D3F-00F6C896F66E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Source Documents.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel ID'
WHERE 
   ID = '9947E363-78FF-464F-852E-34D3D706D467' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Source Documents.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Document Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document ID'
WHERE 
   ID = '0D6A2485-7578-452D-9F72-C49932BC5560' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Source Documents.Role 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Document Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Document Role'
WHERE 
   ID = '63D04C99-A5CD-4793-93AB-9879ACF2985E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Source Documents.RoleYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Document Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Role Year'
WHERE 
   ID = 'EA9A9C9B-282C-4748-B740-B2888DCE43A9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Source Documents.DocumentType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Document Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Document Type'
WHERE 
   ID = '71265AED-FBCC-46B0-B18E-9767D1C779A7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Source Documents.Title 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Document Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Document Title'
WHERE 
   ID = '73882B79-0ADD-4862-9812-589BE4F93837' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Source Documents.DocumentDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Document Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Document Date'
WHERE 
   ID = '9E638130-AD32-46BC-AEF7-142A061D76BB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Source Documents.SourceURL 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Document Source',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source URL',
   ExtendedType = 'URL'
WHERE 
   ID = 'D41B9248-E997-48F7-BF8B-D97BF0656E8D' AND AutoUpdateCategory = 1;

/* Set entity icon to fa-solid fa-file-contract */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa-solid fa-file-contract', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '2402E13E-F36B-1410-8D3F-00F6C896F66E';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('37a58e79-49c2-49ec-8038-19bb1dc268ff', '2402E13E-F36B-1410-8D3F-00F6C896F66E', 'FieldCategoryInfo', '{"Identification":{"icon":"fa-solid fa-fingerprint","description":"Fields that uniquely identify or key this entity"},"Parcel Reference":{"icon":"fa-solid fa-map","description":"Fields referencing the parcel entity"},"Document Reference":{"icon":"fa-solid fa-link","description":"Fields referencing source documents"},"Document Details":{"icon":"fa-solid fa-file-lines","description":"Metadata describing the document itself—type, title, role, date, and year"},"Document Source":{"icon":"fa-solid fa-globe","description":"Fields describing where the document came from and how to access it"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('46bae78e-a8e5-45bc-bca1-6b22d9648129', '2402E13E-F36B-1410-8D3F-00F6C896F66E', 'FieldCategoryIcons', '{"Identification":"fa-solid fa-fingerprint","Parcel Reference":"fa-solid fa-map","Document Reference":"fa-solid fa-link","Document Details":"fa-solid fa-file-lines","Document Source":"fa-solid fa-globe"}', GETUTCDATE(), GETUTCDATE());

/* Update entity timestamp for Parcel Source Documents after LLM decoration */
UPDATE [${flyway:defaultSchema}].[Entity] SET [__mj_UpdatedAt]=GETUTCDATE() WHERE ID='2402E13E-F36B-1410-8D3F-00F6C896F66E';

/* Index for Foreign Keys for AppealRecommendationDecision */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendation Decisions
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table AppealRecommendationDecision
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealRecommendationDecision_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealRecommendationDecision]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealRecommendationDecision_ParcelID ON [indiana_tax].[AppealRecommendationDecision] ([ParcelID]);

-- Index for foreign key PropertyID in table AppealRecommendationDecision
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealRecommendationDecision_PropertyID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealRecommendationDecision]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealRecommendationDecision_PropertyID ON [indiana_tax].[AppealRecommendationDecision] ([PropertyID]);

-- Index for foreign key DecidedByUserID in table AppealRecommendationDecision
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealRecommendationDecision_DecidedByUserID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealRecommendationDecision]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealRecommendationDecision_DecidedByUserID ON [indiana_tax].[AppealRecommendationDecision] ([DecidedByUserID]);

/* SQL text to update entity field related entity name field map for entity field ID 1D33D2B9-4103-4033-91D6-8E76037A7DCF */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='1D33D2B9-4103-4033-91D6-8E76037A7DCF', @RelatedEntityNameFieldMap='Parcel';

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

/* SQL text to update entity field related entity name field map for entity field ID DE8747B0-65A5-4AA8-A5A3-8E0A4094C988 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='DE8747B0-65A5-4AA8-A5A3-8E0A4094C988', @RelatedEntityNameFieldMap='Property';

/* SQL text to update entity field related entity name field map for entity field ID 40CB27CC-6863-4AB6-A121-EEA1309F6BF8 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='40CB27CC-6863-4AB6-A121-EEA1309F6BF8', @RelatedEntityNameFieldMap='DecidedByUser';

/* Base View SQL for Appeal Recommendation Decisions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendation Decisions
-- Item: vwAppealRecommendationDecisions
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Appeal Recommendation Decisions
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  AppealRecommendationDecision
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwAppealRecommendationDecisions]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwAppealRecommendationDecisions];
GO

CREATE VIEW [indiana_tax].[vwAppealRecommendationDecisions]
AS
SELECT
    a.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    indianataxProperty_PropertyID.[Name] AS [Property],
    MJUser_DecidedByUserID.[Name] AS [DecidedByUser]
FROM
    [indiana_tax].[AppealRecommendationDecision] AS a
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [a].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[Property] AS indianataxProperty_PropertyID
  ON
    [a].[PropertyID] = indianataxProperty_PropertyID.[ID]
LEFT OUTER JOIN
    [${flyway:defaultSchema}].[User] AS MJUser_DecidedByUserID
  ON
    [a].[DecidedByUserID] = MJUser_DecidedByUserID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwAppealRecommendationDecisions] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Appeal Recommendation Decisions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendation Decisions
-- Item: Permissions for vwAppealRecommendationDecisions
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwAppealRecommendationDecisions] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Appeal Recommendation Decisions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendation Decisions
-- Item: spCreateAppealRecommendationDecision
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR AppealRecommendationDecision
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateAppealRecommendationDecision]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateAppealRecommendationDecision];
GO

CREATE PROCEDURE [indiana_tax].[spCreateAppealRecommendationDecision]
    @ID uniqueidentifier = NULL,
    @SubjectKind nvarchar(10),
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @PropertyID_Clear bit = 0,
    @PropertyID uniqueidentifier = NULL,
    @AssessmentYear int,
    @Decision nvarchar(10),
    @ReasonCode_Clear bit = 0,
    @ReasonCode nvarchar(40) = NULL,
    @RuleVerdictAtDecision nvarchar(20),
    @RuleVersionAtDecision nvarchar(60),
    @DecidedByUserID_Clear bit = 0,
    @DecidedByUserID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[AppealRecommendationDecision]
            (
                [ID],
                [SubjectKind],
                [ParcelID],
                [PropertyID],
                [AssessmentYear],
                [Decision],
                [ReasonCode],
                [RuleVerdictAtDecision],
                [RuleVersionAtDecision],
                [DecidedByUserID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @SubjectKind,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @PropertyID_Clear = 1 THEN NULL ELSE ISNULL(@PropertyID, NULL) END,
                @AssessmentYear,
                @Decision,
                CASE WHEN @ReasonCode_Clear = 1 THEN NULL ELSE ISNULL(@ReasonCode, NULL) END,
                @RuleVerdictAtDecision,
                @RuleVersionAtDecision,
                CASE WHEN @DecidedByUserID_Clear = 1 THEN NULL ELSE ISNULL(@DecidedByUserID, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[AppealRecommendationDecision]
            (
                [SubjectKind],
                [ParcelID],
                [PropertyID],
                [AssessmentYear],
                [Decision],
                [ReasonCode],
                [RuleVerdictAtDecision],
                [RuleVersionAtDecision],
                [DecidedByUserID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @SubjectKind,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @PropertyID_Clear = 1 THEN NULL ELSE ISNULL(@PropertyID, NULL) END,
                @AssessmentYear,
                @Decision,
                CASE WHEN @ReasonCode_Clear = 1 THEN NULL ELSE ISNULL(@ReasonCode, NULL) END,
                @RuleVerdictAtDecision,
                @RuleVersionAtDecision,
                CASE WHEN @DecidedByUserID_Clear = 1 THEN NULL ELSE ISNULL(@DecidedByUserID, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwAppealRecommendationDecisions] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateAppealRecommendationDecision] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Appeal Recommendation Decisions */

GRANT EXECUTE ON [indiana_tax].[spCreateAppealRecommendationDecision] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Appeal Recommendation Decisions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendation Decisions
-- Item: spUpdateAppealRecommendationDecision
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR AppealRecommendationDecision
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateAppealRecommendationDecision]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateAppealRecommendationDecision];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateAppealRecommendationDecision]
    @ID uniqueidentifier,
    @SubjectKind nvarchar(10) = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @PropertyID_Clear bit = 0,
    @PropertyID uniqueidentifier = NULL,
    @AssessmentYear int = NULL,
    @Decision nvarchar(10) = NULL,
    @ReasonCode_Clear bit = 0,
    @ReasonCode nvarchar(40) = NULL,
    @RuleVerdictAtDecision nvarchar(20) = NULL,
    @RuleVersionAtDecision nvarchar(60) = NULL,
    @DecidedByUserID_Clear bit = 0,
    @DecidedByUserID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealRecommendationDecision]
    SET
        [SubjectKind] = ISNULL(@SubjectKind, [SubjectKind]),
        [ParcelID] = CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, [ParcelID]) END,
        [PropertyID] = CASE WHEN @PropertyID_Clear = 1 THEN NULL ELSE ISNULL(@PropertyID, [PropertyID]) END,
        [AssessmentYear] = ISNULL(@AssessmentYear, [AssessmentYear]),
        [Decision] = ISNULL(@Decision, [Decision]),
        [ReasonCode] = CASE WHEN @ReasonCode_Clear = 1 THEN NULL ELSE ISNULL(@ReasonCode, [ReasonCode]) END,
        [RuleVerdictAtDecision] = ISNULL(@RuleVerdictAtDecision, [RuleVerdictAtDecision]),
        [RuleVersionAtDecision] = ISNULL(@RuleVersionAtDecision, [RuleVersionAtDecision]),
        [DecidedByUserID] = CASE WHEN @DecidedByUserID_Clear = 1 THEN NULL ELSE ISNULL(@DecidedByUserID, [DecidedByUserID]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwAppealRecommendationDecisions] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwAppealRecommendationDecisions]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealRecommendationDecision] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the AppealRecommendationDecision table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateAppealRecommendationDecision]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateAppealRecommendationDecision];
GO
CREATE TRIGGER [indiana_tax].trgUpdateAppealRecommendationDecision
ON [indiana_tax].[AppealRecommendationDecision]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealRecommendationDecision]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[AppealRecommendationDecision] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Appeal Recommendation Decisions */

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealRecommendationDecision] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Appeal Recommendation Decisions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendation Decisions
-- Item: spDeleteAppealRecommendationDecision
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR AppealRecommendationDecision
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteAppealRecommendationDecision]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteAppealRecommendationDecision];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteAppealRecommendationDecision]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[AppealRecommendationDecision]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteAppealRecommendationDecision] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Appeal Recommendation Decisions */

GRANT EXECUTE ON [indiana_tax].[spDeleteAppealRecommendationDecision] TO [cdp_Developer], [cdp_Integration];

/* Index for Foreign Keys for PropertyClassMap */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Property Class Maps
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------;

/* Base View SQL for Property Class Maps */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Property Class Maps
-- Item: vwPropertyClassMaps
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Property Class Maps
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  PropertyClassMap
-----               PRIMARY KEY: Code
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwPropertyClassMaps]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwPropertyClassMaps];
GO

CREATE VIEW [indiana_tax].[vwPropertyClassMaps]
AS
SELECT
    p.*
FROM
    [indiana_tax].[PropertyClassMap] AS p
GO
GRANT SELECT ON [indiana_tax].[vwPropertyClassMaps] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Property Class Maps */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Property Class Maps
-- Item: Permissions for vwPropertyClassMaps
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwPropertyClassMaps] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Property Class Maps */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Property Class Maps
-- Item: spCreatePropertyClassMap
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR PropertyClassMap
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreatePropertyClassMap]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreatePropertyClassMap];
GO

CREATE PROCEDURE [indiana_tax].[spCreatePropertyClassMap]
    @Code char(3) = NULL,
    @Label nvarchar(120),
    @TypeGroup nvarchar(20),
    @Notes_Clear bit = 0,
    @Notes nvarchar(400) = NULL,
    @StatutoryGroup_Clear bit = 0,
    @StatutoryGroup nvarchar(20) = NULL,
    @MappedType_Clear bit = 0,
    @MappedType nvarchar(40) = NULL,
    @MappedSecondaryType_Clear bit = 0,
    @MappedSecondaryType nvarchar(60) = NULL,
    @MappedNeedsReview bit = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    INSERT INTO
    [indiana_tax].[PropertyClassMap]
        (
            [Label],
                [TypeGroup],
                [Notes],
                [StatutoryGroup],
                [MappedType],
                [MappedSecondaryType],
                [MappedNeedsReview],
                [Code]
        )
    VALUES
        (
            @Label,
                @TypeGroup,
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END,
                CASE WHEN @StatutoryGroup_Clear = 1 THEN NULL ELSE ISNULL(@StatutoryGroup, NULL) END,
                CASE WHEN @MappedType_Clear = 1 THEN NULL ELSE ISNULL(@MappedType, NULL) END,
                CASE WHEN @MappedSecondaryType_Clear = 1 THEN NULL ELSE ISNULL(@MappedSecondaryType, NULL) END,
                ISNULL(@MappedNeedsReview, 0),
                @Code
        )
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwPropertyClassMaps] WHERE [Code] = @Code
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreatePropertyClassMap] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Property Class Maps */

GRANT EXECUTE ON [indiana_tax].[spCreatePropertyClassMap] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Property Class Maps */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Property Class Maps
-- Item: spUpdatePropertyClassMap
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR PropertyClassMap
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdatePropertyClassMap]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdatePropertyClassMap];
GO

CREATE PROCEDURE [indiana_tax].[spUpdatePropertyClassMap]
    @Code char(3),
    @Label nvarchar(120) = NULL,
    @TypeGroup nvarchar(20) = NULL,
    @Notes_Clear bit = 0,
    @Notes nvarchar(400) = NULL,
    @StatutoryGroup_Clear bit = 0,
    @StatutoryGroup nvarchar(20) = NULL,
    @MappedType_Clear bit = 0,
    @MappedType nvarchar(40) = NULL,
    @MappedSecondaryType_Clear bit = 0,
    @MappedSecondaryType nvarchar(60) = NULL,
    @MappedNeedsReview bit = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[PropertyClassMap]
    SET
        [Label] = ISNULL(@Label, [Label]),
        [TypeGroup] = ISNULL(@TypeGroup, [TypeGroup]),
        [Notes] = CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, [Notes]) END,
        [StatutoryGroup] = CASE WHEN @StatutoryGroup_Clear = 1 THEN NULL ELSE ISNULL(@StatutoryGroup, [StatutoryGroup]) END,
        [MappedType] = CASE WHEN @MappedType_Clear = 1 THEN NULL ELSE ISNULL(@MappedType, [MappedType]) END,
        [MappedSecondaryType] = CASE WHEN @MappedSecondaryType_Clear = 1 THEN NULL ELSE ISNULL(@MappedSecondaryType, [MappedSecondaryType]) END,
        [MappedNeedsReview] = ISNULL(@MappedNeedsReview, [MappedNeedsReview])
    WHERE
        [Code] = @Code

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwPropertyClassMaps] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwPropertyClassMaps]
                                    WHERE
                                        [Code] = @Code
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdatePropertyClassMap] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the PropertyClassMap table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdatePropertyClassMap]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdatePropertyClassMap];
GO
CREATE TRIGGER [indiana_tax].trgUpdatePropertyClassMap
ON [indiana_tax].[PropertyClassMap]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[PropertyClassMap]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[PropertyClassMap] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[Code] = I.[Code];
END;
GO

/* spUpdate Permissions for Property Class Maps */

GRANT EXECUTE ON [indiana_tax].[spUpdatePropertyClassMap] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Property Class Maps */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Property Class Maps
-- Item: spDeletePropertyClassMap
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR PropertyClassMap
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeletePropertyClassMap]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeletePropertyClassMap];
GO

CREATE PROCEDURE [indiana_tax].[spDeletePropertyClassMap]
    @Code char(3)
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[PropertyClassMap]
    WHERE
        [Code] = @Code


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [Code] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @Code AS [Code] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeletePropertyClassMap] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Property Class Maps */

GRANT EXECUTE ON [indiana_tax].[spDeletePropertyClassMap] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 3 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '84a21cfc-9cf7-4c07-a0fc-048c0bc42026' OR (EntityID = '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6' AND Name = 'Parcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '84a21cfc-9cf7-4c07-a0fc-048c0bc42026',
            '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6', -- Entity: Appeal Recommendation Decisions
            100025,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9723c871-312f-4377-88d5-202961ecb79b' OR (EntityID = '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6' AND Name = 'Property')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9723c871-312f-4377-88d5-202961ecb79b',
            '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6', -- Entity: Appeal Recommendation Decisions
            100026,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cad49813-d509-44b7-bdcc-b40c63dcf087' OR (EntityID = '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6' AND Name = 'DecidedByUser')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'cad49813-d509-44b7-bdcc-b40c63dcf087',
            '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6', -- Entity: Appeal Recommendation Decisions
            100027,
            'DecidedByUser',
            'Decided By User',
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
               SET DefaultInView = 1
               WHERE ID = 'DCE927E0-E710-4EA8-A8F1-5CF276B623A3'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'CEFCB067-0B66-436E-BB6E-8192ACC71FDF'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '20F18CD0-2009-45A8-AD18-6F41835A9DF4'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'BE1D386D-E040-402B-8F9C-0FE683047252'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '84A21CFC-9CF7-4C07-A0FC-048C0BC42026'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '9723C871-312F-4377-88D5-202961ECB79B'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '20F18CD0-2009-45A8-AD18-6F41835A9DF4'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '84A21CFC-9CF7-4C07-A0FC-048C0BC42026'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '9723C871-312F-4377-88D5-202961ECB79B'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '84A21CFC-9CF7-4C07-A0FC-048C0BC42026'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '9723C871-312F-4377-88D5-202961ECB79B'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = 'CEFCB067-0B66-436E-BB6E-8192ACC71FDF'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '20F18CD0-2009-45A8-AD18-6F41835A9DF4'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'ED3B6738-A2F9-45FF-BCD8-7E38FA8F3087'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'AC438F3A-896A-49BA-A5ED-3BCE722EEC0C'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = 'ED3B6738-A2F9-45FF-BCD8-7E38FA8F3087'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = 'AC438F3A-896A-49BA-A5ED-3BCE722EEC0C'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 10 fields */

-- UPDATE Entity Field Category Info Property Class Maps.Code 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = '2AEECD94-94DF-4C77-A76F-FD3C2A0FC6CB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Property Class Maps.Label 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '791B9F6C-394F-4B4A-9EBB-CC2940A6A475' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Property Class Maps.TypeGroup 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'ED3B6738-A2F9-45FF-BCD8-7E38FA8F3087' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Property Class Maps.Notes 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AC64E549-DD64-4E68-893F-379FED7B5265' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Property Class Maps.StatutoryGroup 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AC438F3A-896A-49BA-A5ED-3BCE722EEC0C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Property Class Maps.MappedType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'CoStar Mapping',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F87853C5-230D-431B-823D-AB3EE5E7DC45' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Property Class Maps.MappedSecondaryType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'CoStar Mapping',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '107F047A-3FE0-4407-B374-18E53AFAEC7C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Property Class Maps.MappedNeedsReview 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'CoStar Mapping',
   GeneratedFormSection = 'Category',
   DisplayName = 'Needs Review',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '24257098-9B90-4DE8-AA6B-4A7FC43B14FA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Property Class Maps.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3B6A09FD-88D6-4446-BA3D-BE08EBC99AB6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Property Class Maps.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CFA88732-3789-4CD5-BAF4-68063BEEFAC7' AND AutoUpdateCategory = 1;

/* Update FieldCategoryInfo setting for entity */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"CoStar Mapping":{"icon":"fa fa-link","description":"CoStar property type mappings for reference and display purposes only"}}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7' AND [Name] = 'FieldCategoryInfo';

/* Update FieldCategoryIcons setting (legacy) */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"CoStar Mapping":"fa fa-link"}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7' AND [Name] = 'FieldCategoryIcons';

/* Set categories for 15 fields */

-- UPDATE Entity Field Category Info Appeal Recommendation Decisions.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1660E656-A8A4-4097-94E3-6F2CDBCA29D5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Decisions.SubjectKind 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Subject',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DCE927E0-E710-4EA8-A8F1-5CF276B623A3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Decisions.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Subject',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1D33D2B9-4103-4033-91D6-8E76037A7DCF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Decisions.PropertyID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Subject',
   GeneratedFormSection = 'Category',
   DisplayName = 'Property',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DE8747B0-65A5-4AA8-A5A3-8E0A4094C988' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Decisions.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Subject',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CEFCB067-0B66-436E-BB6E-8192ACC71FDF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Decisions.Decision 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Recommendation Decision',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '20F18CD0-2009-45A8-AD18-6F41835A9DF4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Decisions.ReasonCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Recommendation Decision',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1B71583A-F3B0-4F32-9235-44DF0D1F8BA9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Decisions.RuleVerdictAtDecision 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Rule Context',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BE1D386D-E040-402B-8F9C-0FE683047252' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Decisions.RuleVersionAtDecision 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Rule Context',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3B057941-1F61-4553-9745-73946FC2EB35' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Decisions.DecidedByUserID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Decision Audit',
   GeneratedFormSection = 'Category',
   DisplayName = 'Decided By User',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '40CB27CC-6863-4AB6-A121-EEA1309F6BF8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Decisions.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A978D9F3-7BA4-464C-B9AD-7CC097C0BBF2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Decisions.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '60E20DC9-1C01-4927-AE78-3D9B2F20966C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Decisions.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Subject',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Display',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '84A21CFC-9CF7-4C07-A0FC-048C0BC42026' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Decisions.Property 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Subject',
   GeneratedFormSection = 'Category',
   DisplayName = 'Property Display',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9723C871-312F-4377-88D5-202961ECB79B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Recommendation Decisions.DecidedByUser 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Decision Audit',
   GeneratedFormSection = 'Category',
   DisplayName = 'Decided By User Display',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CAD49813-D509-44B7-BDCC-B40C63DCF087' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-gavel */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-gavel', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('39451b16-1150-41c1-a088-ff8d9ceda175', '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6', 'FieldCategoryInfo', '{"Appeal Subject":{"icon":"fa fa-file-alt","description":"Identifies the subject of the appeal recommendation (parcel or property) and assessment year"},"Recommendation Decision":{"icon":"fa fa-gavel","description":"The practitioner''s decision (Yes/No/Maybe) and reason code explaining any deviation from the automated rule"},"Rule Context":{"icon":"fa fa-check-circle","description":"Documents the automated rule''s verdict and methodology version at the time the decision was made"},"Decision Audit":{"icon":"fa fa-user-check","description":"Tracks which practitioner made the recommendation decision"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('29d31497-1e5f-4b3b-bb25-4642f9529e75', '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6', 'FieldCategoryIcons', '{"Appeal Subject":"fa fa-file-alt","Recommendation Decision":"fa fa-gavel","Rule Context":"fa fa-check-circle","Decision Audit":"fa fa-user-check","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6';

/* Generated Validation Functions for Appeal Recommendation Decisions */
-- CHECK constraint for Appeal Recommendation Decisions @ Table Level was newly set or modified since the last generation of the validation function, the code was regenerated and updating the GeneratedCode table with the new generated validation function
INSERT INTO [${flyway:defaultSchema}].[GeneratedCode] ([CategoryID], [GeneratedByModelID], [GeneratedAt], [Language], [Status], [Source], [Code], [Description], [Name], [LinkedEntityID], [LinkedRecordPrimaryKey])
                      VALUES ((SELECT [ID] FROM [${flyway:defaultSchema}].[vwGeneratedCodeCategories] WHERE [Name]='CodeGen: Validators'), '4FD92457-0BA8-486F-978A-E5947154F4F4', GETUTCDATE(), 'TypeScript', 'Approved', '([SubjectKind]=''Parcel'' AND [ParcelID] IS NOT NULL AND [PropertyID] IS NULL OR [SubjectKind]=''Property'' AND [PropertyID] IS NOT NULL AND [ParcelID] IS NULL)', 'public ValidateSubjectKindAndIDsAreConsistent(result: ValidationResult) {
	const isParcelSubject = this.SubjectKind === "Parcel";
	const isPropertySubject = this.SubjectKind === "Property";
	const hasParcelID = this.ParcelID != null;
	const hasPropertyID = this.PropertyID != null;

	const isValidParcelConfiguration = isParcelSubject && hasParcelID && !hasPropertyID;
	const isValidPropertyConfiguration = isPropertySubject && hasPropertyID && !hasParcelID;

	if (!isValidParcelConfiguration && !isValidPropertyConfiguration) {
		result.Errors.push(new ValidationErrorInfo(
			"SubjectKind",
			"When SubjectKind is ''Parcel'', ParcelID must be provided and PropertyID must be null. When SubjectKind is ''Property'', PropertyID must be provided and ParcelID must be null.",
			this.SubjectKind,
			ValidationErrorType.Failure
		));
	}
}', 'Each assessment decision must reference exactly one subject type: either a Parcel with a ParcelID (and no PropertyID), or a Property with a PropertyID (and no ParcelID). An assessment cannot be linked to both subjects simultaneously or to neither subject.', 'ValidateSubjectKindAndIDsAreConsistent', 'E0238F34-2837-EF11-86D4-6045BDEE16E6', '5BCE9EA8-22C3-4377-BBB3-3B896C983FC6');

