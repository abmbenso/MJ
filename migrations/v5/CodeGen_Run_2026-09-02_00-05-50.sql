/* SQL generated to create new entity Prospects */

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
         '368be49c-08f6-454d-8047-e4f371e13598',
         'Prospects',
         NULL,
         'A flagged prospecting target -- one operating company we are pursuing for property tax representation. Built over the Owner Prospects screen (scripts/build-owner-portfolios.js). Human-entered pipeline / workflow state; NOT a system of record. See docs/proposals/prospecting-crm.md.',
         NULL,
         'Prospect',
         'vwProspects',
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

/* SQL generated to add new entity Prospects to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '368be49c-08f6-454d-8047-e4f371e13598', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Prospects for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('368be49c-08f6-454d-8047-e4f371e13598', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Prospects for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('368be49c-08f6-454d-8047-e4f371e13598', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Prospects for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('368be49c-08f6-454d-8047-e4f371e13598', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity Prospect Contacts */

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
         '9c122992-5e7d-41f5-b859-f1a51b964246',
         'Prospect Contacts',
         NULL,
         'A decision-maker or influencer at a Prospect company -- asset manager, CFO, GC, principal, or the outside tax rep. KnownToFirm flags an existing Faegre relationship with this individual.',
         NULL,
         'ProspectContact',
         'vwProspectContacts',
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

/* SQL generated to add new entity Prospect Contacts to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '9c122992-5e7d-41f5-b859-f1a51b964246', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Prospect Contacts for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('9c122992-5e7d-41f5-b859-f1a51b964246', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Prospect Contacts for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('9c122992-5e7d-41f5-b859-f1a51b964246', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Prospect Contacts for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('9c122992-5e7d-41f5-b859-f1a51b964246', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity Prospect Parcels */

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
         '76a256a4-35a2-4d45-b802-b94264c341c1',
         'Prospect Parcels',
         NULL,
         'A parcel attached to a Prospect. Disposition scopes the pursuit to specific parcels rather than the owner''s whole footprint (e.g. the Keystone reconciliation: only 3 of ~21 portfolio projects are actually owned -> the rest are Excluded with a note). IsTrigger marks the parcel/event that prompted identification.',
         NULL,
         'ProspectParcel',
         'vwProspectParcels',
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

/* SQL generated to add new entity Prospect Parcels to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '76a256a4-35a2-4d45-b802-b94264c341c1', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Prospect Parcels for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('76a256a4-35a2-4d45-b802-b94264c341c1', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Prospect Parcels for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('76a256a4-35a2-4d45-b802-b94264c341c1', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Prospect Parcels for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('76a256a4-35a2-4d45-b802-b94264c341c1', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity Prospect Activities */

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
         'a9935833-89a4-4732-8109-f5b4ec5caf77',
         'Prospect Activities',
         NULL,
         'A dated touch on a Prospect -- email, call, meeting, referral, proposal, RFP, internal note, conflict-check step, or a stage change. The outreach log.',
         NULL,
         'ProspectActivity',
         'vwProspectActivities',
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

/* SQL generated to add new entity Prospect Activities to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', 'a9935833-89a4-4732-8109-f5b4ec5caf77', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Prospect Activities for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('a9935833-89a4-4732-8109-f5b4ec5caf77', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Prospect Activities for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('a9935833-89a4-4732-8109-f5b4ec5caf77', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Prospect Activities for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('a9935833-89a4-4732-8109-f5b4ec5caf77', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity Prospect Tasks */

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
         '28da5b6f-80d5-4171-be11-b68ddbe924f4',
         'Prospect Tasks',
         NULL,
         'The outreach queue -- one actionable item per row. A "next step" logged on a ProspectActivity spawns a ProspectTask via SourceActivityID. Drives the My Queue view.',
         NULL,
         'ProspectTask',
         'vwProspectTasks',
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

/* SQL generated to add new entity Prospect Tasks to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '28da5b6f-80d5-4171-be11-b68ddbe924f4', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Prospect Tasks for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('28da5b6f-80d5-4171-be11-b68ddbe924f4', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Prospect Tasks for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('28da5b6f-80d5-4171-be11-b68ddbe924f4', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Prospect Tasks for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('28da5b6f-80d5-4171-be11-b68ddbe924f4', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity Prospect Snapshots */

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
         'a6f9d46f-f3c9-4e4b-8df0-a80a8a708ced',
         'Prospect Snapshots',
         NULL,
         'Point-in-time deal metrics for a Prospect, written by the portfolio job (scripts/sync-prospect-snapshots.js) on each build-owner-portfolios.js run -- never edited by hand. The two newest rows drive the "Scope changed" view (parcel added/sold, AV moved >10%, a repped parcel went un-repped, opportunity crossed a threshold).',
         NULL,
         'ProspectSnapshot',
         'vwProspectSnapshots',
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

/* SQL generated to add new entity Prospect Snapshots to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', 'a6f9d46f-f3c9-4e4b-8df0-a80a8a708ced', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Prospect Snapshots for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('a6f9d46f-f3c9-4e4b-8df0-a80a8a708ced', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Prospect Snapshots for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('a6f9d46f-f3c9-4e4b-8df0-a80a8a708ced', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Prospect Snapshots for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('a6f9d46f-f3c9-4e4b-8df0-a80a8a708ced', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to drop default existing default constraints in entity indiana_tax.ProspectSnapshot */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'ProspectSnapshot'
AND c.name = '__mj_CreatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[ProspectSnapshot] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_CreatedAt in entity indiana_tax.ProspectSnapshot */
ALTER TABLE [indiana_tax].[ProspectSnapshot] ADD CONSTRAINT [DF_indiana_tax_ProspectSnapshot___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.ProspectSnapshot */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'ProspectSnapshot'
AND c.name = '__mj_UpdatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[ProspectSnapshot] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_UpdatedAt in entity indiana_tax.ProspectSnapshot */
ALTER TABLE [indiana_tax].[ProspectSnapshot] ADD CONSTRAINT [DF_indiana_tax_ProspectSnapshot___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.ProspectTask */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'ProspectTask'
AND c.name = '__mj_CreatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[ProspectTask] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_CreatedAt in entity indiana_tax.ProspectTask */
ALTER TABLE [indiana_tax].[ProspectTask] ADD CONSTRAINT [DF_indiana_tax_ProspectTask___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.ProspectTask */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'ProspectTask'
AND c.name = '__mj_UpdatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[ProspectTask] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_UpdatedAt in entity indiana_tax.ProspectTask */
ALTER TABLE [indiana_tax].[ProspectTask] ADD CONSTRAINT [DF_indiana_tax_ProspectTask___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.ProspectParcel */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'ProspectParcel'
AND c.name = '__mj_CreatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[ProspectParcel] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_CreatedAt in entity indiana_tax.ProspectParcel */
ALTER TABLE [indiana_tax].[ProspectParcel] ADD CONSTRAINT [DF_indiana_tax_ProspectParcel___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.ProspectParcel */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'ProspectParcel'
AND c.name = '__mj_UpdatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[ProspectParcel] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_UpdatedAt in entity indiana_tax.ProspectParcel */
ALTER TABLE [indiana_tax].[ProspectParcel] ADD CONSTRAINT [DF_indiana_tax_ProspectParcel___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.Prospect */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'Prospect'
AND c.name = '__mj_CreatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[Prospect] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_CreatedAt in entity indiana_tax.Prospect */
ALTER TABLE [indiana_tax].[Prospect] ADD CONSTRAINT [DF_indiana_tax_Prospect___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.Prospect */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'Prospect'
AND c.name = '__mj_UpdatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[Prospect] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_UpdatedAt in entity indiana_tax.Prospect */
ALTER TABLE [indiana_tax].[Prospect] ADD CONSTRAINT [DF_indiana_tax_Prospect___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.ProspectContact */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'ProspectContact'
AND c.name = '__mj_CreatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[ProspectContact] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_CreatedAt in entity indiana_tax.ProspectContact */
ALTER TABLE [indiana_tax].[ProspectContact] ADD CONSTRAINT [DF_indiana_tax_ProspectContact___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.ProspectContact */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'ProspectContact'
AND c.name = '__mj_UpdatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[ProspectContact] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_UpdatedAt in entity indiana_tax.ProspectContact */
ALTER TABLE [indiana_tax].[ProspectContact] ADD CONSTRAINT [DF_indiana_tax_ProspectContact___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.ProspectActivity */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'ProspectActivity'
AND c.name = '__mj_CreatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[ProspectActivity] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_CreatedAt in entity indiana_tax.ProspectActivity */
ALTER TABLE [indiana_tax].[ProspectActivity] ADD CONSTRAINT [DF_indiana_tax_ProspectActivity___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.ProspectActivity */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'ProspectActivity'
AND c.name = '__mj_UpdatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[ProspectActivity] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_UpdatedAt in entity indiana_tax.ProspectActivity */
ALTER TABLE [indiana_tax].[ProspectActivity] ADD CONSTRAINT [DF_indiana_tax_ProspectActivity___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];

/* SQL text to insert 82 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a1093542-6533-4331-b296-581154cd2c94' OR (EntityID = 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a1093542-6533-4331-b296-581154cd2c94',
            'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED', -- Entity: Prospect Snapshots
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4e7727fe-9a97-48e1-823d-ffa34414abe4' OR (EntityID = 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED' AND Name = 'ProspectID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4e7727fe-9a97-48e1-823d-ffa34414abe4',
            'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED', -- Entity: Prospect Snapshots
            100002,
            'ProspectID',
            'Prospect ID',
            NULL,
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
            '368BE49C-08F6-454D-8047-E4F371E13598',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b7c5b6c9-f5e6-43db-b83a-f3b002e5a315' OR (EntityID = 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED' AND Name = 'SnapshotDate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b7c5b6c9-f5e6-43db-b83a-f3b002e5a315',
            'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED', -- Entity: Prospect Snapshots
            100003,
            'SnapshotDate',
            'Snapshot Date',
            NULL,
            'datetimeoffset',
            10,
            34,
            7,
            0,
            'sysdatetimeoffset()',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2be67777-c6b1-47d6-9ec1-ad8edcae5b49' OR (EntityID = 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED' AND Name = 'PortfolioRunTag')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2be67777-c6b1-47d6-9ec1-ad8edcae5b49',
            'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED', -- Entity: Prospect Snapshots
            100004,
            'PortfolioRunTag',
            'Portfolio Run Tag',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '46f8e0e2-0427-40c4-90c9-6255ad1efbad' OR (EntityID = 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED' AND Name = 'ParcelCount')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '46f8e0e2-0427-40c4-90c9-6255ad1efbad',
            'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED', -- Entity: Prospect Snapshots
            100005,
            'ParcelCount',
            'Parcel Count',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1ac272a5-f20c-404b-aaff-c5fbbdd5541d' OR (EntityID = 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED' AND Name = 'TotalAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1ac272a5-f20c-404b-aaff-c5fbbdd5541d',
            'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED', -- Entity: Prospect Snapshots
            100006,
            'TotalAV',
            'Total AV',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '225827f0-dc6a-495f-93b5-4f9d3325dd9f' OR (EntityID = 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED' AND Name = 'TotalTaxLiability')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '225827f0-dc6a-495f-93b5-4f9d3325dd9f',
            'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED', -- Entity: Prospect Snapshots
            100007,
            'TotalTaxLiability',
            'Total Tax Liability',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4a4ac91d-1ca3-4ee5-b079-640638364d02' OR (EntityID = 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED' AND Name = 'OpportunityAtAsk')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4a4ac91d-1ca3-4ee5-b079-640638364d02',
            'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED', -- Entity: Prospect Snapshots
            100008,
            'OpportunityAtAsk',
            'Opportunity At Ask',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '39d40718-b402-46b4-92e0-d964e678f44c' OR (EntityID = 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED' AND Name = 'OpportunityAtFloor')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '39d40718-b402-46b4-92e0-d964e678f44c',
            'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED', -- Entity: Prospect Snapshots
            100009,
            'OpportunityAtFloor',
            'Opportunity At Floor',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bde25666-2dd1-4746-9b92-1e358429e18b' OR (EntityID = 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED' AND Name = 'RepdParcelCount')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bde25666-2dd1-4746-9b92-1e358429e18b',
            'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED', -- Entity: Prospect Snapshots
            100010,
            'RepdParcelCount',
            'Repd Parcel Count',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '48eff641-7194-4edf-9c86-72d66510d1ce' OR (EntityID = 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED' AND Name = 'FreshParcelCount')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '48eff641-7194-4edf-9c86-72d66510d1ce',
            'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED', -- Entity: Prospect Snapshots
            100011,
            'FreshParcelCount',
            'Fresh Parcel Count',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4ea16e2b-169f-4b10-b558-797e3aa5327a' OR (EntityID = 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED' AND Name = 'AVYoYPct')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4ea16e2b-169f-4b10-b558-797e3aa5327a',
            'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED', -- Entity: Prospect Snapshots
            100012,
            'AVYoYPct',
            'AV Yo Y Pct',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1362af96-54da-47db-8558-9bb6685f6e61' OR (EntityID = 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1362af96-54da-47db-8558-9bb6685f6e61',
            'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED', -- Entity: Prospect Snapshots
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e596fe71-7b5b-47e6-869f-5c250406a394' OR (EntityID = 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e596fe71-7b5b-47e6-869f-5c250406a394',
            'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED', -- Entity: Prospect Snapshots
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'effdfd7b-2582-4db3-b533-61aaf322d116' OR (EntityID = '28DA5B6F-80D5-4171-BE11-B68DDBE924F4' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'effdfd7b-2582-4db3-b533-61aaf322d116',
            '28DA5B6F-80D5-4171-BE11-B68DDBE924F4', -- Entity: Prospect Tasks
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '048c8dba-bb7c-493b-855d-d498815c77b6' OR (EntityID = '28DA5B6F-80D5-4171-BE11-B68DDBE924F4' AND Name = 'ProspectID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '048c8dba-bb7c-493b-855d-d498815c77b6',
            '28DA5B6F-80D5-4171-BE11-B68DDBE924F4', -- Entity: Prospect Tasks
            100002,
            'ProspectID',
            'Prospect ID',
            NULL,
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
            '368BE49C-08F6-454D-8047-E4F371E13598',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6bddd0dc-df87-4482-b6b4-65c894237c04' OR (EntityID = '28DA5B6F-80D5-4171-BE11-B68DDBE924F4' AND Name = 'SourceActivityID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6bddd0dc-df87-4482-b6b4-65c894237c04',
            '28DA5B6F-80D5-4171-BE11-B68DDBE924F4', -- Entity: Prospect Tasks
            100003,
            'SourceActivityID',
            'Source Activity ID',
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
            'A9935833-89A4-4732-8109-F5B4EC5CAF77',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b090b681-5291-44b0-b5d7-ee8d3056fd0d' OR (EntityID = '28DA5B6F-80D5-4171-BE11-B68DDBE924F4' AND Name = 'Title')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b090b681-5291-44b0-b5d7-ee8d3056fd0d',
            '28DA5B6F-80D5-4171-BE11-B68DDBE924F4', -- Entity: Prospect Tasks
            100004,
            'Title',
            'Title',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e48969c7-d32d-45bd-be71-3162e7ba2e3d' OR (EntityID = '28DA5B6F-80D5-4171-BE11-B68DDBE924F4' AND Name = 'DueDate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e48969c7-d32d-45bd-be71-3162e7ba2e3d',
            '28DA5B6F-80D5-4171-BE11-B68DDBE924F4', -- Entity: Prospect Tasks
            100005,
            'DueDate',
            'Due Date',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e81b585f-4bae-4c79-af4a-58c3a7b1674d' OR (EntityID = '28DA5B6F-80D5-4171-BE11-B68DDBE924F4' AND Name = 'Assignee')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e81b585f-4bae-4c79-af4a-58c3a7b1674d',
            '28DA5B6F-80D5-4171-BE11-B68DDBE924F4', -- Entity: Prospect Tasks
            100006,
            'Assignee',
            'Assignee',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '86eb8a87-ff17-44f0-9a4f-6f26d6ca5526' OR (EntityID = '28DA5B6F-80D5-4171-BE11-B68DDBE924F4' AND Name = 'Status')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '86eb8a87-ff17-44f0-9a4f-6f26d6ca5526',
            '28DA5B6F-80D5-4171-BE11-B68DDBE924F4', -- Entity: Prospect Tasks
            100007,
            'Status',
            'Status',
            NULL,
            'nvarchar',
            40,
            0,
            0,
            0,
            'Open',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6fb7b3a9-9d27-4a82-b7a3-1af84c80a017' OR (EntityID = '28DA5B6F-80D5-4171-BE11-B68DDBE924F4' AND Name = 'CompletedDate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6fb7b3a9-9d27-4a82-b7a3-1af84c80a017',
            '28DA5B6F-80D5-4171-BE11-B68DDBE924F4', -- Entity: Prospect Tasks
            100008,
            'CompletedDate',
            'Completed Date',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5c85a292-e232-4c16-92af-e69bd6122278' OR (EntityID = '28DA5B6F-80D5-4171-BE11-B68DDBE924F4' AND Name = 'Notes')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5c85a292-e232-4c16-92af-e69bd6122278',
            '28DA5B6F-80D5-4171-BE11-B68DDBE924F4', -- Entity: Prospect Tasks
            100009,
            'Notes',
            'Notes',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7e9523c4-3ab9-4d0f-bb5a-9e5a1d977fca' OR (EntityID = '28DA5B6F-80D5-4171-BE11-B68DDBE924F4' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7e9523c4-3ab9-4d0f-bb5a-9e5a1d977fca',
            '28DA5B6F-80D5-4171-BE11-B68DDBE924F4', -- Entity: Prospect Tasks
            100010,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e535a5f8-914f-436b-b6b5-87b04dbb7be2' OR (EntityID = '28DA5B6F-80D5-4171-BE11-B68DDBE924F4' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e535a5f8-914f-436b-b6b5-87b04dbb7be2',
            '28DA5B6F-80D5-4171-BE11-B68DDBE924F4', -- Entity: Prospect Tasks
            100011,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd84011f3-737e-4840-8713-73f10129818b' OR (EntityID = '76A256A4-35A2-4D45-B802-B94264C341C1' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd84011f3-737e-4840-8713-73f10129818b',
            '76A256A4-35A2-4D45-B802-B94264C341C1', -- Entity: Prospect Parcels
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bd482906-2dad-46c3-9e89-2b5460651710' OR (EntityID = '76A256A4-35A2-4D45-B802-B94264C341C1' AND Name = 'ProspectID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bd482906-2dad-46c3-9e89-2b5460651710',
            '76A256A4-35A2-4D45-B802-B94264C341C1', -- Entity: Prospect Parcels
            100002,
            'ProspectID',
            'Prospect ID',
            NULL,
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
            '368BE49C-08F6-454D-8047-E4F371E13598',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5cb24337-cff0-4330-899b-4cdb9c05ad79' OR (EntityID = '76A256A4-35A2-4D45-B802-B94264C341C1' AND Name = 'ParcelID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5cb24337-cff0-4330-899b-4cdb9c05ad79',
            '76A256A4-35A2-4D45-B802-B94264C341C1', -- Entity: Prospect Parcels
            100003,
            'ParcelID',
            'Parcel ID',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '47ed7e41-c033-4104-b821-abc7c44ac095' OR (EntityID = '76A256A4-35A2-4D45-B802-B94264C341C1' AND Name = 'Disposition')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '47ed7e41-c033-4104-b821-abc7c44ac095',
            '76A256A4-35A2-4D45-B802-B94264C341C1', -- Entity: Prospect Parcels
            100004,
            'Disposition',
            'Disposition',
            'InScope | AlreadyRepresented | Excluded | Monitoring.',
            'nvarchar',
            80,
            0,
            0,
            0,
            'InScope',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '688de642-47ec-4c8f-b072-b39c77289f53' OR (EntityID = '76A256A4-35A2-4D45-B802-B94264C341C1' AND Name = 'DispositionNote')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '688de642-47ec-4c8f-b072-b39c77289f53',
            '76A256A4-35A2-4D45-B802-B94264C341C1', -- Entity: Prospect Parcels
            100005,
            'DispositionNote',
            'Disposition Note',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '66c97800-4a5f-4792-9871-005317b0c098' OR (EntityID = '76A256A4-35A2-4D45-B802-B94264C341C1' AND Name = 'IsTrigger')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '66c97800-4a5f-4792-9871-005317b0c098',
            '76A256A4-35A2-4D45-B802-B94264C341C1', -- Entity: Prospect Parcels
            100006,
            'IsTrigger',
            'Is Trigger',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2bd3846b-8961-4f31-a771-3b0dbaf0b786' OR (EntityID = '76A256A4-35A2-4D45-B802-B94264C341C1' AND Name = 'ExistingRep')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2bd3846b-8961-4f31-a771-3b0dbaf0b786',
            '76A256A4-35A2-4D45-B802-B94264C341C1', -- Entity: Prospect Parcels
            100007,
            'ExistingRep',
            'Existing Rep',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '184f9336-6ee6-4056-9188-42204ec85984' OR (EntityID = '76A256A4-35A2-4D45-B802-B94264C341C1' AND Name = 'SnapshotAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '184f9336-6ee6-4056-9188-42204ec85984',
            '76A256A4-35A2-4D45-B802-B94264C341C1', -- Entity: Prospect Parcels
            100008,
            'SnapshotAV',
            'Snapshot AV',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a04bc114-5563-4e78-8e25-dde184c23fdb' OR (EntityID = '76A256A4-35A2-4D45-B802-B94264C341C1' AND Name = 'SnapshotOpportunityAtAsk')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a04bc114-5563-4e78-8e25-dde184c23fdb',
            '76A256A4-35A2-4D45-B802-B94264C341C1', -- Entity: Prospect Parcels
            100009,
            'SnapshotOpportunityAtAsk',
            'Snapshot Opportunity At Ask',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e90b9172-015e-46b3-8c9f-0d8478ecec8e' OR (EntityID = '76A256A4-35A2-4D45-B802-B94264C341C1' AND Name = 'SnapshotOpportunityAtFloor')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e90b9172-015e-46b3-8c9f-0d8478ecec8e',
            '76A256A4-35A2-4D45-B802-B94264C341C1', -- Entity: Prospect Parcels
            100010,
            'SnapshotOpportunityAtFloor',
            'Snapshot Opportunity At Floor',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9a749a1c-1edf-4b10-b41f-21d59ee717e0' OR (EntityID = '76A256A4-35A2-4D45-B802-B94264C341C1' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9a749a1c-1edf-4b10-b41f-21d59ee717e0',
            '76A256A4-35A2-4D45-B802-B94264C341C1', -- Entity: Prospect Parcels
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b0e21bb6-9203-4b44-8ecc-1861d5e5dd1b' OR (EntityID = '76A256A4-35A2-4D45-B802-B94264C341C1' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b0e21bb6-9203-4b44-8ecc-1861d5e5dd1b',
            '76A256A4-35A2-4D45-B802-B94264C341C1', -- Entity: Prospect Parcels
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '17a51ce6-b4ee-4bb2-ae22-b90508aa15a5' OR (EntityID = '368BE49C-08F6-454D-8047-E4F371E13598' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '17a51ce6-b4ee-4bb2-ae22-b90508aa15a5',
            '368BE49C-08F6-454D-8047-E4F371E13598', -- Entity: Prospects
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b613603d-abf6-4573-a1f5-df57a39011f8' OR (EntityID = '368BE49C-08F6-454D-8047-E4F371E13598' AND Name = 'OwnerKey')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b613603d-abf6-4573-a1f5-df57a39011f8',
            '368BE49C-08F6-454D-8047-E4F371E13598', -- Entity: Prospects
            100002,
            'OwnerKey',
            'Owner Key',
            'Stable join key = normalized ParcelOwnerResolved.CoStarTrueOwner (fallback: MailKey + normalized RawOwnerName). This -- not a regenerated row id -- is what re-links a prospect to the portfolio screen across re-runs. Unique.',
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
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4524c5c5-2d48-44d5-89e0-c51d256edccf' OR (EntityID = '368BE49C-08F6-454D-8047-E4F371E13598' AND Name = 'DisplayName')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4524c5c5-2d48-44d5-89e0-c51d256edccf',
            '368BE49C-08F6-454D-8047-E4F371E13598', -- Entity: Prospects
            100003,
            'DisplayName',
            'Display Name',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '08fc9d70-9964-4256-9693-b6be39511341' OR (EntityID = '368BE49C-08F6-454D-8047-E4F371E13598' AND Name = 'RelationshipType')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '08fc9d70-9964-4256-9693-b6be39511341',
            '368BE49C-08F6-454D-8047-E4F371E13598', -- Entity: Prospects
            100004,
            'RelationshipType',
            'Relationship Type',
            'Cold | ExistingClientExpand | CompetitorRepped | FormerClient | Unknown. The routing signal: ExistingClientExpand (e.g. Keystone, Square Deal show "Represented by FAEGRE DRINKER" in the screen) goes to the relationship partner as cross-sell, not cold outreach.',
            'nvarchar',
            60,
            0,
            0,
            0,
            'Unknown',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ba554cee-b2f5-46a6-9649-1e4cca9c224b' OR (EntityID = '368BE49C-08F6-454D-8047-E4F371E13598' AND Name = 'Stage')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ba554cee-b2f5-46a6-9649-1e4cca9c224b',
            '368BE49C-08F6-454D-8047-E4F371E13598', -- Entity: Prospects
            100005,
            'Stage',
            'Stage',
            'Pipeline stage. May not advance past Qualified until ConflictCheckStatus is Cleared or Waived.',
            'nvarchar',
            60,
            0,
            0,
            0,
            'Identified',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1950dd9f-8c87-4164-bf18-f64b70531ba7' OR (EntityID = '368BE49C-08F6-454D-8047-E4F371E13598' AND Name = 'StageEnteredDate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1950dd9f-8c87-4164-bf18-f64b70531ba7',
            '368BE49C-08F6-454D-8047-E4F371E13598', -- Entity: Prospects
            100006,
            'StageEnteredDate',
            'Stage Entered Date',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '03887dcb-40e6-4187-bffa-c5ea0f249e4f' OR (EntityID = '368BE49C-08F6-454D-8047-E4F371E13598' AND Name = 'Priority')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '03887dcb-40e6-4187-bffa-c5ea0f249e4f',
            '368BE49C-08F6-454D-8047-E4F371E13598', -- Entity: Prospects
            100007,
            'Priority',
            'Priority',
            NULL,
            'nvarchar',
            20,
            0,
            0,
            0,
            'Medium',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ce63cbbe-a894-4efc-b159-e45d50a975e0' OR (EntityID = '368BE49C-08F6-454D-8047-E4F371E13598' AND Name = 'AssignedTo')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ce63cbbe-a894-4efc-b159-e45d50a975e0',
            '368BE49C-08F6-454D-8047-E4F371E13598', -- Entity: Prospects
            100008,
            'AssignedTo',
            'Assigned To',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8e85aa5d-a112-4a05-9254-4c1d1a6cec4c' OR (EntityID = '368BE49C-08F6-454D-8047-E4F371E13598' AND Name = 'IdentifiedDate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '8e85aa5d-a112-4a05-9254-4c1d1a6cec4c',
            '368BE49C-08F6-454D-8047-E4F371E13598', -- Entity: Prospects
            100009,
            'IdentifiedDate',
            'Identified Date',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2559a900-94b1-4cae-ae28-5b14b8134325' OR (EntityID = '368BE49C-08F6-454D-8047-E4F371E13598' AND Name = 'IdentificationSource')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2559a900-94b1-4cae-ae28-5b14b8134325',
            '368BE49C-08F6-454D-8047-E4F371E13598', -- Entity: Prospects
            100010,
            'IdentificationSource',
            'Identification Source',
            NULL,
            'nvarchar',
            240,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '64322485-3ee5-4e10-b0e0-4cd92a127be1' OR (EntityID = '368BE49C-08F6-454D-8047-E4F371E13598' AND Name = 'NextActionDate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '64322485-3ee5-4e10-b0e0-4cd92a127be1',
            '368BE49C-08F6-454D-8047-E4F371E13598', -- Entity: Prospects
            100011,
            'NextActionDate',
            'Next Action Date',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1933d9a2-d3c0-4d46-a059-5f4a0778d4e6' OR (EntityID = '368BE49C-08F6-454D-8047-E4F371E13598' AND Name = 'ConflictCheckStatus')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1933d9a2-d3c0-4d46-a059-5f4a0778d4e6',
            '368BE49C-08F6-454D-8047-E4F371E13598', -- Entity: Prospects
            100012,
            'ConflictCheckStatus',
            'Conflict Check Status',
            NULL,
            'nvarchar',
            60,
            0,
            0,
            0,
            'NotStarted',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a167dacd-a436-4a4f-9603-e03bb074ac01' OR (EntityID = '368BE49C-08F6-454D-8047-E4F371E13598' AND Name = 'ConflictCheckNote')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a167dacd-a436-4a4f-9603-e03bb074ac01',
            '368BE49C-08F6-454D-8047-E4F371E13598', -- Entity: Prospects
            100013,
            'ConflictCheckNote',
            'Conflict Check Note',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '25f349e8-fb03-48ad-adf9-f06fde44e55b' OR (EntityID = '368BE49C-08F6-454D-8047-E4F371E13598' AND Name = 'Thesis')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '25f349e8-fb03-48ad-adf9-f06fde44e55b',
            '368BE49C-08F6-454D-8047-E4F371E13598', -- Entity: Prospects
            100014,
            'Thesis',
            'Thesis',
            'Free text -- the reason this target was flagged, e.g. "bought the Sheraton (1097651) below the 2026 AV; 9 Marion parcels, $135M AV".',
            'nvarchar',
            4000,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cc228b04-ecca-4061-87c6-76be3524781d' OR (EntityID = '368BE49C-08F6-454D-8047-E4F371E13598' AND Name = 'EstimatedOpportunityAtAsk')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'cc228b04-ecca-4061-87c6-76be3524781d',
            '368BE49C-08F6-454D-8047-E4F371E13598', -- Entity: Prospects
            100015,
            'EstimatedOpportunityAtAsk',
            'Estimated Opportunity At Ask',
            'Convenience copy of the most recent ProspectSnapshot.OpportunityAtAsk, maintained by scripts/sync-prospect-snapshots.js, so the pipeline can be sorted by dollars without a join.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f4845279-2a2e-4afc-a01a-d41b96e1b2e0' OR (EntityID = '368BE49C-08F6-454D-8047-E4F371E13598' AND Name = 'Status')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f4845279-2a2e-4afc-a01a-d41b96e1b2e0',
            '368BE49C-08F6-454D-8047-E4F371E13598', -- Entity: Prospects
            100016,
            'Status',
            'Status',
            NULL,
            'nvarchar',
            40,
            0,
            0,
            0,
            'Open',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a4aa9dd4-d2f2-4240-9494-47b045e3ab5f' OR (EntityID = '368BE49C-08F6-454D-8047-E4F371E13598' AND Name = 'ClosedDate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a4aa9dd4-d2f2-4240-9494-47b045e3ab5f',
            '368BE49C-08F6-454D-8047-E4F371E13598', -- Entity: Prospects
            100017,
            'ClosedDate',
            'Closed Date',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2de36722-7fe7-4097-9aa3-889469bd3b38' OR (EntityID = '368BE49C-08F6-454D-8047-E4F371E13598' AND Name = 'ClosedReason')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2de36722-7fe7-4097-9aa3-889469bd3b38',
            '368BE49C-08F6-454D-8047-E4F371E13598', -- Entity: Prospects
            100018,
            'ClosedReason',
            'Closed Reason',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '646c4f8f-99b2-4741-be43-0cbd54c9e4a5' OR (EntityID = '368BE49C-08F6-454D-8047-E4F371E13598' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '646c4f8f-99b2-4741-be43-0cbd54c9e4a5',
            '368BE49C-08F6-454D-8047-E4F371E13598', -- Entity: Prospects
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '00fa7421-a303-468c-ac4a-d6f1293d988b' OR (EntityID = '368BE49C-08F6-454D-8047-E4F371E13598' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '00fa7421-a303-468c-ac4a-d6f1293d988b',
            '368BE49C-08F6-454D-8047-E4F371E13598', -- Entity: Prospects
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '832e1578-388d-4524-9dce-5b97ed86a731' OR (EntityID = '9C122992-5E7D-41F5-B859-F1A51B964246' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '832e1578-388d-4524-9dce-5b97ed86a731',
            '9C122992-5E7D-41F5-B859-F1A51B964246', -- Entity: Prospect Contacts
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '37779f11-4382-41ce-911e-e3e877a9f741' OR (EntityID = '9C122992-5E7D-41F5-B859-F1A51B964246' AND Name = 'ProspectID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '37779f11-4382-41ce-911e-e3e877a9f741',
            '9C122992-5E7D-41F5-B859-F1A51B964246', -- Entity: Prospect Contacts
            100002,
            'ProspectID',
            'Prospect ID',
            NULL,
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
            '368BE49C-08F6-454D-8047-E4F371E13598',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '15322f03-ccb5-49be-863c-f7c553638229' OR (EntityID = '9C122992-5E7D-41F5-B859-F1A51B964246' AND Name = 'Name')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '15322f03-ccb5-49be-863c-f7c553638229',
            '9C122992-5E7D-41F5-B859-F1A51B964246', -- Entity: Prospect Contacts
            100003,
            'Name',
            'Name',
            NULL,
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
            1,
            1,
            0,
            1,
            0,
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '46c19941-816c-4e00-903c-6f586cc9b2c4' OR (EntityID = '9C122992-5E7D-41F5-B859-F1A51B964246' AND Name = 'Title')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '46c19941-816c-4e00-903c-6f586cc9b2c4',
            '9C122992-5E7D-41F5-B859-F1A51B964246', -- Entity: Prospect Contacts
            100004,
            'Title',
            'Title',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6dfbba74-8eb8-44f3-bb3c-9e62804c997a' OR (EntityID = '9C122992-5E7D-41F5-B859-F1A51B964246' AND Name = 'Role')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6dfbba74-8eb8-44f3-bb3c-9e62804c997a',
            '9C122992-5E7D-41F5-B859-F1A51B964246', -- Entity: Prospect Contacts
            100005,
            'Role',
            'Role',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '57639e96-3cc8-454b-8eff-7b649bc63c6d' OR (EntityID = '9C122992-5E7D-41F5-B859-F1A51B964246' AND Name = 'Email')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '57639e96-3cc8-454b-8eff-7b649bc63c6d',
            '9C122992-5E7D-41F5-B859-F1A51B964246', -- Entity: Prospect Contacts
            100006,
            'Email',
            'Email',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'dc49baf4-74c6-4a13-8edb-6ab527b25ee5' OR (EntityID = '9C122992-5E7D-41F5-B859-F1A51B964246' AND Name = 'Phone')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'dc49baf4-74c6-4a13-8edb-6ab527b25ee5',
            '9C122992-5E7D-41F5-B859-F1A51B964246', -- Entity: Prospect Contacts
            100007,
            'Phone',
            'Phone',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7018e72f-b983-4b06-85eb-7a8cbcce1529' OR (EntityID = '9C122992-5E7D-41F5-B859-F1A51B964246' AND Name = 'LinkedInURL')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7018e72f-b983-4b06-85eb-7a8cbcce1529',
            '9C122992-5E7D-41F5-B859-F1A51B964246', -- Entity: Prospect Contacts
            100008,
            'LinkedInURL',
            'Linked In URL',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8693781d-32c5-4002-8050-d1e87096eca4' OR (EntityID = '9C122992-5E7D-41F5-B859-F1A51B964246' AND Name = 'SourceNote')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '8693781d-32c5-4002-8050-d1e87096eca4',
            '9C122992-5E7D-41F5-B859-F1A51B964246', -- Entity: Prospect Contacts
            100009,
            'SourceNote',
            'Source Note',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '06fe665f-d9b3-4d91-8394-a6f773ee03db' OR (EntityID = '9C122992-5E7D-41F5-B859-F1A51B964246' AND Name = 'KnownToFirm')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '06fe665f-d9b3-4d91-8394-a6f773ee03db',
            '9C122992-5E7D-41F5-B859-F1A51B964246', -- Entity: Prospect Contacts
            100010,
            'KnownToFirm',
            'Known To Firm',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7985d225-9eac-4563-95c2-e66803c6de8c' OR (EntityID = '9C122992-5E7D-41F5-B859-F1A51B964246' AND Name = 'FirmContactNote')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7985d225-9eac-4563-95c2-e66803c6de8c',
            '9C122992-5E7D-41F5-B859-F1A51B964246', -- Entity: Prospect Contacts
            100011,
            'FirmContactNote',
            'Firm Contact Note',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '24da6cf8-3a3a-4720-8272-db3bc8b64852' OR (EntityID = '9C122992-5E7D-41F5-B859-F1A51B964246' AND Name = 'IsPrimary')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '24da6cf8-3a3a-4720-8272-db3bc8b64852',
            '9C122992-5E7D-41F5-B859-F1A51B964246', -- Entity: Prospect Contacts
            100012,
            'IsPrimary',
            'Is Primary',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6c949181-caa2-44ff-b27a-4d4f35a9398c' OR (EntityID = '9C122992-5E7D-41F5-B859-F1A51B964246' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6c949181-caa2-44ff-b27a-4d4f35a9398c',
            '9C122992-5E7D-41F5-B859-F1A51B964246', -- Entity: Prospect Contacts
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4d074c4e-4ed4-4c32-be7b-0f1a20792531' OR (EntityID = '9C122992-5E7D-41F5-B859-F1A51B964246' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4d074c4e-4ed4-4c32-be7b-0f1a20792531',
            '9C122992-5E7D-41F5-B859-F1A51B964246', -- Entity: Prospect Contacts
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4dd5d03e-f24a-4abd-9ea7-96f97668eba8' OR (EntityID = 'A9935833-89A4-4732-8109-F5B4EC5CAF77' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4dd5d03e-f24a-4abd-9ea7-96f97668eba8',
            'A9935833-89A4-4732-8109-F5B4EC5CAF77', -- Entity: Prospect Activities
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c36b5991-9861-4911-b90d-4a60ca83701b' OR (EntityID = 'A9935833-89A4-4732-8109-F5B4EC5CAF77' AND Name = 'ProspectID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c36b5991-9861-4911-b90d-4a60ca83701b',
            'A9935833-89A4-4732-8109-F5B4EC5CAF77', -- Entity: Prospect Activities
            100002,
            'ProspectID',
            'Prospect ID',
            NULL,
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
            '368BE49C-08F6-454D-8047-E4F371E13598',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '657fabd8-2bce-49ab-867f-9af5ff125548' OR (EntityID = 'A9935833-89A4-4732-8109-F5B4EC5CAF77' AND Name = 'ContactID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '657fabd8-2bce-49ab-867f-9af5ff125548',
            'A9935833-89A4-4732-8109-F5B4EC5CAF77', -- Entity: Prospect Activities
            100003,
            'ContactID',
            'Contact ID',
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
            '9C122992-5E7D-41F5-B859-F1A51B964246',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e0fa99a5-2e4a-47e5-9dc0-3ffb006149a3' OR (EntityID = 'A9935833-89A4-4732-8109-F5B4EC5CAF77' AND Name = 'ActivityDate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e0fa99a5-2e4a-47e5-9dc0-3ffb006149a3',
            'A9935833-89A4-4732-8109-F5B4EC5CAF77', -- Entity: Prospect Activities
            100004,
            'ActivityDate',
            'Activity Date',
            NULL,
            'datetimeoffset',
            10,
            34,
            7,
            0,
            'sysdatetimeoffset()',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5392d604-67ee-4054-b2e2-c0b687765dc3' OR (EntityID = 'A9935833-89A4-4732-8109-F5B4EC5CAF77' AND Name = 'ActivityType')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5392d604-67ee-4054-b2e2-c0b687765dc3',
            'A9935833-89A4-4732-8109-F5B4EC5CAF77', -- Entity: Prospect Activities
            100005,
            'ActivityType',
            'Activity Type',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'db210813-65f8-4b12-9cca-1c6a83c01c4c' OR (EntityID = 'A9935833-89A4-4732-8109-F5B4EC5CAF77' AND Name = 'Direction')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'db210813-65f8-4b12-9cca-1c6a83c01c4c',
            'A9935833-89A4-4732-8109-F5B4EC5CAF77', -- Entity: Prospect Activities
            100006,
            'Direction',
            'Direction',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '36ac9976-0e0c-4bf3-a1cd-8ca173de2f70' OR (EntityID = 'A9935833-89A4-4732-8109-F5B4EC5CAF77' AND Name = 'Summary')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '36ac9976-0e0c-4bf3-a1cd-8ca173de2f70',
            'A9935833-89A4-4732-8109-F5B4EC5CAF77', -- Entity: Prospect Activities
            100007,
            'Summary',
            'Summary',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c40713fd-8e23-47a7-a637-8c16cbde799b' OR (EntityID = 'A9935833-89A4-4732-8109-F5B4EC5CAF77' AND Name = 'Outcome')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c40713fd-8e23-47a7-a637-8c16cbde799b',
            'A9935833-89A4-4732-8109-F5B4EC5CAF77', -- Entity: Prospect Activities
            100008,
            'Outcome',
            'Outcome',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2204429c-cf97-47c4-9467-622f85b9cb3c' OR (EntityID = 'A9935833-89A4-4732-8109-F5B4EC5CAF77' AND Name = 'LoggedBy')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2204429c-cf97-47c4-9467-622f85b9cb3c',
            'A9935833-89A4-4732-8109-F5B4EC5CAF77', -- Entity: Prospect Activities
            100009,
            'LoggedBy',
            'Logged By',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7a85395c-341f-425b-871c-fb274bd2f340' OR (EntityID = 'A9935833-89A4-4732-8109-F5B4EC5CAF77' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7a85395c-341f-425b-871c-fb274bd2f340',
            'A9935833-89A4-4732-8109-F5B4EC5CAF77', -- Entity: Prospect Activities
            100010,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0d085ab1-db58-41a5-91dc-00d58707e3d6' OR (EntityID = 'A9935833-89A4-4732-8109-F5B4EC5CAF77' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0d085ab1-db58-41a5-91dc-00d58707e3d6',
            'A9935833-89A4-4732-8109-F5B4EC5CAF77', -- Entity: Prospect Activities
            100011,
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

/* SQL text to insert entity field value with ID c629dd57-a2f8-4863-b11a-a7b07fd8fba1 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('c629dd57-a2f8-4863-b11a-a7b07fd8fba1', '08FC9D70-9964-4256-9693-B6BE39511341', 1, 'Cold', 'Cold', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 1d6cd3f4-1118-43a3-af8d-2f2aa5797801 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('1d6cd3f4-1118-43a3-af8d-2f2aa5797801', '08FC9D70-9964-4256-9693-B6BE39511341', 2, 'CompetitorRepped', 'CompetitorRepped', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 474d7de5-aa71-4845-a1a9-cbd9500b1e85 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('474d7de5-aa71-4845-a1a9-cbd9500b1e85', '08FC9D70-9964-4256-9693-B6BE39511341', 3, 'ExistingClientExpand', 'ExistingClientExpand', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 917ad480-71c6-4a6c-9461-88e4a1c57fef */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('917ad480-71c6-4a6c-9461-88e4a1c57fef', '08FC9D70-9964-4256-9693-B6BE39511341', 4, 'FormerClient', 'FormerClient', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 6d3c2d23-8194-4e6e-ac7e-ae65739f68cb */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('6d3c2d23-8194-4e6e-ac7e-ae65739f68cb', '08FC9D70-9964-4256-9693-B6BE39511341', 5, 'Unknown', 'Unknown', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 08FC9D70-9964-4256-9693-B6BE39511341 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='08FC9D70-9964-4256-9693-B6BE39511341';

/* SQL text to insert entity field value with ID 15a55646-467d-4585-adae-63acab6378ac */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('15a55646-467d-4585-adae-63acab6378ac', 'BA554CEE-B2F5-46A6-9649-1E4CCA9C224B', 1, 'Active', 'Active', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 9918a1d7-4efd-43ad-817e-503efcd21186 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('9918a1d7-4efd-43ad-817e-503efcd21186', 'BA554CEE-B2F5-46A6-9649-1E4CCA9C224B', 2, 'ClosedLost', 'ClosedLost', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID fac564a6-4d84-4a97-92e2-d33d85e82308 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('fac564a6-4d84-4a97-92e2-d33d85e82308', 'BA554CEE-B2F5-46A6-9649-1E4CCA9C224B', 3, 'Contacted', 'Contacted', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID e7d294a4-ced9-4012-af76-f4eee7650f5e */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('e7d294a4-ced9-4012-af76-f4eee7650f5e', 'BA554CEE-B2F5-46A6-9649-1E4CCA9C224B', 4, 'Dormant', 'Dormant', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID d819322f-fbd4-4b85-b7d2-a50a407dbb10 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('d819322f-fbd4-4b85-b7d2-a50a407dbb10', 'BA554CEE-B2F5-46A6-9649-1E4CCA9C224B', 5, 'Engaged', 'Engaged', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 07b5adc2-1272-4d60-9d1d-e4e265ea2fb9 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('07b5adc2-1272-4d60-9d1d-e4e265ea2fb9', 'BA554CEE-B2F5-46A6-9649-1E4CCA9C224B', 6, 'Identified', 'Identified', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 2dc7f6d3-a80c-4702-8d53-e68b1bd21d4d */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('2dc7f6d3-a80c-4702-8d53-e68b1bd21d4d', 'BA554CEE-B2F5-46A6-9649-1E4CCA9C224B', 7, 'Pitched', 'Pitched', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 13970a9f-d583-4e05-831e-c2bd3c4959a6 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('13970a9f-d583-4e05-831e-c2bd3c4959a6', 'BA554CEE-B2F5-46A6-9649-1E4CCA9C224B', 8, 'Qualified', 'Qualified', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 9b4d6f5e-6b87-486b-a80d-09f502531be2 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('9b4d6f5e-6b87-486b-a80d-09f502531be2', 'BA554CEE-B2F5-46A6-9649-1E4CCA9C224B', 9, 'Retained', 'Retained', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID BA554CEE-B2F5-46A6-9649-1E4CCA9C224B */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='BA554CEE-B2F5-46A6-9649-1E4CCA9C224B';

/* SQL text to insert entity field value with ID c6662745-212f-40b8-a01f-c468ab93f261 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('c6662745-212f-40b8-a01f-c468ab93f261', '03887DCB-40E6-4187-BFFA-C5EA0F249E4F', 1, 'High', 'High', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID fd983d3a-2f1d-4ff3-bfbc-27977dae4cca */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('fd983d3a-2f1d-4ff3-bfbc-27977dae4cca', '03887DCB-40E6-4187-BFFA-C5EA0F249E4F', 2, 'Low', 'Low', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 1aa9b7b2-2114-43e0-b557-1976fa9317fd */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('1aa9b7b2-2114-43e0-b557-1976fa9317fd', '03887DCB-40E6-4187-BFFA-C5EA0F249E4F', 3, 'Medium', 'Medium', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 03887DCB-40E6-4187-BFFA-C5EA0F249E4F */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='03887DCB-40E6-4187-BFFA-C5EA0F249E4F';

/* SQL text to insert entity field value with ID cfd83ed8-cabc-4d34-9481-c565f52338ac */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('cfd83ed8-cabc-4d34-9481-c565f52338ac', '1933D9A2-D3C0-4D46-A059-5F4A0778D4E6', 1, 'Blocked', 'Blocked', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID bbc119b2-7731-4f66-a9df-cc47f3e2eb15 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('bbc119b2-7731-4f66-a9df-cc47f3e2eb15', '1933D9A2-D3C0-4D46-A059-5F4A0778D4E6', 2, 'Cleared', 'Cleared', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 789b3e3f-44bb-414c-b286-fb6608da20ee */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('789b3e3f-44bb-414c-b286-fb6608da20ee', '1933D9A2-D3C0-4D46-A059-5F4A0778D4E6', 3, 'NotStarted', 'NotStarted', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID dadd99dc-b4cd-47f9-b277-fea579b6bf0e */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('dadd99dc-b4cd-47f9-b277-fea579b6bf0e', '1933D9A2-D3C0-4D46-A059-5F4A0778D4E6', 4, 'Requested', 'Requested', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 5725780c-1927-4169-835b-ae6e7f55445d */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('5725780c-1927-4169-835b-ae6e7f55445d', '1933D9A2-D3C0-4D46-A059-5F4A0778D4E6', 5, 'Waived', 'Waived', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 1933D9A2-D3C0-4D46-A059-5F4A0778D4E6 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='1933D9A2-D3C0-4D46-A059-5F4A0778D4E6';

/* SQL text to insert entity field value with ID c3384a64-5a29-4e91-8705-c026b68388ac */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('c3384a64-5a29-4e91-8705-c026b68388ac', 'F4845279-2A2E-4AFC-A01A-D41B96E1B2E0', 1, 'Dormant', 'Dormant', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 5a9e536b-88f8-4a1e-ad3e-2ddf28b01aca */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('5a9e536b-88f8-4a1e-ad3e-2ddf28b01aca', 'F4845279-2A2E-4AFC-A01A-D41B96E1B2E0', 2, 'Lost', 'Lost', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 536e4e3d-9e95-4a83-bdfd-25c89ed8be31 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('536e4e3d-9e95-4a83-bdfd-25c89ed8be31', 'F4845279-2A2E-4AFC-A01A-D41B96E1B2E0', 3, 'Open', 'Open', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID ab70d3d2-3833-403d-82fb-afeaba0dd4d3 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('ab70d3d2-3833-403d-82fb-afeaba0dd4d3', 'F4845279-2A2E-4AFC-A01A-D41B96E1B2E0', 4, 'Won', 'Won', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID F4845279-2A2E-4AFC-A01A-D41B96E1B2E0 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='F4845279-2A2E-4AFC-A01A-D41B96E1B2E0';

/* SQL text to insert entity field value with ID c97dddfd-1170-4d08-89fe-079c0c6de7d5 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('c97dddfd-1170-4d08-89fe-079c0c6de7d5', '6DFBBA74-8EB8-44F3-BB3C-9E62804C997A', 1, 'AssetManager', 'AssetManager', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 35ae8aab-9ec0-47a7-8c64-e2afe6dcedda */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('35ae8aab-9ec0-47a7-8c64-e2afe6dcedda', '6DFBBA74-8EB8-44F3-BB3C-9E62804C997A', 2, 'CFO', 'CFO', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 7aba4eba-0176-4f27-9024-67df2e26c60b */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('7aba4eba-0176-4f27-9024-67df2e26c60b', '6DFBBA74-8EB8-44F3-BB3C-9E62804C997A', 3, 'GeneralCounsel', 'GeneralCounsel', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID faeeb588-242d-4bd1-8be4-ded9bf2efdf3 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('faeeb588-242d-4bd1-8be4-ded9bf2efdf3', '6DFBBA74-8EB8-44F3-BB3C-9E62804C997A', 4, 'Other', 'Other', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 5f0e9a51-b0e4-4e9d-9110-3663fd7d9a3c */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('5f0e9a51-b0e4-4e9d-9110-3663fd7d9a3c', '6DFBBA74-8EB8-44F3-BB3C-9E62804C997A', 5, 'OutsideRep', 'OutsideRep', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID c57078d1-c167-4994-beeb-0bf6a1e4ffff */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('c57078d1-c167-4994-beeb-0bf6a1e4ffff', '6DFBBA74-8EB8-44F3-BB3C-9E62804C997A', 6, 'Principal', 'Principal', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 6DFBBA74-8EB8-44F3-BB3C-9E62804C997A */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='6DFBBA74-8EB8-44F3-BB3C-9E62804C997A';

/* SQL text to insert entity field value with ID 341c459e-63fa-498e-a5f6-def96f8ca993 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('341c459e-63fa-498e-a5f6-def96f8ca993', '47ED7E41-C033-4104-B821-ABC7C44AC095', 1, 'AlreadyRepresented', 'AlreadyRepresented', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 16520a8a-98b5-465b-9394-67f0d6725fda */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('16520a8a-98b5-465b-9394-67f0d6725fda', '47ED7E41-C033-4104-B821-ABC7C44AC095', 2, 'Excluded', 'Excluded', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID d9b36783-8e40-418e-a884-62f1bded63d8 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('d9b36783-8e40-418e-a884-62f1bded63d8', '47ED7E41-C033-4104-B821-ABC7C44AC095', 3, 'InScope', 'InScope', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 13bec515-b1fb-4d68-a9ce-3d1660bb5866 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('13bec515-b1fb-4d68-a9ce-3d1660bb5866', '47ED7E41-C033-4104-B821-ABC7C44AC095', 4, 'Monitoring', 'Monitoring', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 47ED7E41-C033-4104-B821-ABC7C44AC095 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='47ED7E41-C033-4104-B821-ABC7C44AC095';

/* SQL text to insert entity field value with ID 7f030c87-54a9-42f6-8dec-59466db4e9e2 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('7f030c87-54a9-42f6-8dec-59466db4e9e2', '5392D604-67EE-4054-B2E2-C0B687765DC3', 1, 'Call', 'Call', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID c2abb224-9269-44f3-b511-87e544d68b2f */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('c2abb224-9269-44f3-b511-87e544d68b2f', '5392D604-67EE-4054-B2E2-C0B687765DC3', 2, 'ConflictCheck', 'ConflictCheck', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 22f8ea6e-d632-48ec-ba39-08dbfa05106e */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('22f8ea6e-d632-48ec-ba39-08dbfa05106e', '5392D604-67EE-4054-B2E2-C0B687765DC3', 3, 'Email', 'Email', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 2a11590d-f346-49b7-a329-737788679cf0 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('2a11590d-f346-49b7-a329-737788679cf0', '5392D604-67EE-4054-B2E2-C0B687765DC3', 4, 'Meeting', 'Meeting', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 4844ecad-3883-454e-b775-b06812a22dc1 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('4844ecad-3883-454e-b775-b06812a22dc1', '5392D604-67EE-4054-B2E2-C0B687765DC3', 5, 'Note', 'Note', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 4a050038-055c-40c6-bf87-e6cc78700e60 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('4a050038-055c-40c6-bf87-e6cc78700e60', '5392D604-67EE-4054-B2E2-C0B687765DC3', 6, 'ProposalSent', 'ProposalSent', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID b40937cc-7d50-4b21-a3ad-5209f75a05cc */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('b40937cc-7d50-4b21-a3ad-5209f75a05cc', '5392D604-67EE-4054-B2E2-C0B687765DC3', 7, 'RFP', 'RFP', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID cecaf6c6-5dbb-4b37-a7d9-a5487f7a6bdf */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('cecaf6c6-5dbb-4b37-a7d9-a5487f7a6bdf', '5392D604-67EE-4054-B2E2-C0B687765DC3', 8, 'Referral', 'Referral', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 666ec863-a33c-447c-9c74-0130cb87593f */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('666ec863-a33c-447c-9c74-0130cb87593f', '5392D604-67EE-4054-B2E2-C0B687765DC3', 9, 'StageChange', 'StageChange', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 5392D604-67EE-4054-B2E2-C0B687765DC3 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='5392D604-67EE-4054-B2E2-C0B687765DC3';

/* SQL text to insert entity field value with ID 7172183e-37f2-4e5f-822d-c17729a98f9a */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('7172183e-37f2-4e5f-822d-c17729a98f9a', 'DB210813-65F8-4B12-9CCA-1C6A83C01C4C', 1, 'Inbound', 'Inbound', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID a270b6a9-1a77-46f6-9845-df34e05dcead */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('a270b6a9-1a77-46f6-9845-df34e05dcead', 'DB210813-65F8-4B12-9CCA-1C6A83C01C4C', 2, 'Internal', 'Internal', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID b5ce5991-1281-41c1-af10-55f2f51c0604 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('b5ce5991-1281-41c1-af10-55f2f51c0604', 'DB210813-65F8-4B12-9CCA-1C6A83C01C4C', 3, 'Outbound', 'Outbound', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID DB210813-65F8-4B12-9CCA-1C6A83C01C4C */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='DB210813-65F8-4B12-9CCA-1C6A83C01C4C';

/* SQL text to insert entity field value with ID 3bcb7d0f-3d92-4788-9aae-eb2df3c54ba9 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('3bcb7d0f-3d92-4788-9aae-eb2df3c54ba9', '86EB8A87-FF17-44F0-9A4F-6F26D6CA5526', 1, 'Cancelled', 'Cancelled', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 55b64d3a-a0ef-40e0-8738-c0fcef3db9ac */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('55b64d3a-a0ef-40e0-8738-c0fcef3db9ac', '86EB8A87-FF17-44F0-9A4F-6F26D6CA5526', 2, 'Done', 'Done', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID a44471fe-029a-4e1e-b13c-f2dc973a6e12 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('a44471fe-029a-4e1e-b13c-f2dc973a6e12', '86EB8A87-FF17-44F0-9A4F-6F26D6CA5526', 3, 'InProgress', 'InProgress', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID c85f37ca-6eb2-446b-8426-a5aef703f351 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('c85f37ca-6eb2-446b-8426-a5aef703f351', '86EB8A87-FF17-44F0-9A4F-6F26D6CA5526', 4, 'Open', 'Open', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 86EB8A87-FF17-44F0-9A4F-6F26D6CA5526 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='86EB8A87-FF17-44F0-9A4F-6F26D6CA5526';


/* Create Entity Relationship: Parcels -> Prospect Parcels (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'f029bbd8-b325-45eb-b3b5-476fb441bb78'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('f029bbd8-b325-45eb-b3b5-476fb441bb78', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', '76A256A4-35A2-4D45-B802-B94264C341C1', 'ParcelID', 'One To Many', 1, 1, 19, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Prospects -> Prospect Activities (One To Many via ProspectID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'cf8f4dd2-4aa1-46e6-8ca4-d541700a0f9c'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('cf8f4dd2-4aa1-46e6-8ca4-d541700a0f9c', '368BE49C-08F6-454D-8047-E4F371E13598', 'A9935833-89A4-4732-8109-F5B4EC5CAF77', 'ProspectID', 'One To Many', 1, 1, 1, GETUTCDATE(), GETUTCDATE())
   END;
                    
/* Create Entity Relationship: Prospects -> Prospect Contacts (One To Many via ProspectID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '4474aaac-f98d-4e11-bf44-532fcbbfddd4'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('4474aaac-f98d-4e11-bf44-532fcbbfddd4', '368BE49C-08F6-454D-8047-E4F371E13598', '9C122992-5E7D-41F5-B859-F1A51B964246', 'ProspectID', 'One To Many', 1, 1, 2, GETUTCDATE(), GETUTCDATE())
   END;
                    
/* Create Entity Relationship: Prospects -> Prospect Snapshots (One To Many via ProspectID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '4f838bc6-5e0f-475e-9b6c-b8b4ba18da8e'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('4f838bc6-5e0f-475e-9b6c-b8b4ba18da8e', '368BE49C-08F6-454D-8047-E4F371E13598', 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED', 'ProspectID', 'One To Many', 1, 1, 3, GETUTCDATE(), GETUTCDATE())
   END;
                    
/* Create Entity Relationship: Prospects -> Prospect Tasks (One To Many via ProspectID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '003da175-ec89-4d11-b5b4-5aaa240aff81'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('003da175-ec89-4d11-b5b4-5aaa240aff81', '368BE49C-08F6-454D-8047-E4F371E13598', '28DA5B6F-80D5-4171-BE11-B68DDBE924F4', 'ProspectID', 'One To Many', 1, 1, 4, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Prospects -> Prospect Parcels (One To Many via ProspectID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'ce04e39a-54b7-444d-9b87-dfcac19ab70b'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('ce04e39a-54b7-444d-9b87-dfcac19ab70b', '368BE49C-08F6-454D-8047-E4F371E13598', '76A256A4-35A2-4D45-B802-B94264C341C1', 'ProspectID', 'One To Many', 1, 1, 5, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Prospect Contacts -> Prospect Activities (One To Many via ContactID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '0a01e7f6-942e-41a8-9148-0a026c0f1277'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('0a01e7f6-942e-41a8-9148-0a026c0f1277', '9C122992-5E7D-41F5-B859-F1A51B964246', 'A9935833-89A4-4732-8109-F5B4EC5CAF77', 'ContactID', 'One To Many', 1, 1, 1, GETUTCDATE(), GETUTCDATE())
   END;
                    
/* Create Entity Relationship: Prospect Activities -> Prospect Tasks (One To Many via SourceActivityID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '29cf614f-bed8-411a-991c-fc23a6212b0e'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('29cf614f-bed8-411a-991c-fc23a6212b0e', 'A9935833-89A4-4732-8109-F5B4EC5CAF77', '28DA5B6F-80D5-4171-BE11-B68DDBE924F4', 'SourceActivityID', 'One To Many', 1, 1, 1, GETUTCDATE(), GETUTCDATE())
   END;

/* Index for Foreign Keys for ProspectActivity */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Activities
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ProspectID in table ProspectActivity
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ProspectActivity_ProspectID' 
    AND object_id = OBJECT_ID('[indiana_tax].[ProspectActivity]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ProspectActivity_ProspectID ON [indiana_tax].[ProspectActivity] ([ProspectID]);

-- Index for foreign key ContactID in table ProspectActivity
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ProspectActivity_ContactID' 
    AND object_id = OBJECT_ID('[indiana_tax].[ProspectActivity]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ProspectActivity_ContactID ON [indiana_tax].[ProspectActivity] ([ContactID]);

/* SQL text to update entity field related entity name field map for entity field ID 657FABD8-2BCE-49AB-867F-9AF5FF125548 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='657FABD8-2BCE-49AB-867F-9AF5FF125548', @RelatedEntityNameFieldMap='Contact';

/* Base View SQL for Prospect Activities */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Activities
-- Item: vwProspectActivities
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Prospect Activities
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  ProspectActivity
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwProspectActivities]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwProspectActivities];
GO

CREATE VIEW [indiana_tax].[vwProspectActivities]
AS
SELECT
    p.*,
    indianataxProspectContact_ContactID.[Name] AS [Contact]
FROM
    [indiana_tax].[ProspectActivity] AS p
LEFT OUTER JOIN
    [indiana_tax].[ProspectContact] AS indianataxProspectContact_ContactID
  ON
    [p].[ContactID] = indianataxProspectContact_ContactID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwProspectActivities] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Prospect Activities */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Activities
-- Item: Permissions for vwProspectActivities
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwProspectActivities] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Prospect Activities */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Activities
-- Item: spCreateProspectActivity
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR ProspectActivity
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateProspectActivity]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateProspectActivity];
GO

CREATE PROCEDURE [indiana_tax].[spCreateProspectActivity]
    @ID uniqueidentifier = NULL,
    @ProspectID uniqueidentifier,
    @ContactID_Clear bit = 0,
    @ContactID uniqueidentifier = NULL,
    @ActivityDate datetimeoffset = NULL,
    @ActivityType nvarchar(40),
    @Direction_Clear bit = 0,
    @Direction nvarchar(10) = NULL,
    @Summary nvarchar(2000),
    @Outcome_Clear bit = 0,
    @Outcome nvarchar(1000) = NULL,
    @LoggedBy_Clear bit = 0,
    @LoggedBy nvarchar(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[ProspectActivity]
            (
                [ID],
                [ProspectID],
                [ContactID],
                [ActivityDate],
                [ActivityType],
                [Direction],
                [Summary],
                [Outcome],
                [LoggedBy]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ProspectID,
                CASE WHEN @ContactID_Clear = 1 THEN NULL ELSE ISNULL(@ContactID, NULL) END,
                ISNULL(@ActivityDate, sysdatetimeoffset()),
                @ActivityType,
                CASE WHEN @Direction_Clear = 1 THEN NULL ELSE ISNULL(@Direction, NULL) END,
                @Summary,
                CASE WHEN @Outcome_Clear = 1 THEN NULL ELSE ISNULL(@Outcome, NULL) END,
                CASE WHEN @LoggedBy_Clear = 1 THEN NULL ELSE ISNULL(@LoggedBy, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[ProspectActivity]
            (
                [ProspectID],
                [ContactID],
                [ActivityDate],
                [ActivityType],
                [Direction],
                [Summary],
                [Outcome],
                [LoggedBy]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ProspectID,
                CASE WHEN @ContactID_Clear = 1 THEN NULL ELSE ISNULL(@ContactID, NULL) END,
                ISNULL(@ActivityDate, sysdatetimeoffset()),
                @ActivityType,
                CASE WHEN @Direction_Clear = 1 THEN NULL ELSE ISNULL(@Direction, NULL) END,
                @Summary,
                CASE WHEN @Outcome_Clear = 1 THEN NULL ELSE ISNULL(@Outcome, NULL) END,
                CASE WHEN @LoggedBy_Clear = 1 THEN NULL ELSE ISNULL(@LoggedBy, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwProspectActivities] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateProspectActivity] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Prospect Activities */

GRANT EXECUTE ON [indiana_tax].[spCreateProspectActivity] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Prospect Activities */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Activities
-- Item: spUpdateProspectActivity
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR ProspectActivity
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateProspectActivity]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateProspectActivity];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateProspectActivity]
    @ID uniqueidentifier,
    @ProspectID uniqueidentifier = NULL,
    @ContactID_Clear bit = 0,
    @ContactID uniqueidentifier = NULL,
    @ActivityDate datetimeoffset = NULL,
    @ActivityType nvarchar(40) = NULL,
    @Direction_Clear bit = 0,
    @Direction nvarchar(10) = NULL,
    @Summary nvarchar(2000) = NULL,
    @Outcome_Clear bit = 0,
    @Outcome nvarchar(1000) = NULL,
    @LoggedBy_Clear bit = 0,
    @LoggedBy nvarchar(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ProspectActivity]
    SET
        [ProspectID] = ISNULL(@ProspectID, [ProspectID]),
        [ContactID] = CASE WHEN @ContactID_Clear = 1 THEN NULL ELSE ISNULL(@ContactID, [ContactID]) END,
        [ActivityDate] = ISNULL(@ActivityDate, [ActivityDate]),
        [ActivityType] = ISNULL(@ActivityType, [ActivityType]),
        [Direction] = CASE WHEN @Direction_Clear = 1 THEN NULL ELSE ISNULL(@Direction, [Direction]) END,
        [Summary] = ISNULL(@Summary, [Summary]),
        [Outcome] = CASE WHEN @Outcome_Clear = 1 THEN NULL ELSE ISNULL(@Outcome, [Outcome]) END,
        [LoggedBy] = CASE WHEN @LoggedBy_Clear = 1 THEN NULL ELSE ISNULL(@LoggedBy, [LoggedBy]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwProspectActivities] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwProspectActivities]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateProspectActivity] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the ProspectActivity table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateProspectActivity]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateProspectActivity];
GO
CREATE TRIGGER [indiana_tax].trgUpdateProspectActivity
ON [indiana_tax].[ProspectActivity]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ProspectActivity]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[ProspectActivity] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Prospect Activities */

GRANT EXECUTE ON [indiana_tax].[spUpdateProspectActivity] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Prospect Activities */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Activities
-- Item: spDeleteProspectActivity
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR ProspectActivity
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteProspectActivity]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteProspectActivity];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteProspectActivity]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[ProspectActivity]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteProspectActivity] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Prospect Activities */

GRANT EXECUTE ON [indiana_tax].[spDeleteProspectActivity] TO [cdp_Developer], [cdp_Integration];

/* Index for Foreign Keys for ProspectContact */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Contacts
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ProspectID in table ProspectContact
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ProspectContact_ProspectID' 
    AND object_id = OBJECT_ID('[indiana_tax].[ProspectContact]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ProspectContact_ProspectID ON [indiana_tax].[ProspectContact] ([ProspectID]);

/* Index for Foreign Keys for ProspectParcel */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Parcels
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ProspectID in table ProspectParcel
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ProspectParcel_ProspectID' 
    AND object_id = OBJECT_ID('[indiana_tax].[ProspectParcel]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ProspectParcel_ProspectID ON [indiana_tax].[ProspectParcel] ([ProspectID]);

-- Index for foreign key ParcelID in table ProspectParcel
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ProspectParcel_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[ProspectParcel]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ProspectParcel_ParcelID ON [indiana_tax].[ProspectParcel] ([ParcelID]);

/* SQL text to update entity field related entity name field map for entity field ID 5CB24337-CFF0-4330-899B-4CDB9C05AD79 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='5CB24337-CFF0-4330-899B-4CDB9C05AD79', @RelatedEntityNameFieldMap='Parcel';

/* Index for Foreign Keys for ProspectSnapshot */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Snapshots
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ProspectID in table ProspectSnapshot
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ProspectSnapshot_ProspectID' 
    AND object_id = OBJECT_ID('[indiana_tax].[ProspectSnapshot]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ProspectSnapshot_ProspectID ON [indiana_tax].[ProspectSnapshot] ([ProspectID]);

/* Index for Foreign Keys for ProspectTask */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Tasks
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ProspectID in table ProspectTask
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ProspectTask_ProspectID' 
    AND object_id = OBJECT_ID('[indiana_tax].[ProspectTask]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ProspectTask_ProspectID ON [indiana_tax].[ProspectTask] ([ProspectID]);

-- Index for foreign key SourceActivityID in table ProspectTask
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ProspectTask_SourceActivityID' 
    AND object_id = OBJECT_ID('[indiana_tax].[ProspectTask]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ProspectTask_SourceActivityID ON [indiana_tax].[ProspectTask] ([SourceActivityID]);

/* Index for Foreign Keys for Prospect */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospects
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------;

/* Base View SQL for Prospect Contacts */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Contacts
-- Item: vwProspectContacts
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Prospect Contacts
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  ProspectContact
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwProspectContacts]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwProspectContacts];
GO

CREATE VIEW [indiana_tax].[vwProspectContacts]
AS
SELECT
    p.*
FROM
    [indiana_tax].[ProspectContact] AS p
GO
GRANT SELECT ON [indiana_tax].[vwProspectContacts] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Prospect Contacts */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Contacts
-- Item: Permissions for vwProspectContacts
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwProspectContacts] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Prospect Contacts */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Contacts
-- Item: spCreateProspectContact
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR ProspectContact
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateProspectContact]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateProspectContact];
GO

CREATE PROCEDURE [indiana_tax].[spCreateProspectContact]
    @ID uniqueidentifier = NULL,
    @ProspectID uniqueidentifier,
    @Name nvarchar(200),
    @Title_Clear bit = 0,
    @Title nvarchar(200) = NULL,
    @Role_Clear bit = 0,
    @Role nvarchar(60) = NULL,
    @Email_Clear bit = 0,
    @Email nvarchar(200) = NULL,
    @Phone_Clear bit = 0,
    @Phone nvarchar(50) = NULL,
    @LinkedInURL_Clear bit = 0,
    @LinkedInURL nvarchar(400) = NULL,
    @SourceNote_Clear bit = 0,
    @SourceNote nvarchar(500) = NULL,
    @KnownToFirm bit = NULL,
    @FirmContactNote_Clear bit = 0,
    @FirmContactNote nvarchar(500) = NULL,
    @IsPrimary bit = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[ProspectContact]
            (
                [ID],
                [ProspectID],
                [Name],
                [Title],
                [Role],
                [Email],
                [Phone],
                [LinkedInURL],
                [SourceNote],
                [KnownToFirm],
                [FirmContactNote],
                [IsPrimary]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ProspectID,
                @Name,
                CASE WHEN @Title_Clear = 1 THEN NULL ELSE ISNULL(@Title, NULL) END,
                CASE WHEN @Role_Clear = 1 THEN NULL ELSE ISNULL(@Role, NULL) END,
                CASE WHEN @Email_Clear = 1 THEN NULL ELSE ISNULL(@Email, NULL) END,
                CASE WHEN @Phone_Clear = 1 THEN NULL ELSE ISNULL(@Phone, NULL) END,
                CASE WHEN @LinkedInURL_Clear = 1 THEN NULL ELSE ISNULL(@LinkedInURL, NULL) END,
                CASE WHEN @SourceNote_Clear = 1 THEN NULL ELSE ISNULL(@SourceNote, NULL) END,
                ISNULL(@KnownToFirm, 0),
                CASE WHEN @FirmContactNote_Clear = 1 THEN NULL ELSE ISNULL(@FirmContactNote, NULL) END,
                ISNULL(@IsPrimary, 0)
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[ProspectContact]
            (
                [ProspectID],
                [Name],
                [Title],
                [Role],
                [Email],
                [Phone],
                [LinkedInURL],
                [SourceNote],
                [KnownToFirm],
                [FirmContactNote],
                [IsPrimary]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ProspectID,
                @Name,
                CASE WHEN @Title_Clear = 1 THEN NULL ELSE ISNULL(@Title, NULL) END,
                CASE WHEN @Role_Clear = 1 THEN NULL ELSE ISNULL(@Role, NULL) END,
                CASE WHEN @Email_Clear = 1 THEN NULL ELSE ISNULL(@Email, NULL) END,
                CASE WHEN @Phone_Clear = 1 THEN NULL ELSE ISNULL(@Phone, NULL) END,
                CASE WHEN @LinkedInURL_Clear = 1 THEN NULL ELSE ISNULL(@LinkedInURL, NULL) END,
                CASE WHEN @SourceNote_Clear = 1 THEN NULL ELSE ISNULL(@SourceNote, NULL) END,
                ISNULL(@KnownToFirm, 0),
                CASE WHEN @FirmContactNote_Clear = 1 THEN NULL ELSE ISNULL(@FirmContactNote, NULL) END,
                ISNULL(@IsPrimary, 0)
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwProspectContacts] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateProspectContact] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Prospect Contacts */

GRANT EXECUTE ON [indiana_tax].[spCreateProspectContact] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Prospect Contacts */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Contacts
-- Item: spUpdateProspectContact
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR ProspectContact
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateProspectContact]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateProspectContact];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateProspectContact]
    @ID uniqueidentifier,
    @ProspectID uniqueidentifier = NULL,
    @Name nvarchar(200) = NULL,
    @Title_Clear bit = 0,
    @Title nvarchar(200) = NULL,
    @Role_Clear bit = 0,
    @Role nvarchar(60) = NULL,
    @Email_Clear bit = 0,
    @Email nvarchar(200) = NULL,
    @Phone_Clear bit = 0,
    @Phone nvarchar(50) = NULL,
    @LinkedInURL_Clear bit = 0,
    @LinkedInURL nvarchar(400) = NULL,
    @SourceNote_Clear bit = 0,
    @SourceNote nvarchar(500) = NULL,
    @KnownToFirm bit = NULL,
    @FirmContactNote_Clear bit = 0,
    @FirmContactNote nvarchar(500) = NULL,
    @IsPrimary bit = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ProspectContact]
    SET
        [ProspectID] = ISNULL(@ProspectID, [ProspectID]),
        [Name] = ISNULL(@Name, [Name]),
        [Title] = CASE WHEN @Title_Clear = 1 THEN NULL ELSE ISNULL(@Title, [Title]) END,
        [Role] = CASE WHEN @Role_Clear = 1 THEN NULL ELSE ISNULL(@Role, [Role]) END,
        [Email] = CASE WHEN @Email_Clear = 1 THEN NULL ELSE ISNULL(@Email, [Email]) END,
        [Phone] = CASE WHEN @Phone_Clear = 1 THEN NULL ELSE ISNULL(@Phone, [Phone]) END,
        [LinkedInURL] = CASE WHEN @LinkedInURL_Clear = 1 THEN NULL ELSE ISNULL(@LinkedInURL, [LinkedInURL]) END,
        [SourceNote] = CASE WHEN @SourceNote_Clear = 1 THEN NULL ELSE ISNULL(@SourceNote, [SourceNote]) END,
        [KnownToFirm] = ISNULL(@KnownToFirm, [KnownToFirm]),
        [FirmContactNote] = CASE WHEN @FirmContactNote_Clear = 1 THEN NULL ELSE ISNULL(@FirmContactNote, [FirmContactNote]) END,
        [IsPrimary] = ISNULL(@IsPrimary, [IsPrimary])
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwProspectContacts] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwProspectContacts]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateProspectContact] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the ProspectContact table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateProspectContact]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateProspectContact];
GO
CREATE TRIGGER [indiana_tax].trgUpdateProspectContact
ON [indiana_tax].[ProspectContact]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ProspectContact]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[ProspectContact] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Prospect Contacts */

GRANT EXECUTE ON [indiana_tax].[spUpdateProspectContact] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for Prospect Snapshots */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Snapshots
-- Item: vwProspectSnapshots
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Prospect Snapshots
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  ProspectSnapshot
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwProspectSnapshots]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwProspectSnapshots];
GO

CREATE VIEW [indiana_tax].[vwProspectSnapshots]
AS
SELECT
    p.*
FROM
    [indiana_tax].[ProspectSnapshot] AS p
GO
GRANT SELECT ON [indiana_tax].[vwProspectSnapshots] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Prospect Snapshots */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Snapshots
-- Item: Permissions for vwProspectSnapshots
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwProspectSnapshots] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Prospect Snapshots */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Snapshots
-- Item: spCreateProspectSnapshot
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR ProspectSnapshot
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateProspectSnapshot]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateProspectSnapshot];
GO

CREATE PROCEDURE [indiana_tax].[spCreateProspectSnapshot]
    @ID uniqueidentifier = NULL,
    @ProspectID uniqueidentifier,
    @SnapshotDate datetimeoffset = NULL,
    @PortfolioRunTag_Clear bit = 0,
    @PortfolioRunTag nvarchar(60) = NULL,
    @ParcelCount_Clear bit = 0,
    @ParcelCount int = NULL,
    @TotalAV_Clear bit = 0,
    @TotalAV decimal(18, 2) = NULL,
    @TotalTaxLiability_Clear bit = 0,
    @TotalTaxLiability decimal(18, 2) = NULL,
    @OpportunityAtAsk_Clear bit = 0,
    @OpportunityAtAsk decimal(18, 2) = NULL,
    @OpportunityAtFloor_Clear bit = 0,
    @OpportunityAtFloor decimal(18, 2) = NULL,
    @RepdParcelCount_Clear bit = 0,
    @RepdParcelCount int = NULL,
    @FreshParcelCount_Clear bit = 0,
    @FreshParcelCount int = NULL,
    @AVYoYPct_Clear bit = 0,
    @AVYoYPct decimal(9, 4) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[ProspectSnapshot]
            (
                [ID],
                [ProspectID],
                [SnapshotDate],
                [PortfolioRunTag],
                [ParcelCount],
                [TotalAV],
                [TotalTaxLiability],
                [OpportunityAtAsk],
                [OpportunityAtFloor],
                [RepdParcelCount],
                [FreshParcelCount],
                [AVYoYPct]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ProspectID,
                ISNULL(@SnapshotDate, sysdatetimeoffset()),
                CASE WHEN @PortfolioRunTag_Clear = 1 THEN NULL ELSE ISNULL(@PortfolioRunTag, NULL) END,
                CASE WHEN @ParcelCount_Clear = 1 THEN NULL ELSE ISNULL(@ParcelCount, NULL) END,
                CASE WHEN @TotalAV_Clear = 1 THEN NULL ELSE ISNULL(@TotalAV, NULL) END,
                CASE WHEN @TotalTaxLiability_Clear = 1 THEN NULL ELSE ISNULL(@TotalTaxLiability, NULL) END,
                CASE WHEN @OpportunityAtAsk_Clear = 1 THEN NULL ELSE ISNULL(@OpportunityAtAsk, NULL) END,
                CASE WHEN @OpportunityAtFloor_Clear = 1 THEN NULL ELSE ISNULL(@OpportunityAtFloor, NULL) END,
                CASE WHEN @RepdParcelCount_Clear = 1 THEN NULL ELSE ISNULL(@RepdParcelCount, NULL) END,
                CASE WHEN @FreshParcelCount_Clear = 1 THEN NULL ELSE ISNULL(@FreshParcelCount, NULL) END,
                CASE WHEN @AVYoYPct_Clear = 1 THEN NULL ELSE ISNULL(@AVYoYPct, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[ProspectSnapshot]
            (
                [ProspectID],
                [SnapshotDate],
                [PortfolioRunTag],
                [ParcelCount],
                [TotalAV],
                [TotalTaxLiability],
                [OpportunityAtAsk],
                [OpportunityAtFloor],
                [RepdParcelCount],
                [FreshParcelCount],
                [AVYoYPct]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ProspectID,
                ISNULL(@SnapshotDate, sysdatetimeoffset()),
                CASE WHEN @PortfolioRunTag_Clear = 1 THEN NULL ELSE ISNULL(@PortfolioRunTag, NULL) END,
                CASE WHEN @ParcelCount_Clear = 1 THEN NULL ELSE ISNULL(@ParcelCount, NULL) END,
                CASE WHEN @TotalAV_Clear = 1 THEN NULL ELSE ISNULL(@TotalAV, NULL) END,
                CASE WHEN @TotalTaxLiability_Clear = 1 THEN NULL ELSE ISNULL(@TotalTaxLiability, NULL) END,
                CASE WHEN @OpportunityAtAsk_Clear = 1 THEN NULL ELSE ISNULL(@OpportunityAtAsk, NULL) END,
                CASE WHEN @OpportunityAtFloor_Clear = 1 THEN NULL ELSE ISNULL(@OpportunityAtFloor, NULL) END,
                CASE WHEN @RepdParcelCount_Clear = 1 THEN NULL ELSE ISNULL(@RepdParcelCount, NULL) END,
                CASE WHEN @FreshParcelCount_Clear = 1 THEN NULL ELSE ISNULL(@FreshParcelCount, NULL) END,
                CASE WHEN @AVYoYPct_Clear = 1 THEN NULL ELSE ISNULL(@AVYoYPct, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwProspectSnapshots] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateProspectSnapshot] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Prospect Snapshots */

GRANT EXECUTE ON [indiana_tax].[spCreateProspectSnapshot] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Prospect Snapshots */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Snapshots
-- Item: spUpdateProspectSnapshot
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR ProspectSnapshot
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateProspectSnapshot]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateProspectSnapshot];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateProspectSnapshot]
    @ID uniqueidentifier,
    @ProspectID uniqueidentifier = NULL,
    @SnapshotDate datetimeoffset = NULL,
    @PortfolioRunTag_Clear bit = 0,
    @PortfolioRunTag nvarchar(60) = NULL,
    @ParcelCount_Clear bit = 0,
    @ParcelCount int = NULL,
    @TotalAV_Clear bit = 0,
    @TotalAV decimal(18, 2) = NULL,
    @TotalTaxLiability_Clear bit = 0,
    @TotalTaxLiability decimal(18, 2) = NULL,
    @OpportunityAtAsk_Clear bit = 0,
    @OpportunityAtAsk decimal(18, 2) = NULL,
    @OpportunityAtFloor_Clear bit = 0,
    @OpportunityAtFloor decimal(18, 2) = NULL,
    @RepdParcelCount_Clear bit = 0,
    @RepdParcelCount int = NULL,
    @FreshParcelCount_Clear bit = 0,
    @FreshParcelCount int = NULL,
    @AVYoYPct_Clear bit = 0,
    @AVYoYPct decimal(9, 4) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ProspectSnapshot]
    SET
        [ProspectID] = ISNULL(@ProspectID, [ProspectID]),
        [SnapshotDate] = ISNULL(@SnapshotDate, [SnapshotDate]),
        [PortfolioRunTag] = CASE WHEN @PortfolioRunTag_Clear = 1 THEN NULL ELSE ISNULL(@PortfolioRunTag, [PortfolioRunTag]) END,
        [ParcelCount] = CASE WHEN @ParcelCount_Clear = 1 THEN NULL ELSE ISNULL(@ParcelCount, [ParcelCount]) END,
        [TotalAV] = CASE WHEN @TotalAV_Clear = 1 THEN NULL ELSE ISNULL(@TotalAV, [TotalAV]) END,
        [TotalTaxLiability] = CASE WHEN @TotalTaxLiability_Clear = 1 THEN NULL ELSE ISNULL(@TotalTaxLiability, [TotalTaxLiability]) END,
        [OpportunityAtAsk] = CASE WHEN @OpportunityAtAsk_Clear = 1 THEN NULL ELSE ISNULL(@OpportunityAtAsk, [OpportunityAtAsk]) END,
        [OpportunityAtFloor] = CASE WHEN @OpportunityAtFloor_Clear = 1 THEN NULL ELSE ISNULL(@OpportunityAtFloor, [OpportunityAtFloor]) END,
        [RepdParcelCount] = CASE WHEN @RepdParcelCount_Clear = 1 THEN NULL ELSE ISNULL(@RepdParcelCount, [RepdParcelCount]) END,
        [FreshParcelCount] = CASE WHEN @FreshParcelCount_Clear = 1 THEN NULL ELSE ISNULL(@FreshParcelCount, [FreshParcelCount]) END,
        [AVYoYPct] = CASE WHEN @AVYoYPct_Clear = 1 THEN NULL ELSE ISNULL(@AVYoYPct, [AVYoYPct]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwProspectSnapshots] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwProspectSnapshots]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateProspectSnapshot] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the ProspectSnapshot table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateProspectSnapshot]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateProspectSnapshot];
GO
CREATE TRIGGER [indiana_tax].trgUpdateProspectSnapshot
ON [indiana_tax].[ProspectSnapshot]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ProspectSnapshot]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[ProspectSnapshot] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Prospect Snapshots */

GRANT EXECUTE ON [indiana_tax].[spUpdateProspectSnapshot] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for Prospect Tasks */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Tasks
-- Item: vwProspectTasks
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Prospect Tasks
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  ProspectTask
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwProspectTasks]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwProspectTasks];
GO

CREATE VIEW [indiana_tax].[vwProspectTasks]
AS
SELECT
    p.*
FROM
    [indiana_tax].[ProspectTask] AS p
GO
GRANT SELECT ON [indiana_tax].[vwProspectTasks] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Prospect Tasks */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Tasks
-- Item: Permissions for vwProspectTasks
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwProspectTasks] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Prospect Tasks */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Tasks
-- Item: spCreateProspectTask
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR ProspectTask
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateProspectTask]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateProspectTask];
GO

CREATE PROCEDURE [indiana_tax].[spCreateProspectTask]
    @ID uniqueidentifier = NULL,
    @ProspectID uniqueidentifier,
    @SourceActivityID_Clear bit = 0,
    @SourceActivityID uniqueidentifier = NULL,
    @Title nvarchar(400),
    @DueDate_Clear bit = 0,
    @DueDate date = NULL,
    @Assignee_Clear bit = 0,
    @Assignee nvarchar(200) = NULL,
    @Status nvarchar(20) = NULL,
    @CompletedDate_Clear bit = 0,
    @CompletedDate date = NULL,
    @Notes_Clear bit = 0,
    @Notes nvarchar(1000) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[ProspectTask]
            (
                [ID],
                [ProspectID],
                [SourceActivityID],
                [Title],
                [DueDate],
                [Assignee],
                [Status],
                [CompletedDate],
                [Notes]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ProspectID,
                CASE WHEN @SourceActivityID_Clear = 1 THEN NULL ELSE ISNULL(@SourceActivityID, NULL) END,
                @Title,
                CASE WHEN @DueDate_Clear = 1 THEN NULL ELSE ISNULL(@DueDate, NULL) END,
                CASE WHEN @Assignee_Clear = 1 THEN NULL ELSE ISNULL(@Assignee, NULL) END,
                ISNULL(@Status, 'Open'),
                CASE WHEN @CompletedDate_Clear = 1 THEN NULL ELSE ISNULL(@CompletedDate, NULL) END,
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[ProspectTask]
            (
                [ProspectID],
                [SourceActivityID],
                [Title],
                [DueDate],
                [Assignee],
                [Status],
                [CompletedDate],
                [Notes]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ProspectID,
                CASE WHEN @SourceActivityID_Clear = 1 THEN NULL ELSE ISNULL(@SourceActivityID, NULL) END,
                @Title,
                CASE WHEN @DueDate_Clear = 1 THEN NULL ELSE ISNULL(@DueDate, NULL) END,
                CASE WHEN @Assignee_Clear = 1 THEN NULL ELSE ISNULL(@Assignee, NULL) END,
                ISNULL(@Status, 'Open'),
                CASE WHEN @CompletedDate_Clear = 1 THEN NULL ELSE ISNULL(@CompletedDate, NULL) END,
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwProspectTasks] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateProspectTask] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Prospect Tasks */

GRANT EXECUTE ON [indiana_tax].[spCreateProspectTask] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Prospect Tasks */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Tasks
-- Item: spUpdateProspectTask
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR ProspectTask
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateProspectTask]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateProspectTask];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateProspectTask]
    @ID uniqueidentifier,
    @ProspectID uniqueidentifier = NULL,
    @SourceActivityID_Clear bit = 0,
    @SourceActivityID uniqueidentifier = NULL,
    @Title nvarchar(400) = NULL,
    @DueDate_Clear bit = 0,
    @DueDate date = NULL,
    @Assignee_Clear bit = 0,
    @Assignee nvarchar(200) = NULL,
    @Status nvarchar(20) = NULL,
    @CompletedDate_Clear bit = 0,
    @CompletedDate date = NULL,
    @Notes_Clear bit = 0,
    @Notes nvarchar(1000) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ProspectTask]
    SET
        [ProspectID] = ISNULL(@ProspectID, [ProspectID]),
        [SourceActivityID] = CASE WHEN @SourceActivityID_Clear = 1 THEN NULL ELSE ISNULL(@SourceActivityID, [SourceActivityID]) END,
        [Title] = ISNULL(@Title, [Title]),
        [DueDate] = CASE WHEN @DueDate_Clear = 1 THEN NULL ELSE ISNULL(@DueDate, [DueDate]) END,
        [Assignee] = CASE WHEN @Assignee_Clear = 1 THEN NULL ELSE ISNULL(@Assignee, [Assignee]) END,
        [Status] = ISNULL(@Status, [Status]),
        [CompletedDate] = CASE WHEN @CompletedDate_Clear = 1 THEN NULL ELSE ISNULL(@CompletedDate, [CompletedDate]) END,
        [Notes] = CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, [Notes]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwProspectTasks] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwProspectTasks]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateProspectTask] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the ProspectTask table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateProspectTask]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateProspectTask];
GO
CREATE TRIGGER [indiana_tax].trgUpdateProspectTask
ON [indiana_tax].[ProspectTask]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ProspectTask]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[ProspectTask] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Prospect Tasks */

GRANT EXECUTE ON [indiana_tax].[spUpdateProspectTask] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for Prospects */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospects
-- Item: vwProspects
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Prospects
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  Prospect
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwProspects]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwProspects];
GO

CREATE VIEW [indiana_tax].[vwProspects]
AS
SELECT
    p.*
FROM
    [indiana_tax].[Prospect] AS p
GO
GRANT SELECT ON [indiana_tax].[vwProspects] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Prospects */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospects
-- Item: Permissions for vwProspects
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwProspects] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Prospects */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospects
-- Item: spCreateProspect
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR Prospect
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateProspect]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateProspect];
GO

CREATE PROCEDURE [indiana_tax].[spCreateProspect]
    @ID uniqueidentifier = NULL,
    @OwnerKey nvarchar(200),
    @DisplayName nvarchar(300),
    @RelationshipType nvarchar(30) = NULL,
    @Stage nvarchar(30) = NULL,
    @StageEnteredDate_Clear bit = 0,
    @StageEnteredDate date = NULL,
    @Priority nvarchar(10) = NULL,
    @AssignedTo_Clear bit = 0,
    @AssignedTo nvarchar(200) = NULL,
    @IdentifiedDate_Clear bit = 0,
    @IdentifiedDate date = NULL,
    @IdentificationSource_Clear bit = 0,
    @IdentificationSource nvarchar(120) = NULL,
    @NextActionDate_Clear bit = 0,
    @NextActionDate date = NULL,
    @ConflictCheckStatus nvarchar(30) = NULL,
    @ConflictCheckNote_Clear bit = 0,
    @ConflictCheckNote nvarchar(1000) = NULL,
    @Thesis_Clear bit = 0,
    @Thesis nvarchar(2000) = NULL,
    @EstimatedOpportunityAtAsk_Clear bit = 0,
    @EstimatedOpportunityAtAsk decimal(18, 2) = NULL,
    @Status nvarchar(20) = NULL,
    @ClosedDate_Clear bit = 0,
    @ClosedDate date = NULL,
    @ClosedReason_Clear bit = 0,
    @ClosedReason nvarchar(500) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[Prospect]
            (
                [ID],
                [OwnerKey],
                [DisplayName],
                [RelationshipType],
                [Stage],
                [StageEnteredDate],
                [Priority],
                [AssignedTo],
                [IdentifiedDate],
                [IdentificationSource],
                [NextActionDate],
                [ConflictCheckStatus],
                [ConflictCheckNote],
                [Thesis],
                [EstimatedOpportunityAtAsk],
                [Status],
                [ClosedDate],
                [ClosedReason]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @OwnerKey,
                @DisplayName,
                ISNULL(@RelationshipType, 'Unknown'),
                ISNULL(@Stage, 'Identified'),
                CASE WHEN @StageEnteredDate_Clear = 1 THEN NULL ELSE ISNULL(@StageEnteredDate, NULL) END,
                ISNULL(@Priority, 'Medium'),
                CASE WHEN @AssignedTo_Clear = 1 THEN NULL ELSE ISNULL(@AssignedTo, NULL) END,
                CASE WHEN @IdentifiedDate_Clear = 1 THEN NULL ELSE ISNULL(@IdentifiedDate, NULL) END,
                CASE WHEN @IdentificationSource_Clear = 1 THEN NULL ELSE ISNULL(@IdentificationSource, NULL) END,
                CASE WHEN @NextActionDate_Clear = 1 THEN NULL ELSE ISNULL(@NextActionDate, NULL) END,
                ISNULL(@ConflictCheckStatus, 'NotStarted'),
                CASE WHEN @ConflictCheckNote_Clear = 1 THEN NULL ELSE ISNULL(@ConflictCheckNote, NULL) END,
                CASE WHEN @Thesis_Clear = 1 THEN NULL ELSE ISNULL(@Thesis, NULL) END,
                CASE WHEN @EstimatedOpportunityAtAsk_Clear = 1 THEN NULL ELSE ISNULL(@EstimatedOpportunityAtAsk, NULL) END,
                ISNULL(@Status, 'Open'),
                CASE WHEN @ClosedDate_Clear = 1 THEN NULL ELSE ISNULL(@ClosedDate, NULL) END,
                CASE WHEN @ClosedReason_Clear = 1 THEN NULL ELSE ISNULL(@ClosedReason, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[Prospect]
            (
                [OwnerKey],
                [DisplayName],
                [RelationshipType],
                [Stage],
                [StageEnteredDate],
                [Priority],
                [AssignedTo],
                [IdentifiedDate],
                [IdentificationSource],
                [NextActionDate],
                [ConflictCheckStatus],
                [ConflictCheckNote],
                [Thesis],
                [EstimatedOpportunityAtAsk],
                [Status],
                [ClosedDate],
                [ClosedReason]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @OwnerKey,
                @DisplayName,
                ISNULL(@RelationshipType, 'Unknown'),
                ISNULL(@Stage, 'Identified'),
                CASE WHEN @StageEnteredDate_Clear = 1 THEN NULL ELSE ISNULL(@StageEnteredDate, NULL) END,
                ISNULL(@Priority, 'Medium'),
                CASE WHEN @AssignedTo_Clear = 1 THEN NULL ELSE ISNULL(@AssignedTo, NULL) END,
                CASE WHEN @IdentifiedDate_Clear = 1 THEN NULL ELSE ISNULL(@IdentifiedDate, NULL) END,
                CASE WHEN @IdentificationSource_Clear = 1 THEN NULL ELSE ISNULL(@IdentificationSource, NULL) END,
                CASE WHEN @NextActionDate_Clear = 1 THEN NULL ELSE ISNULL(@NextActionDate, NULL) END,
                ISNULL(@ConflictCheckStatus, 'NotStarted'),
                CASE WHEN @ConflictCheckNote_Clear = 1 THEN NULL ELSE ISNULL(@ConflictCheckNote, NULL) END,
                CASE WHEN @Thesis_Clear = 1 THEN NULL ELSE ISNULL(@Thesis, NULL) END,
                CASE WHEN @EstimatedOpportunityAtAsk_Clear = 1 THEN NULL ELSE ISNULL(@EstimatedOpportunityAtAsk, NULL) END,
                ISNULL(@Status, 'Open'),
                CASE WHEN @ClosedDate_Clear = 1 THEN NULL ELSE ISNULL(@ClosedDate, NULL) END,
                CASE WHEN @ClosedReason_Clear = 1 THEN NULL ELSE ISNULL(@ClosedReason, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwProspects] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateProspect] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Prospects */

GRANT EXECUTE ON [indiana_tax].[spCreateProspect] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Prospects */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospects
-- Item: spUpdateProspect
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR Prospect
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateProspect]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateProspect];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateProspect]
    @ID uniqueidentifier,
    @OwnerKey nvarchar(200) = NULL,
    @DisplayName nvarchar(300) = NULL,
    @RelationshipType nvarchar(30) = NULL,
    @Stage nvarchar(30) = NULL,
    @StageEnteredDate_Clear bit = 0,
    @StageEnteredDate date = NULL,
    @Priority nvarchar(10) = NULL,
    @AssignedTo_Clear bit = 0,
    @AssignedTo nvarchar(200) = NULL,
    @IdentifiedDate_Clear bit = 0,
    @IdentifiedDate date = NULL,
    @IdentificationSource_Clear bit = 0,
    @IdentificationSource nvarchar(120) = NULL,
    @NextActionDate_Clear bit = 0,
    @NextActionDate date = NULL,
    @ConflictCheckStatus nvarchar(30) = NULL,
    @ConflictCheckNote_Clear bit = 0,
    @ConflictCheckNote nvarchar(1000) = NULL,
    @Thesis_Clear bit = 0,
    @Thesis nvarchar(2000) = NULL,
    @EstimatedOpportunityAtAsk_Clear bit = 0,
    @EstimatedOpportunityAtAsk decimal(18, 2) = NULL,
    @Status nvarchar(20) = NULL,
    @ClosedDate_Clear bit = 0,
    @ClosedDate date = NULL,
    @ClosedReason_Clear bit = 0,
    @ClosedReason nvarchar(500) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[Prospect]
    SET
        [OwnerKey] = ISNULL(@OwnerKey, [OwnerKey]),
        [DisplayName] = ISNULL(@DisplayName, [DisplayName]),
        [RelationshipType] = ISNULL(@RelationshipType, [RelationshipType]),
        [Stage] = ISNULL(@Stage, [Stage]),
        [StageEnteredDate] = CASE WHEN @StageEnteredDate_Clear = 1 THEN NULL ELSE ISNULL(@StageEnteredDate, [StageEnteredDate]) END,
        [Priority] = ISNULL(@Priority, [Priority]),
        [AssignedTo] = CASE WHEN @AssignedTo_Clear = 1 THEN NULL ELSE ISNULL(@AssignedTo, [AssignedTo]) END,
        [IdentifiedDate] = CASE WHEN @IdentifiedDate_Clear = 1 THEN NULL ELSE ISNULL(@IdentifiedDate, [IdentifiedDate]) END,
        [IdentificationSource] = CASE WHEN @IdentificationSource_Clear = 1 THEN NULL ELSE ISNULL(@IdentificationSource, [IdentificationSource]) END,
        [NextActionDate] = CASE WHEN @NextActionDate_Clear = 1 THEN NULL ELSE ISNULL(@NextActionDate, [NextActionDate]) END,
        [ConflictCheckStatus] = ISNULL(@ConflictCheckStatus, [ConflictCheckStatus]),
        [ConflictCheckNote] = CASE WHEN @ConflictCheckNote_Clear = 1 THEN NULL ELSE ISNULL(@ConflictCheckNote, [ConflictCheckNote]) END,
        [Thesis] = CASE WHEN @Thesis_Clear = 1 THEN NULL ELSE ISNULL(@Thesis, [Thesis]) END,
        [EstimatedOpportunityAtAsk] = CASE WHEN @EstimatedOpportunityAtAsk_Clear = 1 THEN NULL ELSE ISNULL(@EstimatedOpportunityAtAsk, [EstimatedOpportunityAtAsk]) END,
        [Status] = ISNULL(@Status, [Status]),
        [ClosedDate] = CASE WHEN @ClosedDate_Clear = 1 THEN NULL ELSE ISNULL(@ClosedDate, [ClosedDate]) END,
        [ClosedReason] = CASE WHEN @ClosedReason_Clear = 1 THEN NULL ELSE ISNULL(@ClosedReason, [ClosedReason]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwProspects] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwProspects]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateProspect] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the Prospect table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateProspect]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateProspect];
GO
CREATE TRIGGER [indiana_tax].trgUpdateProspect
ON [indiana_tax].[Prospect]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[Prospect]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[Prospect] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Prospects */

GRANT EXECUTE ON [indiana_tax].[spUpdateProspect] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Prospect Contacts */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Contacts
-- Item: spDeleteProspectContact
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR ProspectContact
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteProspectContact]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteProspectContact];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteProspectContact]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[ProspectContact]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteProspectContact] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Prospect Contacts */

GRANT EXECUTE ON [indiana_tax].[spDeleteProspectContact] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Prospect Snapshots */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Snapshots
-- Item: spDeleteProspectSnapshot
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR ProspectSnapshot
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteProspectSnapshot]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteProspectSnapshot];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteProspectSnapshot]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[ProspectSnapshot]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteProspectSnapshot] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Prospect Snapshots */

GRANT EXECUTE ON [indiana_tax].[spDeleteProspectSnapshot] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Prospect Tasks */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Tasks
-- Item: spDeleteProspectTask
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR ProspectTask
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteProspectTask]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteProspectTask];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteProspectTask]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[ProspectTask]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteProspectTask] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Prospect Tasks */

GRANT EXECUTE ON [indiana_tax].[spDeleteProspectTask] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Prospects */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospects
-- Item: spDeleteProspect
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR Prospect
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteProspect]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteProspect];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteProspect]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[Prospect]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteProspect] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Prospects */

GRANT EXECUTE ON [indiana_tax].[spDeleteProspect] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for Prospect Parcels */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Parcels
-- Item: vwProspectParcels
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Prospect Parcels
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  ProspectParcel
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwProspectParcels]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwProspectParcels];
GO

CREATE VIEW [indiana_tax].[vwProspectParcels]
AS
SELECT
    p.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel]
FROM
    [indiana_tax].[ProspectParcel] AS p
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [p].[ParcelID] = indianataxParcel_ParcelID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwProspectParcels] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Prospect Parcels */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Parcels
-- Item: Permissions for vwProspectParcels
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwProspectParcels] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Prospect Parcels */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Parcels
-- Item: spCreateProspectParcel
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR ProspectParcel
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateProspectParcel]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateProspectParcel];
GO

CREATE PROCEDURE [indiana_tax].[spCreateProspectParcel]
    @ID uniqueidentifier = NULL,
    @ProspectID uniqueidentifier,
    @ParcelID uniqueidentifier,
    @Disposition nvarchar(40) = NULL,
    @DispositionNote_Clear bit = 0,
    @DispositionNote nvarchar(500) = NULL,
    @IsTrigger bit = NULL,
    @ExistingRep_Clear bit = 0,
    @ExistingRep nvarchar(200) = NULL,
    @SnapshotAV_Clear bit = 0,
    @SnapshotAV decimal(18, 2) = NULL,
    @SnapshotOpportunityAtAsk_Clear bit = 0,
    @SnapshotOpportunityAtAsk decimal(18, 2) = NULL,
    @SnapshotOpportunityAtFloor_Clear bit = 0,
    @SnapshotOpportunityAtFloor decimal(18, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[ProspectParcel]
            (
                [ID],
                [ProspectID],
                [ParcelID],
                [Disposition],
                [DispositionNote],
                [IsTrigger],
                [ExistingRep],
                [SnapshotAV],
                [SnapshotOpportunityAtAsk],
                [SnapshotOpportunityAtFloor]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ProspectID,
                @ParcelID,
                ISNULL(@Disposition, 'InScope'),
                CASE WHEN @DispositionNote_Clear = 1 THEN NULL ELSE ISNULL(@DispositionNote, NULL) END,
                ISNULL(@IsTrigger, 0),
                CASE WHEN @ExistingRep_Clear = 1 THEN NULL ELSE ISNULL(@ExistingRep, NULL) END,
                CASE WHEN @SnapshotAV_Clear = 1 THEN NULL ELSE ISNULL(@SnapshotAV, NULL) END,
                CASE WHEN @SnapshotOpportunityAtAsk_Clear = 1 THEN NULL ELSE ISNULL(@SnapshotOpportunityAtAsk, NULL) END,
                CASE WHEN @SnapshotOpportunityAtFloor_Clear = 1 THEN NULL ELSE ISNULL(@SnapshotOpportunityAtFloor, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[ProspectParcel]
            (
                [ProspectID],
                [ParcelID],
                [Disposition],
                [DispositionNote],
                [IsTrigger],
                [ExistingRep],
                [SnapshotAV],
                [SnapshotOpportunityAtAsk],
                [SnapshotOpportunityAtFloor]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ProspectID,
                @ParcelID,
                ISNULL(@Disposition, 'InScope'),
                CASE WHEN @DispositionNote_Clear = 1 THEN NULL ELSE ISNULL(@DispositionNote, NULL) END,
                ISNULL(@IsTrigger, 0),
                CASE WHEN @ExistingRep_Clear = 1 THEN NULL ELSE ISNULL(@ExistingRep, NULL) END,
                CASE WHEN @SnapshotAV_Clear = 1 THEN NULL ELSE ISNULL(@SnapshotAV, NULL) END,
                CASE WHEN @SnapshotOpportunityAtAsk_Clear = 1 THEN NULL ELSE ISNULL(@SnapshotOpportunityAtAsk, NULL) END,
                CASE WHEN @SnapshotOpportunityAtFloor_Clear = 1 THEN NULL ELSE ISNULL(@SnapshotOpportunityAtFloor, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwProspectParcels] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateProspectParcel] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Prospect Parcels */

GRANT EXECUTE ON [indiana_tax].[spCreateProspectParcel] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Prospect Parcels */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Parcels
-- Item: spUpdateProspectParcel
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR ProspectParcel
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateProspectParcel]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateProspectParcel];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateProspectParcel]
    @ID uniqueidentifier,
    @ProspectID uniqueidentifier = NULL,
    @ParcelID uniqueidentifier = NULL,
    @Disposition nvarchar(40) = NULL,
    @DispositionNote_Clear bit = 0,
    @DispositionNote nvarchar(500) = NULL,
    @IsTrigger bit = NULL,
    @ExistingRep_Clear bit = 0,
    @ExistingRep nvarchar(200) = NULL,
    @SnapshotAV_Clear bit = 0,
    @SnapshotAV decimal(18, 2) = NULL,
    @SnapshotOpportunityAtAsk_Clear bit = 0,
    @SnapshotOpportunityAtAsk decimal(18, 2) = NULL,
    @SnapshotOpportunityAtFloor_Clear bit = 0,
    @SnapshotOpportunityAtFloor decimal(18, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ProspectParcel]
    SET
        [ProspectID] = ISNULL(@ProspectID, [ProspectID]),
        [ParcelID] = ISNULL(@ParcelID, [ParcelID]),
        [Disposition] = ISNULL(@Disposition, [Disposition]),
        [DispositionNote] = CASE WHEN @DispositionNote_Clear = 1 THEN NULL ELSE ISNULL(@DispositionNote, [DispositionNote]) END,
        [IsTrigger] = ISNULL(@IsTrigger, [IsTrigger]),
        [ExistingRep] = CASE WHEN @ExistingRep_Clear = 1 THEN NULL ELSE ISNULL(@ExistingRep, [ExistingRep]) END,
        [SnapshotAV] = CASE WHEN @SnapshotAV_Clear = 1 THEN NULL ELSE ISNULL(@SnapshotAV, [SnapshotAV]) END,
        [SnapshotOpportunityAtAsk] = CASE WHEN @SnapshotOpportunityAtAsk_Clear = 1 THEN NULL ELSE ISNULL(@SnapshotOpportunityAtAsk, [SnapshotOpportunityAtAsk]) END,
        [SnapshotOpportunityAtFloor] = CASE WHEN @SnapshotOpportunityAtFloor_Clear = 1 THEN NULL ELSE ISNULL(@SnapshotOpportunityAtFloor, [SnapshotOpportunityAtFloor]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwProspectParcels] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwProspectParcels]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateProspectParcel] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the ProspectParcel table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateProspectParcel]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateProspectParcel];
GO
CREATE TRIGGER [indiana_tax].trgUpdateProspectParcel
ON [indiana_tax].[ProspectParcel]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ProspectParcel]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[ProspectParcel] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Prospect Parcels */

GRANT EXECUTE ON [indiana_tax].[spUpdateProspectParcel] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Prospect Parcels */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Prospect Parcels
-- Item: spDeleteProspectParcel
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR ProspectParcel
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteProspectParcel]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteProspectParcel];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteProspectParcel]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[ProspectParcel]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteProspectParcel] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Prospect Parcels */

GRANT EXECUTE ON [indiana_tax].[spDeleteProspectParcel] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '639c7297-971e-4192-8747-91fc437d2c1c' OR (EntityID = '76A256A4-35A2-4D45-B802-B94264C341C1' AND Name = 'Parcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '639c7297-971e-4192-8747-91fc437d2c1c',
            '76A256A4-35A2-4D45-B802-B94264C341C1', -- Entity: Prospect Parcels
            100025,
            'Parcel',
            'Parcel',
            NULL,
            'nvarchar',
            60,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3cd2f368-59f7-4a8d-b786-79797d3b477c' OR (EntityID = 'A9935833-89A4-4732-8109-F5B4EC5CAF77' AND Name = 'Contact')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3cd2f368-59f7-4a8d-b786-79797d3b477c',
            'A9935833-89A4-4732-8109-F5B4EC5CAF77', -- Entity: Prospect Activities
            100023,
            'Contact',
            'Contact',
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
               SET IsNameField = 1
               WHERE ID = 'B090B681-5291-44B0-B5D7-EE8D3056FD0D'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'B090B681-5291-44B0-B5D7-EE8D3056FD0D'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'E48969C7-D32D-45BD-BE71-3162E7BA2E3D'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'E81B585F-4BAE-4C79-AF4A-58C3A7B1674D'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '86EB8A87-FF17-44F0-9A4F-6F26D6CA5526'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'B090B681-5291-44B0-B5D7-EE8D3056FD0D'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'E81B585F-4BAE-4C79-AF4A-58C3A7B1674D'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '86EB8A87-FF17-44F0-9A4F-6F26D6CA5526'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'E81B585F-4BAE-4C79-AF4A-58C3A7B1674D'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '86EB8A87-FF17-44F0-9A4F-6F26D6CA5526'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '46C19941-816C-4E00-903C-6F586CC9B2C4'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '6DFBBA74-8EB8-44F3-BB3C-9E62804C997A'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '57639E96-3CC8-454B-8EFF-7B649BC63C6D'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'DC49BAF4-74C6-4A13-8EDB-6AB527B25EE5'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '46C19941-816C-4E00-903C-6F586CC9B2C4'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '6DFBBA74-8EB8-44F3-BB3C-9E62804C997A'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '57639E96-3CC8-454B-8EFF-7B649BC63C6D'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'DC49BAF4-74C6-4A13-8EDB-6AB527B25EE5'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '15322F03-CCB5-49BE-863C-F7C553638229'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '57639E96-3CC8-454B-8EFF-7B649BC63C6D'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = 'DC49BAF4-74C6-4A13-8EDB-6AB527B25EE5'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '46C19941-816C-4E00-903C-6F586CC9B2C4'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '6DFBBA74-8EB8-44F3-BB3C-9E62804C997A'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'B7C5B6C9-F5E6-43DB-B83A-F3B002E5A315'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '46F8E0E2-0427-40C4-90C9-6255AD1EFBAD'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '1AC272A5-F20C-404B-AAFF-C5FBBDD5541D'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '4A4AC91D-1CA3-4EE5-B079-640638364D02'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'BDE25666-2DD1-4746-9B92-1E358429E18B'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '2BE67777-C6B1-47D6-9EC1-AD8EDCAE5B49'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

            UPDATE [${flyway:defaultSchema}].[Entity]
            SET AllowUserSearchAPI = 0
            WHERE ID = 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED'
            AND AutoUpdateAllowUserSearchAPI = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = '5392D604-67EE-4054-B2E2-C0B687765DC3'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'E0FA99A5-2E4A-47E5-9DC0-3FFB006149A3'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '5392D604-67EE-4054-B2E2-C0B687765DC3'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'DB210813-65F8-4B12-9CCA-1C6A83C01C4C'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '36AC9976-0E0C-4BF3-A1CD-8CA173DE2F70'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'C40713FD-8E23-47A7-A637-8C16CBDE799B'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '3CD2F368-59F7-4A8D-B786-79797D3B477C'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '5392D604-67EE-4054-B2E2-C0B687765DC3'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '36AC9976-0E0C-4BF3-A1CD-8CA173DE2F70'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '2204429C-CF97-47C4-9467-622F85B9CB3C'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '3CD2F368-59F7-4A8D-B786-79797D3B477C'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '5392D604-67EE-4054-B2E2-C0B687765DC3'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '3CD2F368-59F7-4A8D-B786-79797D3B477C'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '2204429C-CF97-47C4-9467-622F85B9CB3C'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '47ED7E41-C033-4104-B821-ABC7C44AC095'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '66C97800-4A5F-4792-9871-005317B0C098'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '2BD3846B-8961-4F31-A771-3B0DBAF0B786'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '639C7297-971E-4192-8747-91FC437D2C1C'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '47ED7E41-C033-4104-B821-ABC7C44AC095'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '2BD3846B-8961-4F31-A771-3B0DBAF0B786'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '639C7297-971E-4192-8747-91FC437D2C1C'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '639C7297-971E-4192-8747-91FC437D2C1C'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '47ED7E41-C033-4104-B821-ABC7C44AC095'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '2BD3846B-8961-4F31-A771-3B0DBAF0B786'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = '4524C5C5-2D48-44D5-89E0-C51D256EDCCF'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '4524C5C5-2D48-44D5-89E0-C51D256EDCCF'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '08FC9D70-9964-4256-9693-B6BE39511341'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'BA554CEE-B2F5-46A6-9649-1E4CCA9C224B'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '03887DCB-40E6-4187-BFFA-C5EA0F249E4F'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'CE63CBBE-A894-4EFC-B159-E45D50A975E0'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'CC228B04-ECCA-4061-87C6-76BE3524781D'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '4524C5C5-2D48-44D5-89E0-C51D256EDCCF'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '08FC9D70-9964-4256-9693-B6BE39511341'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'BA554CEE-B2F5-46A6-9649-1E4CCA9C224B'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'CE63CBBE-A894-4EFC-B159-E45D50A975E0'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '25F349E8-FB03-48AD-ADF9-F06FDE44E55B'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '4524C5C5-2D48-44D5-89E0-C51D256EDCCF'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '08FC9D70-9964-4256-9693-B6BE39511341'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = 'BA554CEE-B2F5-46A6-9649-1E4CCA9C224B'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'CE63CBBE-A894-4EFC-B159-E45D50A975E0'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 11 fields */

-- UPDATE Entity Field Category Info Prospect Tasks.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'EFFDFD7B-2582-4DB3-B533-61AAF322D116' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.ProspectID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Task Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Prospect',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '048C8DBA-BB7C-493B-855D-D498815C77B6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.SourceActivityID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Task Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Activity',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6BDDD0DC-DF87-4482-B6B4-65C894237C04' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.Title 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Task Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B090B681-5291-44B0-B5D7-EE8D3056FD0D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.Status 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Task Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '86EB8A87-FF17-44F0-9A4F-6F26D6CA5526' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.DueDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Task Timeline',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E48969C7-D32D-45BD-BE71-3162E7BA2E3D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.CompletedDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Task Timeline',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6FB7B3A9-9D27-4A82-B7A3-1AF84C80A017' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.Assignee 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Task Assignment',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E81B585F-4BAE-4C79-AF4A-58C3A7B1674D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.Notes 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Task Assignment',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5C85A292-E232-4C16-92AF-E69BD6122278' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7E9523C4-3AB9-4D0F-BB5A-9E5A1D977FCA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E535A5F8-914F-436B-B6B5-87B04DBB7BE2' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-tasks */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-tasks', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '28DA5B6F-80D5-4171-BE11-B68DDBE924F4';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('880c6dc3-a614-430a-928b-2be892bc8b6d', '28DA5B6F-80D5-4171-BE11-B68DDBE924F4', 'FieldCategoryInfo', '{"Task Details":{"icon":"fa fa-check-square","description":"Core task information including title, prospect link, status, and source activity"},"Task Timeline":{"icon":"fa fa-calendar-alt","description":"Task scheduling and completion dates for tracking progress"},"Task Assignment":{"icon":"fa fa-user-check","description":"Assignee responsibility and task-related notes and instructions"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('6c2cf5f4-39f8-47c7-933c-488def37ddc2', '28DA5B6F-80D5-4171-BE11-B68DDBE924F4', 'FieldCategoryIcons', '{"Task Details":"fa fa-check-square","Task Timeline":"fa fa-calendar-alt","Task Assignment":"fa fa-user-check","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '28DA5B6F-80D5-4171-BE11-B68DDBE924F4';

/* Set categories for 12 fields */

-- UPDATE Entity Field Category Info Prospect Activities.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4DD5D03E-F24A-4ABD-9EA7-96F97668EBA8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.ProspectID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Activity Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Prospect',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C36B5991-9861-4911-B90D-4A60CA83701B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.ContactID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Activity Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Contact',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '657FABD8-2BCE-49AB-867F-9AF5FF125548' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.ActivityDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Activity Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E0FA99A5-2E4A-47E5-9DC0-3FFB006149A3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.ActivityType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Activity Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5392D604-67EE-4054-B2E2-C0B687765DC3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.Direction 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Activity Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DB210813-65F8-4B12-9CCA-1C6A83C01C4C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.Summary 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Activity Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '36AC9976-0E0C-4BF3-A1CD-8CA173DE2F70' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.Outcome 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Activity Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C40713FD-8E23-47A7-A637-8C16CBDE799B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.LoggedBy 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Activity Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2204429C-CF97-47C4-9467-622F85B9CB3C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.Contact 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Activity Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Contact Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3CD2F368-59F7-4A8D-B786-79797D3B477C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7A85395C-341F-425B-871C-FB274BD2F340' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0D085AB1-DB58-41A5-91DC-00D58707E3D6' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-comments */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-comments', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = 'A9935833-89A4-4732-8109-F5B4EC5CAF77';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('8781d7ff-920e-4e21-aa91-d165ab5379cd', 'A9935833-89A4-4732-8109-F5B4EC5CAF77', 'FieldCategoryInfo', '{"Activity Details":{"icon":"fa fa-calendar-check","description":"Complete activity record including type, date, participants, and outcomes"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('9aa2e3c2-13bf-4a8b-8f0e-37c72cb67579', 'A9935833-89A4-4732-8109-F5B4EC5CAF77', 'FieldCategoryIcons', '{"Activity Details":"fa fa-calendar-check","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = 'A9935833-89A4-4732-8109-F5B4EC5CAF77';

/* Set categories for 14 fields */

-- UPDATE Entity Field Category Info Prospect Contacts.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '832E1578-388D-4524-9DCE-5B97ED86A731' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.ProspectID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Contact Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Prospect',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '37779F11-4382-41CE-911E-E3E877A9F741' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.Name 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Contact Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '15322F03-CCB5-49BE-863C-F7C553638229' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.Title 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Contact Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '46C19941-816C-4E00-903C-6F586CC9B2C4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.Role 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Contact Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6DFBBA74-8EB8-44F3-BB3C-9E62804C997A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.Email 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Contact Information',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Email',
   CodeType = NULL
WHERE 
   ID = '57639E96-3CC8-454B-8EFF-7B649BC63C6D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.Phone 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Contact Information',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Tel',
   CodeType = NULL
WHERE 
   ID = 'DC49BAF4-74C6-4A13-8EDB-6AB527B25EE5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.LinkedInURL 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Contact Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'LinkedIn URL',
   ExtendedType = 'URL',
   CodeType = NULL
WHERE 
   ID = '7018E72F-B983-4B06-85EB-7A8CBCCE1529' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.SourceNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Relationship Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8693781D-32C5-4002-8050-D1E87096ECA4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.KnownToFirm 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Relationship Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Known to Firm',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '06FE665F-D9B3-4D91-8394-A6F773EE03DB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.FirmContactNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Relationship Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7985D225-9EAC-4563-95C2-E66803C6DE8C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.IsPrimary 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Relationship Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Primary Contact',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '24DA6CF8-3A3A-4720-8272-DB3BC8B64852' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6C949181-CAA2-44FF-B27A-4D4F35A9398C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4D074C4E-4ED4-4C32-BE7B-0F1A20792531' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-id-card */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-id-card', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '9C122992-5E7D-41F5-B859-F1A51B964246';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('877fb606-f5b7-4dc0-9ff7-cc3b761d7498', '9C122992-5E7D-41F5-B859-F1A51B964246', 'FieldCategoryInfo', '{"Contact Details":{"icon":"fa fa-user-tie","description":"Personal identification, job title, role, and prospect company association"},"Contact Information":{"icon":"fa fa-envelope","description":"Direct communication channels including email, phone, and social media"},"Relationship Information":{"icon":"fa fa-handshake","description":"Firm relationship status, source, notes, and primary contact designation"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('a0764705-4c3a-408b-9015-1cf3a17a71a1', '9C122992-5E7D-41F5-B859-F1A51B964246', 'FieldCategoryIcons', '{"Contact Details":"fa fa-user-tie","Contact Information":"fa fa-envelope","Relationship Information":"fa fa-handshake","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '9C122992-5E7D-41F5-B859-F1A51B964246';

/* Set categories for 14 fields */

-- UPDATE Entity Field Category Info Prospect Snapshots.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A1093542-6533-4331-B296-581154CD2C94' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.ProspectID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Snapshot Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Prospect',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4E7727FE-9A97-48E1-823D-FFA34414ABE4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.SnapshotDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Snapshot Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B7C5B6C9-F5E6-43DB-B83A-F3B002E5A315' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.PortfolioRunTag 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Snapshot Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2BE67777-C6B1-47D6-9EC1-AD8EDCAE5B49' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.ParcelCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Metrics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '46F8E0E2-0427-40C4-90C9-6255AD1EFBAD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.RepdParcelCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Repped Parcel Count',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BDE25666-2DD1-4746-9B92-1E358429E18B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.FreshParcelCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Metrics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '48EFF641-7194-4EDF-9C86-72D66510D1CE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.TotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Financial Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Total Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1AC272A5-F20C-404B-AAFF-C5FBBDD5541D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.TotalTaxLiability 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Financial Metrics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '225827F0-DC6A-495F-93B5-4F9D3325DD9F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.AVYoYPct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Financial Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Year-over-Year %',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4EA16E2B-169F-4B10-B558-797E3AA5327A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.OpportunityAtAsk 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Opportunity Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Opportunity at Ask',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4A4AC91D-1CA3-4EE5-B079-640638364D02' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.OpportunityAtFloor 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Opportunity Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Opportunity at Floor',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '39D40718-B402-46B4-92E0-D964E678F44C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1362AF96-54DA-47DB-8558-9BB6685F6E61' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E596FE71-7B5B-47E6-869F-5C250406A394' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-camera */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-camera', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('071a7eea-d66c-4777-99b3-0f9c99c43c07', 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED', 'FieldCategoryInfo', '{"Snapshot Identification":{"icon":"fa fa-camera","description":"Core snapshot identifiers including prospect, date, and portfolio run tracking"},"Parcel Metrics":{"icon":"fa fa-layer-group","description":"Parcel count metrics including total, represented, and newly discovered parcels"},"Financial Metrics":{"icon":"fa fa-dollar-sign","description":"Financial metrics including assessed value, tax liability, and year-over-year changes"},"Opportunity Metrics":{"icon":"fa fa-chart-line","description":"Deal opportunity values at different pricing levels"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('e2876116-b0a2-4b56-a6a6-dcce22f61dd4', 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED', 'FieldCategoryIcons', '{"Snapshot Identification":"fa fa-camera","Parcel Metrics":"fa fa-layer-group","Financial Metrics":"fa fa-dollar-sign","Opportunity Metrics":"fa fa-chart-line","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=false for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 0, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED';

/* Set categories for 13 fields */

-- UPDATE Entity Field Category Info Prospect Parcels.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D84011F3-737E-4840-8713-73F10129818B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.ProspectID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Prospect Association',
   GeneratedFormSection = 'Category',
   DisplayName = 'Prospect',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BD482906-2DAD-46C3-9E89-2B5460651710' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Prospect Association',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5CB24337-CFF0-4330-899B-4CDB9C05AD79' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '639C7297-971E-4192-8747-91FC437D2C1C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.Disposition 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Status',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '47ED7E41-C033-4104-B821-ABC7C44AC095' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.DispositionNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Status',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '688DE642-47EC-4C8F-B072-B39C77289F53' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.IsTrigger 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Status',
   GeneratedFormSection = 'Category',
   DisplayName = 'Is Trigger Event',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '66C97800-4A5F-4792-9871-005317B0C098' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.ExistingRep 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Existing Representative',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2BD3846B-8961-4F31-A771-3B0DBAF0B786' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.SnapshotAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Snapshot Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '184F9336-6EE6-4056-9188-42204EC85984' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.SnapshotOpportunityAtAsk 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Snapshot Opportunity at Ask',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A04BC114-5563-4E78-8E25-DDE184C23FDB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.SnapshotOpportunityAtFloor 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Snapshot Opportunity at Floor',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E90B9172-015E-46B3-8C9F-0D8478ECEC8E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9A749A1C-1EDF-4B10-B41F-21D59EE717E0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B0E21BB6-9203-4B44-8ECC-1861D5E5DD1B' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-map-marker-alt */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-map-marker-alt', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '76A256A4-35A2-4D45-B802-B94264C341C1';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('9f950d4a-de16-463a-95f2-e039ec2b2444', '76A256A4-35A2-4D45-B802-B94264C341C1', 'FieldCategoryInfo', '{"Prospect Association":{"icon":"fa fa-link","description":"Foreign key relationships linking to parent prospect and parcel records"},"Parcel Details":{"icon":"fa fa-map-marker-alt","description":"Parcel identification and ownership representation information"},"Parcel Status":{"icon":"fa fa-flag","description":"Disposition classification, trigger event marker, and related notes explaining pursuit scope"},"Parcel Valuation":{"icon":"fa fa-dollar-sign","description":"Assessed value and opportunity valuations captured at time of prospect identification"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('68a13904-1960-4205-829c-a1f0feb62299', '76A256A4-35A2-4D45-B802-B94264C341C1', 'FieldCategoryIcons', '{"Prospect Association":"fa fa-link","Parcel Details":"fa fa-map-marker-alt","Parcel Status":"fa fa-flag","Parcel Valuation":"fa fa-dollar-sign","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '76A256A4-35A2-4D45-B802-B94264C341C1';

/* Set categories for 20 fields */

-- UPDATE Entity Field Category Info Prospects.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '17A51CE6-B4EE-4BB2-AE22-B90508AA15A5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospects.OwnerKey 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Prospect Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B613603D-ABF6-4573-A1F5-DF57A39011F8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospects.DisplayName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Prospect Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4524C5C5-2D48-44D5-89E0-C51D256EDCCF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospects.RelationshipType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Prospect Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '08FC9D70-9964-4256-9693-B6BE39511341' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospects.IdentifiedDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Prospect Timeline',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8E85AA5D-A112-4A05-9254-4C1D1A6CEC4C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospects.IdentificationSource 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Prospect Timeline',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2559A900-94B1-4CAE-AE28-5B14B8134325' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospects.Stage 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Pipeline Management',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BA554CEE-B2F5-46A6-9649-1E4CCA9C224B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospects.StageEnteredDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Pipeline Management',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1950DD9F-8C87-4164-BF18-F64B70531BA7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospects.Priority 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Pipeline Management',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '03887DCB-40E6-4187-BFFA-C5EA0F249E4F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospects.Status 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Pipeline Management',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F4845279-2A2E-4AFC-A01A-D41B96E1B2E0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospects.AssignedTo 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Pipeline Management',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CE63CBBE-A894-4EFC-B159-E45D50A975E0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospects.NextActionDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Prospect Activity',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '64322485-3EE5-4E10-B0E0-4CD92A127BE1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospects.ConflictCheckStatus 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Prospect Activity',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1933D9A2-D3C0-4D46-A059-5F4A0778D4E6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospects.ConflictCheckNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Prospect Activity',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A167DACD-A436-4A4F-9603-E03BB074AC01' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospects.Thesis 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Prospect Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '25F349E8-FB03-48AD-ADF9-F06FDE44E55B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospects.EstimatedOpportunityAtAsk 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Prospect Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Estimated Opportunity at Ask',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CC228B04-ECCA-4061-87C6-76BE3524781D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospects.ClosedDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Prospect Closure',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A4AA9DD4-D2F2-4240-9494-47B045E3AB5F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospects.ClosedReason 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Prospect Closure',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2DE36722-7FE7-4097-9AA3-889469BD3B38' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospects.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '646C4F8F-99B2-4741-BE43-0CBD54C9E4A5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospects.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '00FA7421-A303-468C-AC4A-D6F1293D988B' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-bullseye */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-bullseye', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '368BE49C-08F6-454D-8047-E4F371E13598';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('bf5ab132-d3ec-4f14-8723-556041264fc4', '368BE49C-08F6-454D-8047-E4F371E13598', 'FieldCategoryInfo', '{"Prospect Identification":{"icon":"fa fa-id-card","description":"Core prospect identification including owner key, display name, and relationship classification"},"Prospect Timeline":{"icon":"fa fa-calendar-alt","description":"Important dates and sources for prospect discovery and qualification"},"Pipeline Management":{"icon":"fa fa-tasks","description":"Workflow stage, status, priority, assignment, and advancement controls"},"Prospect Activity":{"icon":"fa fa-check-circle","reason":"Next action scheduling and legal conflict check status","description":"Engagement scheduling, conflict verification, and activity tracking"},"Prospect Analysis":{"icon":"fa fa-chart-line","description":"Business thesis and opportunity sizing for prospect valuation"},"Prospect Closure":{"icon":"fa fa-times-circle","description":"Closure date and reason for terminated prospect engagements"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('0f448e6a-a813-4d32-b4b9-9475cbde4e1a', '368BE49C-08F6-454D-8047-E4F371E13598', 'FieldCategoryIcons', '{"Prospect Identification":"fa fa-id-card","Prospect Timeline":"fa fa-calendar-alt","Pipeline Management":"fa fa-tasks","Prospect Activity":"fa fa-check-circle","Prospect Analysis":"fa fa-chart-line","Prospect Closure":"fa fa-times-circle","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '368BE49C-08F6-454D-8047-E4F371E13598';

