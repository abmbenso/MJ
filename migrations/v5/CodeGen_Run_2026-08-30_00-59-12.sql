/* SQL generated to create new entity Jurisdiction Deadline Anchors */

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
         'ef580202-9336-4f43-9924-7817ded64671',
         'Jurisdiction Deadline Anchors',
         NULL,
         'Per (county, township?, tax year, anchor event) the observed/published date that feeds a DeadlineBasis = ''RelativeDays'' deadline (or branches a ''CalendarRule''). The "rolling deadline" shape used by WA and IL. APPEND-ONLY BY YEAR: one row per key, never overwrite a prior year, so year-over-year history is just the older rows.',
         NULL,
         'JurisdictionDeadlineAnchor',
         'vwJurisdictionDeadlineAnchors',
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

/* SQL generated to add new entity Jurisdiction Deadline Anchors to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', 'ef580202-9336-4f43-9924-7817ded64671', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Jurisdiction Deadline Anchors for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('ef580202-9336-4f43-9924-7817ded64671', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Jurisdiction Deadline Anchors for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('ef580202-9336-4f43-9924-7817ded64671', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Jurisdiction Deadline Anchors for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('ef580202-9336-4f43-9924-7817ded64671', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity Appeal Stage Playbook Notes */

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
         'dbbc6997-213e-4838-b0a8-55da866f7019',
         'Appeal Stage Playbook Notes',
         NULL,
         'One tip / trap / deadline-nuance / strategy / local-practice item attached to an appeal stage. Replaces the single free-text AppealStage.Notes blob so each item is individually typed, cited, county-scopable and confidence-tagged. Design: Indiana_Tax_Expert/docs/proposals/appeal-playbook-structured.md.',
         NULL,
         'AppealStagePlaybookNote',
         'vwAppealStagePlaybookNotes',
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

/* SQL generated to add new entity Appeal Stage Playbook Notes to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', 'dbbc6997-213e-4838-b0a8-55da866f7019', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Stage Playbook Notes for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('dbbc6997-213e-4838-b0a8-55da866f7019', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Stage Playbook Notes for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('dbbc6997-213e-4838-b0a8-55da866f7019', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Appeal Stage Playbook Notes for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('dbbc6997-213e-4838-b0a8-55da866f7019', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealStagePlaybookNote */
ALTER TABLE [indiana_tax].[AppealStagePlaybookNote] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealStagePlaybookNote */
UPDATE [indiana_tax].[AppealStagePlaybookNote] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealStagePlaybookNote */
ALTER TABLE [indiana_tax].[AppealStagePlaybookNote] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AppealStagePlaybookNote */
ALTER TABLE [indiana_tax].[AppealStagePlaybookNote] ADD CONSTRAINT [DF_indiana_tax_AppealStagePlaybookNote___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealStagePlaybookNote */
ALTER TABLE [indiana_tax].[AppealStagePlaybookNote] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealStagePlaybookNote */
UPDATE [indiana_tax].[AppealStagePlaybookNote] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealStagePlaybookNote */
ALTER TABLE [indiana_tax].[AppealStagePlaybookNote] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AppealStagePlaybookNote */
ALTER TABLE [indiana_tax].[AppealStagePlaybookNote] ADD CONSTRAINT [DF_indiana_tax_AppealStagePlaybookNote___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.JurisdictionDeadlineAnchor */
ALTER TABLE [indiana_tax].[JurisdictionDeadlineAnchor] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.JurisdictionDeadlineAnchor */
UPDATE [indiana_tax].[JurisdictionDeadlineAnchor] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.JurisdictionDeadlineAnchor */
ALTER TABLE [indiana_tax].[JurisdictionDeadlineAnchor] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.JurisdictionDeadlineAnchor */
ALTER TABLE [indiana_tax].[JurisdictionDeadlineAnchor] ADD CONSTRAINT [DF_indiana_tax_JurisdictionDeadlineAnchor___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.JurisdictionDeadlineAnchor */
ALTER TABLE [indiana_tax].[JurisdictionDeadlineAnchor] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.JurisdictionDeadlineAnchor */
UPDATE [indiana_tax].[JurisdictionDeadlineAnchor] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.JurisdictionDeadlineAnchor */
ALTER TABLE [indiana_tax].[JurisdictionDeadlineAnchor] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.JurisdictionDeadlineAnchor */
ALTER TABLE [indiana_tax].[JurisdictionDeadlineAnchor] ADD CONSTRAINT [DF_indiana_tax_JurisdictionDeadlineAnchor___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 32 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '02782087-f282-47b5-93d9-d97d58a52a65' OR (EntityID = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND Name = 'DeadlineAnchorEvent')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '02782087-f282-47b5-93d9-d97d58a52a65',
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', -- Entity: Appeal Stages
            100029,
            'DeadlineAnchorEvent',
            'Deadline Anchor Event',
            'The real-world date that starts this stage''s clock: Form11MailDate, PersonalPropertyNoticeDate, AppealFilingDate (Form 130 filed), PTABOAOrderDate (PTABOA order given to the parties), IBTRFinalDeterminationDate, or TaxCourtDeterminationDate. NULL = no fixed statutory deadline runs to the taxpayer at this stage (the assessing official''s / IBTR''s own timeline governs).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b64ce085-3e26-4934-9cd2-3f897d22d9b2' OR (EntityID = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND Name = 'DeadlineBasis')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b64ce085-3e26-4934-9cd2-3f897d22d9b2',
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', -- Entity: Appeal Stages
            100030,
            'DeadlineBasis',
            'Deadline Basis',
            'How the deadline derives from DeadlineAnchorEvent: RelativeDays = anchor + DeadlineDays (45 / 90 / 180 ...); CalendarRule = the named rule in DeadlineCalendarRule; Discretionary = no hard deadline (e.g. Supreme Court review).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bfc7cb5a-0039-42d3-b946-b291c0603862' OR (EntityID = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND Name = 'DeadlineCalendarRule')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bfc7cb5a-0039-42d3-b946-b291c0603862',
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', -- Entity: Appeal Stages
            100031,
            'DeadlineCalendarRule',
            'Deadline Calendar Rule',
            'Stable token a rule engine switches on when DeadlineBasis = ''CalendarRule''. Stage 1 = ''IN-Form130-June15-split-May1'': if Form11MailDate < May 1 of the assessment year the Form 130 is due June 15 of that year, else June 15 of the year tax statements are mailed (the pay year). One rule per token; the token is documented, the logic lives in code.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bdb8a04a-3998-48b8-92f6-e119fc413655' OR (EntityID = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND Name = 'DeadlineHasAgencyLapseAlt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bdb8a04a-3998-48b8-92f6-e119fc413655',
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', -- Entity: Appeal Stages
            100032,
            'DeadlineHasAgencyLapseAlt',
            'Deadline Has Agency Lapse Alt',
            'TRUE where, in addition to the primary deadline, the statute lets the taxpayer act "any time after the agency''s own deadline lapses": Stage 3 (PTABOA misses its 180-day hearing window -> straight to IBTR) and Stage 6 (Tax Court petition may be filed once IBTR''s own decision deadline passes).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c964af23-b316-4f0c-9bd9-bd894d1a621a' OR (EntityID = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND Name = 'InformalMeetingRequirement')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c964af23-b316-4f0c-9bd9-bd894d1a621a',
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', -- Entity: Appeal Stages
            100033,
            'InformalMeetingRequirement',
            'Informal Meeting Requirement',
            'Whether this stage''s informal step is mandatory: Required / Optional / Recommended / NotOffered. Indiana Stage 2 (Preliminary Informal Meeting) = Required -- filing Form 130 obligates the assessing official to hold it. Other jurisdictions vary; this is tracked per state.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '16d15c67-f4cb-46f8-9312-2417ef9b7eff' OR (EntityID = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND Name = 'EvidenceRequiredAtFiling')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '16d15c67-f4cb-46f8-9312-2417ef9b7eff',
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', -- Entity: Appeal Stages
            100034,
            'EvidenceRequiredAtFiling',
            'Evidence Required At Filing',
            'TRUE only where the taxpayer must attach/submit substantive evidence AT filing to avoid rejection (e.g. AZ). Indiana Stage 1 = FALSE -- no evidence required at filing, but the exchange of available information IS required at the preliminary informal meeting (see the corresponding playbook note).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '77cbaf68-8558-4618-9292-a189a4722c69' OR (EntityID = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND Name = 'InformalDeadlineDescription')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '77cbaf68-8558-4618-9292-a189a4722c69',
            'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', -- Entity: Appeal Stages
            100035,
            'InformalDeadlineDescription',
            'Informal Deadline Description',
            'Free text for the informal step''s own deadline where one exists separately from DeadlineDays / DeadlineCalendarRule (MO, CO). Indiana = NULL: the preliminary informal meeting is auto-triggered by the Form 130 filing with no separate taxpayer date to hit.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '31ce7fec-f4aa-48a7-9091-2ca21fff894d' OR (EntityID = 'DBBC6997-213E-4838-B0A8-55DA866F7019' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '31ce7fec-f4aa-48a7-9091-2ca21fff894d',
            'DBBC6997-213E-4838-B0A8-55DA866F7019', -- Entity: Appeal Stage Playbook Notes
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c272db71-eba3-41f9-af86-e30ecb498039' OR (EntityID = 'DBBC6997-213E-4838-B0A8-55DA866F7019' AND Name = 'AppealStageID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c272db71-eba3-41f9-af86-e30ecb498039',
            'DBBC6997-213E-4838-B0A8-55DA866F7019', -- Entity: Appeal Stage Playbook Notes
            100002,
            'AppealStageID',
            'Appeal Stage ID',
            'The indiana_tax.AppealStage row this note belongs to.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '00a568f2-d6af-494f-84b6-a618ff1a058d' OR (EntityID = 'DBBC6997-213E-4838-B0A8-55DA866F7019' AND Name = 'NoteKind')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '00a568f2-d6af-494f-84b6-a618ff1a058d',
            'DBBC6997-213E-4838-B0A8-55DA866F7019', -- Entity: Appeal Stage Playbook Notes
            100003,
            'NoteKind',
            'Note Kind',
            'Tip (use it to your advantage), Trap (a way to lose or forfeit), DeadlineNuance (a subtlety in when/how a clock runs), Strategy (a lever worth pulling), or LocalPractice (how a specific county actually operates, vs. the statewide rule).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b7a0188c-6e2c-46fd-8203-c14557fc2ece' OR (EntityID = 'DBBC6997-213E-4838-B0A8-55DA866F7019' AND Name = 'Title')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b7a0188c-6e2c-46fd-8203-c14557fc2ece',
            'DBBC6997-213E-4838-B0A8-55DA866F7019', -- Entity: Appeal Stage Playbook Notes
            100004,
            'Title',
            'Title',
            'Short headline for the note.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'db6423dc-a316-428e-aa27-16fa22823a58' OR (EntityID = 'DBBC6997-213E-4838-B0A8-55DA866F7019' AND Name = 'Body')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'db6423dc-a316-428e-aa27-16fa22823a58',
            'DBBC6997-213E-4838-B0A8-55DA866F7019', -- Entity: Appeal Stage Playbook Notes
            100005,
            'Body',
            'Body',
            'The note itself.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '12a3c92b-58fe-4132-bbd8-ee998ee35eb2' OR (EntityID = 'DBBC6997-213E-4838-B0A8-55DA866F7019' AND Name = 'CountyNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '12a3c92b-58fe-4132-bbd8-ee998ee35eb2',
            'DBBC6997-213E-4838-B0A8-55DA866F7019', -- Entity: Appeal Stage Playbook Notes
            100006,
            'CountyNumber',
            'County Number',
            'NULL = statewide note. A county number (49 = Marion) = the note applies only to that county, layered over the statewide stage.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1715df34-e1a2-4898-af1a-b18b1aa6ef91' OR (EntityID = 'DBBC6997-213E-4838-B0A8-55DA866F7019' AND Name = 'StatuteSectionID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1715df34-e1a2-4898-af1a-b18b1aa6ef91',
            'DBBC6997-213E-4838-B0A8-55DA866F7019', -- Entity: Appeal Stage Playbook Notes
            100007,
            'StatuteSectionID',
            'Statute Section ID',
            'Link to the indiana_tax.StatuteSection this note rests on, when one exists in the table.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '538ab638-6e0f-43f1-86c1-c3e5fcbabfca' OR (EntityID = 'DBBC6997-213E-4838-B0A8-55DA866F7019' AND Name = 'CitationText')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '538ab638-6e0f-43f1-86c1-c3e5fcbabfca',
            'DBBC6997-213E-4838-B0A8-55DA866F7019', -- Entity: Appeal Stage Playbook Notes
            100008,
            'CitationText',
            'Citation Text',
            'Free-text citation for when there is no StatuteSection row (e.g. "State Form 53958 instructions", "IC 6-1.1-15-1.2(k)").',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4a3d8ffc-83c4-4ed0-aeea-682ede792890' OR (EntityID = 'DBBC6997-213E-4838-B0A8-55DA866F7019' AND Name = 'SourceDocumentID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4a3d8ffc-83c4-4ed0-aeea-682ede792890',
            'DBBC6997-213E-4838-B0A8-55DA866F7019', -- Entity: Appeal Stage Playbook Notes
            100009,
            'SourceDocumentID',
            'Source Document ID',
            'Optional supporting SourceDocument (a form, a memo, a decision).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f4a9ff54-979f-4e50-b29c-899e1725adad' OR (EntityID = 'DBBC6997-213E-4838-B0A8-55DA866F7019' AND Name = 'Confidence')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f4a9ff54-979f-4e50-b29c-899e1725adad',
            'DBBC6997-213E-4838-B0A8-55DA866F7019', -- Entity: Appeal Stage Playbook Notes
            100010,
            'Confidence',
            'Confidence',
            'Verified (grounded in a primary source) or NeedsVerification (an inference from observed data -- e.g. Marion PTABOA cadence read off loaded PTABOAAppeal rows -- not yet checked against a primary source). Per the project data-integrity rule, local-practice notes sourced from data start as NeedsVerification.',
            'nvarchar',
            40,
            0,
            0,
            0,
            'Verified',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'eac8cb22-3e11-440c-ae54-5068f90e6637' OR (EntityID = 'DBBC6997-213E-4838-B0A8-55DA866F7019' AND Name = 'SortOrder')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'eac8cb22-3e11-440c-ae54-5068f90e6637',
            'DBBC6997-213E-4838-B0A8-55DA866F7019', -- Entity: Appeal Stage Playbook Notes
            100011,
            'SortOrder',
            'Sort Order',
            'Display order within a stage.',
            'int',
            4,
            10,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a7c39060-041d-4430-80f5-8dfe49f1ab58' OR (EntityID = 'DBBC6997-213E-4838-B0A8-55DA866F7019' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a7c39060-041d-4430-80f5-8dfe49f1ab58',
            'DBBC6997-213E-4838-B0A8-55DA866F7019', -- Entity: Appeal Stage Playbook Notes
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e558cbb7-ec90-4b5a-b371-b1e8894c4c4e' OR (EntityID = 'DBBC6997-213E-4838-B0A8-55DA866F7019' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e558cbb7-ec90-4b5a-b371-b1e8894c4c4e',
            'DBBC6997-213E-4838-B0A8-55DA866F7019', -- Entity: Appeal Stage Playbook Notes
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'be5ba8bd-51fc-4d4a-9de8-e175a8163ba8' OR (EntityID = 'EF580202-9336-4F43-9924-7817DED64671' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'be5ba8bd-51fc-4d4a-9de8-e175a8163ba8',
            'EF580202-9336-4F43-9924-7817DED64671', -- Entity: Jurisdiction Deadline Anchors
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f845fc18-d89e-47f1-8d2f-a0a9cab002a7' OR (EntityID = 'EF580202-9336-4F43-9924-7817DED64671' AND Name = 'CountyNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f845fc18-d89e-47f1-8d2f-a0a9cab002a7',
            'EF580202-9336-4F43-9924-7817DED64671', -- Entity: Jurisdiction Deadline Anchors
            100002,
            'CountyNumber',
            'County Number',
            'The jurisdiction (Indiana county number).',
            'smallint',
            2,
            5,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '502a7a71-4f07-42e8-aa5d-d941b09069f2' OR (EntityID = 'EF580202-9336-4F43-9924-7817DED64671' AND Name = 'TownshipName')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '502a7a71-4f07-42e8-aa5d-d941b09069f2',
            'EF580202-9336-4F43-9924-7817DED64671', -- Entity: Jurisdiction Deadline Anchors
            100003,
            'TownshipName',
            'Township Name',
            'Set only when the anchor is township-level (Indiana has township assessors, and IL/WA-style rolling deadlines vary by township). NULL = county-level anchor.',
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
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '97749153-41db-497f-932d-472369cc8bb6' OR (EntityID = 'EF580202-9336-4F43-9924-7817DED64671' AND Name = 'TaxYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '97749153-41db-497f-932d-472369cc8bb6',
            'EF580202-9336-4F43-9924-7817DED64671', -- Entity: Jurisdiction Deadline Anchors
            100004,
            'TaxYear',
            'Tax Year',
            'The assessment / tax year this anchor applies to.',
            'smallint',
            2,
            5,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2068971a-1541-44c1-88ab-38cae4f580dd' OR (EntityID = 'EF580202-9336-4F43-9924-7817DED64671' AND Name = 'AnchorEvent')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2068971a-1541-44c1-88ab-38cae4f580dd',
            'EF580202-9336-4F43-9924-7817DED64671', -- Entity: Jurisdiction Deadline Anchors
            100005,
            'AnchorEvent',
            'Anchor Event',
            'Same vocabulary as AppealStage.DeadlineAnchorEvent (Form11MailDate, PTABOAOrderDate, ...).',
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
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b03b4e45-5e33-459b-a8d4-8c6b13fb4a9b' OR (EntityID = 'EF580202-9336-4F43-9924-7817DED64671' AND Name = 'AnchorDate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b03b4e45-5e33-459b-a8d4-8c6b13fb4a9b',
            'EF580202-9336-4F43-9924-7817DED64671', -- Entity: Jurisdiction Deadline Anchors
            100006,
            'AnchorDate',
            'Anchor Date',
            'The observed / published date. NULL while Status = ''Pending''.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '44c7bee2-f18c-45a6-9871-1b3fd01e41f4' OR (EntityID = 'EF580202-9336-4F43-9924-7817DED64671' AND Name = 'Status')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '44c7bee2-f18c-45a6-9871-1b3fd01e41f4',
            'EF580202-9336-4F43-9924-7817DED64671', -- Entity: Jurisdiction Deadline Anchors
            100007,
            'Status',
            'Status',
            'Confirmed (from a primary source -- set SourceDocumentID), Estimated (projected from prior years), Pending (not yet known), or NotApplicable.',
            'nvarchar',
            40,
            0,
            0,
            0,
            'Pending',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c13278c7-032c-4408-8b3a-78bed8f20db1' OR (EntityID = 'EF580202-9336-4F43-9924-7817DED64671' AND Name = 'DerivedDeadline')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c13278c7-032c-4408-8b3a-78bed8f20db1',
            'EF580202-9336-4F43-9924-7817DED64671', -- Entity: Jurisdiction Deadline Anchors
            100008,
            'DerivedDeadline',
            'Derived Deadline',
            'Convenience: AnchorDate resolved through the governing stage rule (anchor + offset, or the calendar-rule branch).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c6806f08-315d-4d0c-84a3-ec4ecf027763' OR (EntityID = 'EF580202-9336-4F43-9924-7817DED64671' AND Name = 'SourceDocumentID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c6806f08-315d-4d0c-84a3-ec4ecf027763',
            'EF580202-9336-4F43-9924-7817DED64671', -- Entity: Jurisdiction Deadline Anchors
            100009,
            'SourceDocumentID',
            'Source Document ID',
            'The SourceDocument the date was taken from (a Form 11, an assessor calendar).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b6994bd8-2ebc-4a22-b498-55161744925c' OR (EntityID = 'EF580202-9336-4F43-9924-7817DED64671' AND Name = 'Notes')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b6994bd8-2ebc-4a22-b498-55161744925c',
            'EF580202-9336-4F43-9924-7817DED64671', -- Entity: Jurisdiction Deadline Anchors
            100010,
            'Notes',
            'Notes',
            'Free-text context.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bb062bf0-1080-4bd1-81e0-1d3c9983f147' OR (EntityID = 'EF580202-9336-4F43-9924-7817DED64671' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bb062bf0-1080-4bd1-81e0-1d3c9983f147',
            'EF580202-9336-4F43-9924-7817DED64671', -- Entity: Jurisdiction Deadline Anchors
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b6410daa-22cc-4946-9346-2c761d026202' OR (EntityID = 'EF580202-9336-4F43-9924-7817DED64671' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b6410daa-22cc-4946-9346-2c761d026202',
            'EF580202-9336-4F43-9924-7817DED64671', -- Entity: Jurisdiction Deadline Anchors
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

/* SQL text to insert entity field value with ID 79469c0e-f456-4958-8a1f-cae8e25767b4 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('79469c0e-f456-4958-8a1f-cae8e25767b4', '44C7BEE2-F18C-45A6-9871-1B3FD01E41F4', 1, 'Confirmed', 'Confirmed', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 05d87071-a6af-4b6e-ba83-01a46e3329ea */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('05d87071-a6af-4b6e-ba83-01a46e3329ea', '44C7BEE2-F18C-45A6-9871-1B3FD01E41F4', 2, 'Estimated', 'Estimated', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID fb52b940-9070-4422-b4fd-c482c1bc7f31 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('fb52b940-9070-4422-b4fd-c482c1bc7f31', '44C7BEE2-F18C-45A6-9871-1B3FD01E41F4', 3, 'NotApplicable', 'NotApplicable', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID ed5fbc41-3b82-4c60-8427-48a422d33f3e */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('ed5fbc41-3b82-4c60-8427-48a422d33f3e', '44C7BEE2-F18C-45A6-9871-1B3FD01E41F4', 4, 'Pending', 'Pending', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 44C7BEE2-F18C-45A6-9871-1B3FD01E41F4 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='44C7BEE2-F18C-45A6-9871-1B3FD01E41F4';

/* SQL text to insert entity field value with ID 92cce6a2-6c25-4f14-b99e-78a4f46b73af */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('92cce6a2-6c25-4f14-b99e-78a4f46b73af', '02782087-F282-47B5-93D9-D97D58A52A65', 1, 'AppealFilingDate', 'AppealFilingDate', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID f77c5d3a-444e-4220-a33d-66331bf8460d */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('f77c5d3a-444e-4220-a33d-66331bf8460d', '02782087-F282-47B5-93D9-D97D58A52A65', 2, 'Form11MailDate', 'Form11MailDate', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 4b5a6903-9a1a-4062-a2ab-5650defd0540 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('4b5a6903-9a1a-4062-a2ab-5650defd0540', '02782087-F282-47B5-93D9-D97D58A52A65', 3, 'IBTRFinalDeterminationDate', 'IBTRFinalDeterminationDate', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 7a999126-7d35-411f-ad9e-d532cc06948f */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('7a999126-7d35-411f-ad9e-d532cc06948f', '02782087-F282-47B5-93D9-D97D58A52A65', 4, 'PTABOAOrderDate', 'PTABOAOrderDate', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 96a20d0d-d24a-4888-9d91-37b20a29551a */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('96a20d0d-d24a-4888-9d91-37b20a29551a', '02782087-F282-47B5-93D9-D97D58A52A65', 5, 'PersonalPropertyNoticeDate', 'PersonalPropertyNoticeDate', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 566afba9-96b2-4d93-839e-ee105522fc87 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('566afba9-96b2-4d93-839e-ee105522fc87', '02782087-F282-47B5-93D9-D97D58A52A65', 6, 'TaxCourtDeterminationDate', 'TaxCourtDeterminationDate', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 02782087-F282-47B5-93D9-D97D58A52A65 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='02782087-F282-47B5-93D9-D97D58A52A65';

/* SQL text to insert entity field value with ID 8318229e-46b1-430c-b1d7-a2bae9e08264 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('8318229e-46b1-430c-b1d7-a2bae9e08264', 'B64CE085-3E26-4934-9CD2-3F897D22D9B2', 1, 'CalendarRule', 'CalendarRule', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID b727acce-1954-45a9-9031-1f40670bb672 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('b727acce-1954-45a9-9031-1f40670bb672', 'B64CE085-3E26-4934-9CD2-3F897D22D9B2', 2, 'Discretionary', 'Discretionary', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID e7ecf296-747d-40b3-8d81-a05fc1f6d385 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('e7ecf296-747d-40b3-8d81-a05fc1f6d385', 'B64CE085-3E26-4934-9CD2-3F897D22D9B2', 3, 'RelativeDays', 'RelativeDays', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID B64CE085-3E26-4934-9CD2-3F897D22D9B2 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='B64CE085-3E26-4934-9CD2-3F897D22D9B2';

/* SQL text to insert entity field value with ID 405e7bbb-81a7-4dab-8ed5-52f46312005c */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('405e7bbb-81a7-4dab-8ed5-52f46312005c', 'C964AF23-B316-4F0C-9BD9-BD894D1A621A', 1, 'NotOffered', 'NotOffered', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 8393381f-1317-4bd2-af03-e1d20dc524a5 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('8393381f-1317-4bd2-af03-e1d20dc524a5', 'C964AF23-B316-4F0C-9BD9-BD894D1A621A', 2, 'Optional', 'Optional', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID f6066d56-da60-4ae5-b583-a5e5ad318442 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('f6066d56-da60-4ae5-b583-a5e5ad318442', 'C964AF23-B316-4F0C-9BD9-BD894D1A621A', 3, 'Recommended', 'Recommended', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 879e03bf-8be0-467e-a1ed-3ff0a1252b1a */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('879e03bf-8be0-467e-a1ed-3ff0a1252b1a', 'C964AF23-B316-4F0C-9BD9-BD894D1A621A', 4, 'Required', 'Required', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID C964AF23-B316-4F0C-9BD9-BD894D1A621A */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='C964AF23-B316-4F0C-9BD9-BD894D1A621A';

/* SQL text to insert entity field value with ID d4a8a27f-cf8d-4f90-be9c-de856b99ea40 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('d4a8a27f-cf8d-4f90-be9c-de856b99ea40', '00A568F2-D6AF-494F-84B6-A618FF1A058D', 1, 'DeadlineNuance', 'DeadlineNuance', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 59af1502-a6ef-4abe-aa27-050796e393f3 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('59af1502-a6ef-4abe-aa27-050796e393f3', '00A568F2-D6AF-494F-84B6-A618FF1A058D', 2, 'LocalPractice', 'LocalPractice', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 82b6676d-7824-4f72-8c2e-41d4f7e4b9db */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('82b6676d-7824-4f72-8c2e-41d4f7e4b9db', '00A568F2-D6AF-494F-84B6-A618FF1A058D', 3, 'Strategy', 'Strategy', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID d2e9d102-8193-4a78-9019-e35b5d37308d */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('d2e9d102-8193-4a78-9019-e35b5d37308d', '00A568F2-D6AF-494F-84B6-A618FF1A058D', 4, 'Tip', 'Tip', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 2ae5ac6f-0013-486f-807c-7cda4084376c */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('2ae5ac6f-0013-486f-807c-7cda4084376c', '00A568F2-D6AF-494F-84B6-A618FF1A058D', 5, 'Trap', 'Trap', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 00A568F2-D6AF-494F-84B6-A618FF1A058D */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='00A568F2-D6AF-494F-84B6-A618FF1A058D';

/* SQL text to insert entity field value with ID a2d400be-b853-49a1-b89d-364078f7e72e */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('a2d400be-b853-49a1-b89d-364078f7e72e', 'F4A9FF54-979F-4E50-B29C-899E1725ADAD', 1, 'NeedsVerification', 'NeedsVerification', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 1503f579-3e42-45b3-87f3-e3846aaf3b0c */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('1503f579-3e42-45b3-87f3-e3846aaf3b0c', 'F4A9FF54-979F-4E50-B29C-899E1725ADAD', 2, 'Verified', 'Verified', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID F4A9FF54-979F-4E50-B29C-899E1725ADAD */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='F4A9FF54-979F-4E50-B29C-899E1725ADAD';


/* Create Entity Relationship: Source Documents -> Appeal Stage Playbook Notes (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '4bd990c2-c43f-40c6-ba96-e5c749d285bc'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('4bd990c2-c43f-40c6-ba96-e5c749d285bc', '30AF9254-9D7A-442A-A064-0B4448E21AB1', 'DBBC6997-213E-4838-B0A8-55DA866F7019', 'SourceDocumentID', 'One To Many', 1, 1, 13, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Source Documents -> Jurisdiction Deadline Anchors (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '21248bbf-0b1f-4278-87d7-7b4781ac6edd'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('21248bbf-0b1f-4278-87d7-7b4781ac6edd', '30AF9254-9D7A-442A-A064-0B4448E21AB1', 'EF580202-9336-4F43-9924-7817DED64671', 'SourceDocumentID', 'One To Many', 1, 1, 14, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Appeal Stages -> Appeal Stage Playbook Notes (One To Many via AppealStageID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'dffa188c-0a6e-493a-a9a8-566631107656'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('dffa188c-0a6e-493a-a9a8-566631107656', 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987', 'DBBC6997-213E-4838-B0A8-55DA866F7019', 'AppealStageID', 'One To Many', 1, 1, 4, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Statute Sections -> Appeal Stage Playbook Notes (One To Many via StatuteSectionID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'd79156c9-58db-4a66-8d8b-836e3eed36bc'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('d79156c9-58db-4a66-8d8b-836e3eed36bc', '1E9FCF5E-8390-4914-BCA8-4B5985C57B74', 'DBBC6997-213E-4838-B0A8-55DA866F7019', 'StatuteSectionID', 'One To Many', 1, 1, 2, GETUTCDATE(), GETUTCDATE())
   END;

/* Index for Foreign Keys for AppealStagePlaybookNote */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Stage Playbook Notes
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key AppealStageID in table AppealStagePlaybookNote
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealStagePlaybookNote_AppealStageID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealStagePlaybookNote]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealStagePlaybookNote_AppealStageID ON [indiana_tax].[AppealStagePlaybookNote] ([AppealStageID]);

-- Index for foreign key StatuteSectionID in table AppealStagePlaybookNote
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealStagePlaybookNote_StatuteSectionID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealStagePlaybookNote]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealStagePlaybookNote_StatuteSectionID ON [indiana_tax].[AppealStagePlaybookNote] ([StatuteSectionID]);

-- Index for foreign key SourceDocumentID in table AppealStagePlaybookNote
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_AppealStagePlaybookNote_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[AppealStagePlaybookNote]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_AppealStagePlaybookNote_SourceDocumentID ON [indiana_tax].[AppealStagePlaybookNote] ([SourceDocumentID]);

/* SQL text to update entity field related entity name field map for entity field ID C272DB71-EBA3-41F9-AF86-E30ECB498039 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='C272DB71-EBA3-41F9-AF86-E30ECB498039', @RelatedEntityNameFieldMap='AppealStage';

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
    @Notes nvarchar(MAX) = NULL,
    @DeadlineAnchorEvent_Clear bit = 0,
    @DeadlineAnchorEvent nvarchar(40) = NULL,
    @DeadlineBasis_Clear bit = 0,
    @DeadlineBasis nvarchar(20) = NULL,
    @DeadlineCalendarRule_Clear bit = 0,
    @DeadlineCalendarRule nvarchar(60) = NULL,
    @DeadlineHasAgencyLapseAlt bit = NULL,
    @InformalMeetingRequirement_Clear bit = 0,
    @InformalMeetingRequirement nvarchar(20) = NULL,
    @EvidenceRequiredAtFiling_Clear bit = 0,
    @EvidenceRequiredAtFiling bit = NULL,
    @InformalDeadlineDescription_Clear bit = 0,
    @InformalDeadlineDescription nvarchar(300) = NULL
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
                [Notes],
                [DeadlineAnchorEvent],
                [DeadlineBasis],
                [DeadlineCalendarRule],
                [DeadlineHasAgencyLapseAlt],
                [InformalMeetingRequirement],
                [EvidenceRequiredAtFiling],
                [InformalDeadlineDescription]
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
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END,
                CASE WHEN @DeadlineAnchorEvent_Clear = 1 THEN NULL ELSE ISNULL(@DeadlineAnchorEvent, NULL) END,
                CASE WHEN @DeadlineBasis_Clear = 1 THEN NULL ELSE ISNULL(@DeadlineBasis, NULL) END,
                CASE WHEN @DeadlineCalendarRule_Clear = 1 THEN NULL ELSE ISNULL(@DeadlineCalendarRule, NULL) END,
                ISNULL(@DeadlineHasAgencyLapseAlt, 0),
                CASE WHEN @InformalMeetingRequirement_Clear = 1 THEN NULL ELSE ISNULL(@InformalMeetingRequirement, NULL) END,
                CASE WHEN @EvidenceRequiredAtFiling_Clear = 1 THEN NULL ELSE ISNULL(@EvidenceRequiredAtFiling, NULL) END,
                CASE WHEN @InformalDeadlineDescription_Clear = 1 THEN NULL ELSE ISNULL(@InformalDeadlineDescription, NULL) END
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
                [Notes],
                [DeadlineAnchorEvent],
                [DeadlineBasis],
                [DeadlineCalendarRule],
                [DeadlineHasAgencyLapseAlt],
                [InformalMeetingRequirement],
                [EvidenceRequiredAtFiling],
                [InformalDeadlineDescription]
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
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END,
                CASE WHEN @DeadlineAnchorEvent_Clear = 1 THEN NULL ELSE ISNULL(@DeadlineAnchorEvent, NULL) END,
                CASE WHEN @DeadlineBasis_Clear = 1 THEN NULL ELSE ISNULL(@DeadlineBasis, NULL) END,
                CASE WHEN @DeadlineCalendarRule_Clear = 1 THEN NULL ELSE ISNULL(@DeadlineCalendarRule, NULL) END,
                ISNULL(@DeadlineHasAgencyLapseAlt, 0),
                CASE WHEN @InformalMeetingRequirement_Clear = 1 THEN NULL ELSE ISNULL(@InformalMeetingRequirement, NULL) END,
                CASE WHEN @EvidenceRequiredAtFiling_Clear = 1 THEN NULL ELSE ISNULL(@EvidenceRequiredAtFiling, NULL) END,
                CASE WHEN @InformalDeadlineDescription_Clear = 1 THEN NULL ELSE ISNULL(@InformalDeadlineDescription, NULL) END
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
    @Notes nvarchar(MAX) = NULL,
    @DeadlineAnchorEvent_Clear bit = 0,
    @DeadlineAnchorEvent nvarchar(40) = NULL,
    @DeadlineBasis_Clear bit = 0,
    @DeadlineBasis nvarchar(20) = NULL,
    @DeadlineCalendarRule_Clear bit = 0,
    @DeadlineCalendarRule nvarchar(60) = NULL,
    @DeadlineHasAgencyLapseAlt bit = NULL,
    @InformalMeetingRequirement_Clear bit = 0,
    @InformalMeetingRequirement nvarchar(20) = NULL,
    @EvidenceRequiredAtFiling_Clear bit = 0,
    @EvidenceRequiredAtFiling bit = NULL,
    @InformalDeadlineDescription_Clear bit = 0,
    @InformalDeadlineDescription nvarchar(300) = NULL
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
        [Notes] = CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, [Notes]) END,
        [DeadlineAnchorEvent] = CASE WHEN @DeadlineAnchorEvent_Clear = 1 THEN NULL ELSE ISNULL(@DeadlineAnchorEvent, [DeadlineAnchorEvent]) END,
        [DeadlineBasis] = CASE WHEN @DeadlineBasis_Clear = 1 THEN NULL ELSE ISNULL(@DeadlineBasis, [DeadlineBasis]) END,
        [DeadlineCalendarRule] = CASE WHEN @DeadlineCalendarRule_Clear = 1 THEN NULL ELSE ISNULL(@DeadlineCalendarRule, [DeadlineCalendarRule]) END,
        [DeadlineHasAgencyLapseAlt] = ISNULL(@DeadlineHasAgencyLapseAlt, [DeadlineHasAgencyLapseAlt]),
        [InformalMeetingRequirement] = CASE WHEN @InformalMeetingRequirement_Clear = 1 THEN NULL ELSE ISNULL(@InformalMeetingRequirement, [InformalMeetingRequirement]) END,
        [EvidenceRequiredAtFiling] = CASE WHEN @EvidenceRequiredAtFiling_Clear = 1 THEN NULL ELSE ISNULL(@EvidenceRequiredAtFiling, [EvidenceRequiredAtFiling]) END,
        [InformalDeadlineDescription] = CASE WHEN @InformalDeadlineDescription_Clear = 1 THEN NULL ELSE ISNULL(@InformalDeadlineDescription, [InformalDeadlineDescription]) END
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

/* Base View SQL for Appeal Stage Playbook Notes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Stage Playbook Notes
-- Item: vwAppealStagePlaybookNotes
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Appeal Stage Playbook Notes
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  AppealStagePlaybookNote
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwAppealStagePlaybookNotes]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwAppealStagePlaybookNotes];
GO

CREATE VIEW [indiana_tax].[vwAppealStagePlaybookNotes]
AS
SELECT
    a.*,
    indianataxAppealStage_AppealStageID.[StageName] AS [AppealStage]
FROM
    [indiana_tax].[AppealStagePlaybookNote] AS a
INNER JOIN
    [indiana_tax].[AppealStage] AS indianataxAppealStage_AppealStageID
  ON
    [a].[AppealStageID] = indianataxAppealStage_AppealStageID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwAppealStagePlaybookNotes] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Appeal Stage Playbook Notes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Stage Playbook Notes
-- Item: Permissions for vwAppealStagePlaybookNotes
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwAppealStagePlaybookNotes] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Appeal Stage Playbook Notes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Stage Playbook Notes
-- Item: spCreateAppealStagePlaybookNote
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR AppealStagePlaybookNote
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateAppealStagePlaybookNote]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateAppealStagePlaybookNote];
GO

CREATE PROCEDURE [indiana_tax].[spCreateAppealStagePlaybookNote]
    @ID uniqueidentifier = NULL,
    @AppealStageID uniqueidentifier,
    @NoteKind nvarchar(20),
    @Title nvarchar(200),
    @Body nvarchar(MAX),
    @CountyNumber_Clear bit = 0,
    @CountyNumber smallint = NULL,
    @StatuteSectionID_Clear bit = 0,
    @StatuteSectionID uniqueidentifier = NULL,
    @CitationText_Clear bit = 0,
    @CitationText nvarchar(100) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @Confidence nvarchar(20) = NULL,
    @SortOrder int = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[AppealStagePlaybookNote]
            (
                [ID],
                [AppealStageID],
                [NoteKind],
                [Title],
                [Body],
                [CountyNumber],
                [StatuteSectionID],
                [CitationText],
                [SourceDocumentID],
                [Confidence],
                [SortOrder]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @AppealStageID,
                @NoteKind,
                @Title,
                @Body,
                CASE WHEN @CountyNumber_Clear = 1 THEN NULL ELSE ISNULL(@CountyNumber, NULL) END,
                CASE WHEN @StatuteSectionID_Clear = 1 THEN NULL ELSE ISNULL(@StatuteSectionID, NULL) END,
                CASE WHEN @CitationText_Clear = 1 THEN NULL ELSE ISNULL(@CitationText, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                ISNULL(@Confidence, 'Verified'),
                ISNULL(@SortOrder, 0)
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[AppealStagePlaybookNote]
            (
                [AppealStageID],
                [NoteKind],
                [Title],
                [Body],
                [CountyNumber],
                [StatuteSectionID],
                [CitationText],
                [SourceDocumentID],
                [Confidence],
                [SortOrder]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @AppealStageID,
                @NoteKind,
                @Title,
                @Body,
                CASE WHEN @CountyNumber_Clear = 1 THEN NULL ELSE ISNULL(@CountyNumber, NULL) END,
                CASE WHEN @StatuteSectionID_Clear = 1 THEN NULL ELSE ISNULL(@StatuteSectionID, NULL) END,
                CASE WHEN @CitationText_Clear = 1 THEN NULL ELSE ISNULL(@CitationText, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                ISNULL(@Confidence, 'Verified'),
                ISNULL(@SortOrder, 0)
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwAppealStagePlaybookNotes] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateAppealStagePlaybookNote] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Appeal Stage Playbook Notes */

GRANT EXECUTE ON [indiana_tax].[spCreateAppealStagePlaybookNote] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Appeal Stage Playbook Notes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Stage Playbook Notes
-- Item: spUpdateAppealStagePlaybookNote
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR AppealStagePlaybookNote
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateAppealStagePlaybookNote]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateAppealStagePlaybookNote];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateAppealStagePlaybookNote]
    @ID uniqueidentifier,
    @AppealStageID uniqueidentifier = NULL,
    @NoteKind nvarchar(20) = NULL,
    @Title nvarchar(200) = NULL,
    @Body nvarchar(MAX) = NULL,
    @CountyNumber_Clear bit = 0,
    @CountyNumber smallint = NULL,
    @StatuteSectionID_Clear bit = 0,
    @StatuteSectionID uniqueidentifier = NULL,
    @CitationText_Clear bit = 0,
    @CitationText nvarchar(100) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @Confidence nvarchar(20) = NULL,
    @SortOrder int = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealStagePlaybookNote]
    SET
        [AppealStageID] = ISNULL(@AppealStageID, [AppealStageID]),
        [NoteKind] = ISNULL(@NoteKind, [NoteKind]),
        [Title] = ISNULL(@Title, [Title]),
        [Body] = ISNULL(@Body, [Body]),
        [CountyNumber] = CASE WHEN @CountyNumber_Clear = 1 THEN NULL ELSE ISNULL(@CountyNumber, [CountyNumber]) END,
        [StatuteSectionID] = CASE WHEN @StatuteSectionID_Clear = 1 THEN NULL ELSE ISNULL(@StatuteSectionID, [StatuteSectionID]) END,
        [CitationText] = CASE WHEN @CitationText_Clear = 1 THEN NULL ELSE ISNULL(@CitationText, [CitationText]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END,
        [Confidence] = ISNULL(@Confidence, [Confidence]),
        [SortOrder] = ISNULL(@SortOrder, [SortOrder])
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwAppealStagePlaybookNotes] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwAppealStagePlaybookNotes]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealStagePlaybookNote] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the AppealStagePlaybookNote table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateAppealStagePlaybookNote]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateAppealStagePlaybookNote];
GO
CREATE TRIGGER [indiana_tax].trgUpdateAppealStagePlaybookNote
ON [indiana_tax].[AppealStagePlaybookNote]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealStagePlaybookNote]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[AppealStagePlaybookNote] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Appeal Stage Playbook Notes */

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealStagePlaybookNote] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Appeal Stage Playbook Notes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Stage Playbook Notes
-- Item: spDeleteAppealStagePlaybookNote
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR AppealStagePlaybookNote
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteAppealStagePlaybookNote]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteAppealStagePlaybookNote];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteAppealStagePlaybookNote]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[AppealStagePlaybookNote]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteAppealStagePlaybookNote] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Appeal Stage Playbook Notes */

GRANT EXECUTE ON [indiana_tax].[spDeleteAppealStagePlaybookNote] TO [cdp_Developer], [cdp_Integration];

/* Index for Foreign Keys for JurisdictionDeadlineAnchor */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Jurisdiction Deadline Anchors
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key SourceDocumentID in table JurisdictionDeadlineAnchor
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_JurisdictionDeadlineAnchor_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[JurisdictionDeadlineAnchor]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_JurisdictionDeadlineAnchor_SourceDocumentID ON [indiana_tax].[JurisdictionDeadlineAnchor] ([SourceDocumentID]);

/* Base View SQL for Jurisdiction Deadline Anchors */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Jurisdiction Deadline Anchors
-- Item: vwJurisdictionDeadlineAnchors
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Jurisdiction Deadline Anchors
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  JurisdictionDeadlineAnchor
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwJurisdictionDeadlineAnchors]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwJurisdictionDeadlineAnchors];
GO

CREATE VIEW [indiana_tax].[vwJurisdictionDeadlineAnchors]
AS
SELECT
    j.*
FROM
    [indiana_tax].[JurisdictionDeadlineAnchor] AS j
GO
GRANT SELECT ON [indiana_tax].[vwJurisdictionDeadlineAnchors] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Jurisdiction Deadline Anchors */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Jurisdiction Deadline Anchors
-- Item: Permissions for vwJurisdictionDeadlineAnchors
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwJurisdictionDeadlineAnchors] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Jurisdiction Deadline Anchors */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Jurisdiction Deadline Anchors
-- Item: spCreateJurisdictionDeadlineAnchor
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR JurisdictionDeadlineAnchor
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateJurisdictionDeadlineAnchor]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateJurisdictionDeadlineAnchor];
GO

CREATE PROCEDURE [indiana_tax].[spCreateJurisdictionDeadlineAnchor]
    @ID uniqueidentifier = NULL,
    @CountyNumber smallint,
    @TownshipName_Clear bit = 0,
    @TownshipName nvarchar(60) = NULL,
    @TaxYear smallint,
    @AnchorEvent nvarchar(40),
    @AnchorDate_Clear bit = 0,
    @AnchorDate date = NULL,
    @Status nvarchar(20) = NULL,
    @DerivedDeadline_Clear bit = 0,
    @DerivedDeadline date = NULL,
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
        INSERT INTO [indiana_tax].[JurisdictionDeadlineAnchor]
            (
                [ID],
                [CountyNumber],
                [TownshipName],
                [TaxYear],
                [AnchorEvent],
                [AnchorDate],
                [Status],
                [DerivedDeadline],
                [SourceDocumentID],
                [Notes]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @CountyNumber,
                CASE WHEN @TownshipName_Clear = 1 THEN NULL ELSE ISNULL(@TownshipName, NULL) END,
                @TaxYear,
                @AnchorEvent,
                CASE WHEN @AnchorDate_Clear = 1 THEN NULL ELSE ISNULL(@AnchorDate, NULL) END,
                ISNULL(@Status, 'Pending'),
                CASE WHEN @DerivedDeadline_Clear = 1 THEN NULL ELSE ISNULL(@DerivedDeadline, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[JurisdictionDeadlineAnchor]
            (
                [CountyNumber],
                [TownshipName],
                [TaxYear],
                [AnchorEvent],
                [AnchorDate],
                [Status],
                [DerivedDeadline],
                [SourceDocumentID],
                [Notes]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @CountyNumber,
                CASE WHEN @TownshipName_Clear = 1 THEN NULL ELSE ISNULL(@TownshipName, NULL) END,
                @TaxYear,
                @AnchorEvent,
                CASE WHEN @AnchorDate_Clear = 1 THEN NULL ELSE ISNULL(@AnchorDate, NULL) END,
                ISNULL(@Status, 'Pending'),
                CASE WHEN @DerivedDeadline_Clear = 1 THEN NULL ELSE ISNULL(@DerivedDeadline, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwJurisdictionDeadlineAnchors] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateJurisdictionDeadlineAnchor] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Jurisdiction Deadline Anchors */

GRANT EXECUTE ON [indiana_tax].[spCreateJurisdictionDeadlineAnchor] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Jurisdiction Deadline Anchors */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Jurisdiction Deadline Anchors
-- Item: spUpdateJurisdictionDeadlineAnchor
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR JurisdictionDeadlineAnchor
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateJurisdictionDeadlineAnchor]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateJurisdictionDeadlineAnchor];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateJurisdictionDeadlineAnchor]
    @ID uniqueidentifier,
    @CountyNumber smallint = NULL,
    @TownshipName_Clear bit = 0,
    @TownshipName nvarchar(60) = NULL,
    @TaxYear smallint = NULL,
    @AnchorEvent nvarchar(40) = NULL,
    @AnchorDate_Clear bit = 0,
    @AnchorDate date = NULL,
    @Status nvarchar(20) = NULL,
    @DerivedDeadline_Clear bit = 0,
    @DerivedDeadline date = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @Notes_Clear bit = 0,
    @Notes nvarchar(MAX) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[JurisdictionDeadlineAnchor]
    SET
        [CountyNumber] = ISNULL(@CountyNumber, [CountyNumber]),
        [TownshipName] = CASE WHEN @TownshipName_Clear = 1 THEN NULL ELSE ISNULL(@TownshipName, [TownshipName]) END,
        [TaxYear] = ISNULL(@TaxYear, [TaxYear]),
        [AnchorEvent] = ISNULL(@AnchorEvent, [AnchorEvent]),
        [AnchorDate] = CASE WHEN @AnchorDate_Clear = 1 THEN NULL ELSE ISNULL(@AnchorDate, [AnchorDate]) END,
        [Status] = ISNULL(@Status, [Status]),
        [DerivedDeadline] = CASE WHEN @DerivedDeadline_Clear = 1 THEN NULL ELSE ISNULL(@DerivedDeadline, [DerivedDeadline]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END,
        [Notes] = CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, [Notes]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwJurisdictionDeadlineAnchors] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwJurisdictionDeadlineAnchors]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateJurisdictionDeadlineAnchor] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the JurisdictionDeadlineAnchor table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateJurisdictionDeadlineAnchor]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateJurisdictionDeadlineAnchor];
GO
CREATE TRIGGER [indiana_tax].trgUpdateJurisdictionDeadlineAnchor
ON [indiana_tax].[JurisdictionDeadlineAnchor]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[JurisdictionDeadlineAnchor]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[JurisdictionDeadlineAnchor] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Jurisdiction Deadline Anchors */

GRANT EXECUTE ON [indiana_tax].[spUpdateJurisdictionDeadlineAnchor] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Jurisdiction Deadline Anchors */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Jurisdiction Deadline Anchors
-- Item: spDeleteJurisdictionDeadlineAnchor
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR JurisdictionDeadlineAnchor
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteJurisdictionDeadlineAnchor]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteJurisdictionDeadlineAnchor];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteJurisdictionDeadlineAnchor]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[JurisdictionDeadlineAnchor]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteJurisdictionDeadlineAnchor] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Jurisdiction Deadline Anchors */

GRANT EXECUTE ON [indiana_tax].[spDeleteJurisdictionDeadlineAnchor] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 1 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '84cccd18-45c8-4086-91a8-5d1b646a1bf9' OR (EntityID = 'DBBC6997-213E-4838-B0A8-55DA866F7019' AND Name = 'AppealStage')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '84cccd18-45c8-4086-91a8-5d1b646a1bf9',
            'DBBC6997-213E-4838-B0A8-55DA866F7019', -- Entity: Appeal Stage Playbook Notes
            100027,
            'AppealStage',
            'Appeal Stage',
            NULL,
            'nvarchar',
            400,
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
               WHERE ID = 'B7A0188C-6E2C-46FD-8203-C14557FC2ECE'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '00A568F2-D6AF-494F-84B6-A618FF1A058D'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'B7A0188C-6E2C-46FD-8203-C14557FC2ECE'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '12A3C92B-58FE-4132-BBD8-EE998EE35EB2'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'F4A9FF54-979F-4E50-B29C-899E1725ADAD'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '00A568F2-D6AF-494F-84B6-A618FF1A058D'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'B7A0188C-6E2C-46FD-8203-C14557FC2ECE'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '538AB638-6E0F-43F1-86C1-C3E5FCBABFCA'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '00A568F2-D6AF-494F-84B6-A618FF1A058D'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = '502A7A71-4F07-42E8-AA5D-D941B09069F2'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'F845FC18-D89E-47F1-8D2F-A0A9CAB002A7'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '502A7A71-4F07-42E8-AA5D-D941B09069F2'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '97749153-41DB-497F-932D-472369CC8BB6'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '2068971A-1541-44C1-88AB-38CAE4F580DD'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'B03B4E45-5E33-459B-A8D4-8C6B13FB4A9B'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '44C7BEE2-F18C-45A6-9871-1B3FD01E41F4'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'C13278C7-032C-4408-8B3A-78BED8F20DB1'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '2068971A-1541-44C1-88AB-38CAE4F580DD'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = 'F845FC18-D89E-47F1-8D2F-A0A9CAB002A7'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '97749153-41DB-497F-932D-472369CC8BB6'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '2068971A-1541-44C1-88AB-38CAE4F580DD'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 21 fields */

-- UPDATE Entity Field Category Info Appeal Stages.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8BF68A1D-D2BA-476C-8B3E-914C87E20D5A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.StageOrder 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '07EEECA1-326A-4584-BC67-5A1FAFCD604C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.StageName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E90F3970-66E8-41D5-95BA-F12ED986F39A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.AppealLevel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1E82B279-A787-4BC4-897A-4D9C08459A00' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.ResponsibleParty 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1CAF8325-9DFF-462B-9230-00C9A100802C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.Description 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '26E4EC2E-EAFC-4BE0-BB52-2BED628C32D7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.FormRequired 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A8C63C77-99F5-4047-B31A-4FBBDCF7BBF4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.DeadlineDescription 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F501CA63-E5F3-41BD-8366-8D92FFEE5769' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.DeadlineDays 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '54C929DE-477B-4EA7-9B4B-F9250B45EE7B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.DeadlineAnchorEvent 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Deadline and Timing',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '02782087-F282-47B5-93D9-D97D58A52A65' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.DeadlineBasis 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Deadline and Timing',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B64CE085-3E26-4934-9CD2-3F897D22D9B2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.DeadlineCalendarRule 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Deadline and Timing',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = 'BFC7CB5A-0039-42D3-B946-B291C0603862' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.DeadlineHasAgencyLapseAlt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Deadline and Timing',
   GeneratedFormSection = 'Category',
   DisplayName = 'Has Agency Lapse Alternative',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BDB8A04A-3998-48B8-92F6-E119FC413655' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.InformalMeetingRequirement 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Procedural Requirements',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C964AF23-B316-4F0C-9BD9-BD894D1A621A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.InformalDeadlineDescription 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Deadline and Timing',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '77CBAF68-8558-4618-9292-A189A4722C69' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.EvidenceRequiredAtFiling 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Procedural Requirements',
   GeneratedFormSection = 'Category',
   DisplayName = 'Evidence Required at Filing',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '16D15C67-F4CB-46F8-9312-2417EF9B7EFF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.CountyNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '27C20BEA-41C9-4925-9D8E-541BDB2C29B7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1BE111B5-A0C6-4DBB-932D-A91435D89B3E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.Notes 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '951BC690-4487-4B85-B39D-6D3EB51A0DC2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7F0675D7-AC3E-4D18-948D-3519A84B911A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stages.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C23FFC91-F36A-4A8B-A40B-7BCB29C81AEC' AND AutoUpdateCategory = 1;

/* Update FieldCategoryInfo setting for entity */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Deadline and Timing":{"icon":"fa fa-calendar-alt","description":"Deadline rules, anchor events, and timing mechanisms for each appeal stage"}}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND [Name] = 'FieldCategoryInfo';

/* Update FieldCategoryIcons setting (legacy) */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Deadline and Timing":"fa fa-calendar-alt"}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = 'B4058EC7-35D5-412A-9DE0-2F33AF1AD987' AND [Name] = 'FieldCategoryIcons';

/* Set categories for 12 fields */

-- UPDATE Entity Field Category Info Jurisdiction Deadline Anchors.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BE5BA8BD-51FC-4D4A-9DE8-E175A8163BA8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Jurisdiction Deadline Anchors.CountyNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Jurisdiction and Timeline',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F845FC18-D89E-47F1-8D2F-A0A9CAB002A7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Jurisdiction Deadline Anchors.TownshipName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Jurisdiction and Timeline',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '502A7A71-4F07-42E8-AA5D-D941B09069F2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Jurisdiction Deadline Anchors.TaxYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Jurisdiction and Timeline',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '97749153-41DB-497F-932D-472369CC8BB6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Jurisdiction Deadline Anchors.AnchorEvent 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Anchor Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2068971A-1541-44C1-88AB-38CAE4F580DD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Jurisdiction Deadline Anchors.AnchorDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Anchor Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B03B4E45-5E33-459B-A8D4-8C6B13FB4A9B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Jurisdiction Deadline Anchors.Status 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Anchor Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '44C7BEE2-F18C-45A6-9871-1B3FD01E41F4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Jurisdiction Deadline Anchors.DerivedDeadline 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Anchor Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C13278C7-032C-4408-8B3A-78BED8F20DB1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Jurisdiction Deadline Anchors.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source and Notes',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C6806F08-315D-4D0C-84A3-EC4ECF027763' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Jurisdiction Deadline Anchors.Notes 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source and Notes',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B6994BD8-2EBC-4A22-B498-55161744925C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Jurisdiction Deadline Anchors.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BB062BF0-1080-4BD1-81E0-1D3C9983F147' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Jurisdiction Deadline Anchors.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B6410DAA-22CC-4946-9346-2C761D026202' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-calendar-alt */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-calendar-alt', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = 'EF580202-9336-4F43-9924-7817DED64671';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('54dd3a62-040d-4a57-8bcb-a4388fd2e6bd', 'EF580202-9336-4F43-9924-7817DED64671', 'FieldCategoryInfo', '{"Jurisdiction and Timeline":{"icon":"fa fa-map-marker-alt","description":"Jurisdiction identifiers (county, township) and tax year that define the scope of this anchor record"},"Anchor Details":{"icon":"fa fa-calendar-check","description":"Event type, observed date, status, and derived deadline for the rolling deadline calculation"},"Source and Notes":{"icon":"fa fa-file-alt","description":"Reference to source document and free-text notes providing context"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('eb879865-a459-494d-832f-336f9355a6fa', 'EF580202-9336-4F43-9924-7817DED64671', 'FieldCategoryIcons', '{"Jurisdiction and Timeline":"fa fa-map-marker-alt","Anchor Details":"fa fa-calendar-check","Source and Notes":"fa fa-file-alt","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = 'EF580202-9336-4F43-9924-7817DED64671';

/* Set categories for 14 fields */

-- UPDATE Entity Field Category Info Appeal Stage Playbook Notes.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '31CE7FEC-F4AA-48A7-9091-2CA21FFF894D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Playbook Notes.AppealStageID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Note Association',
   GeneratedFormSection = 'Category',
   DisplayName = 'Appeal Stage',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C272DB71-EBA3-41F9-AF86-E30ECB498039' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Playbook Notes.NoteKind 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Note Content',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '00A568F2-D6AF-494F-84B6-A618FF1A058D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Playbook Notes.Title 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Note Content',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B7A0188C-6E2C-46FD-8203-C14557FC2ECE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Playbook Notes.Body 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Note Content',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DB6423DC-A316-428E-AA27-16FA22823A58' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Playbook Notes.CountyNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Scope and Applicability',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '12A3C92B-58FE-4132-BBD8-EE998EE35EB2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Playbook Notes.StatuteSectionID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Citation and Authority',
   GeneratedFormSection = 'Category',
   DisplayName = 'Statute Section',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1715DF34-E1A2-4898-AF1A-B18B1AA6EF91' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Playbook Notes.CitationText 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Citation and Authority',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '538AB638-6E0F-43F1-86C1-C3E5FCBABFCA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Playbook Notes.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Citation and Authority',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4A3D8FFC-83C4-4ED0-AEEA-682EDE792890' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Playbook Notes.Confidence 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Scope and Applicability',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F4A9FF54-979F-4E50-B29C-899E1725ADAD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Playbook Notes.SortOrder 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Scope and Applicability',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'EAC8CB22-3E11-440C-AE54-5068F90E6637' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Playbook Notes.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A7C39060-041D-4430-80F5-8DFE49F1AB58' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Playbook Notes.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E558CBB7-EC90-4B5A-B371-B1E8894C4C4E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Appeal Stage Playbook Notes.AppealStage 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Note Association',
   GeneratedFormSection = 'Category',
   DisplayName = 'Appeal Stage Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '84CCCD18-45C8-4086-91A8-5D1B646A1BF9' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-lightbulb */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-lightbulb', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = 'DBBC6997-213E-4838-B0A8-55DA866F7019';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('1bb0af28-5838-44ae-9a86-fb79e1948e73', 'DBBC6997-213E-4838-B0A8-55DA866F7019', 'FieldCategoryInfo', '{"Note Association":{"icon":"fa fa-link","description":"Links this playbook note to its parent appeal stage"},"Note Content":{"icon":"fa fa-align-left","description":"The core content of the playbook note including type, headline, and full text"},"Citation and Authority":{"icon":"fa fa-book","description":"Legal and regulatory citations, source documents, and authority grounding this note"},"Scope and Applicability":{"icon":"fa fa-map-marker-alt","description":"Geographic scope, verification status, and display ordering of the note"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('161c2731-725b-49ac-9d5c-9c410b49a553', 'DBBC6997-213E-4838-B0A8-55DA866F7019', 'FieldCategoryIcons', '{"Note Association":"fa fa-link","Note Content":"fa fa-align-left","Citation and Authority":"fa fa-book","Scope and Applicability":"fa fa-map-marker-alt","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = 'DBBC6997-213E-4838-B0A8-55DA866F7019';

/* Generated Validation Functions for MJ: AI Agent Types */
-- CHECK constraint for MJ: AI Agent Types: Field: CompactionTriggerPercent was newly set or modified since the last generation of the validation function, the code was regenerated and updating the GeneratedCode table with the new generated validation function
INSERT INTO [${flyway:defaultSchema}].[GeneratedCode] ([CategoryID], [GeneratedByModelID], [GeneratedAt], [Language], [Status], [Source], [Code], [Description], [Name], [LinkedEntityID], [LinkedRecordPrimaryKey])
                      VALUES ((SELECT [ID] FROM [${flyway:defaultSchema}].[vwGeneratedCodeCategories] WHERE [Name]='CodeGen: Validators'), '4FD92457-0BA8-486F-978A-E5947154F4F4', GETUTCDATE(), 'TypeScript', 'Approved', '([CompactionTriggerPercent]>=(1) AND [CompactionTriggerPercent]<=(100))', 'public ValidateCompactionTriggerPercentRange(result: ValidationResult) {
	if (this.CompactionTriggerPercent < 1 || this.CompactionTriggerPercent > 100) {
		result.Errors.push(new ValidationErrorInfo(
			"CompactionTriggerPercent",
			"Compaction trigger percentage must be between 1 and 100.",
			this.CompactionTriggerPercent,
			ValidationErrorType.Failure
		));
	}
}', 'The compaction trigger percentage must be between 1 and 100 (inclusive). This ensures that the threshold for triggering context compression is set to a reasonable value - at least 1% to ensure compression happens when needed, and no more than 100% to maintain practical memory management.', 'ValidateCompactionTriggerPercentRange', 'DF238F34-2837-EF11-86D4-6045BDEE16E6', 'BE42811A-7C55-4C1E-A654-F7812897B633');

