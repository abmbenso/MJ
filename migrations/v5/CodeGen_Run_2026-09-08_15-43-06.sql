/* SQL generated to create new entity Parcel Transfers */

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
         '9535eb45-1ccb-4543-859c-3f13ca270e52',
         'Parcel Transfers',
         NULL,
         NULL,
         NULL,
         'ParcelTransfer',
         'vwParcelTransfers',
         'big_box_retail',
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

/* SQL generated to add new entity Parcel Transfers to application ID: '1CA63BF6-F3ED-4B23-AD96-83B6810CBE44' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('1CA63BF6-F3ED-4B23-AD96-83B6810CBE44', '9535eb45-1ccb-4543-859c-3f13ca270e52', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '1CA63BF6-F3ED-4B23-AD96-83B6810CBE44'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Parcel Transfers for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('9535eb45-1ccb-4543-859c-3f13ca270e52', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Parcel Transfers for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('9535eb45-1ccb-4543-859c-3f13ca270e52', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Parcel Transfers for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('9535eb45-1ccb-4543-859c-3f13ca270e52', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity Parcel Settlements */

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
         '222b6445-d3dc-437a-8360-116558be9718',
         'Parcel Settlements',
         NULL,
         NULL,
         NULL,
         'ParcelSettlement',
         'vwParcelSettlements',
         'big_box_retail',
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

/* SQL generated to add new entity Parcel Settlements to application ID: '1CA63BF6-F3ED-4B23-AD96-83B6810CBE44' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('1CA63BF6-F3ED-4B23-AD96-83B6810CBE44', '222b6445-d3dc-437a-8360-116558be9718', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '1CA63BF6-F3ED-4B23-AD96-83B6810CBE44'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Parcel Settlements for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('222b6445-d3dc-437a-8360-116558be9718', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Parcel Settlements for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('222b6445-d3dc-437a-8360-116558be9718', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Parcel Settlements for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('222b6445-d3dc-437a-8360-116558be9718', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity Parcel Burden Shifts */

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
         '197a8933-4ee9-4278-b2fd-a56a79ef29f9',
         'Parcel Burden Shifts',
         NULL,
         NULL,
         NULL,
         'ParcelBurdenShift',
         'vwParcelBurdenShifts',
         'big_box_retail',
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

/* SQL generated to add new entity Parcel Burden Shifts to application ID: '1CA63BF6-F3ED-4B23-AD96-83B6810CBE44' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('1CA63BF6-F3ED-4B23-AD96-83B6810CBE44', '197a8933-4ee9-4278-b2fd-a56a79ef29f9', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '1CA63BF6-F3ED-4B23-AD96-83B6810CBE44'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Parcel Burden Shifts for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('197a8933-4ee9-4278-b2fd-a56a79ef29f9', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Parcel Burden Shifts for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('197a8933-4ee9-4278-b2fd-a56a79ef29f9', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Parcel Burden Shifts for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('197a8933-4ee9-4278-b2fd-a56a79ef29f9', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity big_box_retail.ParcelSettlement */
ALTER TABLE [big_box_retail].[ParcelSettlement] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity big_box_retail.ParcelSettlement */
UPDATE [big_box_retail].[ParcelSettlement] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity big_box_retail.ParcelSettlement */
ALTER TABLE [big_box_retail].[ParcelSettlement] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity big_box_retail.ParcelSettlement */
ALTER TABLE [big_box_retail].[ParcelSettlement] ADD CONSTRAINT [DF_big_box_retail_ParcelSettlement___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity big_box_retail.ParcelSettlement */
ALTER TABLE [big_box_retail].[ParcelSettlement] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity big_box_retail.ParcelSettlement */
UPDATE [big_box_retail].[ParcelSettlement] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity big_box_retail.ParcelSettlement */
ALTER TABLE [big_box_retail].[ParcelSettlement] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity big_box_retail.ParcelSettlement */
ALTER TABLE [big_box_retail].[ParcelSettlement] ADD CONSTRAINT [DF_big_box_retail_ParcelSettlement___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to add special date field __mj_CreatedAt to entity big_box_retail.ParcelTransfer */
ALTER TABLE [big_box_retail].[ParcelTransfer] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity big_box_retail.ParcelTransfer */
UPDATE [big_box_retail].[ParcelTransfer] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity big_box_retail.ParcelTransfer */
ALTER TABLE [big_box_retail].[ParcelTransfer] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity big_box_retail.ParcelTransfer */
ALTER TABLE [big_box_retail].[ParcelTransfer] ADD CONSTRAINT [DF_big_box_retail_ParcelTransfer___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity big_box_retail.ParcelTransfer */
ALTER TABLE [big_box_retail].[ParcelTransfer] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity big_box_retail.ParcelTransfer */
UPDATE [big_box_retail].[ParcelTransfer] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity big_box_retail.ParcelTransfer */
ALTER TABLE [big_box_retail].[ParcelTransfer] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity big_box_retail.ParcelTransfer */
ALTER TABLE [big_box_retail].[ParcelTransfer] ADD CONSTRAINT [DF_big_box_retail_ParcelTransfer___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to add special date field __mj_CreatedAt to entity big_box_retail.ParcelBurdenShift */
ALTER TABLE [big_box_retail].[ParcelBurdenShift] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity big_box_retail.ParcelBurdenShift */
UPDATE [big_box_retail].[ParcelBurdenShift] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity big_box_retail.ParcelBurdenShift */
ALTER TABLE [big_box_retail].[ParcelBurdenShift] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity big_box_retail.ParcelBurdenShift */
ALTER TABLE [big_box_retail].[ParcelBurdenShift] ADD CONSTRAINT [DF_big_box_retail_ParcelBurdenShift___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity big_box_retail.ParcelBurdenShift */
ALTER TABLE [big_box_retail].[ParcelBurdenShift] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity big_box_retail.ParcelBurdenShift */
UPDATE [big_box_retail].[ParcelBurdenShift] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity big_box_retail.ParcelBurdenShift */
ALTER TABLE [big_box_retail].[ParcelBurdenShift] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity big_box_retail.ParcelBurdenShift */
ALTER TABLE [big_box_retail].[ParcelBurdenShift] ADD CONSTRAINT [DF_big_box_retail_ParcelBurdenShift___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 70 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9cbee7b5-a9fd-451d-9d2d-b5bae8c3bd0e' OR (EntityID = '57B1433E-F36B-1410-8D36-00F6C896F66E' AND Name = 'BurdenShiftYears')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9cbee7b5-a9fd-451d-9d2d-b5bae8c3bd0e',
            '57B1433E-F36B-1410-8D36-00F6C896F66E', -- Entity: Store Analysis
            100123,
            'BurdenShiftYears',
            'Burden Shift Years',
            'Count of assessment years in which IC 6-1.1-15-17.2 puts the burden of proof on the assessor for this store: an increase over 5% not attributable to new construction, a use change, or a parcel split/combination. Counts only the actionable, usable band -- unverified and miscoded-construction bands are excluded, as are years already reduced to at or below the prior year. NULL means no such year was found.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'dd0203ce-7c31-47d5-8c6e-e87a2514d060' OR (EntityID = '57B1433E-F36B-1410-8D36-00F6C896F66E' AND Name = 'LatestBurdenShiftYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'dd0203ce-7c31-47d5-8c6e-e87a2514d060',
            '57B1433E-F36B-1410-8D36-00F6C896F66E', -- Entity: Store Analysis
            100124,
            'LatestBurdenShiftYear',
            'Latest Burden Shift Year',
            'Most recent assessment year carrying a burden shift. The appeal cycle this store is live for.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '88e209da-205c-418d-a837-6ef80ae69950' OR (EntityID = '57B1433E-F36B-1410-8D36-00F6C896F66E' AND Name = 'BurdenShiftAVAtStake')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '88e209da-205c-418d-a837-6ef80ae69950',
            '57B1433E-F36B-1410-8D36-00F6C896F66E', -- Entity: Store Analysis
            100125,
            'BurdenShiftAVAtStake',
            'Burden Shift AV At Stake',
            'Sum of the assessed-value increases across this stores burden-shifted years. What reverting to the prior year would remove from the assessment, before any further market argument.',
            'money',
            8,
            19,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0ae3315b-5833-4d08-9ba2-44a2e419af1c' OR (EntityID = '57B1433E-F36B-1410-8D36-00F6C896F66E' AND Name = 'BurdenShiftPosture')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0ae3315b-5833-4d08-9ba2-44a2e419af1c',
            '57B1433E-F36B-1410-8D36-00F6C896F66E', -- Entity: Store Analysis
            100126,
            'BurdenShiftPosture',
            'Burden Shift Posture',
            'What winning the burden argument alone would achieve. "revert-and-done" -- the prior year is already at or below the $50/SF Indiana big-box benchmark, so reverting lands an acceptable value. "revert-then-argue" -- the prior year is still above benchmark, so the burden shift is the opening and market evidence is still needed underneath it.',
            'nvarchar',
            34,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '77ad2197-96b1-4930-b9d4-708276b49e2f' OR (EntityID = '57B1433E-F36B-1410-8D36-00F6C896F66E' AND Name = 'SettlementCount')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '77ad2197-96b1-4930-b9d4-708276b49e2f',
            '57B1433E-F36B-1410-8D36-00F6C896F66E', -- Entity: Store Analysis
            100127,
            'SettlementCount',
            'Settlement Count',
            'Number of prior appeal settlements read from this stores record cards -- values the county has already conceded. NOT sale evidence: a settlement is an assessed value, and citing one as a comparable sale would be wrong.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '309fd1c7-223f-4c9f-bd5c-54f97ae230a5' OR (EntityID = '57B1433E-F36B-1410-8D36-00F6C896F66E' AND Name = 'HighestSettlementAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '309fd1c7-223f-4c9f-bd5c-54f97ae230a5',
            '57B1433E-F36B-1410-8D36-00F6C896F66E', -- Entity: Store Analysis
            100128,
            'HighestSettlementAV',
            'Highest Settlement AV',
            'Highest total assessed value the county has previously agreed to on this store, from an assessor note recording an agreement, stipulation, PTABOA reduction or Form 115 determination.',
            'money',
            8,
            19,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '22465385-63d4-4fce-8095-b44959b1ec77' OR (EntityID = '57B1433E-F36B-1410-8D36-00F6C896F66E' AND Name = 'LowestAgreedPSF')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '22465385-63d4-4fce-8095-b44959b1ec77',
            '57B1433E-F36B-1410-8D36-00F6C896F66E', -- Entity: Store Analysis
            100129,
            'LowestAgreedPSF',
            'Lowest Agreed PSF',
            'Lowest settlement this store has on record expressed as a rate per square foot, where the assessors note stated one directly (e.g. "APPEAL ADJUSTED TO $44.00 SQ. FT."). The most directly usable form of a settlement, because it speaks in the same units as the benchmark.',
            'decimal',
            9,
            10,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c95f898f-5632-4e4b-830c-4a3b817a46bc' OR (EntityID = '57B1433E-F36B-1410-8D36-00F6C896F66E' AND Name = 'UsableCompCount')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c95f898f-5632-4e4b-830c-4a3b817a46bc',
            '57B1433E-F36B-1410-8D36-00F6C896F66E', -- Entity: Store Analysis
            100130,
            'UsableCompCount',
            'Usable Comp Count',
            'Number of this stores own recorded transfers that pass the comparable screen -- a market deed instrument and a $/SF inside the plausible band. Transfers failing the screen (quit claims, sheriffs deeds, outlot conveyances, portfolio sales) are held in ParcelTransfer but excluded here.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '78100241-2c3e-4391-b49e-18c92c5ab916' OR (EntityID = '57B1433E-F36B-1410-8D36-00F6C896F66E' AND Name = 'LowestCompPSF')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '78100241-2c3e-4391-b49e-18c92c5ab916',
            '57B1433E-F36B-1410-8D36-00F6C896F66E', -- Entity: Store Analysis
            100131,
            'LowestCompPSF',
            'Lowest Comp PSF',
            'Lowest price per square foot among this stores usable recorded sales. Indiana imposes no statutory limit on comparable-sale recency, so an older sale is adjusted for market conditions rather than excluded.',
            'decimal',
            9,
            10,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f8e7d85a-52fe-43e6-9d64-41cb760949c6' OR (EntityID = '57B1433E-F36B-1410-8D36-00F6C896F66E' AND Name = 'LatestCompDate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f8e7d85a-52fe-43e6-9d64-41cb760949c6',
            '57B1433E-F36B-1410-8D36-00F6C896F66E', -- Entity: Store Analysis
            100132,
            'LatestCompDate',
            'Latest Comp Date',
            'Date of the most recent usable recorded sale on this stores parcels.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0cda322a-a864-455c-8bed-93503f22a496' OR (EntityID = '222B6445-D3DC-437A-8360-116558BE9718' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0cda322a-a864-455c-8bed-93503f22a496',
            '222B6445-D3DC-437A-8360-116558BE9718', -- Entity: Parcel Settlements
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c47ac958-05b3-41ce-94da-b79bbc5bcdd7' OR (EntityID = '222B6445-D3DC-437A-8360-116558BE9718' AND Name = 'StoreID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c47ac958-05b3-41ce-94da-b79bbc5bcdd7',
            '222B6445-D3DC-437A-8360-116558BE9718', -- Entity: Parcel Settlements
            100002,
            'StoreID',
            'Store ID',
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
            '264D8245-EDFE-4635-8E69-2FA450171711',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6f1c4096-e110-4e07-93c8-891f5c449f4f' OR (EntityID = '222B6445-D3DC-437A-8360-116558BE9718' AND Name = 'StateParcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6f1c4096-e110-4e07-93c8-891f5c449f4f',
            '222B6445-D3DC-437A-8360-116558BE9718', -- Entity: Parcel Settlements
            100003,
            'StateParcel',
            'State Parcel',
            'The 18-digit Indiana state parcel number this settlement was recorded against.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '29fdee3e-e7d1-477a-b7ea-720e4318d60e' OR (EntityID = '222B6445-D3DC-437A-8360-116558BE9718' AND Name = 'County')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '29fdee3e-e7d1-477a-b7ea-720e4318d60e',
            '222B6445-D3DC-437A-8360-116558BE9718', -- Entity: Parcel Settlements
            100004,
            'County',
            'County',
            'Indiana county whose record card the settlement note was read from.',
            'nvarchar',
            100,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0db980b6-b5a7-4f53-b999-8732bf12dbea' OR (EntityID = '222B6445-D3DC-437A-8360-116558BE9718' AND Name = 'SettlementAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0db980b6-b5a7-4f53-b999-8732bf12dbea',
            '222B6445-D3DC-437A-8360-116558BE9718', -- Entity: Parcel Settlements
            100005,
            'SettlementAV',
            'Settlement AV',
            'Total assessed value a prior appeal settled at, read from an assessor note recording an agreement, stipulation, PTABOA reduction or Form 115 determination. This is an ASSESSED VALUE, not a sale price -- treating it as market evidence would be a substantive error.',
            'money',
            8,
            19,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '49036b38-04be-4832-9adc-fcd4cc645ea5' OR (EntityID = '222B6445-D3DC-437A-8360-116558BE9718' AND Name = 'AgreedPSF')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '49036b38-04be-4832-9adc-fcd4cc645ea5',
            '222B6445-D3DC-437A-8360-116558BE9718', -- Entity: Parcel Settlements
            100006,
            'AgreedPSF',
            'Agreed PSF',
            'A settlement the assessor stated directly as a rate per square foot (e.g. "APPEAL ADJUSTED TO $44.00 SQ. FT."). The most directly usable form, because it is already in benchmark units.',
            'decimal',
            9,
            10,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5b7251c3-5032-4e53-912f-739d54267a43' OR (EntityID = '222B6445-D3DC-437A-8360-116558BE9718' AND Name = 'SettlementStatement')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5b7251c3-5032-4e53-912f-739d54267a43',
            '222B6445-D3DC-437A-8360-116558BE9718', -- Entity: Parcel Settlements
            100007,
            'SettlementStatement',
            'Settlement Statement',
            'The matched phrase and figure alone -- the trigger word through the amount. Used to de-duplicate, because the same settlement is reprinted on every later card with different surrounding text.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c97a4a6f-d90b-48e2-bbe1-8e38533be772' OR (EntityID = '222B6445-D3DC-437A-8360-116558BE9718' AND Name = 'Note')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c97a4a6f-d90b-48e2-bbe1-8e38533be772',
            '222B6445-D3DC-437A-8360-116558BE9718', -- Entity: Parcel Settlements
            100008,
            'Note',
            'Note',
            'The surrounding note text, kept so the finding stays auditable against the card.',
            'nvarchar',
            1000,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '89bf8149-6806-4ba5-8c14-7866db6bb78d' OR (EntityID = '222B6445-D3DC-437A-8360-116558BE9718' AND Name = 'SourceFile')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '89bf8149-6806-4ba5-8c14-7866db6bb78d',
            '222B6445-D3DC-437A-8360-116558BE9718', -- Entity: Parcel Settlements
            100009,
            'SourceFile',
            'Source File',
            'Record card the settlement was parsed from, relative to the projects county-records directory.',
            'nvarchar',
            600,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a4fc4a90-5fc3-41ea-97ef-e9c07e01849b' OR (EntityID = '222B6445-D3DC-437A-8360-116558BE9718' AND Name = 'ImportedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a4fc4a90-5fc3-41ea-97ef-e9c07e01849b',
            '222B6445-D3DC-437A-8360-116558BE9718', -- Entity: Parcel Settlements
            100010,
            'ImportedAt',
            'Imported At',
            'When this row was loaded from the parsing pipeline.',
            'datetimeoffset',
            10,
            34,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'df2ddec2-4216-4f1e-9b31-606c74ea54ba' OR (EntityID = '222B6445-D3DC-437A-8360-116558BE9718' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'df2ddec2-4216-4f1e-9b31-606c74ea54ba',
            '222B6445-D3DC-437A-8360-116558BE9718', -- Entity: Parcel Settlements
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9e70b9c4-d227-47db-a7b0-623fd7d535c3' OR (EntityID = '222B6445-D3DC-437A-8360-116558BE9718' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9e70b9c4-d227-47db-a7b0-623fd7d535c3',
            '222B6445-D3DC-437A-8360-116558BE9718', -- Entity: Parcel Settlements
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ef45907e-4a73-48b2-8186-e59dd1a65e1b' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ef45907e-4a73-48b2-8186-e59dd1a65e1b',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cb736acc-08f7-4ab5-b840-bf659ec21e2a' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'StoreID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'cb736acc-08f7-4ab5-b840-bf659ec21e2a',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100002,
            'StoreID',
            'Store ID',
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
            '264D8245-EDFE-4635-8E69-2FA450171711',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '20c666fb-d445-4eb6-9a35-3fdf0c31e57e' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'StateParcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '20c666fb-d445-4eb6-9a35-3fdf0c31e57e',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100003,
            'StateParcel',
            'State Parcel',
            'The 18-digit Indiana state parcel number this transfer was recorded against, as printed on the record card.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '97846f6d-2665-41c5-ab8c-dfcde35042c4' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'County')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '97846f6d-2665-41c5-ab8c-dfcde35042c4',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100004,
            'County',
            'County',
            'Indiana county whose record card this transfer was read from.',
            'nvarchar',
            100,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5e81ec4d-320d-4c6f-8db4-eda31d91bb4b' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'SaleDate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5e81ec4d-320d-4c6f-8db4-eda31d91bb4b',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100005,
            'SaleDate',
            'Sale Date',
            'Date of the recorded conveyance. NULL where the card carries the county null date 01/01/1900, which marks a transfer with no recorded date rather than a 1900 sale -- the row is retained so the conveyance is still visible.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '72d3dc88-7de9-4de0-aeb8-a32fad5cc444' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'GranteeOrOwner')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '72d3dc88-7de9-4de0-aeb8-a32fad5cc444',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100006,
            'GranteeOrOwner',
            'Grantee Or Owner',
            'Grantee, or the owner name the card records against the transfer. Truncated by the card itself in most counties.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2a3b6a4c-d850-4f4e-83e2-434132439c69' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'DocID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2a3b6a4c-d850-4f4e-83e2-434132439c69',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100007,
            'DocID',
            'Doc ID',
            'Instrument reference as printed in the cards Doc ID column. Some counties print text here (e.g. "PLAT TRACK") rather than a number.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2f718067-705c-4665-9544-71f008b52a2f' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'DeedCode')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2f718067-705c-4665-9544-71f008b52a2f',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100008,
            'DeedCode',
            'Deed Code',
            'Deed instrument code exactly as the card prints it, including the truncations narrow columns force -- "Qu" for quit claim, "Sh" for sheriff, "Li" for limited warranty. Not normalised, because the truncation is what the source says.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b0a6ee85-5095-482b-b252-2e5ae50d032b' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'BookPage')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b0a6ee85-5095-482b-b252-2e5ae50d032b',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100009,
            'BookPage',
            'Book Page',
            'Recording book and page, or the countys instrument number.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7de91429-7a39-403c-8d78-351630d2204e' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'SalePrice')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7de91429-7a39-403c-8d78-351630d2204e',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100010,
            'SalePrice',
            'Sale Price',
            'Adjusted sale price as recorded. NULL where the card shows no price -- most notably Hamilton, whose transfer table has no price column at all.',
            'money',
            8,
            19,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '96b0d04a-bd35-498b-87cc-bfc0efd8a56d' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'SalePSF')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '96b0d04a-bd35-498b-87cc-bfc0efd8a56d',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100011,
            'SalePSF',
            'Sale PSF',
            'Sale price divided by the building area attributed to the parcel. Meaningful only alongside CompQuality: an outlot conveyance recorded against a parcel whose square footage is the whole store produces a misleadingly low figure.',
            'decimal',
            9,
            10,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4a1b8519-0174-4c7f-a010-fc83529cca9c' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'VacantOrImproved')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4a1b8519-0174-4c7f-a010-fc83529cca9c',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100012,
            'VacantOrImproved',
            'Vacant Or Improved',
            'The V/I column: whether the property was Vacant or Improved at the time of sale. This is NOT a sale validity flag, and per this projects standing rule a county validity marker is never used to screen comparables.',
            'nchar',
            2,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7f5234b9-5546-4165-b845-562f7915bbda' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'CompQuality')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7f5234b9-5546-4165-b845-562f7915bbda',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100013,
            'CompQuality',
            'Comp Quality',
            'Whether this transfer is usable as a comparable sale: "usable", or "review" where the deed is not a market instrument or the $/SF falls outside the plausible band. Advisory -- it flags, it never excludes, and CompNote gives the reason.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '48dcdbb1-7399-4dda-915e-ea1862409d35' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'CompNote')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '48dcdbb1-7399-4dda-915e-ea1862409d35',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100014,
            'CompNote',
            'Comp Note',
            'Why a transfer was marked for review -- non-market instrument, unclassified deed code, missing building size, or a $/SF above or below the plausible band.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '37fd9762-33b3-4411-ba0f-a951424af3ea' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'PriceSource')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '37fd9762-33b3-4411-ba0f-a951424af3ea',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100015,
            'PriceSource',
            'Price Source',
            'Where the price was read from: the cards transfer table, or a free-text assessor note.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'da08bcd8-ee52-4b2c-bdfb-3a8acb01d7a2' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'MultiParcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'da08bcd8-ee52-4b2c-bdfb-3a8acb01d7a2',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100016,
            'MultiParcel',
            'Multi Parcel',
            'Set where the source note says the price covers more than this parcel (e.g. "MULTI PARCEL SALE ($4,450,000) INCLUDES 020.000"). Such a price does not belong to this parcel alone.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f9199643-1f69-4a1d-a90a-a573d5f8041b' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'SourceFile')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f9199643-1f69-4a1d-a90a-a573d5f8041b',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100017,
            'SourceFile',
            'Source File',
            'Record card the transfer was parsed from, relative to the projects county-records directory.',
            'nvarchar',
            600,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c3f261d1-8000-4b72-9202-9c0e1ce4382f' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'ImportedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c3f261d1-8000-4b72-9202-9c0e1ce4382f',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100018,
            'ImportedAt',
            'Imported At',
            'When this row was loaded from the parsing pipeline.',
            'datetimeoffset',
            10,
            34,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '91b94aca-4f1c-4386-a710-d30214f5a380' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '91b94aca-4f1c-4386-a710-d30214f5a380',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '40516b73-ba5a-4c36-94b4-dc9129a26d33' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '40516b73-ba5a-4c36-94b4-dc9129a26d33',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '324b733e-d085-4149-83c2-b3cc8d79921f' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '324b733e-d085-4149-83c2-b3cc8d79921f',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a78c8371-dfe4-4481-8cd1-15775c6e5b53' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'StoreID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a78c8371-dfe4-4481-8cd1-15775c6e5b53',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100002,
            'StoreID',
            'Store ID',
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
            '264D8245-EDFE-4635-8E69-2FA450171711',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b666606d-1c64-43be-9fc3-385112b78352' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'StateParcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b666606d-1c64-43be-9fc3-385112b78352',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100003,
            'StateParcel',
            'State Parcel',
            'The 18-digit Indiana state parcel number screened.',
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
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '31420c97-5b5d-4f8d-bc99-6388d03f7e5a' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'County')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '31420c97-5b5d-4f8d-bc99-6388d03f7e5a',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100004,
            'County',
            'County',
            'Indiana county the parcel sits in.',
            'nvarchar',
            100,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '910208d1-11f0-4d26-a681-cf825feda8b0' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'AssessmentYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '910208d1-11f0-4d26-a681-cf825feda8b0',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100005,
            'AssessmentYear',
            'Assessment Year',
            'Assessment year whose increase is being tested against the prior year.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7f01c6be-b1fc-42b5-a631-c9232f0e60da' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'PropertyClass')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7f01c6be-b1fc-42b5-a631-c9232f0e60da',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100006,
            'PropertyClass',
            'Property Class',
            'DLGF property class code for the parcel in this year.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd31437c5-e9b0-4905-8df4-848e72923c11' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'PriorAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd31437c5-e9b0-4905-8df4-848e72923c11',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100007,
            'PriorAV',
            'Prior AV',
            'The prior years assessed value, taken from that years own statewide harvest file rather than the current rows PRIOR_AV field. The file value is independently observed and reconciled 92.5% exact against this projects DLGF extraction; in-row PRIOR_AV is sometimes self-copied from the current year (hiding a real increase) and sometimes sits below the prior years certified value (manufacturing one).',
            'money',
            8,
            19,
            4,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '29b08cdc-2746-4a0f-b6ec-cb8a0434ab08' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'CurrentAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '29b08cdc-2746-4a0f-b6ec-cb8a0434ab08',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100008,
            'CurrentAV',
            'Current AV',
            'Assessed value as initially determined for this year -- the figure a Form 11 notice carries, and the one that triggers the appeal.',
            'money',
            8,
            19,
            4,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e3cea54b-6c39-4b7f-a76d-b31b519577b6' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'CertifiedAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e3cea54b-6c39-4b7f-a76d-b31b519577b6',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100009,
            'CertifiedAV',
            'Certified AV',
            'Assessed value as finally certified for billing, from this projects own DLGF Gateway extraction. Lower than CurrentAV where an appeal already obtained a reduction. NULL where no bill row exists for the parcel-year.',
            'money',
            8,
            19,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a0afd964-9383-4003-9468-fa4ccfef30d8' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'AVIncrease')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a0afd964-9383-4003-9468-fa4ccfef30d8',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100010,
            'AVIncrease',
            'AV Increase',
            'CurrentAV less PriorAV: the increase the assessor would have to justify.',
            'money',
            8,
            19,
            4,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7874ece8-899f-4e67-85c0-070a169ec34e' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'PctIncrease')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7874ece8-899f-4e67-85c0-070a169ec34e',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100011,
            'PctIncrease',
            'Pct Increase',
            'The increase as a percentage. Held to two decimals so a case just over the statutory 5% does not display as exactly 5.0.',
            'decimal',
            5,
            8,
            2,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '68316058-6d27-4e31-b339-22148ae1f0b0' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'InRowPriorAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '68316058-6d27-4e31-b339-22148ae1f0b0',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100012,
            'InRowPriorAV',
            'In Row Prior AV',
            'The prior years value as recorded in this rows own PRIOR_AV fields, kept for corroboration. NULL where it was self-copied from the current year and therefore carries no information.',
            'money',
            8,
            19,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1ef5f4aa-342a-46ad-a4fe-f256a3a0a89b' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'BaselineAgreement')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1ef5f4aa-342a-46ad-a4fe-f256a3a0a89b',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100013,
            'BaselineAgreement',
            'Baseline Agreement',
            'Whether the two readings of the prior year agree that the 5% threshold is crossed: "corroborated", "disputed" (forced to Usability = verify), or "baseline unconfirmed" where no in-row value survives.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a1cc9ce1-f22c-4405-b252-830ffc894095' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'ReasonCode')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a1cc9ce1-f22c-4405-b252-830ffc894095',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100014,
            'ReasonCode',
            'Reason Code',
            'DLGF Code List 5 reason for change. Rows carrying a statutory exception (new construction, addition, reclassification of use) or a split/combination are not emitted at all.',
            'nvarchar',
            10,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ada3dda5-1aec-4461-9d04-da7597084267' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'Band')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ada3dda5-1aec-4461-9d04-da7597084267',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100015,
            'Band',
            'Band',
            'Magnitude band. The reason code is not trustworthy at the extremes -- counties routinely code new construction as 17 Miscellaneous or 19 Annual Adjustment -- so every parcel-year is additionally banded by how far it moved.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8cd9c9d1-3a0d-4f74-ba50-14bdf2caf109' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'Usability')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '8cd9c9d1-3a0d-4f74-ba50-14bdf2caf109',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100016,
            'Usability',
            'Usability',
            '"usable" for bands a-c; "verify" for band d or a disputed baseline, meaning check the record card first; "reject" for bands e-f, which are construction whatever the reason code says.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '98d4150a-9a9c-46f2-8f7f-a41574f26857' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'AVStatus')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '98d4150a-9a9c-46f2-8f7f-a41574f26857',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100017,
            'AVStatus',
            'AV Status',
            'What became of the determined value: "stands" (no reduction obtained), "reduced after determination" (an appeal cut it, CertifiedAV says by how much), "already at or below prior year" (the increase was fully given back), or "no bill data".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ed6777f8-9435-4904-adbd-ea72adddfea4' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'Actionable')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ed6777f8-9435-4904-adbd-ea72adddfea4',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100018,
            'Actionable',
            'Actionable',
            'Cleared where the increase was already given back in full, so the burden shift has no live value on this parcel-year.',
            'bit',
            1,
            1,
            0,
            0,
            '(1)',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '172470d6-61e4-49e0-a26c-9d26932046f5' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'BuildingSqFt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '172470d6-61e4-49e0-a26c-9d26932046f5',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100019,
            'BuildingSqFt',
            'Building Sq Ft',
            'Building area used for the per-square-foot figures below.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '993f4edb-b8fc-4dfc-9569-32ca3200334a' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'PriorAVPSF')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '993f4edb-b8fc-4dfc-9569-32ca3200334a',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100020,
            'PriorAVPSF',
            'Prior AVPSF',
            'The prior years assessed value per square foot -- the value reverting would land, and therefore the number that decides whether the burden argument alone is enough.',
            'decimal',
            9,
            10,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '840b582b-0cd2-4e54-83f3-78991b6f536e' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'CurrentAVPSF')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '840b582b-0cd2-4e54-83f3-78991b6f536e',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100021,
            'CurrentAVPSF',
            'Current AVPSF',
            'The current determined assessed value per square foot.',
            'decimal',
            9,
            10,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '504acab0-2c1c-4209-accc-0e423c52fe87' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'Posture')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '504acab0-2c1c-4209-accc-0e423c52fe87',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100022,
            'Posture',
            'Posture',
            '"revert-and-done" where PriorAVPSF is already at or below the $50/SF Indiana big-box benchmark, so the burden argument alone lands an acceptable value; "revert-then-argue" where it is not, and market evidence is still needed underneath the shift.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2f1c187f-3dd3-496a-a595-ea9b92a83214' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'PriorSettlementAtOrBelow')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2f1c187f-3dd3-496a-a595-ea9b92a83214',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100023,
            'PriorSettlementAtOrBelow',
            'Prior Settlement At Or Below',
            'Highest prior settlement on this parcel at or below the prior year AV, where one exists. The county has already conceded a value it now exceeds -- the strongest form of this case.',
            'money',
            8,
            19,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '46f9c1a2-63ca-4643-83b1-b2c1f7ddf5a9' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'ZoningExceptionUntested')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '46f9c1a2-63ca-4643-83b1-b2c1f7ddf5a9',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100024,
            'ZoningExceptionUntested',
            'Zoning Exception Untested',
            'Always set. A zoning change is a statutory exception to the burden shift, but zoning has no DLGF code, so this exception cannot be tested from data and must be checked per parcel before filing.',
            'bit',
            1,
            1,
            0,
            0,
            '(1)',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '41409413-6568-4b8a-b24c-211f320572ac' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'SourceFile')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '41409413-6568-4b8a-b24c-211f320572ac',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100025,
            'SourceFile',
            'Source File',
            'Screen output the row was loaded from.',
            'nvarchar',
            600,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5e494dcb-5378-404a-a6f9-4c4fa86607b4' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'ImportedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5e494dcb-5378-404a-a6f9-4c4fa86607b4',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100026,
            'ImportedAt',
            'Imported At',
            'When this row was loaded from the screening pipeline.',
            'datetimeoffset',
            10,
            34,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '41411df5-f532-434e-9442-f8fb2b06bc66' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '41411df5-f532-434e-9442-f8fb2b06bc66',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100027,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4702e159-9054-4052-a558-09c732942c61' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4702e159-9054-4052-a558-09c732942c61',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100028,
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

/* SQL text to insert entity field value with ID 67834192-f884-41c3-8f84-d11fe0e6b930 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('67834192-f884-41c3-8f84-d11fe0e6b930', '8CD9C9D1-3A0D-4F74-BA50-14BDF2CAF109', 1, 'reject', 'reject', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 72e92c8a-468e-4624-ba1e-8a3e234cb1db */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('72e92c8a-468e-4624-ba1e-8a3e234cb1db', '8CD9C9D1-3A0D-4F74-BA50-14BDF2CAF109', 2, 'usable', 'usable', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 882e7f99-443b-4021-8a34-e586af0500c7 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('882e7f99-443b-4021-8a34-e586af0500c7', '8CD9C9D1-3A0D-4F74-BA50-14BDF2CAF109', 3, 'verify', 'verify', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 8CD9C9D1-3A0D-4F74-BA50-14BDF2CAF109 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='8CD9C9D1-3A0D-4F74-BA50-14BDF2CAF109';

/* SQL text to insert entity field value with ID 4d894662-6082-443a-869a-71affea82b93 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('4d894662-6082-443a-869a-71affea82b93', '504ACAB0-2C1C-4209-ACCC-0E423C52FE87', 1, 'revert-and-done', 'revert-and-done', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID d0dc4669-5db7-4af8-a051-25d57dbac046 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('d0dc4669-5db7-4af8-a051-25d57dbac046', '504ACAB0-2C1C-4209-ACCC-0E423C52FE87', 2, 'revert-then-argue', 'revert-then-argue', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 43fdcde7-5b30-451b-8620-238f286e8960 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('43fdcde7-5b30-451b-8620-238f286e8960', '504ACAB0-2C1C-4209-ACCC-0E423C52FE87', 3, 'unknown - no building size', 'unknown - no building size', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 504ACAB0-2C1C-4209-ACCC-0E423C52FE87 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='504ACAB0-2C1C-4209-ACCC-0E423C52FE87';

/* SQL text to insert entity field value with ID cb3bfa0d-f864-47ee-9d40-454c9a624c1a */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('cb3bfa0d-f864-47ee-9d40-454c9a624c1a', '1EF5F4AA-342A-46AD-A4FE-F256A3A0A89B', 1, 'baseline unconfirmed', 'baseline unconfirmed', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 4e456d5a-b344-4436-a47b-6826979c59ab */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('4e456d5a-b344-4436-a47b-6826979c59ab', '1EF5F4AA-342A-46AD-A4FE-F256A3A0A89B', 2, 'corroborated', 'corroborated', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 33d2c824-eb67-4ae1-be8a-e25d4965904b */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('33d2c824-eb67-4ae1-be8a-e25d4965904b', '1EF5F4AA-342A-46AD-A4FE-F256A3A0A89B', 3, 'disputed', 'disputed', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 1EF5F4AA-342A-46AD-A4FE-F256A3A0A89B */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='1EF5F4AA-342A-46AD-A4FE-F256A3A0A89B';

/* SQL text to insert entity field value with ID fd96d4bb-0d7f-424a-b615-9aa028b70f3b */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('fd96d4bb-0d7f-424a-b615-9aa028b70f3b', '98D4150A-9A9C-46F2-8F7F-A41574F26857', 1, 'already at or below prior year', 'already at or below prior year', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID c5ef7e13-7321-420d-ba03-158e9db2a07a */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('c5ef7e13-7321-420d-ba03-158e9db2a07a', '98D4150A-9A9C-46F2-8F7F-A41574F26857', 2, 'no bill data', 'no bill data', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 3dd928ae-0462-4f9a-ae3d-03dc77f1cab5 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('3dd928ae-0462-4f9a-ae3d-03dc77f1cab5', '98D4150A-9A9C-46F2-8F7F-A41574F26857', 3, 'reduced after determination', 'reduced after determination', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 4ae5c428-cf21-4352-8317-6f54a96b18ea */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('4ae5c428-cf21-4352-8317-6f54a96b18ea', '98D4150A-9A9C-46F2-8F7F-A41574F26857', 4, 'stands', 'stands', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 98D4150A-9A9C-46F2-8F7F-A41574F26857 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='98D4150A-9A9C-46F2-8F7F-A41574F26857';

/* SQL text to insert entity field value with ID fdd85af2-28d6-4c57-b953-78a2daacd822 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('fdd85af2-28d6-4c57-b953-78a2daacd822', '4A1B8519-0174-4C7F-A010-FC83529CCA9C', 1, 'I', 'I', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID ce00076b-4b5e-4657-ab33-cd834e60e969 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('ce00076b-4b5e-4657-ab33-cd834e60e969', '4A1B8519-0174-4C7F-A010-FC83529CCA9C', 2, 'V', 'V', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 4A1B8519-0174-4C7F-A010-FC83529CCA9C */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='4A1B8519-0174-4C7F-A010-FC83529CCA9C';

/* SQL text to insert entity field value with ID ea3641f0-4c3f-428b-92f3-ea5b2b0a2a12 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('ea3641f0-4c3f-428b-92f3-ea5b2b0a2a12', '7F5234B9-5546-4165-B845-562F7915BBDA', 1, 'review', 'review', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 894996e4-588a-4d4b-a7f1-3c5ad3524b21 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('894996e4-588a-4d4b-a7f1-3c5ad3524b21', '7F5234B9-5546-4165-B845-562F7915BBDA', 2, 'usable', 'usable', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 7F5234B9-5546-4165-B845-562F7915BBDA */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='7F5234B9-5546-4165-B845-562F7915BBDA';


/* Create Entity Relationship: Stores -> Parcel Settlements (One To Many via StoreID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'a397c6da-1437-4627-af67-3eaf7112ed8f'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('a397c6da-1437-4627-af67-3eaf7112ed8f', '264D8245-EDFE-4635-8E69-2FA450171711', '222B6445-D3DC-437A-8360-116558BE9718', 'StoreID', 'One To Many', 1, 1, 3, GETUTCDATE(), GETUTCDATE())
   END;
                    
/* Create Entity Relationship: Stores -> Parcel Transfers (One To Many via StoreID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'c7316460-011d-4862-acc5-6cfddb6808ac'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('c7316460-011d-4862-acc5-6cfddb6808ac', '264D8245-EDFE-4635-8E69-2FA450171711', '9535EB45-1CCB-4543-859C-3F13CA270E52', 'StoreID', 'One To Many', 1, 1, 4, GETUTCDATE(), GETUTCDATE())
   END;
                    
/* Create Entity Relationship: Stores -> Parcel Burden Shifts (One To Many via StoreID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '96686973-2ac1-4091-b422-24a422e79dc1'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('96686973-2ac1-4091-b422-24a422e79dc1', '264D8245-EDFE-4635-8E69-2FA450171711', '197A8933-4EE9-4278-B2FD-A56A79EF29F9', 'StoreID', 'One To Many', 1, 1, 5, GETUTCDATE(), GETUTCDATE())
   END;

/* SQL text to update virtual entity field BurdenShiftYears for entity Store Analysis */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=62,
                                    Type='int',
                                    AllowsNull=1,
                                    
                                    Length=4,
                                    Precision=10,
                                    Scale=0
                                  WHERE
                                    ID = '9CBEE7B5-A9FD-451D-9D2D-B5BAE8C3BD0E';

/* SQL text to update virtual entity field LatestBurdenShiftYear for entity Store Analysis */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=63,
                                    Type='int',
                                    AllowsNull=1,
                                    
                                    Length=4,
                                    Precision=10,
                                    Scale=0
                                  WHERE
                                    ID = 'DD0203CE-7C31-47D5-8C6E-E87A2514D060';

/* SQL text to update virtual entity field BurdenShiftAVAtStake for entity Store Analysis */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=64,
                                    Type='money',
                                    AllowsNull=1,
                                    
                                    Length=8,
                                    Precision=19,
                                    Scale=4
                                  WHERE
                                    ID = '88E209DA-205C-418D-A837-6EF80AE69950';

/* SQL text to update virtual entity field BurdenShiftPosture for entity Store Analysis */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=65,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=34,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = '0AE3315B-5833-4D08-9BA2-44A2E419AF1C';

/* SQL text to update virtual entity field SettlementCount for entity Store Analysis */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=66,
                                    Type='int',
                                    AllowsNull=1,
                                    
                                    Length=4,
                                    Precision=10,
                                    Scale=0
                                  WHERE
                                    ID = '77AD2197-96B1-4930-B9D4-708276B49E2F';

/* SQL text to update virtual entity field HighestSettlementAV for entity Store Analysis */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=67,
                                    Type='money',
                                    AllowsNull=1,
                                    
                                    Length=8,
                                    Precision=19,
                                    Scale=4
                                  WHERE
                                    ID = '309FD1C7-223F-4C9F-BD5C-54F97AE230A5';

/* SQL text to update virtual entity field LowestAgreedPSF for entity Store Analysis */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=68,
                                    Type='decimal',
                                    AllowsNull=1,
                                    
                                    Length=9,
                                    Precision=10,
                                    Scale=2
                                  WHERE
                                    ID = '22465385-63D4-4FCE-8095-B44959B1EC77';

/* SQL text to update virtual entity field UsableCompCount for entity Store Analysis */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=69,
                                    Type='int',
                                    AllowsNull=1,
                                    
                                    Length=4,
                                    Precision=10,
                                    Scale=0
                                  WHERE
                                    ID = 'C95F898F-5632-4E4B-830C-4A3B817A46BC';

/* SQL text to update virtual entity field LowestCompPSF for entity Store Analysis */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=70,
                                    Type='decimal',
                                    AllowsNull=1,
                                    
                                    Length=9,
                                    Precision=10,
                                    Scale=2
                                  WHERE
                                    ID = '78100241-2C3E-4391-B49E-18C92C5AB916';

/* SQL text to update virtual entity field LatestCompDate for entity Store Analysis */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=71,
                                    Type='date',
                                    AllowsNull=1,
                                    
                                    Length=3,
                                    Precision=10,
                                    Scale=0
                                  WHERE
                                    ID = 'F8E7D85A-52FE-43E6-9D64-41CB760949C6';

/* SQL text to update virtual entity updated date for Store Analysis */
UPDATE [${flyway:defaultSchema}].[Entity] SET [__mj_UpdatedAt]=GETUTCDATE() WHERE ID='57B1433E-F36B-1410-8D36-00F6C896F66E';

/* Index for Foreign Keys for ParcelBurdenShift */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Burden Shifts
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key StoreID in table ParcelBurdenShift
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ParcelBurdenShift_StoreID' 
    AND object_id = OBJECT_ID('[big_box_retail].[ParcelBurdenShift]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ParcelBurdenShift_StoreID ON [big_box_retail].[ParcelBurdenShift] ([StoreID]);

/* SQL text to update entity field related entity name field map for entity field ID A78C8371-DFE4-4481-8CD1-15775C6E5B53 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='A78C8371-DFE4-4481-8CD1-15775C6E5B53', @RelatedEntityNameFieldMap='Store';

/* Index for Foreign Keys for ParcelSettlement */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Settlements
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key StoreID in table ParcelSettlement
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ParcelSettlement_StoreID' 
    AND object_id = OBJECT_ID('[big_box_retail].[ParcelSettlement]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ParcelSettlement_StoreID ON [big_box_retail].[ParcelSettlement] ([StoreID]);

/* SQL text to update entity field related entity name field map for entity field ID C47AC958-05B3-41CE-94DA-B79BBC5BCDD7 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='C47AC958-05B3-41CE-94DA-B79BBC5BCDD7', @RelatedEntityNameFieldMap='Store';

/* Index for Foreign Keys for ParcelTransfer */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Transfers
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key StoreID in table ParcelTransfer
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ParcelTransfer_StoreID' 
    AND object_id = OBJECT_ID('[big_box_retail].[ParcelTransfer]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ParcelTransfer_StoreID ON [big_box_retail].[ParcelTransfer] ([StoreID]);

/* SQL text to update entity field related entity name field map for entity field ID CB736ACC-08F7-4AB5-B840-BF659EC21E2A */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='CB736ACC-08F7-4AB5-B840-BF659EC21E2A', @RelatedEntityNameFieldMap='Store';

/* Base View SQL for Parcel Burden Shifts */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Burden Shifts
-- Item: vwParcelBurdenShifts
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Parcel Burden Shifts
-----               SCHEMA:      big_box_retail
-----               BASE TABLE:  ParcelBurdenShift
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[vwParcelBurdenShifts]', 'V') IS NOT NULL
    DROP VIEW [big_box_retail].[vwParcelBurdenShifts];
GO

CREATE VIEW [big_box_retail].[vwParcelBurdenShifts]
AS
SELECT
    p.*,
    bigboxretailStore_StoreID.[Brand] AS [Store]
FROM
    [big_box_retail].[ParcelBurdenShift] AS p
LEFT OUTER JOIN
    [big_box_retail].[Store] AS bigboxretailStore_StoreID
  ON
    [p].[StoreID] = bigboxretailStore_StoreID.[ID]
GO
GRANT SELECT ON [big_box_retail].[vwParcelBurdenShifts] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Parcel Burden Shifts */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Burden Shifts
-- Item: Permissions for vwParcelBurdenShifts
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [big_box_retail].[vwParcelBurdenShifts] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Parcel Burden Shifts */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Burden Shifts
-- Item: spCreateParcelBurdenShift
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR ParcelBurdenShift
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spCreateParcelBurdenShift]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spCreateParcelBurdenShift];
GO

CREATE PROCEDURE [big_box_retail].[spCreateParcelBurdenShift]
    @ID uniqueidentifier = NULL,
    @StoreID_Clear bit = 0,
    @StoreID uniqueidentifier = NULL,
    @StateParcel nvarchar(30),
    @County nvarchar(50),
    @AssessmentYear int,
    @PropertyClass_Clear bit = 0,
    @PropertyClass nvarchar(10) = NULL,
    @PriorAV money,
    @CurrentAV money,
    @CertifiedAV_Clear bit = 0,
    @CertifiedAV money = NULL,
    @AVIncrease money,
    @PctIncrease decimal(8, 2),
    @InRowPriorAV_Clear bit = 0,
    @InRowPriorAV money = NULL,
    @BaselineAgreement nvarchar(30),
    @ReasonCode_Clear bit = 0,
    @ReasonCode nvarchar(5) = NULL,
    @Band nvarchar(60),
    @Usability nvarchar(10),
    @AVStatus nvarchar(40),
    @Actionable bit = NULL,
    @BuildingSqFt_Clear bit = 0,
    @BuildingSqFt int = NULL,
    @PriorAVPSF_Clear bit = 0,
    @PriorAVPSF decimal(10, 2) = NULL,
    @CurrentAVPSF_Clear bit = 0,
    @CurrentAVPSF decimal(10, 2) = NULL,
    @Posture nvarchar(30),
    @PriorSettlementAtOrBelow_Clear bit = 0,
    @PriorSettlementAtOrBelow money = NULL,
    @ZoningExceptionUntested bit = NULL,
    @SourceFile nvarchar(300),
    @ImportedAt datetimeoffset
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [big_box_retail].[ParcelBurdenShift]
            (
                [ID],
                [StoreID],
                [StateParcel],
                [County],
                [AssessmentYear],
                [PropertyClass],
                [PriorAV],
                [CurrentAV],
                [CertifiedAV],
                [AVIncrease],
                [PctIncrease],
                [InRowPriorAV],
                [BaselineAgreement],
                [ReasonCode],
                [Band],
                [Usability],
                [AVStatus],
                [Actionable],
                [BuildingSqFt],
                [PriorAVPSF],
                [CurrentAVPSF],
                [Posture],
                [PriorSettlementAtOrBelow],
                [ZoningExceptionUntested],
                [SourceFile],
                [ImportedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                CASE WHEN @StoreID_Clear = 1 THEN NULL ELSE ISNULL(@StoreID, NULL) END,
                @StateParcel,
                @County,
                @AssessmentYear,
                CASE WHEN @PropertyClass_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClass, NULL) END,
                @PriorAV,
                @CurrentAV,
                CASE WHEN @CertifiedAV_Clear = 1 THEN NULL ELSE ISNULL(@CertifiedAV, NULL) END,
                @AVIncrease,
                @PctIncrease,
                CASE WHEN @InRowPriorAV_Clear = 1 THEN NULL ELSE ISNULL(@InRowPriorAV, NULL) END,
                @BaselineAgreement,
                CASE WHEN @ReasonCode_Clear = 1 THEN NULL ELSE ISNULL(@ReasonCode, NULL) END,
                @Band,
                @Usability,
                @AVStatus,
                ISNULL(@Actionable, 1),
                CASE WHEN @BuildingSqFt_Clear = 1 THEN NULL ELSE ISNULL(@BuildingSqFt, NULL) END,
                CASE WHEN @PriorAVPSF_Clear = 1 THEN NULL ELSE ISNULL(@PriorAVPSF, NULL) END,
                CASE WHEN @CurrentAVPSF_Clear = 1 THEN NULL ELSE ISNULL(@CurrentAVPSF, NULL) END,
                @Posture,
                CASE WHEN @PriorSettlementAtOrBelow_Clear = 1 THEN NULL ELSE ISNULL(@PriorSettlementAtOrBelow, NULL) END,
                ISNULL(@ZoningExceptionUntested, 1),
                @SourceFile,
                @ImportedAt
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [big_box_retail].[ParcelBurdenShift]
            (
                [StoreID],
                [StateParcel],
                [County],
                [AssessmentYear],
                [PropertyClass],
                [PriorAV],
                [CurrentAV],
                [CertifiedAV],
                [AVIncrease],
                [PctIncrease],
                [InRowPriorAV],
                [BaselineAgreement],
                [ReasonCode],
                [Band],
                [Usability],
                [AVStatus],
                [Actionable],
                [BuildingSqFt],
                [PriorAVPSF],
                [CurrentAVPSF],
                [Posture],
                [PriorSettlementAtOrBelow],
                [ZoningExceptionUntested],
                [SourceFile],
                [ImportedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                CASE WHEN @StoreID_Clear = 1 THEN NULL ELSE ISNULL(@StoreID, NULL) END,
                @StateParcel,
                @County,
                @AssessmentYear,
                CASE WHEN @PropertyClass_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClass, NULL) END,
                @PriorAV,
                @CurrentAV,
                CASE WHEN @CertifiedAV_Clear = 1 THEN NULL ELSE ISNULL(@CertifiedAV, NULL) END,
                @AVIncrease,
                @PctIncrease,
                CASE WHEN @InRowPriorAV_Clear = 1 THEN NULL ELSE ISNULL(@InRowPriorAV, NULL) END,
                @BaselineAgreement,
                CASE WHEN @ReasonCode_Clear = 1 THEN NULL ELSE ISNULL(@ReasonCode, NULL) END,
                @Band,
                @Usability,
                @AVStatus,
                ISNULL(@Actionable, 1),
                CASE WHEN @BuildingSqFt_Clear = 1 THEN NULL ELSE ISNULL(@BuildingSqFt, NULL) END,
                CASE WHEN @PriorAVPSF_Clear = 1 THEN NULL ELSE ISNULL(@PriorAVPSF, NULL) END,
                CASE WHEN @CurrentAVPSF_Clear = 1 THEN NULL ELSE ISNULL(@CurrentAVPSF, NULL) END,
                @Posture,
                CASE WHEN @PriorSettlementAtOrBelow_Clear = 1 THEN NULL ELSE ISNULL(@PriorSettlementAtOrBelow, NULL) END,
                ISNULL(@ZoningExceptionUntested, 1),
                @SourceFile,
                @ImportedAt
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [big_box_retail].[vwParcelBurdenShifts] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [big_box_retail].[spCreateParcelBurdenShift] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Parcel Burden Shifts */

GRANT EXECUTE ON [big_box_retail].[spCreateParcelBurdenShift] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Parcel Burden Shifts */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Burden Shifts
-- Item: spUpdateParcelBurdenShift
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR ParcelBurdenShift
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spUpdateParcelBurdenShift]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spUpdateParcelBurdenShift];
GO

CREATE PROCEDURE [big_box_retail].[spUpdateParcelBurdenShift]
    @ID uniqueidentifier,
    @StoreID_Clear bit = 0,
    @StoreID uniqueidentifier = NULL,
    @StateParcel nvarchar(30) = NULL,
    @County nvarchar(50) = NULL,
    @AssessmentYear int = NULL,
    @PropertyClass_Clear bit = 0,
    @PropertyClass nvarchar(10) = NULL,
    @PriorAV money = NULL,
    @CurrentAV money = NULL,
    @CertifiedAV_Clear bit = 0,
    @CertifiedAV money = NULL,
    @AVIncrease money = NULL,
    @PctIncrease decimal(8, 2) = NULL,
    @InRowPriorAV_Clear bit = 0,
    @InRowPriorAV money = NULL,
    @BaselineAgreement nvarchar(30) = NULL,
    @ReasonCode_Clear bit = 0,
    @ReasonCode nvarchar(5) = NULL,
    @Band nvarchar(60) = NULL,
    @Usability nvarchar(10) = NULL,
    @AVStatus nvarchar(40) = NULL,
    @Actionable bit = NULL,
    @BuildingSqFt_Clear bit = 0,
    @BuildingSqFt int = NULL,
    @PriorAVPSF_Clear bit = 0,
    @PriorAVPSF decimal(10, 2) = NULL,
    @CurrentAVPSF_Clear bit = 0,
    @CurrentAVPSF decimal(10, 2) = NULL,
    @Posture nvarchar(30) = NULL,
    @PriorSettlementAtOrBelow_Clear bit = 0,
    @PriorSettlementAtOrBelow money = NULL,
    @ZoningExceptionUntested bit = NULL,
    @SourceFile nvarchar(300) = NULL,
    @ImportedAt datetimeoffset = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [big_box_retail].[ParcelBurdenShift]
    SET
        [StoreID] = CASE WHEN @StoreID_Clear = 1 THEN NULL ELSE ISNULL(@StoreID, [StoreID]) END,
        [StateParcel] = ISNULL(@StateParcel, [StateParcel]),
        [County] = ISNULL(@County, [County]),
        [AssessmentYear] = ISNULL(@AssessmentYear, [AssessmentYear]),
        [PropertyClass] = CASE WHEN @PropertyClass_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClass, [PropertyClass]) END,
        [PriorAV] = ISNULL(@PriorAV, [PriorAV]),
        [CurrentAV] = ISNULL(@CurrentAV, [CurrentAV]),
        [CertifiedAV] = CASE WHEN @CertifiedAV_Clear = 1 THEN NULL ELSE ISNULL(@CertifiedAV, [CertifiedAV]) END,
        [AVIncrease] = ISNULL(@AVIncrease, [AVIncrease]),
        [PctIncrease] = ISNULL(@PctIncrease, [PctIncrease]),
        [InRowPriorAV] = CASE WHEN @InRowPriorAV_Clear = 1 THEN NULL ELSE ISNULL(@InRowPriorAV, [InRowPriorAV]) END,
        [BaselineAgreement] = ISNULL(@BaselineAgreement, [BaselineAgreement]),
        [ReasonCode] = CASE WHEN @ReasonCode_Clear = 1 THEN NULL ELSE ISNULL(@ReasonCode, [ReasonCode]) END,
        [Band] = ISNULL(@Band, [Band]),
        [Usability] = ISNULL(@Usability, [Usability]),
        [AVStatus] = ISNULL(@AVStatus, [AVStatus]),
        [Actionable] = ISNULL(@Actionable, [Actionable]),
        [BuildingSqFt] = CASE WHEN @BuildingSqFt_Clear = 1 THEN NULL ELSE ISNULL(@BuildingSqFt, [BuildingSqFt]) END,
        [PriorAVPSF] = CASE WHEN @PriorAVPSF_Clear = 1 THEN NULL ELSE ISNULL(@PriorAVPSF, [PriorAVPSF]) END,
        [CurrentAVPSF] = CASE WHEN @CurrentAVPSF_Clear = 1 THEN NULL ELSE ISNULL(@CurrentAVPSF, [CurrentAVPSF]) END,
        [Posture] = ISNULL(@Posture, [Posture]),
        [PriorSettlementAtOrBelow] = CASE WHEN @PriorSettlementAtOrBelow_Clear = 1 THEN NULL ELSE ISNULL(@PriorSettlementAtOrBelow, [PriorSettlementAtOrBelow]) END,
        [ZoningExceptionUntested] = ISNULL(@ZoningExceptionUntested, [ZoningExceptionUntested]),
        [SourceFile] = ISNULL(@SourceFile, [SourceFile]),
        [ImportedAt] = ISNULL(@ImportedAt, [ImportedAt])
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [big_box_retail].[vwParcelBurdenShifts] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [big_box_retail].[vwParcelBurdenShifts]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [big_box_retail].[spUpdateParcelBurdenShift] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the ParcelBurdenShift table
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[trgUpdateParcelBurdenShift]', 'TR') IS NOT NULL
    DROP TRIGGER [big_box_retail].[trgUpdateParcelBurdenShift];
GO
CREATE TRIGGER [big_box_retail].trgUpdateParcelBurdenShift
ON [big_box_retail].[ParcelBurdenShift]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [big_box_retail].[ParcelBurdenShift]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [big_box_retail].[ParcelBurdenShift] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Parcel Burden Shifts */

GRANT EXECUTE ON [big_box_retail].[spUpdateParcelBurdenShift] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Parcel Burden Shifts */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Burden Shifts
-- Item: spDeleteParcelBurdenShift
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR ParcelBurdenShift
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spDeleteParcelBurdenShift]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spDeleteParcelBurdenShift];
GO

CREATE PROCEDURE [big_box_retail].[spDeleteParcelBurdenShift]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [big_box_retail].[ParcelBurdenShift]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [big_box_retail].[spDeleteParcelBurdenShift] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Parcel Burden Shifts */

GRANT EXECUTE ON [big_box_retail].[spDeleteParcelBurdenShift] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for Parcel Settlements */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Settlements
-- Item: vwParcelSettlements
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Parcel Settlements
-----               SCHEMA:      big_box_retail
-----               BASE TABLE:  ParcelSettlement
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[vwParcelSettlements]', 'V') IS NOT NULL
    DROP VIEW [big_box_retail].[vwParcelSettlements];
GO

CREATE VIEW [big_box_retail].[vwParcelSettlements]
AS
SELECT
    p.*,
    bigboxretailStore_StoreID.[Brand] AS [Store]
FROM
    [big_box_retail].[ParcelSettlement] AS p
LEFT OUTER JOIN
    [big_box_retail].[Store] AS bigboxretailStore_StoreID
  ON
    [p].[StoreID] = bigboxretailStore_StoreID.[ID]
GO
GRANT SELECT ON [big_box_retail].[vwParcelSettlements] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Parcel Settlements */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Settlements
-- Item: Permissions for vwParcelSettlements
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [big_box_retail].[vwParcelSettlements] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Parcel Settlements */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Settlements
-- Item: spCreateParcelSettlement
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR ParcelSettlement
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spCreateParcelSettlement]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spCreateParcelSettlement];
GO

CREATE PROCEDURE [big_box_retail].[spCreateParcelSettlement]
    @ID uniqueidentifier = NULL,
    @StoreID_Clear bit = 0,
    @StoreID uniqueidentifier = NULL,
    @StateParcel nvarchar(30),
    @County nvarchar(50),
    @SettlementAV_Clear bit = 0,
    @SettlementAV money = NULL,
    @AgreedPSF_Clear bit = 0,
    @AgreedPSF decimal(10, 2) = NULL,
    @SettlementStatement_Clear bit = 0,
    @SettlementStatement nvarchar(300) = NULL,
    @Note_Clear bit = 0,
    @Note nvarchar(500) = NULL,
    @SourceFile nvarchar(300),
    @ImportedAt datetimeoffset
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [big_box_retail].[ParcelSettlement]
            (
                [ID],
                [StoreID],
                [StateParcel],
                [County],
                [SettlementAV],
                [AgreedPSF],
                [SettlementStatement],
                [Note],
                [SourceFile],
                [ImportedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                CASE WHEN @StoreID_Clear = 1 THEN NULL ELSE ISNULL(@StoreID, NULL) END,
                @StateParcel,
                @County,
                CASE WHEN @SettlementAV_Clear = 1 THEN NULL ELSE ISNULL(@SettlementAV, NULL) END,
                CASE WHEN @AgreedPSF_Clear = 1 THEN NULL ELSE ISNULL(@AgreedPSF, NULL) END,
                CASE WHEN @SettlementStatement_Clear = 1 THEN NULL ELSE ISNULL(@SettlementStatement, NULL) END,
                CASE WHEN @Note_Clear = 1 THEN NULL ELSE ISNULL(@Note, NULL) END,
                @SourceFile,
                @ImportedAt
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [big_box_retail].[ParcelSettlement]
            (
                [StoreID],
                [StateParcel],
                [County],
                [SettlementAV],
                [AgreedPSF],
                [SettlementStatement],
                [Note],
                [SourceFile],
                [ImportedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                CASE WHEN @StoreID_Clear = 1 THEN NULL ELSE ISNULL(@StoreID, NULL) END,
                @StateParcel,
                @County,
                CASE WHEN @SettlementAV_Clear = 1 THEN NULL ELSE ISNULL(@SettlementAV, NULL) END,
                CASE WHEN @AgreedPSF_Clear = 1 THEN NULL ELSE ISNULL(@AgreedPSF, NULL) END,
                CASE WHEN @SettlementStatement_Clear = 1 THEN NULL ELSE ISNULL(@SettlementStatement, NULL) END,
                CASE WHEN @Note_Clear = 1 THEN NULL ELSE ISNULL(@Note, NULL) END,
                @SourceFile,
                @ImportedAt
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [big_box_retail].[vwParcelSettlements] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [big_box_retail].[spCreateParcelSettlement] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Parcel Settlements */

GRANT EXECUTE ON [big_box_retail].[spCreateParcelSettlement] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Parcel Settlements */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Settlements
-- Item: spUpdateParcelSettlement
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR ParcelSettlement
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spUpdateParcelSettlement]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spUpdateParcelSettlement];
GO

CREATE PROCEDURE [big_box_retail].[spUpdateParcelSettlement]
    @ID uniqueidentifier,
    @StoreID_Clear bit = 0,
    @StoreID uniqueidentifier = NULL,
    @StateParcel nvarchar(30) = NULL,
    @County nvarchar(50) = NULL,
    @SettlementAV_Clear bit = 0,
    @SettlementAV money = NULL,
    @AgreedPSF_Clear bit = 0,
    @AgreedPSF decimal(10, 2) = NULL,
    @SettlementStatement_Clear bit = 0,
    @SettlementStatement nvarchar(300) = NULL,
    @Note_Clear bit = 0,
    @Note nvarchar(500) = NULL,
    @SourceFile nvarchar(300) = NULL,
    @ImportedAt datetimeoffset = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [big_box_retail].[ParcelSettlement]
    SET
        [StoreID] = CASE WHEN @StoreID_Clear = 1 THEN NULL ELSE ISNULL(@StoreID, [StoreID]) END,
        [StateParcel] = ISNULL(@StateParcel, [StateParcel]),
        [County] = ISNULL(@County, [County]),
        [SettlementAV] = CASE WHEN @SettlementAV_Clear = 1 THEN NULL ELSE ISNULL(@SettlementAV, [SettlementAV]) END,
        [AgreedPSF] = CASE WHEN @AgreedPSF_Clear = 1 THEN NULL ELSE ISNULL(@AgreedPSF, [AgreedPSF]) END,
        [SettlementStatement] = CASE WHEN @SettlementStatement_Clear = 1 THEN NULL ELSE ISNULL(@SettlementStatement, [SettlementStatement]) END,
        [Note] = CASE WHEN @Note_Clear = 1 THEN NULL ELSE ISNULL(@Note, [Note]) END,
        [SourceFile] = ISNULL(@SourceFile, [SourceFile]),
        [ImportedAt] = ISNULL(@ImportedAt, [ImportedAt])
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [big_box_retail].[vwParcelSettlements] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [big_box_retail].[vwParcelSettlements]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [big_box_retail].[spUpdateParcelSettlement] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the ParcelSettlement table
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[trgUpdateParcelSettlement]', 'TR') IS NOT NULL
    DROP TRIGGER [big_box_retail].[trgUpdateParcelSettlement];
GO
CREATE TRIGGER [big_box_retail].trgUpdateParcelSettlement
ON [big_box_retail].[ParcelSettlement]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [big_box_retail].[ParcelSettlement]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [big_box_retail].[ParcelSettlement] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Parcel Settlements */

GRANT EXECUTE ON [big_box_retail].[spUpdateParcelSettlement] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Parcel Settlements */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Settlements
-- Item: spDeleteParcelSettlement
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR ParcelSettlement
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spDeleteParcelSettlement]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spDeleteParcelSettlement];
GO

CREATE PROCEDURE [big_box_retail].[spDeleteParcelSettlement]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [big_box_retail].[ParcelSettlement]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [big_box_retail].[spDeleteParcelSettlement] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Parcel Settlements */

GRANT EXECUTE ON [big_box_retail].[spDeleteParcelSettlement] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for Parcel Transfers */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Transfers
-- Item: vwParcelTransfers
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Parcel Transfers
-----               SCHEMA:      big_box_retail
-----               BASE TABLE:  ParcelTransfer
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[vwParcelTransfers]', 'V') IS NOT NULL
    DROP VIEW [big_box_retail].[vwParcelTransfers];
GO

CREATE VIEW [big_box_retail].[vwParcelTransfers]
AS
SELECT
    p.*,
    bigboxretailStore_StoreID.[Brand] AS [Store]
FROM
    [big_box_retail].[ParcelTransfer] AS p
LEFT OUTER JOIN
    [big_box_retail].[Store] AS bigboxretailStore_StoreID
  ON
    [p].[StoreID] = bigboxretailStore_StoreID.[ID]
GO
GRANT SELECT ON [big_box_retail].[vwParcelTransfers] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Parcel Transfers */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Transfers
-- Item: Permissions for vwParcelTransfers
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [big_box_retail].[vwParcelTransfers] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Parcel Transfers */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Transfers
-- Item: spCreateParcelTransfer
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR ParcelTransfer
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spCreateParcelTransfer]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spCreateParcelTransfer];
GO

CREATE PROCEDURE [big_box_retail].[spCreateParcelTransfer]
    @ID uniqueidentifier = NULL,
    @StoreID_Clear bit = 0,
    @StoreID uniqueidentifier = NULL,
    @StateParcel nvarchar(30),
    @County nvarchar(50),
    @SaleDate_Clear bit = 0,
    @SaleDate date = NULL,
    @GranteeOrOwner_Clear bit = 0,
    @GranteeOrOwner nvarchar(200) = NULL,
    @DocID_Clear bit = 0,
    @DocID nvarchar(50) = NULL,
    @DeedCode_Clear bit = 0,
    @DeedCode nvarchar(10) = NULL,
    @BookPage_Clear bit = 0,
    @BookPage nvarchar(40) = NULL,
    @SalePrice_Clear bit = 0,
    @SalePrice money = NULL,
    @SalePSF_Clear bit = 0,
    @SalePSF decimal(10, 2) = NULL,
    @VacantOrImproved_Clear bit = 0,
    @VacantOrImproved nchar(1) = NULL,
    @CompQuality_Clear bit = 0,
    @CompQuality nvarchar(10) = NULL,
    @CompNote_Clear bit = 0,
    @CompNote nvarchar(300) = NULL,
    @PriceSource_Clear bit = 0,
    @PriceSource nvarchar(30) = NULL,
    @MultiParcel bit = NULL,
    @SourceFile nvarchar(300),
    @ImportedAt datetimeoffset
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [big_box_retail].[ParcelTransfer]
            (
                [ID],
                [StoreID],
                [StateParcel],
                [County],
                [SaleDate],
                [GranteeOrOwner],
                [DocID],
                [DeedCode],
                [BookPage],
                [SalePrice],
                [SalePSF],
                [VacantOrImproved],
                [CompQuality],
                [CompNote],
                [PriceSource],
                [MultiParcel],
                [SourceFile],
                [ImportedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                CASE WHEN @StoreID_Clear = 1 THEN NULL ELSE ISNULL(@StoreID, NULL) END,
                @StateParcel,
                @County,
                CASE WHEN @SaleDate_Clear = 1 THEN NULL ELSE ISNULL(@SaleDate, NULL) END,
                CASE WHEN @GranteeOrOwner_Clear = 1 THEN NULL ELSE ISNULL(@GranteeOrOwner, NULL) END,
                CASE WHEN @DocID_Clear = 1 THEN NULL ELSE ISNULL(@DocID, NULL) END,
                CASE WHEN @DeedCode_Clear = 1 THEN NULL ELSE ISNULL(@DeedCode, NULL) END,
                CASE WHEN @BookPage_Clear = 1 THEN NULL ELSE ISNULL(@BookPage, NULL) END,
                CASE WHEN @SalePrice_Clear = 1 THEN NULL ELSE ISNULL(@SalePrice, NULL) END,
                CASE WHEN @SalePSF_Clear = 1 THEN NULL ELSE ISNULL(@SalePSF, NULL) END,
                CASE WHEN @VacantOrImproved_Clear = 1 THEN NULL ELSE ISNULL(@VacantOrImproved, NULL) END,
                CASE WHEN @CompQuality_Clear = 1 THEN NULL ELSE ISNULL(@CompQuality, NULL) END,
                CASE WHEN @CompNote_Clear = 1 THEN NULL ELSE ISNULL(@CompNote, NULL) END,
                CASE WHEN @PriceSource_Clear = 1 THEN NULL ELSE ISNULL(@PriceSource, NULL) END,
                ISNULL(@MultiParcel, 0),
                @SourceFile,
                @ImportedAt
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [big_box_retail].[ParcelTransfer]
            (
                [StoreID],
                [StateParcel],
                [County],
                [SaleDate],
                [GranteeOrOwner],
                [DocID],
                [DeedCode],
                [BookPage],
                [SalePrice],
                [SalePSF],
                [VacantOrImproved],
                [CompQuality],
                [CompNote],
                [PriceSource],
                [MultiParcel],
                [SourceFile],
                [ImportedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                CASE WHEN @StoreID_Clear = 1 THEN NULL ELSE ISNULL(@StoreID, NULL) END,
                @StateParcel,
                @County,
                CASE WHEN @SaleDate_Clear = 1 THEN NULL ELSE ISNULL(@SaleDate, NULL) END,
                CASE WHEN @GranteeOrOwner_Clear = 1 THEN NULL ELSE ISNULL(@GranteeOrOwner, NULL) END,
                CASE WHEN @DocID_Clear = 1 THEN NULL ELSE ISNULL(@DocID, NULL) END,
                CASE WHEN @DeedCode_Clear = 1 THEN NULL ELSE ISNULL(@DeedCode, NULL) END,
                CASE WHEN @BookPage_Clear = 1 THEN NULL ELSE ISNULL(@BookPage, NULL) END,
                CASE WHEN @SalePrice_Clear = 1 THEN NULL ELSE ISNULL(@SalePrice, NULL) END,
                CASE WHEN @SalePSF_Clear = 1 THEN NULL ELSE ISNULL(@SalePSF, NULL) END,
                CASE WHEN @VacantOrImproved_Clear = 1 THEN NULL ELSE ISNULL(@VacantOrImproved, NULL) END,
                CASE WHEN @CompQuality_Clear = 1 THEN NULL ELSE ISNULL(@CompQuality, NULL) END,
                CASE WHEN @CompNote_Clear = 1 THEN NULL ELSE ISNULL(@CompNote, NULL) END,
                CASE WHEN @PriceSource_Clear = 1 THEN NULL ELSE ISNULL(@PriceSource, NULL) END,
                ISNULL(@MultiParcel, 0),
                @SourceFile,
                @ImportedAt
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [big_box_retail].[vwParcelTransfers] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [big_box_retail].[spCreateParcelTransfer] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Parcel Transfers */

GRANT EXECUTE ON [big_box_retail].[spCreateParcelTransfer] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Parcel Transfers */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Transfers
-- Item: spUpdateParcelTransfer
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR ParcelTransfer
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spUpdateParcelTransfer]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spUpdateParcelTransfer];
GO

CREATE PROCEDURE [big_box_retail].[spUpdateParcelTransfer]
    @ID uniqueidentifier,
    @StoreID_Clear bit = 0,
    @StoreID uniqueidentifier = NULL,
    @StateParcel nvarchar(30) = NULL,
    @County nvarchar(50) = NULL,
    @SaleDate_Clear bit = 0,
    @SaleDate date = NULL,
    @GranteeOrOwner_Clear bit = 0,
    @GranteeOrOwner nvarchar(200) = NULL,
    @DocID_Clear bit = 0,
    @DocID nvarchar(50) = NULL,
    @DeedCode_Clear bit = 0,
    @DeedCode nvarchar(10) = NULL,
    @BookPage_Clear bit = 0,
    @BookPage nvarchar(40) = NULL,
    @SalePrice_Clear bit = 0,
    @SalePrice money = NULL,
    @SalePSF_Clear bit = 0,
    @SalePSF decimal(10, 2) = NULL,
    @VacantOrImproved_Clear bit = 0,
    @VacantOrImproved nchar(1) = NULL,
    @CompQuality_Clear bit = 0,
    @CompQuality nvarchar(10) = NULL,
    @CompNote_Clear bit = 0,
    @CompNote nvarchar(300) = NULL,
    @PriceSource_Clear bit = 0,
    @PriceSource nvarchar(30) = NULL,
    @MultiParcel bit = NULL,
    @SourceFile nvarchar(300) = NULL,
    @ImportedAt datetimeoffset = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [big_box_retail].[ParcelTransfer]
    SET
        [StoreID] = CASE WHEN @StoreID_Clear = 1 THEN NULL ELSE ISNULL(@StoreID, [StoreID]) END,
        [StateParcel] = ISNULL(@StateParcel, [StateParcel]),
        [County] = ISNULL(@County, [County]),
        [SaleDate] = CASE WHEN @SaleDate_Clear = 1 THEN NULL ELSE ISNULL(@SaleDate, [SaleDate]) END,
        [GranteeOrOwner] = CASE WHEN @GranteeOrOwner_Clear = 1 THEN NULL ELSE ISNULL(@GranteeOrOwner, [GranteeOrOwner]) END,
        [DocID] = CASE WHEN @DocID_Clear = 1 THEN NULL ELSE ISNULL(@DocID, [DocID]) END,
        [DeedCode] = CASE WHEN @DeedCode_Clear = 1 THEN NULL ELSE ISNULL(@DeedCode, [DeedCode]) END,
        [BookPage] = CASE WHEN @BookPage_Clear = 1 THEN NULL ELSE ISNULL(@BookPage, [BookPage]) END,
        [SalePrice] = CASE WHEN @SalePrice_Clear = 1 THEN NULL ELSE ISNULL(@SalePrice, [SalePrice]) END,
        [SalePSF] = CASE WHEN @SalePSF_Clear = 1 THEN NULL ELSE ISNULL(@SalePSF, [SalePSF]) END,
        [VacantOrImproved] = CASE WHEN @VacantOrImproved_Clear = 1 THEN NULL ELSE ISNULL(@VacantOrImproved, [VacantOrImproved]) END,
        [CompQuality] = CASE WHEN @CompQuality_Clear = 1 THEN NULL ELSE ISNULL(@CompQuality, [CompQuality]) END,
        [CompNote] = CASE WHEN @CompNote_Clear = 1 THEN NULL ELSE ISNULL(@CompNote, [CompNote]) END,
        [PriceSource] = CASE WHEN @PriceSource_Clear = 1 THEN NULL ELSE ISNULL(@PriceSource, [PriceSource]) END,
        [MultiParcel] = ISNULL(@MultiParcel, [MultiParcel]),
        [SourceFile] = ISNULL(@SourceFile, [SourceFile]),
        [ImportedAt] = ISNULL(@ImportedAt, [ImportedAt])
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [big_box_retail].[vwParcelTransfers] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [big_box_retail].[vwParcelTransfers]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [big_box_retail].[spUpdateParcelTransfer] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the ParcelTransfer table
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[trgUpdateParcelTransfer]', 'TR') IS NOT NULL
    DROP TRIGGER [big_box_retail].[trgUpdateParcelTransfer];
GO
CREATE TRIGGER [big_box_retail].trgUpdateParcelTransfer
ON [big_box_retail].[ParcelTransfer]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [big_box_retail].[ParcelTransfer]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [big_box_retail].[ParcelTransfer] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Parcel Transfers */

GRANT EXECUTE ON [big_box_retail].[spUpdateParcelTransfer] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Parcel Transfers */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Transfers
-- Item: spDeleteParcelTransfer
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR ParcelTransfer
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spDeleteParcelTransfer]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spDeleteParcelTransfer];
GO

CREATE PROCEDURE [big_box_retail].[spDeleteParcelTransfer]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [big_box_retail].[ParcelTransfer]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [big_box_retail].[spDeleteParcelTransfer] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Parcel Transfers */

GRANT EXECUTE ON [big_box_retail].[spDeleteParcelTransfer] TO [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Store Analysis */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Store Analysis
-- Item: Permissions for vwStoreAnalysis
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [big_box_retail].[vwStoreAnalysis] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* SQL text to insert 3 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9b6bfbfa-d2b5-44b5-ad30-53e67d337f6a' OR (EntityID = '222B6445-D3DC-437A-8360-116558BE9718' AND Name = 'Store')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9b6bfbfa-d2b5-44b5-ad30-53e67d337f6a',
            '222B6445-D3DC-437A-8360-116558BE9718', -- Entity: Parcel Settlements
            100025,
            'Store',
            'Store',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4fd3d4f6-e27d-4d2a-a44f-6b3c3d86bd23' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'Store')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4fd3d4f6-e27d-4d2a-a44f-6b3c3d86bd23',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100041,
            'Store',
            'Store',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bff72339-ce48-45bf-b264-ddbd30036949' OR (EntityID = '197A8933-4EE9-4278-B2FD-A56A79EF29F9' AND Name = 'Store')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bff72339-ce48-45bf-b264-ddbd30036949',
            '197A8933-4EE9-4278-B2FD-A56A79EF29F9', -- Entity: Parcel Burden Shifts
            100057,
            'Store',
            'Store',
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
               WHERE ID = 'B666606D-1C64-43BE-9FC3-385112B78352'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'B666606D-1C64-43BE-9FC3-385112B78352'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '31420C97-5B5D-4F8D-BC99-6388D03F7E5A'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '910208D1-11F0-4D26-A681-CF825FEDA8B0'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'A0AFD964-9383-4003-9468-FA4CCFEF30D8'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '7874ECE8-899F-4E67-85C0-070A169EC34E'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '8CD9C9D1-3A0D-4F74-BA50-14BDF2CAF109'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '98D4150A-9A9C-46F2-8F7F-A41574F26857'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'ED6777F8-9435-4904-ADBD-EA72ADDDFEA4'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'B666606D-1C64-43BE-9FC3-385112B78352'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '31420C97-5B5D-4F8D-BC99-6388D03F7E5A'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = 'B666606D-1C64-43BE-9FC3-385112B78352'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '31420C97-5B5D-4F8D-BC99-6388D03F7E5A'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = '6F1C4096-E110-4E07-93C8-891F5C449F4F'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '6F1C4096-E110-4E07-93C8-891F5C449F4F'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '29FDEE3E-E7D1-477A-B7EA-720E4318D60E'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '0DB980B6-B5A7-4F53-B999-8732BF12DBEA'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '49036B38-04BE-4832-9ADC-FCD4CC645EA5'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '5B7251C3-5032-4E53-912F-739D54267A43'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '6F1C4096-E110-4E07-93C8-891F5C449F4F'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '29FDEE3E-E7D1-477A-B7EA-720E4318D60E'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '5B7251C3-5032-4E53-912F-739D54267A43'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '6F1C4096-E110-4E07-93C8-891F5C449F4F'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '29FDEE3E-E7D1-477A-B7EA-720E4318D60E'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = '20C666FB-D445-4EB6-9A35-3FDF0C31E57E'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '20C666FB-D445-4EB6-9A35-3FDF0C31E57E'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '97846F6D-2665-41C5-AB8C-DFCDE35042C4'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '5E81EC4D-320D-4C6F-8DB4-EDA31D91BB4B'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '72D3DC88-7DE9-4DE0-AEB8-A32FAD5CC444'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '2F718067-705C-4665-9544-71F008B52A2F'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '7DE91429-7A39-403C-8D78-351630D2204E'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '20C666FB-D445-4EB6-9A35-3FDF0C31E57E'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '97846F6D-2665-41C5-AB8C-DFCDE35042C4'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '72D3DC88-7DE9-4DE0-AEB8-A32FAD5CC444'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '2A3B6A4C-D850-4F4E-83E2-434132439C69'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'B0A6EE85-5095-482B-B252-2E5AE50D032B'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '20C666FB-D445-4EB6-9A35-3FDF0C31E57E'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '97846F6D-2665-41C5-AB8C-DFCDE35042C4'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 13 fields */

-- UPDATE Entity Field Category Info Parcel Settlements.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Settlement Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0CDA322A-A864-455C-8BED-93503F22A496' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.StateParcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Settlement Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = '6F1C4096-E110-4E07-93C8-891F5C449F4F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.County 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Settlement Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoStateProvince',
   CodeType = NULL
WHERE 
   ID = '29FDEE3E-E7D1-477A-B7EA-720E4318D60E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.StoreID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Settlement Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Store',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C47AC958-05B3-41CE-94DA-B79BBC5BCDD7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.Store 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Settlement Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Store Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9B6BFBFA-D2B5-44B5-AD30-53E67D337F6A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.SettlementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Settlement Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Settlement Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0DB980B6-B5A7-4F53-B999-8732BF12DBEA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.AgreedPSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Settlement Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Agreed Price Per Square Foot',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '49036B38-04BE-4832-9ADC-FCD4CC645EA5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.SettlementStatement 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Settlement Documentation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5B7251C3-5032-4E53-912F-739D54267A43' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.Note 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Settlement Documentation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C97A4A6F-D90B-48E2-BBE1-8E38533BE772' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.SourceFile 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Settlement Documentation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '89BF8149-6806-4BA5-8C14-7866DB6BB78D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.ImportedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A4FC4A90-5FC3-41EA-97EF-E9C07E01849B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DF2DDEC2-4216-4F1E-9B31-606C74EA54BA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9E70B9C4-D227-47DB-A7B0-623FD7D535C3' AND AutoUpdateCategory = 1;

/* Set SupportsGeoCoding = true for Parcel Settlements */

            UPDATE [${flyway:defaultSchema}].[Entity]
            SET [SupportsGeoCoding] = 1
            WHERE [ID] = '222B6445-D3DC-437A-8360-116558BE9718' AND [AutoUpdateSupportsGeoCoding] = 1;

/* Set entity icon to fa fa-file-contract */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-file-contract', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '222B6445-D3DC-437A-8360-116558BE9718';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('c7e7a23d-c943-4ce5-8cf1-9806baf8e4b6', '222B6445-D3DC-437A-8360-116558BE9718', 'FieldCategoryInfo', '{"Settlement Identification":{"icon":"fa fa-identification-card","description":"Identifiers and location information for the settlement including parcel number, county, and store"},"Settlement Values":{"icon":"fa fa-dollar-sign","description":"Monetary settlement figures including assessed value and price per square foot benchmarks"},"Settlement Documentation":{"icon":"fa fa-file-alt","description":"Source documents and notes providing audit trail and context for the settlement"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('1cbe8418-9b72-491c-ad87-9ea8ff62f0ab', '222B6445-D3DC-437A-8360-116558BE9718', 'FieldCategoryIcons', '{"Settlement Identification":"fa fa-identification-card","Settlement Values":"fa fa-dollar-sign","Settlement Documentation":"fa fa-file-alt","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '222B6445-D3DC-437A-8360-116558BE9718';

/* Set categories for 21 fields */

-- UPDATE Entity Field Category Info Parcel Transfers.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transfer Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'EF45907E-4A73-48B2-8186-E59DD1A65E1B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.StateParcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transfer Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'State Parcel Number',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '20C666FB-D445-4EB6-9A35-3FDF0C31E57E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.County 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transfer Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '97846F6D-2665-41C5-AB8C-DFCDE35042C4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.DocID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transfer Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Document ID',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2A3B6A4C-D850-4F4E-83E2-434132439C69' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.BookPage 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transfer Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Book and Page',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B0A6EE85-5095-482B-B252-2E5AE50D032B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.SaleDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transfer Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5E81EC4D-320D-4C6F-8DB4-EDA31D91BB4B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.GranteeOrOwner 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transfer Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Grantee or Owner',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '72D3DC88-7DE9-4DE0-AEB8-A32FAD5CC444' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.DeedCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transfer Details',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '2F718067-705C-4665-9544-71F008B52A2F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.VacantOrImproved 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transfer Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Vacant or Improved',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4A1B8519-0174-4C7F-A010-FC83529CCA9C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.MultiParcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transfer Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Multi-Parcel Sale',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DA08BCD8-EE52-4B2C-BDFB-3A8ACB01D7A2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.SalePrice 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Pricing and Valuation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7DE91429-7A39-403C-8D78-351630D2204E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.SalePSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Pricing and Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Sale Price Per Square Foot',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '96B0D04A-BD35-498B-87CC-BFC0EFD8A56D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.PriceSource 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Pricing and Valuation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '37FD9762-33B3-4411-BA0F-A951424AF3EA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.CompQuality 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Comparability Assessment',
   GeneratedFormSection = 'Category',
   DisplayName = 'Comparable Quality',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7F5234B9-5546-4165-B845-562F7915BBDA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.CompNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Comparability Assessment',
   GeneratedFormSection = 'Category',
   DisplayName = 'Comparability Note',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '48DCDBB1-7399-4DDA-915E-EA1862409D35' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.StoreID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Store Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'Store',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CB736ACC-08F7-4AB5-B840-BF659EC21E2A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.Store 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Store Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'Store Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4FD3D4F6-E27D-4D2A-A44F-6B3C3D86BD23' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.SourceFile 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source Documentation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F9199643-1F69-4A1D-A90A-A573D5F8041B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.ImportedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C3F261D1-8000-4B72-9202-9C0E1CE4382F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '91B94ACA-4F1C-4386-A710-D30214F5A380' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '40516B73-BA5A-4C36-94B4-DC9129A26D33' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-file-contract */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-file-contract', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '9535EB45-1CCB-4543-859C-3F13CA270E52';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('09d63496-c00f-468e-b51d-04ebb676a92a', '9535EB45-1CCB-4543-859C-3F13CA270E52', 'FieldCategoryInfo', '{"Transfer Identification":{"icon":"fa fa-fingerprint","description":"Unique identifiers and reference numbers for the parcel transfer record"},"Transfer Details":{"icon":"fa fa-file-contract","description":"Core transfer information including date, parties, deed type, and property status"},"Pricing and Valuation":{"icon":"fa fa-dollar-sign","description":"Sale price, per-square-foot valuation, and pricing source information"},"Comparability Assessment":{"icon":"fa fa-check-circle","description":"Quality assessment and notes for use as comparable sales data"},"Store Reference":{"icon":"fa fa-store","description":"Store location identifier linked to this parcel transfer"},"Source Documentation":{"icon":"fa fa-file-alt","description":"Source record card and file path information"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking timestamps"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('d9e0b04f-5a29-45f0-8fef-ad3be83bf833', '9535EB45-1CCB-4543-859C-3F13CA270E52', 'FieldCategoryIcons', '{"Transfer Identification":"fa fa-fingerprint","Transfer Details":"fa fa-file-contract","Pricing and Valuation":"fa fa-dollar-sign","Comparability Assessment":"fa fa-check-circle","Store Reference":"fa fa-store","Source Documentation":"fa fa-file-alt","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '9535EB45-1CCB-4543-859C-3F13CA270E52';

/* Set categories for 29 fields */

-- UPDATE Entity Field Category Info Parcel Burden Shifts.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '324B733E-D085-4149-83C2-B3CC8D79921F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.StoreID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Assessment Overview',
   GeneratedFormSection = 'Category',
   DisplayName = 'Store',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A78C8371-DFE4-4481-8CD1-15775C6E5B53' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.StateParcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Assessment Overview',
   GeneratedFormSection = 'Category',
   DisplayName = 'State Parcel Number',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = 'B666606D-1C64-43BE-9FC3-385112B78352' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.County 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Assessment Overview',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '31420C97-5B5D-4F8D-BC99-6388D03F7E5A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Assessment Overview',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '910208D1-11F0-4D26-A681-CF825FEDA8B0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.PropertyClass 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Assessment Overview',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '7F01C6BE-B1FC-42B5-A631-C9232F0E60DA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.PriorAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Value Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Prior Year Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D31437C5-E9B0-4905-8DF4-848E72923C11' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.CurrentAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Value Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Current Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '29B08CDC-2746-4A0F-B6EC-CB8A0434AB08' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.CertifiedAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Value Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Certified Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E3CEA54B-6C39-4B7F-A76D-B31B519577B6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.AVIncrease 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Value Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Assessed Value Increase',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A0AFD964-9383-4003-9468-FA4CCFEF30D8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.PctIncrease 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Value Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Percentage Increase',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7874ECE8-899F-4E67-85C0-070A169EC34E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.InRowPriorAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Value Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'In-Row Prior Year AV',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '68316058-6D27-4E31-B339-22148AE1F0B0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.BaselineAgreement 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Burden Shift Assessment',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1EF5F4AA-342A-46AD-A4FE-F256A3A0A89B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.ReasonCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Burden Shift Assessment',
   GeneratedFormSection = 'Category',
   DisplayName = 'Change Reason Code',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = 'A1CC9CE1-F22C-4405-B252-830FFC894095' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.Band 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Burden Shift Assessment',
   GeneratedFormSection = 'Category',
   DisplayName = 'Magnitude Band',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'ADA3DDA5-1AEC-4461-9D04-DA7597084267' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.Usability 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Burden Shift Assessment',
   GeneratedFormSection = 'Category',
   DisplayName = 'Usability Status',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8CD9C9D1-3A0D-4F74-BA50-14BDF2CAF109' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.AVStatus 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Burden Shift Assessment',
   GeneratedFormSection = 'Category',
   DisplayName = 'Value Status',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '98D4150A-9A9C-46F2-8F7F-A41574F26857' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.Actionable 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Burden Shift Assessment',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'ED6777F8-9435-4904-ADBD-EA72ADDDFEA4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.BuildingSqFt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Per-Square-Foot Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Building Square Feet',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '172470D6-61E4-49E0-A26C-9D26932046F5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.PriorAVPSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Per-Square-Foot Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Prior Year AV Per SF',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '993F4EDB-B8FC-4DFC-9569-32CA3200334A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.CurrentAVPSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Per-Square-Foot Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Current AV Per SF',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '840B582B-0CD2-4E54-83F3-78991B6F536E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.Posture 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Per-Square-Foot Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Strategic Posture',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '504ACAB0-2C1C-4209-ACCC-0E423C52FE87' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.PriorSettlementAtOrBelow 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Settlement History',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2F1C187F-3DD3-496A-A595-EA9B92A83214' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.ZoningExceptionUntested 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Case Documentation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '46F9C1A2-63CA-4643-83B1-B2C1F7DDF5A9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.SourceFile 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '41409413-6568-4B8A-B24C-211F320572AC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.ImportedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5E494DCB-5378-404A-A6F9-4C4FA86607B4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '41411DF5-F532-434E-9442-F8FB2B06BC66' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4702E159-9054-4052-A558-09C732942C61' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Burden Shifts.Store 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Assessment Overview',
   GeneratedFormSection = 'Category',
   DisplayName = 'Store Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BFF72339-CE48-45BF-B264-DDBD30036949' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-building */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-building', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '197A8933-4EE9-4278-B2FD-A56A79EF29F9';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('77d50318-827b-4440-9563-f4d7211a3443', '197A8933-4EE9-4278-B2FD-A56A79EF29F9', 'FieldCategoryInfo', '{"Parcel Assessment Overview":{"icon":"fa fa-map-marker-alt","description":"Parcel identification, location, and assessment period information"},"Assessed Value Analysis":{"icon":"fa fa-dollar-sign","description":"Assessed values across multiple stages and increase calculations"},"Burden Shift Assessment":{"icon":"fa fa-balance-scale","reason":"Burden shift case classification and actionability determination","description":"Burden shift case analysis including baseline validation, magnitude banding, usability, and resolution status"},"Per-Square-Foot Analysis":{"icon":"fa fa-ruler-combined","description":"Per-square-foot metrics and strategic positioning against $50/SF benchmark"},"Settlement History":{"icon":"fa fa-handshake","description":"Prior settlement evidence establishing county valuation concessions"},"Case Documentation":{"icon":"fa fa-clipboard-list","description":"Manual verification flags and case documentation requirements"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit, data lineage, and technical tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('c93a3418-cbb7-4fcf-80df-3861538bce10', '197A8933-4EE9-4278-B2FD-A56A79EF29F9', 'FieldCategoryIcons', '{"Parcel Assessment Overview":"fa fa-map-marker-alt","Assessed Value Analysis":"fa fa-dollar-sign","Burden Shift Assessment":"fa fa-balance-scale","Per-Square-Foot Analysis":"fa fa-ruler-combined","Settlement History":"fa fa-handshake","Case Documentation":"fa fa-clipboard-list","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '197A8933-4EE9-4278-B2FD-A56A79EF29F9';

/* Index for Foreign Keys for ParcelSettlement */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Settlements
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key StoreID in table ParcelSettlement
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ParcelSettlement_StoreID' 
    AND object_id = OBJECT_ID('[big_box_retail].[ParcelSettlement]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ParcelSettlement_StoreID ON [big_box_retail].[ParcelSettlement] ([StoreID]);

/* Base View SQL for Parcel Settlements */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Settlements
-- Item: vwParcelSettlements
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Parcel Settlements
-----               SCHEMA:      big_box_retail
-----               BASE TABLE:  ParcelSettlement
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[vwParcelSettlements]', 'V') IS NOT NULL
    DROP VIEW [big_box_retail].[vwParcelSettlements];
GO

CREATE VIEW [big_box_retail].[vwParcelSettlements]
AS
SELECT
    p.*,
    bigboxretailStore_StoreID.[Brand] AS [Store],
    ${flyway:defaultSchema}_rgc.[Latitude] AS [${flyway:defaultSchema}_Latitude],
    ${flyway:defaultSchema}_rgc.[Longitude] AS [${flyway:defaultSchema}_Longitude]
FROM
    [big_box_retail].[ParcelSettlement] AS p
LEFT OUTER JOIN
    [big_box_retail].[Store] AS bigboxretailStore_StoreID
  ON
    [p].[StoreID] = bigboxretailStore_StoreID.[ID]
LEFT OUTER JOIN
    [${flyway:defaultSchema}].[vwRecordGeoCodes] AS ${flyway:defaultSchema}_rgc
  ON
    ${flyway:defaultSchema}_rgc.[EntityID] = '222B6445-D3DC-437A-8360-116558BE9718'
    AND ${flyway:defaultSchema}_rgc.[RecordID] = CAST([p].[ID] AS NVARCHAR(450))
    AND ${flyway:defaultSchema}_rgc.[LocationType] = 'Primary'
GO
GRANT SELECT ON [big_box_retail].[vwParcelSettlements] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Parcel Settlements */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Settlements
-- Item: Permissions for vwParcelSettlements
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [big_box_retail].[vwParcelSettlements] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Parcel Settlements */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Settlements
-- Item: spCreateParcelSettlement
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR ParcelSettlement
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spCreateParcelSettlement]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spCreateParcelSettlement];
GO

CREATE PROCEDURE [big_box_retail].[spCreateParcelSettlement]
    @ID uniqueidentifier = NULL,
    @StoreID_Clear bit = 0,
    @StoreID uniqueidentifier = NULL,
    @StateParcel nvarchar(30),
    @County nvarchar(50),
    @SettlementAV_Clear bit = 0,
    @SettlementAV money = NULL,
    @AgreedPSF_Clear bit = 0,
    @AgreedPSF decimal(10, 2) = NULL,
    @SettlementStatement_Clear bit = 0,
    @SettlementStatement nvarchar(300) = NULL,
    @Note_Clear bit = 0,
    @Note nvarchar(500) = NULL,
    @SourceFile nvarchar(300),
    @ImportedAt datetimeoffset
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [big_box_retail].[ParcelSettlement]
            (
                [ID],
                [StoreID],
                [StateParcel],
                [County],
                [SettlementAV],
                [AgreedPSF],
                [SettlementStatement],
                [Note],
                [SourceFile],
                [ImportedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                CASE WHEN @StoreID_Clear = 1 THEN NULL ELSE ISNULL(@StoreID, NULL) END,
                @StateParcel,
                @County,
                CASE WHEN @SettlementAV_Clear = 1 THEN NULL ELSE ISNULL(@SettlementAV, NULL) END,
                CASE WHEN @AgreedPSF_Clear = 1 THEN NULL ELSE ISNULL(@AgreedPSF, NULL) END,
                CASE WHEN @SettlementStatement_Clear = 1 THEN NULL ELSE ISNULL(@SettlementStatement, NULL) END,
                CASE WHEN @Note_Clear = 1 THEN NULL ELSE ISNULL(@Note, NULL) END,
                @SourceFile,
                @ImportedAt
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [big_box_retail].[ParcelSettlement]
            (
                [StoreID],
                [StateParcel],
                [County],
                [SettlementAV],
                [AgreedPSF],
                [SettlementStatement],
                [Note],
                [SourceFile],
                [ImportedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                CASE WHEN @StoreID_Clear = 1 THEN NULL ELSE ISNULL(@StoreID, NULL) END,
                @StateParcel,
                @County,
                CASE WHEN @SettlementAV_Clear = 1 THEN NULL ELSE ISNULL(@SettlementAV, NULL) END,
                CASE WHEN @AgreedPSF_Clear = 1 THEN NULL ELSE ISNULL(@AgreedPSF, NULL) END,
                CASE WHEN @SettlementStatement_Clear = 1 THEN NULL ELSE ISNULL(@SettlementStatement, NULL) END,
                CASE WHEN @Note_Clear = 1 THEN NULL ELSE ISNULL(@Note, NULL) END,
                @SourceFile,
                @ImportedAt
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [big_box_retail].[vwParcelSettlements] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [big_box_retail].[spCreateParcelSettlement] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Parcel Settlements */

GRANT EXECUTE ON [big_box_retail].[spCreateParcelSettlement] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Parcel Settlements */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Settlements
-- Item: spUpdateParcelSettlement
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR ParcelSettlement
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spUpdateParcelSettlement]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spUpdateParcelSettlement];
GO

CREATE PROCEDURE [big_box_retail].[spUpdateParcelSettlement]
    @ID uniqueidentifier,
    @StoreID_Clear bit = 0,
    @StoreID uniqueidentifier = NULL,
    @StateParcel nvarchar(30) = NULL,
    @County nvarchar(50) = NULL,
    @SettlementAV_Clear bit = 0,
    @SettlementAV money = NULL,
    @AgreedPSF_Clear bit = 0,
    @AgreedPSF decimal(10, 2) = NULL,
    @SettlementStatement_Clear bit = 0,
    @SettlementStatement nvarchar(300) = NULL,
    @Note_Clear bit = 0,
    @Note nvarchar(500) = NULL,
    @SourceFile nvarchar(300) = NULL,
    @ImportedAt datetimeoffset = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [big_box_retail].[ParcelSettlement]
    SET
        [StoreID] = CASE WHEN @StoreID_Clear = 1 THEN NULL ELSE ISNULL(@StoreID, [StoreID]) END,
        [StateParcel] = ISNULL(@StateParcel, [StateParcel]),
        [County] = ISNULL(@County, [County]),
        [SettlementAV] = CASE WHEN @SettlementAV_Clear = 1 THEN NULL ELSE ISNULL(@SettlementAV, [SettlementAV]) END,
        [AgreedPSF] = CASE WHEN @AgreedPSF_Clear = 1 THEN NULL ELSE ISNULL(@AgreedPSF, [AgreedPSF]) END,
        [SettlementStatement] = CASE WHEN @SettlementStatement_Clear = 1 THEN NULL ELSE ISNULL(@SettlementStatement, [SettlementStatement]) END,
        [Note] = CASE WHEN @Note_Clear = 1 THEN NULL ELSE ISNULL(@Note, [Note]) END,
        [SourceFile] = ISNULL(@SourceFile, [SourceFile]),
        [ImportedAt] = ISNULL(@ImportedAt, [ImportedAt])
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [big_box_retail].[vwParcelSettlements] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [big_box_retail].[vwParcelSettlements]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [big_box_retail].[spUpdateParcelSettlement] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the ParcelSettlement table
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[trgUpdateParcelSettlement]', 'TR') IS NOT NULL
    DROP TRIGGER [big_box_retail].[trgUpdateParcelSettlement];
GO
CREATE TRIGGER [big_box_retail].trgUpdateParcelSettlement
ON [big_box_retail].[ParcelSettlement]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [big_box_retail].[ParcelSettlement]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [big_box_retail].[ParcelSettlement] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Parcel Settlements */

GRANT EXECUTE ON [big_box_retail].[spUpdateParcelSettlement] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Parcel Settlements */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Settlements
-- Item: spDeleteParcelSettlement
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR ParcelSettlement
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spDeleteParcelSettlement]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spDeleteParcelSettlement];
GO

CREATE PROCEDURE [big_box_retail].[spDeleteParcelSettlement]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [big_box_retail].[ParcelSettlement]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [big_box_retail].[spDeleteParcelSettlement] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Parcel Settlements */

GRANT EXECUTE ON [big_box_retail].[spDeleteParcelSettlement] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bdc8a09c-965a-47ee-819d-9671a524ce73' OR (EntityID = '222B6445-D3DC-437A-8360-116558BE9718' AND Name = '${flyway:defaultSchema}_Latitude')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bdc8a09c-965a-47ee-819d-9671a524ce73',
            '222B6445-D3DC-437A-8360-116558BE9718', -- Entity: Parcel Settlements
            100027,
            '${flyway:defaultSchema}_Latitude',
            'Mj Latitude',
            NULL,
            'decimal',
            9,
            10,
            6,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '208e6899-9235-4d7d-8940-aa09052099b7' OR (EntityID = '222B6445-D3DC-437A-8360-116558BE9718' AND Name = '${flyway:defaultSchema}_Longitude')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '208e6899-9235-4d7d-8940-aa09052099b7',
            '222B6445-D3DC-437A-8360-116558BE9718', -- Entity: Parcel Settlements
            100028,
            '${flyway:defaultSchema}_Longitude',
            'Mj Longitude',
            NULL,
            'decimal',
            9,
            10,
            6,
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
UPDATE [${flyway:defaultSchema}].[EntityField] SET [ExtendedType] = 'GeoLatitude' WHERE [Name] = '${flyway:defaultSchema}_Latitude' AND [ExtendedType] IS NULL AND [EntityID] IN ('222B6445-D3DC-437A-8360-116558BE9718');

/* Set ExtendedType=GeoLongitude on virtual geo fields */
UPDATE [${flyway:defaultSchema}].[EntityField] SET [ExtendedType] = 'GeoLongitude' WHERE [Name] = '${flyway:defaultSchema}_Longitude' AND [ExtendedType] IS NULL AND [EntityID] IN ('222B6445-D3DC-437A-8360-116558BE9718');

