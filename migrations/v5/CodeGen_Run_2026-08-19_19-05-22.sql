/* SQL generated to create new entity Source Documents */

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
         '30af9254-9d7a-442a-a064-0b4448e21ab1',
         'Source Documents',
         NULL,
         'The fetch/verification trail for a document pulled from DLGF, IBTR, a county source, or a reference text. One row per unique document (deduplicated on ContentHash): where it came from, when it was retrieved, the original file on disk, and its extracted, queryable text. Every fact sourced from a document should trace back to one of these rows.',
         NULL,
         'SourceDocument',
         'vwSourceDocuments',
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

/* SQL generated to create new application indiana_tax */
IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[Application] WHERE [ID] = '49e87630-494f-460f-8cf4-724b96f0f8b3'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[Application] (ID, Name, Description, SchemaAutoAddNewEntities, Path, AutoUpdatePath)
                       VALUES ('49e87630-494f-460f-8cf4-724b96f0f8b3', 'indiana_tax', 'Generated for schema', 'indiana_tax', 'indianatax', 1)
   END;

/* Adding role UI to application indiana_tax */
IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[ApplicationRole] WHERE [ApplicationID] = '49e87630-494f-460f-8cf4-724b96f0f8b3' AND [RoleID] = 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[ApplicationRole]
                                 ([ApplicationID], [RoleID], [CanAccess], [CanAdmin]) VALUES
                                 ('49e87630-494f-460f-8cf4-724b96f0f8b3', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0)
   END;

/* Adding role Developer to application indiana_tax */
IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[ApplicationRole] WHERE [ApplicationID] = '49e87630-494f-460f-8cf4-724b96f0f8b3' AND [RoleID] = 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[ApplicationRole]
                                 ([ApplicationID], [RoleID], [CanAccess], [CanAdmin]) VALUES
                                 ('49e87630-494f-460f-8cf4-724b96f0f8b3', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1)
   END;

/* Adding role Integration to application indiana_tax */
IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[ApplicationRole] WHERE [ApplicationID] = '49e87630-494f-460f-8cf4-724b96f0f8b3' AND [RoleID] = 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[ApplicationRole]
                                 ([ApplicationID], [RoleID], [CanAccess], [CanAdmin]) VALUES
                                 ('49e87630-494f-460f-8cf4-724b96f0f8b3', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0)
   END;

/* SQL generated to add new entity Source Documents to application ID: '49e87630-494f-460f-8cf4-724b96f0f8b3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49e87630-494f-460f-8cf4-724b96f0f8b3', '30af9254-9d7a-442a-a064-0b4448e21ab1', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49e87630-494f-460f-8cf4-724b96f0f8b3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Source Documents for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('30af9254-9d7a-442a-a064-0b4448e21ab1', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Source Documents for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('30af9254-9d7a-442a-a064-0b4448e21ab1', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Source Documents for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('30af9254-9d7a-442a-a064-0b4448e21ab1', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity Parcels */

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
         'd0f9d3d3-2e68-4aba-8891-8dec85f300fb',
         'Parcels',
         NULL,
         'One row per Indiana parcel, keyed on (CountyNumber, ParcelNumber) — the statewide 17-digit parcel number. Holds relatively stable characteristics; assessed values live in Assessment, one row per year.',
         NULL,
         'Parcel',
         'vwParcels',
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

/* SQL generated to add new entity Parcels to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', 'd0f9d3d3-2e68-4aba-8891-8dec85f300fb', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Parcels for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('d0f9d3d3-2e68-4aba-8891-8dec85f300fb', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Parcels for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('d0f9d3d3-2e68-4aba-8891-8dec85f300fb', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Parcels for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('d0f9d3d3-2e68-4aba-8891-8dec85f300fb', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity Assessments */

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
         '4ab7d5df-8d95-4897-bc26-1fea542669ef',
         'Assessments',
         NULL,
         'One row per (Parcel, AssessmentYear, Source) — the assessment-history table. Carries both the original assessed value and, once a PTABOA appeal is decided, the post-appeal value, so a single year can show both an original and an appealed determination.',
         NULL,
         'Assessment',
         'vwAssessments',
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

/* SQL generated to add new entity Assessments to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '4ab7d5df-8d95-4897-bc26-1fea542669ef', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Assessments for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('4ab7d5df-8d95-4897-bc26-1fea542669ef', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Assessments for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('4ab7d5df-8d95-4897-bc26-1fea542669ef', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Assessments for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('4ab7d5df-8d95-4897-bc26-1fea542669ef', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity PTABOA Appeals */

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
         'a87486e6-1f72-4cd8-aea2-d23bb1484be3',
         'PTABOA Appeals',
         NULL,
         'A county Property Tax Assessment Board of Appeals (PTABOA) case for a parcel — a row here means an appeal was filed. Distinct from BoardDecision, which is a state-level IBTR ruling.',
         NULL,
         'PTABOAAppeal',
         'vwPTABOAAppeals',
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

/* SQL generated to add new entity PTABOA Appeals to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', 'a87486e6-1f72-4cd8-aea2-d23bb1484be3', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity PTABOA Appeals for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('a87486e6-1f72-4cd8-aea2-d23bb1484be3', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity PTABOA Appeals for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('a87486e6-1f72-4cd8-aea2-d23bb1484be3', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity PTABOA Appeals for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('a87486e6-1f72-4cd8-aea2-d23bb1484be3', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity Board Decisions */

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
         'dc7a676a-e173-4f7c-9c40-6c73ff567005',
         'Board Decisions',
         NULL,
         'A ruling from the Indiana Board of Tax Review (IBTR) — the state-level appeal that follows a county PTABOA determination. This is the precedent corpus the agent searches for similar prior appeals.',
         NULL,
         'BoardDecision',
         'vwBoardDecisions',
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

/* SQL generated to add new entity Board Decisions to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', 'dc7a676a-e173-4f7c-9c40-6c73ff567005', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Board Decisions for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('dc7a676a-e173-4f7c-9c40-6c73ff567005', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Board Decisions for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('dc7a676a-e173-4f7c-9c40-6c73ff567005', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Board Decisions for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('dc7a676a-e173-4f7c-9c40-6c73ff567005', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity Statute Sections */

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
         '1e9fcf5e-8390-4914-bca8-4b5985c57b74',
         'Statute Sections',
         NULL,
         'One row per section of Indiana Code Title 6, Article 1.1 (property tax) or 1.5 (indiana board of tax review), chunked by section number so a citation resolves to exact text instead of a whole-article document.',
         NULL,
         'StatuteSection',
         'vwStatuteSections',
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

/* SQL generated to add new entity Statute Sections to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '1e9fcf5e-8390-4914-bca8-4b5985c57b74', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Statute Sections for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('1e9fcf5e-8390-4914-bca8-4b5985c57b74', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Statute Sections for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('1e9fcf5e-8390-4914-bca8-4b5985c57b74', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Statute Sections for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('1e9fcf5e-8390-4914-bca8-4b5985c57b74', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.SourceDocument */
ALTER TABLE [indiana_tax].[SourceDocument] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.SourceDocument */
UPDATE [indiana_tax].[SourceDocument] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.SourceDocument */
ALTER TABLE [indiana_tax].[SourceDocument] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.SourceDocument */
ALTER TABLE [indiana_tax].[SourceDocument] ADD CONSTRAINT [DF_indiana_tax_SourceDocument___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.SourceDocument */
ALTER TABLE [indiana_tax].[SourceDocument] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.SourceDocument */
UPDATE [indiana_tax].[SourceDocument] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.SourceDocument */
ALTER TABLE [indiana_tax].[SourceDocument] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.SourceDocument */
ALTER TABLE [indiana_tax].[SourceDocument] ADD CONSTRAINT [DF_indiana_tax_SourceDocument___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.Assessment */
ALTER TABLE [indiana_tax].[Assessment] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.Assessment */
UPDATE [indiana_tax].[Assessment] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.Assessment */
ALTER TABLE [indiana_tax].[Assessment] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.Assessment */
ALTER TABLE [indiana_tax].[Assessment] ADD CONSTRAINT [DF_indiana_tax_Assessment___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.Assessment */
ALTER TABLE [indiana_tax].[Assessment] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.Assessment */
UPDATE [indiana_tax].[Assessment] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.Assessment */
ALTER TABLE [indiana_tax].[Assessment] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.Assessment */
ALTER TABLE [indiana_tax].[Assessment] ADD CONSTRAINT [DF_indiana_tax_Assessment___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.StatuteSection */
ALTER TABLE [indiana_tax].[StatuteSection] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.StatuteSection */
UPDATE [indiana_tax].[StatuteSection] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.StatuteSection */
ALTER TABLE [indiana_tax].[StatuteSection] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.StatuteSection */
ALTER TABLE [indiana_tax].[StatuteSection] ADD CONSTRAINT [DF_indiana_tax_StatuteSection___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.StatuteSection */
ALTER TABLE [indiana_tax].[StatuteSection] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.StatuteSection */
UPDATE [indiana_tax].[StatuteSection] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.StatuteSection */
ALTER TABLE [indiana_tax].[StatuteSection] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.StatuteSection */
ALTER TABLE [indiana_tax].[StatuteSection] ADD CONSTRAINT [DF_indiana_tax_StatuteSection___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.BoardDecision */
ALTER TABLE [indiana_tax].[BoardDecision] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.BoardDecision */
UPDATE [indiana_tax].[BoardDecision] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.BoardDecision */
ALTER TABLE [indiana_tax].[BoardDecision] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.BoardDecision */
ALTER TABLE [indiana_tax].[BoardDecision] ADD CONSTRAINT [DF_indiana_tax_BoardDecision___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.BoardDecision */
ALTER TABLE [indiana_tax].[BoardDecision] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.BoardDecision */
UPDATE [indiana_tax].[BoardDecision] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.BoardDecision */
ALTER TABLE [indiana_tax].[BoardDecision] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.BoardDecision */
ALTER TABLE [indiana_tax].[BoardDecision] ADD CONSTRAINT [DF_indiana_tax_BoardDecision___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.Parcel */
ALTER TABLE [indiana_tax].[Parcel] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.Parcel */
UPDATE [indiana_tax].[Parcel] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.Parcel */
ALTER TABLE [indiana_tax].[Parcel] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.Parcel */
ALTER TABLE [indiana_tax].[Parcel] ADD CONSTRAINT [DF_indiana_tax_Parcel___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.Parcel */
ALTER TABLE [indiana_tax].[Parcel] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.Parcel */
UPDATE [indiana_tax].[Parcel] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.Parcel */
ALTER TABLE [indiana_tax].[Parcel] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.Parcel */
ALTER TABLE [indiana_tax].[Parcel] ADD CONSTRAINT [DF_indiana_tax_Parcel___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.PTABOAAppeal */
ALTER TABLE [indiana_tax].[PTABOAAppeal] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.PTABOAAppeal */
UPDATE [indiana_tax].[PTABOAAppeal] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.PTABOAAppeal */
ALTER TABLE [indiana_tax].[PTABOAAppeal] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.PTABOAAppeal */
ALTER TABLE [indiana_tax].[PTABOAAppeal] ADD CONSTRAINT [DF_indiana_tax_PTABOAAppeal___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.PTABOAAppeal */
ALTER TABLE [indiana_tax].[PTABOAAppeal] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.PTABOAAppeal */
UPDATE [indiana_tax].[PTABOAAppeal] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.PTABOAAppeal */
ALTER TABLE [indiana_tax].[PTABOAAppeal] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.PTABOAAppeal */
ALTER TABLE [indiana_tax].[PTABOAAppeal] ADD CONSTRAINT [DF_indiana_tax_PTABOAAppeal___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 63 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '55da0953-963c-4594-98bf-225536027396' OR (EntityID = '30AF9254-9D7A-442A-A064-0B4448E21AB1' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '55da0953-963c-4594-98bf-225536027396',
            '30AF9254-9D7A-442A-A064-0B4448E21AB1', -- Entity: Source Documents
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '87a89e7b-9af6-4231-b9bc-ced6efab3a89' OR (EntityID = '30AF9254-9D7A-442A-A064-0B4448E21AB1' AND Name = 'DocumentType')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '87a89e7b-9af6-4231-b9bc-ced6efab3a89',
            '30AF9254-9D7A-442A-A064-0B4448E21AB1', -- Entity: Source Documents
            100002,
            'DocumentType',
            'Document Type',
            'What kind of document this is: BoardDecision (an IBTR ruling PDF), Statute (an Indiana Code article), Form (a DLGF form such as Form 11A), ReferenceText (an appraisal/USPAP reference book), PTABOAAgenda (a county appeals-board meeting agenda), or Other.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '54ac8ce4-d2ab-4255-ba64-5ba3957a2782' OR (EntityID = '30AF9254-9D7A-442A-A064-0B4448E21AB1' AND Name = 'Title')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '54ac8ce4-d2ab-4255-ba64-5ba3957a2782',
            '30AF9254-9D7A-442A-A064-0B4448E21AB1', -- Entity: Source Documents
            100003,
            'Title',
            'Title',
            'Human-readable title for the document (e.g. a case caption, a statute article name, a form name).',
            'nvarchar',
            1000,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '39103abf-434c-4031-8ffc-465673bd1b12' OR (EntityID = '30AF9254-9D7A-442A-A064-0B4448E21AB1' AND Name = 'SourceURL')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '39103abf-434c-4031-8ffc-465673bd1b12',
            '30AF9254-9D7A-442A-A064-0B4448E21AB1', -- Entity: Source Documents
            100004,
            'SourceURL',
            'Source URL',
            'The URL the document was fetched from, if it came from the web. NULL for documents entered from a local/offline source.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6fc85e95-a952-4033-8945-4c96bb1769a6' OR (EntityID = '30AF9254-9D7A-442A-A064-0B4448E21AB1' AND Name = 'RetrievedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6fc85e95-a952-4033-8945-4c96bb1769a6',
            '30AF9254-9D7A-442A-A064-0B4448E21AB1', -- Entity: Source Documents
            100005,
            'RetrievedAt',
            'Retrieved At',
            'When this document was fetched/retrieved. Distinct from any date printed on the document itself — this is about verifying when WE pulled it.',
            'datetimeoffset',
            10,
            34,
            7,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '380d876c-81d6-45c2-9b3d-368efabdd36e' OR (EntityID = '30AF9254-9D7A-442A-A064-0B4448E21AB1' AND Name = 'ContentHash')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '380d876c-81d6-45c2-9b3d-368efabdd36e',
            '30AF9254-9D7A-442A-A064-0B4448E21AB1', -- Entity: Source Documents
            100006,
            'ContentHash',
            'Content Hash',
            'SHA-256 hex digest of the raw file content. Used to detect an already-fetched document before re-downloading or re-extracting it (the dedup mechanism for the ingestion pipeline).',
            'char',
            64,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2b4c90bf-f29e-4e9f-8328-8453015dcca6' OR (EntityID = '30AF9254-9D7A-442A-A064-0B4448E21AB1' AND Name = 'RawFilePath')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2b4c90bf-f29e-4e9f-8328-8453015dcca6',
            '30AF9254-9D7A-442A-A064-0B4448E21AB1', -- Entity: Source Documents
            100007,
            'RawFilePath',
            'Raw File Path',
            'Local filesystem path to the original, unmodified file (PDF, HTML, etc.) as retrieved — the audit copy kept for future re-verification.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '038585a5-d95f-465e-8af6-b6274ef11ed4' OR (EntityID = '30AF9254-9D7A-442A-A064-0B4448E21AB1' AND Name = 'ExtractedText')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '038585a5-d95f-465e-8af6-b6274ef11ed4',
            '30AF9254-9D7A-442A-A064-0B4448E21AB1', -- Entity: Source Documents
            100008,
            'ExtractedText',
            'Extracted Text',
            'Full extracted plain text of the document, stored inline so it can be queried/searched/embedded directly without re-reading the original file.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0abd2275-2cdf-40d5-9c4a-828348d87478' OR (EntityID = '30AF9254-9D7A-442A-A064-0B4448E21AB1' AND Name = 'ExtractionNotes')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0abd2275-2cdf-40d5-9c4a-828348d87478',
            '30AF9254-9D7A-442A-A064-0B4448E21AB1', -- Entity: Source Documents
            100009,
            'ExtractionNotes',
            'Extraction Notes',
            'Free-text notes about the extraction itself — e.g. a font-encoding problem that made the text unreliable, or that OCR was used as a fallback.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6865a8e8-27db-43e8-9dd7-a7ca34ca044c' OR (EntityID = '30AF9254-9D7A-442A-A064-0B4448E21AB1' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6865a8e8-27db-43e8-9dd7-a7ca34ca044c',
            '30AF9254-9D7A-442A-A064-0B4448E21AB1', -- Entity: Source Documents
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f3946829-f899-4c23-ba77-048a1bad0e52' OR (EntityID = '30AF9254-9D7A-442A-A064-0B4448E21AB1' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f3946829-f899-4c23-ba77-048a1bad0e52',
            '30AF9254-9D7A-442A-A064-0B4448E21AB1', -- Entity: Source Documents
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0a314c29-9b09-4eb9-9e18-23b84233c466' OR (EntityID = '4AB7D5DF-8D95-4897-BC26-1FEA542669EF' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0a314c29-9b09-4eb9-9e18-23b84233c466',
            '4AB7D5DF-8D95-4897-BC26-1FEA542669EF', -- Entity: Assessments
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5f02de23-cf10-4e19-8d6a-a82a9fac4b31' OR (EntityID = '4AB7D5DF-8D95-4897-BC26-1FEA542669EF' AND Name = 'ParcelID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5f02de23-cf10-4e19-8d6a-a82a9fac4b31',
            '4AB7D5DF-8D95-4897-BC26-1FEA542669EF', -- Entity: Assessments
            100002,
            'ParcelID',
            'Parcel ID',
            'The parcel this assessment belongs to.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7e8e850b-72bf-4d60-8462-779002d508c8' OR (EntityID = '4AB7D5DF-8D95-4897-BC26-1FEA542669EF' AND Name = 'AssessmentYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7e8e850b-72bf-4d60-8462-779002d508c8',
            '4AB7D5DF-8D95-4897-BC26-1FEA542669EF', -- Entity: Assessments
            100003,
            'AssessmentYear',
            'Assessment Year',
            'The assessment/payable year this row represents (Indiana assessments are dated January 1 of the assessment year).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1a46666d-128b-4bc1-93e1-d6202cb98fb2' OR (EntityID = '4AB7D5DF-8D95-4897-BC26-1FEA542669EF' AND Name = 'Source')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1a46666d-128b-4bc1-93e1-d6202cb98fb2',
            '4AB7D5DF-8D95-4897-BC26-1FEA542669EF', -- Entity: Assessments
            100004,
            'Source',
            'Source',
            'Where this assessment row came from, e.g. dlgf_gdb_2025, marion_foia_2026. Identifies the data pull/vintage.',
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
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '25a302be-7e20-4718-913f-97c217e3783c' OR (EntityID = '4AB7D5DF-8D95-4897-BC26-1FEA542669EF' AND Name = 'PropertyClassCode')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '25a302be-7e20-4718-913f-97c217e3783c',
            '4AB7D5DF-8D95-4897-BC26-1FEA542669EF', -- Entity: Assessments
            100005,
            'PropertyClassCode',
            'Property Class Code',
            'DLGF property class code as recorded for this specific assessment year (may differ from the parcel''s current PropertyClassCode).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ff2b4f02-c4d9-44ab-b760-d9f0e2256028' OR (EntityID = '4AB7D5DF-8D95-4897-BC26-1FEA542669EF' AND Name = 'OriginalLandAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ff2b4f02-c4d9-44ab-b760-d9f0e2256028',
            '4AB7D5DF-8D95-4897-BC26-1FEA542669EF', -- Entity: Assessments
            100006,
            'OriginalLandAV',
            'Original Land AV',
            'Originally assessed land value for the year, before any appeal.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4b3199de-b8d9-4fde-a92e-619f2542b880' OR (EntityID = '4AB7D5DF-8D95-4897-BC26-1FEA542669EF' AND Name = 'OriginalImprovementAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4b3199de-b8d9-4fde-a92e-619f2542b880',
            '4AB7D5DF-8D95-4897-BC26-1FEA542669EF', -- Entity: Assessments
            100007,
            'OriginalImprovementAV',
            'Original Improvement AV',
            'Originally assessed improvement value for the year, before any appeal.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'be4304e6-4f94-451d-a3d5-4e2fad20253c' OR (EntityID = '4AB7D5DF-8D95-4897-BC26-1FEA542669EF' AND Name = 'OriginalTotalAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'be4304e6-4f94-451d-a3d5-4e2fad20253c',
            '4AB7D5DF-8D95-4897-BC26-1FEA542669EF', -- Entity: Assessments
            100008,
            'OriginalTotalAV',
            'Original Total AV',
            'Originally assessed total value for the year (land + improvement), before any appeal.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1e289d9b-c584-444d-bd26-8baaa6ddb48e' OR (EntityID = '4AB7D5DF-8D95-4897-BC26-1FEA542669EF' AND Name = 'PTABOALandAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1e289d9b-c584-444d-bd26-8baaa6ddb48e',
            '4AB7D5DF-8D95-4897-BC26-1FEA542669EF', -- Entity: Assessments
            100009,
            'PTABOALandAV',
            'PTABOA Land AV',
            'Land value after a PTABOA appeal determination. NULL until an appeal on this parcel/year is decided.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bc9aa655-7c40-4cd9-b7f5-97127a2d8ba1' OR (EntityID = '4AB7D5DF-8D95-4897-BC26-1FEA542669EF' AND Name = 'PTABOAImprovementAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bc9aa655-7c40-4cd9-b7f5-97127a2d8ba1',
            '4AB7D5DF-8D95-4897-BC26-1FEA542669EF', -- Entity: Assessments
            100010,
            'PTABOAImprovementAV',
            'PTABOA Improvement AV',
            'Improvement value after a PTABOA appeal determination. NULL until an appeal on this parcel/year is decided.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1328effb-2c80-4993-84ee-373fab4c41a0' OR (EntityID = '4AB7D5DF-8D95-4897-BC26-1FEA542669EF' AND Name = 'PTABOATotalAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1328effb-2c80-4993-84ee-373fab4c41a0',
            '4AB7D5DF-8D95-4897-BC26-1FEA542669EF', -- Entity: Assessments
            100011,
            'PTABOATotalAV',
            'PTABOA Total AV',
            'Total value after a PTABOA appeal determination. NULL until an appeal on this parcel/year is decided.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ba09727c-312c-44b6-828b-ea8aba30fe4a' OR (EntityID = '4AB7D5DF-8D95-4897-BC26-1FEA542669EF' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ba09727c-312c-44b6-828b-ea8aba30fe4a',
            '4AB7D5DF-8D95-4897-BC26-1FEA542669EF', -- Entity: Assessments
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '268f4ed1-44f5-4028-91b4-a5a907c932d0' OR (EntityID = '4AB7D5DF-8D95-4897-BC26-1FEA542669EF' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '268f4ed1-44f5-4028-91b4-a5a907c932d0',
            '4AB7D5DF-8D95-4897-BC26-1FEA542669EF', -- Entity: Assessments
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0bdc5e02-d247-4633-b770-188fc21f3838' OR (EntityID = '1E9FCF5E-8390-4914-BCA8-4B5985C57B74' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0bdc5e02-d247-4633-b770-188fc21f3838',
            '1E9FCF5E-8390-4914-BCA8-4B5985C57B74', -- Entity: Statute Sections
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2b4f00ff-8ab8-49a3-8c46-0ad922d7858c' OR (EntityID = '1E9FCF5E-8390-4914-BCA8-4B5985C57B74' AND Name = 'Article')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2b4f00ff-8ab8-49a3-8c46-0ad922d7858c',
            '1E9FCF5E-8390-4914-BCA8-4B5985C57B74', -- Entity: Statute Sections
            100002,
            'Article',
            'Article',
            'Indiana Code article number (e.g. 1.1, 1.5).',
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
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7887dfc0-0ab3-49a5-8591-0d9201c669dd' OR (EntityID = '1E9FCF5E-8390-4914-BCA8-4B5985C57B74' AND Name = 'SectionNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7887dfc0-0ab3-49a5-8591-0d9201c669dd',
            '1E9FCF5E-8390-4914-BCA8-4B5985C57B74', -- Entity: Statute Sections
            100003,
            'SectionNumber',
            'Section Number',
            'Full section citation (e.g. 6-1.1-15-1).',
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
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e611bd78-3e82-4c34-ab1a-c09b2f39b4c4' OR (EntityID = '1E9FCF5E-8390-4914-BCA8-4B5985C57B74' AND Name = 'Title')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e611bd78-3e82-4c34-ab1a-c09b2f39b4c4',
            '1E9FCF5E-8390-4914-BCA8-4B5985C57B74', -- Entity: Statute Sections
            100004,
            'Title',
            'Title',
            'Section heading/title, if the source text has one.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f06c5fe1-4d34-4e2d-b40d-08be727fc2c9' OR (EntityID = '1E9FCF5E-8390-4914-BCA8-4B5985C57B74' AND Name = 'SectionText')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f06c5fe1-4d34-4e2d-b40d-08be727fc2c9',
            '1E9FCF5E-8390-4914-BCA8-4B5985C57B74', -- Entity: Statute Sections
            100005,
            'SectionText',
            'Section Text',
            'Full text of this section, for direct citation and RAG retrieval.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '39abd24a-7379-41a9-b5f8-4fd0f5038154' OR (EntityID = '1E9FCF5E-8390-4914-BCA8-4B5985C57B74' AND Name = 'SourceDocumentID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '39abd24a-7379-41a9-b5f8-4fd0f5038154',
            '1E9FCF5E-8390-4914-BCA8-4B5985C57B74', -- Entity: Statute Sections
            100006,
            'SourceDocumentID',
            'Source Document ID',
            'The full-article document (e.g. Article_1.1.pdf) this section was parsed out of.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f4d0de25-b276-46f0-b688-abff99fecd09' OR (EntityID = '1E9FCF5E-8390-4914-BCA8-4B5985C57B74' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f4d0de25-b276-46f0-b688-abff99fecd09',
            '1E9FCF5E-8390-4914-BCA8-4B5985C57B74', -- Entity: Statute Sections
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '00f088c0-f9bc-41a1-9825-5b2cb9d40581' OR (EntityID = '1E9FCF5E-8390-4914-BCA8-4B5985C57B74' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '00f088c0-f9bc-41a1-9825-5b2cb9d40581',
            '1E9FCF5E-8390-4914-BCA8-4B5985C57B74', -- Entity: Statute Sections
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b2bfaca3-bb8e-4f71-8711-49cb7dc83582' OR (EntityID = 'DC7A676A-E173-4F7C-9C40-6C73FF567005' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b2bfaca3-bb8e-4f71-8711-49cb7dc83582',
            'DC7A676A-E173-4F7C-9C40-6C73FF567005', -- Entity: Board Decisions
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'af0af710-b52a-46c0-af97-0d8484386c55' OR (EntityID = 'DC7A676A-E173-4F7C-9C40-6C73FF567005' AND Name = 'CaseNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'af0af710-b52a-46c0-af97-0d8484386c55',
            'DC7A676A-E173-4F7C-9C40-6C73FF567005', -- Entity: Board Decisions
            100002,
            'CaseNumber',
            'Case Number',
            'IBTR case number.',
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
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6339e1eb-99a3-4e96-aca2-a4b64b0ca277' OR (EntityID = 'DC7A676A-E173-4F7C-9C40-6C73FF567005' AND Name = 'PetitionerName')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6339e1eb-99a3-4e96-aca2-a4b64b0ca277',
            'DC7A676A-E173-4F7C-9C40-6C73FF567005', -- Entity: Board Decisions
            100003,
            'PetitionerName',
            'Petitioner Name',
            'Name of the petitioner (property owner who brought the appeal).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd5a25f02-83da-43f3-8e0f-079b1b5842a8' OR (EntityID = 'DC7A676A-E173-4F7C-9C40-6C73FF567005' AND Name = 'CountyNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd5a25f02-83da-43f3-8e0f-079b1b5842a8',
            'DC7A676A-E173-4F7C-9C40-6C73FF567005', -- Entity: Board Decisions
            100004,
            'CountyNumber',
            'County Number',
            'County the case originated in.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '926bbc95-32b8-4af8-9fb0-edcef4ffac36' OR (EntityID = 'DC7A676A-E173-4F7C-9C40-6C73FF567005' AND Name = 'ParcelID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '926bbc95-32b8-4af8-9fb0-edcef4ffac36',
            'DC7A676A-E173-4F7C-9C40-6C73FF567005', -- Entity: Board Decisions
            100005,
            'ParcelID',
            'Parcel ID',
            'The parcel this decision concerns, once matched. NULL until the case is reconciled to a known parcel.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8c2ae2ca-3459-4107-a340-d6c8989d4fcf' OR (EntityID = 'DC7A676A-E173-4F7C-9C40-6C73FF567005' AND Name = 'DecisionDate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '8c2ae2ca-3459-4107-a340-d6c8989d4fcf',
            'DC7A676A-E173-4F7C-9C40-6C73FF567005', -- Entity: Board Decisions
            100006,
            'DecisionDate',
            'Decision Date',
            'Date the IBTR issued its final determination.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7bfdfc96-c9d8-4f94-89a5-3f6c065b74be' OR (EntityID = 'DC7A676A-E173-4F7C-9C40-6C73FF567005' AND Name = 'Summary')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7bfdfc96-c9d8-4f94-89a5-3f6c065b74be',
            'DC7A676A-E173-4F7C-9C40-6C73FF567005', -- Entity: Board Decisions
            100007,
            'Summary',
            'Summary',
            'Short summary of the case and outcome, for quick scanning without opening the full decision text.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'dc4d828a-10d8-4e4e-b3a5-be4cbc75560d' OR (EntityID = 'DC7A676A-E173-4F7C-9C40-6C73FF567005' AND Name = 'SourceDocumentID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'dc4d828a-10d8-4e4e-b3a5-be4cbc75560d',
            'DC7A676A-E173-4F7C-9C40-6C73FF567005', -- Entity: Board Decisions
            100008,
            'SourceDocumentID',
            'Source Document ID',
            'The decision PDF this row was extracted from.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4eb47ee6-13d9-4802-89bb-8bae6887ac80' OR (EntityID = 'DC7A676A-E173-4F7C-9C40-6C73FF567005' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4eb47ee6-13d9-4802-89bb-8bae6887ac80',
            'DC7A676A-E173-4F7C-9C40-6C73FF567005', -- Entity: Board Decisions
            100009,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '02e5e609-8e33-4b90-a552-1ea9c7528647' OR (EntityID = 'DC7A676A-E173-4F7C-9C40-6C73FF567005' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '02e5e609-8e33-4b90-a552-1ea9c7528647',
            'DC7A676A-E173-4F7C-9C40-6C73FF567005', -- Entity: Board Decisions
            100010,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'abfc2388-86cb-434e-bb47-5b669eff0279' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'abfc2388-86cb-434e-bb47-5b669eff0279',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '93025877-1c4c-4d45-bd71-1e8c43622e5a' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'CountyNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '93025877-1c4c-4d45-bd71-1e8c43622e5a',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100002,
            'CountyNumber',
            'County Number',
            'Indiana county number (1-92) per the DLGF/GIO statewide numbering.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ede3a273-918b-4a31-bdb9-0214272b08ff' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'ParcelNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ede3a273-918b-4a31-bdb9-0214272b08ff',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100003,
            'ParcelNumber',
            'Parcel Number',
            'The statewide 17-digit PARCEL_NUMBER from the DLGF/GIO Data Harvest geodatabase. Canonical identifier for the parcel.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f8ae5d68-34cb-4f3b-8735-1e6b094de61d' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'GISParcelNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f8ae5d68-34cb-4f3b-8735-1e6b094de61d',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100004,
            'GISParcelNumber',
            'GIS Parcel Number',
            'The county''s own local parcel number (e.g. Marion County''s 7-digit number). Different counties use different local schemes; this is the crosswalk between a county-sourced file and the statewide ParcelNumber.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ca21a8d5-0ffb-4dc9-bf24-71e487823490' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'Address')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ca21a8d5-0ffb-4dc9-bf24-71e487823490',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100005,
            'Address',
            'Address',
            'Site/property address.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0be1721b-62f6-49be-9d8d-24a57666cf7b' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'OwnerName')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0be1721b-62f6-49be-9d8d-24a57666cf7b',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100006,
            'OwnerName',
            'Owner Name',
            'Owner of record name, as of the characteristics source year.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5308adff-4229-4c87-8bca-4a1a33b39836' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'Acreage')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5308adff-4229-4c87-8bca-4a1a33b39836',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100007,
            'Acreage',
            'Acreage',
            'Parcel acreage.',
            'decimal',
            9,
            12,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a64a8d35-054c-4f41-8fef-e09e46eee8f2' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'Zoning')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a64a8d35-054c-4f41-8fef-e09e46eee8f2',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100008,
            'Zoning',
            'Zoning',
            'Zoning designation, as recorded by the county.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0039b5c3-66e9-4037-b3e2-42bb8fcb7c75' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'PropertyClassCode')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0039b5c3-66e9-4037-b3e2-42bb8fcb7c75',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100009,
            'PropertyClassCode',
            'Property Class Code',
            'Most recently known DLGF property class code (e.g. 300-499 for commercial/industrial). A given assessment year may record a different class code on its own Assessment row.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3a24ac12-3f4f-4450-994e-af8276187e78' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'CharacteristicsSourceYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3a24ac12-3f4f-4450-994e-af8276187e78',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100010,
            'CharacteristicsSourceYear',
            'Characteristics Source Year',
            'Which DLGF/source pull (assessment year) produced the characteristics currently stored on this row. Characteristics are overwritten on a later pull, not versioned.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '900e70fe-32cf-4fd7-882b-00a5e07a7e02' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '900e70fe-32cf-4fd7-882b-00a5e07a7e02',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd44dd571-6c66-4c89-9961-b0411438b903' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd44dd571-6c66-4c89-9961-b0411438b903',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9c17574e-fec3-4ce5-b836-c6ca713f662c' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9c17574e-fec3-4ce5-b836-c6ca713f662c',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '639e7ca5-e3a4-42a0-854f-1d8c14b8b0d4' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'ParcelID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '639e7ca5-e3a4-42a0-854f-1d8c14b8b0d4',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
            100002,
            'ParcelID',
            'Parcel ID',
            'The parcel under appeal.',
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
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8e50bfe2-bb2c-46e3-b397-b58dd7100df3' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'AssessmentYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '8e50bfe2-bb2c-46e3-b397-b58dd7100df3',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
            100003,
            'AssessmentYear',
            'Assessment Year',
            'The assessment year being appealed.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1a2db095-143a-43df-b4a6-a393f8433519' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'HearingDate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1a2db095-143a-43df-b4a6-a393f8433519',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
            100004,
            'HearingDate',
            'Hearing Date',
            'Date of the PTABOA hearing, per the agenda.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e2c7328b-a782-4bcf-85fe-26df8a07d931' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'DecisionStatus')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e2c7328b-a782-4bcf-85fe-26df8a07d931',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
            100005,
            'DecisionStatus',
            'Decision Status',
            'Outcome of the appeal (e.g. Pending, Reduced, Withdrawn, Denied), as best determined from the agenda/decision text.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9883e952-0b69-45e0-8a04-64cbd74c5d28' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'Circumstances')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9883e952-0b69-45e0-8a04-64cbd74c5d28',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
            100006,
            'Circumstances',
            'Circumstances',
            'Free-text circumstances/notes about the appeal, extracted from the agenda.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '52be5110-b8ce-4aee-a5ba-f9d12a12867e' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = 'SourceDocumentID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '52be5110-b8ce-4aee-a5ba-f9d12a12867e',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
            100007,
            'SourceDocumentID',
            'Source Document ID',
            'The PTABOA agenda document this appeal was extracted from.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '08e23a0f-c536-4ef9-891c-c2ad4e8a28eb' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '08e23a0f-c536-4ef9-891c-c2ad4e8a28eb',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b410c024-812b-4b17-b876-1ee48ad40c09' OR (EntityID = 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b410c024-812b-4b17-b876-1ee48ad40c09',
            'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', -- Entity: PTABOA Appeals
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

/* SQL text to insert entity field value with ID a3e4f50f-fc73-43ec-8265-bc04f80b7798 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('a3e4f50f-fc73-43ec-8265-bc04f80b7798', '87A89E7B-9AF6-4231-B9BC-CED6EFAB3A89', 1, 'BoardDecision', 'BoardDecision', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 0f8b8602-0843-4f10-8cef-0aa0a046524d */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('0f8b8602-0843-4f10-8cef-0aa0a046524d', '87A89E7B-9AF6-4231-B9BC-CED6EFAB3A89', 2, 'Form', 'Form', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 300f56f6-e740-41fb-b6d9-dac6eb6961ac */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('300f56f6-e740-41fb-b6d9-dac6eb6961ac', '87A89E7B-9AF6-4231-B9BC-CED6EFAB3A89', 3, 'Other', 'Other', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID fb69c6ae-c7d3-4222-9525-c82784868686 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('fb69c6ae-c7d3-4222-9525-c82784868686', '87A89E7B-9AF6-4231-B9BC-CED6EFAB3A89', 4, 'PTABOAAgenda', 'PTABOAAgenda', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 665d9fb7-5ddd-4db1-816c-5a9043fa286f */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('665d9fb7-5ddd-4db1-816c-5a9043fa286f', '87A89E7B-9AF6-4231-B9BC-CED6EFAB3A89', 5, 'ReferenceText', 'ReferenceText', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 906f415e-a30f-4349-81be-c9d85c14a5fd */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('906f415e-a30f-4349-81be-c9d85c14a5fd', '87A89E7B-9AF6-4231-B9BC-CED6EFAB3A89', 6, 'Statute', 'Statute', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 87A89E7B-9AF6-4231-B9BC-CED6EFAB3A89 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='87A89E7B-9AF6-4231-B9BC-CED6EFAB3A89';


/* Create Entity Relationship: Source Documents -> Statute Sections (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '24222d91-0668-43c7-8bd0-c09a3f06b62c'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('24222d91-0668-43c7-8bd0-c09a3f06b62c', '30AF9254-9D7A-442A-A064-0B4448E21AB1', '1E9FCF5E-8390-4914-BCA8-4B5985C57B74', 'SourceDocumentID', 'One To Many', 1, 1, 1, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Source Documents -> Board Decisions (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'ce031662-2fb8-4840-bf5f-64116990d005'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('ce031662-2fb8-4840-bf5f-64116990d005', '30AF9254-9D7A-442A-A064-0B4448E21AB1', 'DC7A676A-E173-4F7C-9C40-6C73FF567005', 'SourceDocumentID', 'One To Many', 1, 1, 2, GETUTCDATE(), GETUTCDATE())
   END;
                    
/* Create Entity Relationship: Source Documents -> PTABOA Appeals (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '34ae4707-41b6-4afe-ae17-7952809c5dd8'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('34ae4707-41b6-4afe-ae17-7952809c5dd8', '30AF9254-9D7A-442A-A064-0B4448E21AB1', 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', 'SourceDocumentID', 'One To Many', 1, 1, 3, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Parcels -> PTABOA Appeals (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '189054a0-410c-482d-9223-7e631314d4c9'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('189054a0-410c-482d-9223-7e631314d4c9', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', 'A87486E6-1F72-4CD8-AEA2-D23BB1484BE3', 'ParcelID', 'One To Many', 1, 1, 1, GETUTCDATE(), GETUTCDATE())
   END;
                    
/* Create Entity Relationship: Parcels -> Assessments (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '9a2a7a01-fcce-44fe-8078-7906603f32a4'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('9a2a7a01-fcce-44fe-8078-7906603f32a4', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', '4AB7D5DF-8D95-4897-BC26-1FEA542669EF', 'ParcelID', 'One To Many', 1, 1, 2, GETUTCDATE(), GETUTCDATE())
   END;
                    
/* Create Entity Relationship: Parcels -> Board Decisions (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '5ab12854-dbb2-46e6-a52e-d0edf71d1c89'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('5ab12854-dbb2-46e6-a52e-d0edf71d1c89', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', 'DC7A676A-E173-4F7C-9C40-6C73FF567005', 'ParcelID', 'One To Many', 1, 1, 3, GETUTCDATE(), GETUTCDATE())
   END;

/* Index for Foreign Keys for Assessment */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Assessments
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table Assessment
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_Assessment_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[Assessment]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_Assessment_ParcelID ON [indiana_tax].[Assessment] ([ParcelID]);

/* Index for Foreign Keys for BoardDecision */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Board Decisions
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table BoardDecision
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_BoardDecision_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[BoardDecision]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_BoardDecision_ParcelID ON [indiana_tax].[BoardDecision] ([ParcelID]);

-- Index for foreign key SourceDocumentID in table BoardDecision
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_BoardDecision_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[BoardDecision]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_BoardDecision_SourceDocumentID ON [indiana_tax].[BoardDecision] ([SourceDocumentID]);

/* Base View SQL for Assessments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Assessments
-- Item: vwAssessments
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Assessments
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  Assessment
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwAssessments]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwAssessments];
GO

CREATE VIEW [indiana_tax].[vwAssessments]
AS
SELECT
    a.*
FROM
    [indiana_tax].[Assessment] AS a
GO
GRANT SELECT ON [indiana_tax].[vwAssessments] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Assessments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Assessments
-- Item: Permissions for vwAssessments
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwAssessments] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Assessments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Assessments
-- Item: spCreateAssessment
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR Assessment
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateAssessment]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateAssessment];
GO

CREATE PROCEDURE [indiana_tax].[spCreateAssessment]
    @ID uniqueidentifier = NULL,
    @ParcelID uniqueidentifier,
    @AssessmentYear smallint,
    @Source nvarchar(50),
    @PropertyClassCode_Clear bit = 0,
    @PropertyClassCode nvarchar(10) = NULL,
    @OriginalLandAV_Clear bit = 0,
    @OriginalLandAV decimal(14, 2) = NULL,
    @OriginalImprovementAV_Clear bit = 0,
    @OriginalImprovementAV decimal(14, 2) = NULL,
    @OriginalTotalAV_Clear bit = 0,
    @OriginalTotalAV decimal(14, 2) = NULL,
    @PTABOALandAV_Clear bit = 0,
    @PTABOALandAV decimal(14, 2) = NULL,
    @PTABOAImprovementAV_Clear bit = 0,
    @PTABOAImprovementAV decimal(14, 2) = NULL,
    @PTABOATotalAV_Clear bit = 0,
    @PTABOATotalAV decimal(14, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[Assessment]
            (
                [ID],
                [ParcelID],
                [AssessmentYear],
                [Source],
                [PropertyClassCode],
                [OriginalLandAV],
                [OriginalImprovementAV],
                [OriginalTotalAV],
                [PTABOALandAV],
                [PTABOAImprovementAV],
                [PTABOATotalAV]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ParcelID,
                @AssessmentYear,
                @Source,
                CASE WHEN @PropertyClassCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClassCode, NULL) END,
                CASE WHEN @OriginalLandAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalLandAV, NULL) END,
                CASE WHEN @OriginalImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalImprovementAV, NULL) END,
                CASE WHEN @OriginalTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalTotalAV, NULL) END,
                CASE WHEN @PTABOALandAV_Clear = 1 THEN NULL ELSE ISNULL(@PTABOALandAV, NULL) END,
                CASE WHEN @PTABOAImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAImprovementAV, NULL) END,
                CASE WHEN @PTABOATotalAV_Clear = 1 THEN NULL ELSE ISNULL(@PTABOATotalAV, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[Assessment]
            (
                [ParcelID],
                [AssessmentYear],
                [Source],
                [PropertyClassCode],
                [OriginalLandAV],
                [OriginalImprovementAV],
                [OriginalTotalAV],
                [PTABOALandAV],
                [PTABOAImprovementAV],
                [PTABOATotalAV]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                @AssessmentYear,
                @Source,
                CASE WHEN @PropertyClassCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClassCode, NULL) END,
                CASE WHEN @OriginalLandAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalLandAV, NULL) END,
                CASE WHEN @OriginalImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalImprovementAV, NULL) END,
                CASE WHEN @OriginalTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalTotalAV, NULL) END,
                CASE WHEN @PTABOALandAV_Clear = 1 THEN NULL ELSE ISNULL(@PTABOALandAV, NULL) END,
                CASE WHEN @PTABOAImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAImprovementAV, NULL) END,
                CASE WHEN @PTABOATotalAV_Clear = 1 THEN NULL ELSE ISNULL(@PTABOATotalAV, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwAssessments] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateAssessment] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Assessments */

GRANT EXECUTE ON [indiana_tax].[spCreateAssessment] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Assessments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Assessments
-- Item: spUpdateAssessment
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR Assessment
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateAssessment]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateAssessment];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateAssessment]
    @ID uniqueidentifier,
    @ParcelID uniqueidentifier = NULL,
    @AssessmentYear smallint = NULL,
    @Source nvarchar(50) = NULL,
    @PropertyClassCode_Clear bit = 0,
    @PropertyClassCode nvarchar(10) = NULL,
    @OriginalLandAV_Clear bit = 0,
    @OriginalLandAV decimal(14, 2) = NULL,
    @OriginalImprovementAV_Clear bit = 0,
    @OriginalImprovementAV decimal(14, 2) = NULL,
    @OriginalTotalAV_Clear bit = 0,
    @OriginalTotalAV decimal(14, 2) = NULL,
    @PTABOALandAV_Clear bit = 0,
    @PTABOALandAV decimal(14, 2) = NULL,
    @PTABOAImprovementAV_Clear bit = 0,
    @PTABOAImprovementAV decimal(14, 2) = NULL,
    @PTABOATotalAV_Clear bit = 0,
    @PTABOATotalAV decimal(14, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[Assessment]
    SET
        [ParcelID] = ISNULL(@ParcelID, [ParcelID]),
        [AssessmentYear] = ISNULL(@AssessmentYear, [AssessmentYear]),
        [Source] = ISNULL(@Source, [Source]),
        [PropertyClassCode] = CASE WHEN @PropertyClassCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClassCode, [PropertyClassCode]) END,
        [OriginalLandAV] = CASE WHEN @OriginalLandAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalLandAV, [OriginalLandAV]) END,
        [OriginalImprovementAV] = CASE WHEN @OriginalImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalImprovementAV, [OriginalImprovementAV]) END,
        [OriginalTotalAV] = CASE WHEN @OriginalTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalTotalAV, [OriginalTotalAV]) END,
        [PTABOALandAV] = CASE WHEN @PTABOALandAV_Clear = 1 THEN NULL ELSE ISNULL(@PTABOALandAV, [PTABOALandAV]) END,
        [PTABOAImprovementAV] = CASE WHEN @PTABOAImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAImprovementAV, [PTABOAImprovementAV]) END,
        [PTABOATotalAV] = CASE WHEN @PTABOATotalAV_Clear = 1 THEN NULL ELSE ISNULL(@PTABOATotalAV, [PTABOATotalAV]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwAssessments] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwAssessments]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateAssessment] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the Assessment table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateAssessment]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateAssessment];
GO
CREATE TRIGGER [indiana_tax].trgUpdateAssessment
ON [indiana_tax].[Assessment]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[Assessment]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[Assessment] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Assessments */

GRANT EXECUTE ON [indiana_tax].[spUpdateAssessment] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for Board Decisions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Board Decisions
-- Item: vwBoardDecisions
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Board Decisions
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  BoardDecision
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwBoardDecisions]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwBoardDecisions];
GO

CREATE VIEW [indiana_tax].[vwBoardDecisions]
AS
SELECT
    b.*
FROM
    [indiana_tax].[BoardDecision] AS b
GO
GRANT SELECT ON [indiana_tax].[vwBoardDecisions] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Board Decisions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Board Decisions
-- Item: Permissions for vwBoardDecisions
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwBoardDecisions] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Board Decisions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Board Decisions
-- Item: spCreateBoardDecision
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR BoardDecision
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateBoardDecision]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateBoardDecision];
GO

CREATE PROCEDURE [indiana_tax].[spCreateBoardDecision]
    @ID uniqueidentifier = NULL,
    @CaseNumber nvarchar(50),
    @PetitionerName_Clear bit = 0,
    @PetitionerName nvarchar(300) = NULL,
    @CountyNumber_Clear bit = 0,
    @CountyNumber smallint = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @DecisionDate_Clear bit = 0,
    @DecisionDate date = NULL,
    @Summary_Clear bit = 0,
    @Summary nvarchar(MAX) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[BoardDecision]
            (
                [ID],
                [CaseNumber],
                [PetitionerName],
                [CountyNumber],
                [ParcelID],
                [DecisionDate],
                [Summary],
                [SourceDocumentID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @CaseNumber,
                CASE WHEN @PetitionerName_Clear = 1 THEN NULL ELSE ISNULL(@PetitionerName, NULL) END,
                CASE WHEN @CountyNumber_Clear = 1 THEN NULL ELSE ISNULL(@CountyNumber, NULL) END,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @DecisionDate_Clear = 1 THEN NULL ELSE ISNULL(@DecisionDate, NULL) END,
                CASE WHEN @Summary_Clear = 1 THEN NULL ELSE ISNULL(@Summary, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[BoardDecision]
            (
                [CaseNumber],
                [PetitionerName],
                [CountyNumber],
                [ParcelID],
                [DecisionDate],
                [Summary],
                [SourceDocumentID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @CaseNumber,
                CASE WHEN @PetitionerName_Clear = 1 THEN NULL ELSE ISNULL(@PetitionerName, NULL) END,
                CASE WHEN @CountyNumber_Clear = 1 THEN NULL ELSE ISNULL(@CountyNumber, NULL) END,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @DecisionDate_Clear = 1 THEN NULL ELSE ISNULL(@DecisionDate, NULL) END,
                CASE WHEN @Summary_Clear = 1 THEN NULL ELSE ISNULL(@Summary, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwBoardDecisions] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateBoardDecision] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Board Decisions */

GRANT EXECUTE ON [indiana_tax].[spCreateBoardDecision] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Board Decisions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Board Decisions
-- Item: spUpdateBoardDecision
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR BoardDecision
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateBoardDecision]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateBoardDecision];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateBoardDecision]
    @ID uniqueidentifier,
    @CaseNumber nvarchar(50) = NULL,
    @PetitionerName_Clear bit = 0,
    @PetitionerName nvarchar(300) = NULL,
    @CountyNumber_Clear bit = 0,
    @CountyNumber smallint = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @DecisionDate_Clear bit = 0,
    @DecisionDate date = NULL,
    @Summary_Clear bit = 0,
    @Summary nvarchar(MAX) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[BoardDecision]
    SET
        [CaseNumber] = ISNULL(@CaseNumber, [CaseNumber]),
        [PetitionerName] = CASE WHEN @PetitionerName_Clear = 1 THEN NULL ELSE ISNULL(@PetitionerName, [PetitionerName]) END,
        [CountyNumber] = CASE WHEN @CountyNumber_Clear = 1 THEN NULL ELSE ISNULL(@CountyNumber, [CountyNumber]) END,
        [ParcelID] = CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, [ParcelID]) END,
        [DecisionDate] = CASE WHEN @DecisionDate_Clear = 1 THEN NULL ELSE ISNULL(@DecisionDate, [DecisionDate]) END,
        [Summary] = CASE WHEN @Summary_Clear = 1 THEN NULL ELSE ISNULL(@Summary, [Summary]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwBoardDecisions] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwBoardDecisions]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateBoardDecision] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the BoardDecision table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateBoardDecision]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateBoardDecision];
GO
CREATE TRIGGER [indiana_tax].trgUpdateBoardDecision
ON [indiana_tax].[BoardDecision]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[BoardDecision]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[BoardDecision] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Board Decisions */

GRANT EXECUTE ON [indiana_tax].[spUpdateBoardDecision] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Assessments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Assessments
-- Item: spDeleteAssessment
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR Assessment
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteAssessment]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteAssessment];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteAssessment]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[Assessment]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteAssessment] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Assessments */

GRANT EXECUTE ON [indiana_tax].[spDeleteAssessment] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Board Decisions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Board Decisions
-- Item: spDeleteBoardDecision
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR BoardDecision
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteBoardDecision]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteBoardDecision];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteBoardDecision]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[BoardDecision]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteBoardDecision] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Board Decisions */

GRANT EXECUTE ON [indiana_tax].[spDeleteBoardDecision] TO [cdp_Developer], [cdp_Integration];

/* Index for Foreign Keys for Parcel */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcels
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------;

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

/* Index for Foreign Keys for SourceDocument */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Source Documents
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------;

/* Index for Foreign Keys for StatuteSection */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Statute Sections
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key SourceDocumentID in table StatuteSection
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_StatuteSection_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[StatuteSection]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_StatuteSection_SourceDocumentID ON [indiana_tax].[StatuteSection] ([SourceDocumentID]);

/* Base View SQL for Parcels */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcels
-- Item: vwParcels
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Parcels
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  Parcel
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwParcels]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwParcels];
GO

CREATE VIEW [indiana_tax].[vwParcels]
AS
SELECT
    p.*
FROM
    [indiana_tax].[Parcel] AS p
GO
GRANT SELECT ON [indiana_tax].[vwParcels] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Parcels */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcels
-- Item: Permissions for vwParcels
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwParcels] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Parcels */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcels
-- Item: spCreateParcel
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR Parcel
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateParcel]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateParcel];
GO

CREATE PROCEDURE [indiana_tax].[spCreateParcel]
    @ID uniqueidentifier = NULL,
    @CountyNumber smallint,
    @ParcelNumber nvarchar(30),
    @GISParcelNumber_Clear bit = 0,
    @GISParcelNumber nvarchar(30) = NULL,
    @Address_Clear bit = 0,
    @Address nvarchar(300) = NULL,
    @OwnerName_Clear bit = 0,
    @OwnerName nvarchar(300) = NULL,
    @Acreage_Clear bit = 0,
    @Acreage decimal(12, 4) = NULL,
    @Zoning_Clear bit = 0,
    @Zoning nvarchar(50) = NULL,
    @PropertyClassCode_Clear bit = 0,
    @PropertyClassCode nvarchar(10) = NULL,
    @CharacteristicsSourceYear_Clear bit = 0,
    @CharacteristicsSourceYear smallint = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[Parcel]
            (
                [ID],
                [CountyNumber],
                [ParcelNumber],
                [GISParcelNumber],
                [Address],
                [OwnerName],
                [Acreage],
                [Zoning],
                [PropertyClassCode],
                [CharacteristicsSourceYear]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @CountyNumber,
                @ParcelNumber,
                CASE WHEN @GISParcelNumber_Clear = 1 THEN NULL ELSE ISNULL(@GISParcelNumber, NULL) END,
                CASE WHEN @Address_Clear = 1 THEN NULL ELSE ISNULL(@Address, NULL) END,
                CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, NULL) END,
                CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, NULL) END,
                CASE WHEN @Zoning_Clear = 1 THEN NULL ELSE ISNULL(@Zoning, NULL) END,
                CASE WHEN @PropertyClassCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClassCode, NULL) END,
                CASE WHEN @CharacteristicsSourceYear_Clear = 1 THEN NULL ELSE ISNULL(@CharacteristicsSourceYear, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[Parcel]
            (
                [CountyNumber],
                [ParcelNumber],
                [GISParcelNumber],
                [Address],
                [OwnerName],
                [Acreage],
                [Zoning],
                [PropertyClassCode],
                [CharacteristicsSourceYear]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @CountyNumber,
                @ParcelNumber,
                CASE WHEN @GISParcelNumber_Clear = 1 THEN NULL ELSE ISNULL(@GISParcelNumber, NULL) END,
                CASE WHEN @Address_Clear = 1 THEN NULL ELSE ISNULL(@Address, NULL) END,
                CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, NULL) END,
                CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, NULL) END,
                CASE WHEN @Zoning_Clear = 1 THEN NULL ELSE ISNULL(@Zoning, NULL) END,
                CASE WHEN @PropertyClassCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClassCode, NULL) END,
                CASE WHEN @CharacteristicsSourceYear_Clear = 1 THEN NULL ELSE ISNULL(@CharacteristicsSourceYear, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwParcels] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateParcel] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Parcels */

GRANT EXECUTE ON [indiana_tax].[spCreateParcel] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Parcels */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcels
-- Item: spUpdateParcel
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR Parcel
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateParcel]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateParcel];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateParcel]
    @ID uniqueidentifier,
    @CountyNumber smallint = NULL,
    @ParcelNumber nvarchar(30) = NULL,
    @GISParcelNumber_Clear bit = 0,
    @GISParcelNumber nvarchar(30) = NULL,
    @Address_Clear bit = 0,
    @Address nvarchar(300) = NULL,
    @OwnerName_Clear bit = 0,
    @OwnerName nvarchar(300) = NULL,
    @Acreage_Clear bit = 0,
    @Acreage decimal(12, 4) = NULL,
    @Zoning_Clear bit = 0,
    @Zoning nvarchar(50) = NULL,
    @PropertyClassCode_Clear bit = 0,
    @PropertyClassCode nvarchar(10) = NULL,
    @CharacteristicsSourceYear_Clear bit = 0,
    @CharacteristicsSourceYear smallint = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[Parcel]
    SET
        [CountyNumber] = ISNULL(@CountyNumber, [CountyNumber]),
        [ParcelNumber] = ISNULL(@ParcelNumber, [ParcelNumber]),
        [GISParcelNumber] = CASE WHEN @GISParcelNumber_Clear = 1 THEN NULL ELSE ISNULL(@GISParcelNumber, [GISParcelNumber]) END,
        [Address] = CASE WHEN @Address_Clear = 1 THEN NULL ELSE ISNULL(@Address, [Address]) END,
        [OwnerName] = CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, [OwnerName]) END,
        [Acreage] = CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, [Acreage]) END,
        [Zoning] = CASE WHEN @Zoning_Clear = 1 THEN NULL ELSE ISNULL(@Zoning, [Zoning]) END,
        [PropertyClassCode] = CASE WHEN @PropertyClassCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClassCode, [PropertyClassCode]) END,
        [CharacteristicsSourceYear] = CASE WHEN @CharacteristicsSourceYear_Clear = 1 THEN NULL ELSE ISNULL(@CharacteristicsSourceYear, [CharacteristicsSourceYear]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwParcels] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwParcels]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateParcel] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the Parcel table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateParcel]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateParcel];
GO
CREATE TRIGGER [indiana_tax].trgUpdateParcel
ON [indiana_tax].[Parcel]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[Parcel]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[Parcel] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Parcels */

GRANT EXECUTE ON [indiana_tax].[spUpdateParcel] TO [cdp_Developer], [cdp_Integration];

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
    p.*
FROM
    [indiana_tax].[PTABOAAppeal] AS p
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
    @SourceDocumentID uniqueidentifier = NULL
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
                [SourceDocumentID]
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
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END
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
                [SourceDocumentID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, NULL) END,
                CASE WHEN @HearingDate_Clear = 1 THEN NULL ELSE ISNULL(@HearingDate, NULL) END,
                CASE WHEN @DecisionStatus_Clear = 1 THEN NULL ELSE ISNULL(@DecisionStatus, NULL) END,
                CASE WHEN @Circumstances_Clear = 1 THEN NULL ELSE ISNULL(@Circumstances, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END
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
    @SourceDocumentID uniqueidentifier = NULL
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
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END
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

/* Base View SQL for Source Documents */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Source Documents
-- Item: vwSourceDocuments
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Source Documents
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  SourceDocument
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwSourceDocuments]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwSourceDocuments];
GO

CREATE VIEW [indiana_tax].[vwSourceDocuments]
AS
SELECT
    s.*
FROM
    [indiana_tax].[SourceDocument] AS s
GO
GRANT SELECT ON [indiana_tax].[vwSourceDocuments] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Source Documents */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Source Documents
-- Item: Permissions for vwSourceDocuments
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwSourceDocuments] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Source Documents */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Source Documents
-- Item: spCreateSourceDocument
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR SourceDocument
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateSourceDocument]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateSourceDocument];
GO

CREATE PROCEDURE [indiana_tax].[spCreateSourceDocument]
    @ID uniqueidentifier = NULL,
    @DocumentType nvarchar(30),
    @Title nvarchar(500),
    @SourceURL_Clear bit = 0,
    @SourceURL nvarchar(1000) = NULL,
    @RetrievedAt_Clear bit = 0,
    @RetrievedAt datetimeoffset = NULL,
    @ContentHash_Clear bit = 0,
    @ContentHash char(64) = NULL,
    @RawFilePath_Clear bit = 0,
    @RawFilePath nvarchar(1000) = NULL,
    @ExtractedText_Clear bit = 0,
    @ExtractedText nvarchar(MAX) = NULL,
    @ExtractionNotes_Clear bit = 0,
    @ExtractionNotes nvarchar(MAX) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[SourceDocument]
            (
                [ID],
                [DocumentType],
                [Title],
                [SourceURL],
                [RetrievedAt],
                [ContentHash],
                [RawFilePath],
                [ExtractedText],
                [ExtractionNotes]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @DocumentType,
                @Title,
                CASE WHEN @SourceURL_Clear = 1 THEN NULL ELSE ISNULL(@SourceURL, NULL) END,
                CASE WHEN @RetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@RetrievedAt, NULL) END,
                CASE WHEN @ContentHash_Clear = 1 THEN NULL ELSE ISNULL(@ContentHash, NULL) END,
                CASE WHEN @RawFilePath_Clear = 1 THEN NULL ELSE ISNULL(@RawFilePath, NULL) END,
                CASE WHEN @ExtractedText_Clear = 1 THEN NULL ELSE ISNULL(@ExtractedText, NULL) END,
                CASE WHEN @ExtractionNotes_Clear = 1 THEN NULL ELSE ISNULL(@ExtractionNotes, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[SourceDocument]
            (
                [DocumentType],
                [Title],
                [SourceURL],
                [RetrievedAt],
                [ContentHash],
                [RawFilePath],
                [ExtractedText],
                [ExtractionNotes]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @DocumentType,
                @Title,
                CASE WHEN @SourceURL_Clear = 1 THEN NULL ELSE ISNULL(@SourceURL, NULL) END,
                CASE WHEN @RetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@RetrievedAt, NULL) END,
                CASE WHEN @ContentHash_Clear = 1 THEN NULL ELSE ISNULL(@ContentHash, NULL) END,
                CASE WHEN @RawFilePath_Clear = 1 THEN NULL ELSE ISNULL(@RawFilePath, NULL) END,
                CASE WHEN @ExtractedText_Clear = 1 THEN NULL ELSE ISNULL(@ExtractedText, NULL) END,
                CASE WHEN @ExtractionNotes_Clear = 1 THEN NULL ELSE ISNULL(@ExtractionNotes, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwSourceDocuments] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateSourceDocument] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Source Documents */

GRANT EXECUTE ON [indiana_tax].[spCreateSourceDocument] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Source Documents */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Source Documents
-- Item: spUpdateSourceDocument
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR SourceDocument
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateSourceDocument]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateSourceDocument];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateSourceDocument]
    @ID uniqueidentifier,
    @DocumentType nvarchar(30) = NULL,
    @Title nvarchar(500) = NULL,
    @SourceURL_Clear bit = 0,
    @SourceURL nvarchar(1000) = NULL,
    @RetrievedAt_Clear bit = 0,
    @RetrievedAt datetimeoffset = NULL,
    @ContentHash_Clear bit = 0,
    @ContentHash char(64) = NULL,
    @RawFilePath_Clear bit = 0,
    @RawFilePath nvarchar(1000) = NULL,
    @ExtractedText_Clear bit = 0,
    @ExtractedText nvarchar(MAX) = NULL,
    @ExtractionNotes_Clear bit = 0,
    @ExtractionNotes nvarchar(MAX) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[SourceDocument]
    SET
        [DocumentType] = ISNULL(@DocumentType, [DocumentType]),
        [Title] = ISNULL(@Title, [Title]),
        [SourceURL] = CASE WHEN @SourceURL_Clear = 1 THEN NULL ELSE ISNULL(@SourceURL, [SourceURL]) END,
        [RetrievedAt] = CASE WHEN @RetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@RetrievedAt, [RetrievedAt]) END,
        [ContentHash] = CASE WHEN @ContentHash_Clear = 1 THEN NULL ELSE ISNULL(@ContentHash, [ContentHash]) END,
        [RawFilePath] = CASE WHEN @RawFilePath_Clear = 1 THEN NULL ELSE ISNULL(@RawFilePath, [RawFilePath]) END,
        [ExtractedText] = CASE WHEN @ExtractedText_Clear = 1 THEN NULL ELSE ISNULL(@ExtractedText, [ExtractedText]) END,
        [ExtractionNotes] = CASE WHEN @ExtractionNotes_Clear = 1 THEN NULL ELSE ISNULL(@ExtractionNotes, [ExtractionNotes]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwSourceDocuments] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwSourceDocuments]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateSourceDocument] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the SourceDocument table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateSourceDocument]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateSourceDocument];
GO
CREATE TRIGGER [indiana_tax].trgUpdateSourceDocument
ON [indiana_tax].[SourceDocument]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[SourceDocument]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[SourceDocument] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Source Documents */

GRANT EXECUTE ON [indiana_tax].[spUpdateSourceDocument] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for Statute Sections */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Statute Sections
-- Item: vwStatuteSections
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Statute Sections
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  StatuteSection
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwStatuteSections]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwStatuteSections];
GO

CREATE VIEW [indiana_tax].[vwStatuteSections]
AS
SELECT
    s.*
FROM
    [indiana_tax].[StatuteSection] AS s
GO
GRANT SELECT ON [indiana_tax].[vwStatuteSections] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Statute Sections */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Statute Sections
-- Item: Permissions for vwStatuteSections
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwStatuteSections] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Statute Sections */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Statute Sections
-- Item: spCreateStatuteSection
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR StatuteSection
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateStatuteSection]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateStatuteSection];
GO

CREATE PROCEDURE [indiana_tax].[spCreateStatuteSection]
    @ID uniqueidentifier = NULL,
    @Article nvarchar(20),
    @SectionNumber nvarchar(20),
    @Title_Clear bit = 0,
    @Title nvarchar(500) = NULL,
    @SectionText_Clear bit = 0,
    @SectionText nvarchar(MAX) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[StatuteSection]
            (
                [ID],
                [Article],
                [SectionNumber],
                [Title],
                [SectionText],
                [SourceDocumentID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @Article,
                @SectionNumber,
                CASE WHEN @Title_Clear = 1 THEN NULL ELSE ISNULL(@Title, NULL) END,
                CASE WHEN @SectionText_Clear = 1 THEN NULL ELSE ISNULL(@SectionText, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[StatuteSection]
            (
                [Article],
                [SectionNumber],
                [Title],
                [SectionText],
                [SourceDocumentID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @Article,
                @SectionNumber,
                CASE WHEN @Title_Clear = 1 THEN NULL ELSE ISNULL(@Title, NULL) END,
                CASE WHEN @SectionText_Clear = 1 THEN NULL ELSE ISNULL(@SectionText, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwStatuteSections] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateStatuteSection] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Statute Sections */

GRANT EXECUTE ON [indiana_tax].[spCreateStatuteSection] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Statute Sections */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Statute Sections
-- Item: spUpdateStatuteSection
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR StatuteSection
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateStatuteSection]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateStatuteSection];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateStatuteSection]
    @ID uniqueidentifier,
    @Article nvarchar(20) = NULL,
    @SectionNumber nvarchar(20) = NULL,
    @Title_Clear bit = 0,
    @Title nvarchar(500) = NULL,
    @SectionText_Clear bit = 0,
    @SectionText nvarchar(MAX) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[StatuteSection]
    SET
        [Article] = ISNULL(@Article, [Article]),
        [SectionNumber] = ISNULL(@SectionNumber, [SectionNumber]),
        [Title] = CASE WHEN @Title_Clear = 1 THEN NULL ELSE ISNULL(@Title, [Title]) END,
        [SectionText] = CASE WHEN @SectionText_Clear = 1 THEN NULL ELSE ISNULL(@SectionText, [SectionText]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwStatuteSections] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwStatuteSections]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateStatuteSection] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the StatuteSection table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateStatuteSection]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateStatuteSection];
GO
CREATE TRIGGER [indiana_tax].trgUpdateStatuteSection
ON [indiana_tax].[StatuteSection]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[StatuteSection]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[StatuteSection] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Statute Sections */

GRANT EXECUTE ON [indiana_tax].[spUpdateStatuteSection] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Parcels */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcels
-- Item: spDeleteParcel
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR Parcel
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteParcel]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteParcel];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteParcel]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[Parcel]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteParcel] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Parcels */

GRANT EXECUTE ON [indiana_tax].[spDeleteParcel] TO [cdp_Developer], [cdp_Integration];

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

/* spDelete SQL for Source Documents */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Source Documents
-- Item: spDeleteSourceDocument
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR SourceDocument
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteSourceDocument]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteSourceDocument];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteSourceDocument]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[SourceDocument]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteSourceDocument] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Source Documents */

GRANT EXECUTE ON [indiana_tax].[spDeleteSourceDocument] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Statute Sections */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Statute Sections
-- Item: spDeleteStatuteSection
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR StatuteSection
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteStatuteSection]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteStatuteSection];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteStatuteSection]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[StatuteSection]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteStatuteSection] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Statute Sections */

GRANT EXECUTE ON [indiana_tax].[spDeleteStatuteSection] TO [cdp_Developer], [cdp_Integration];

