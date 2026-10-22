/* SQL generated to create new entity County Assessor Improvements */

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
         '28c26f32-d3d2-47d6-a066-7a12c9efc62b',
         'County Assessor Improvements',
         NULL,
         'One row per structure line from a Property Record Card''s "Summary of Improvements" table (e.g. Building, Paving-Asph, Skyway enclosed). A parcel with multiple structures/cards has multiple rows. The Building row''s SizeOrArea is the reliable, already-unit-multiplied total building square footage -- use it as a cross-check against the sum of this parcel''s CountyAssessorImprovementSegment rows.',
         NULL,
         'CountyAssessorImprovement',
         'vwCountyAssessorImprovements',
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

/* SQL generated to add new entity County Assessor Improvements to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '28c26f32-d3d2-47d6-a066-7a12c9efc62b', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity County Assessor Improvements for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('28c26f32-d3d2-47d6-a066-7a12c9efc62b', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity County Assessor Improvements for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('28c26f32-d3d2-47d6-a066-7a12c9efc62b', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity County Assessor Improvements for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('28c26f32-d3d2-47d6-a066-7a12c9efc62b', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity County Assessor Improvement Segments */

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
         '7ce61c65-b94b-4a49-b1e2-90587c347f3c',
         'County Assessor Improvement Segments',
         NULL,
         'One row per floor/use-segment column from a Property Record Card''s dense per-card pricing table (the "Average Size / Units" grid). CRITICAL: a segment''s printed size is PER FLOOR, not the segment total -- e.g. "21,263 / 10" means 21,263 sqft on each of 10 floors (212,630 sqft total). TotalSqFt is a computed column so this multiplication can never be silently skipped or dropped. Summing TotalSqFt across all of a parcel''s segments should match the Building row''s SizeOrArea in CountyAssessorImprovement -- root-caused against parcel 8050459 on 2026-08-23 (see the closed ResearchTask), where plain-text PDF extraction had previously dropped a leading digit and silently undercounted a segment by a factor of ~17.',
         NULL,
         'CountyAssessorImprovementSegment',
         'vwCountyAssessorImprovementSegments',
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

/* SQL generated to add new entity County Assessor Improvement Segments to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '7ce61c65-b94b-4a49-b1e2-90587c347f3c', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity County Assessor Improvement Segments for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('7ce61c65-b94b-4a49-b1e2-90587c347f3c', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity County Assessor Improvement Segments for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('7ce61c65-b94b-4a49-b1e2-90587c347f3c', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity County Assessor Improvement Segments for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('7ce61c65-b94b-4a49-b1e2-90587c347f3c', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CountyAssessorImprovement */
ALTER TABLE [indiana_tax].[CountyAssessorImprovement] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CountyAssessorImprovement */
UPDATE [indiana_tax].[CountyAssessorImprovement] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CountyAssessorImprovement */
ALTER TABLE [indiana_tax].[CountyAssessorImprovement] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CountyAssessorImprovement */
ALTER TABLE [indiana_tax].[CountyAssessorImprovement] ADD CONSTRAINT [DF_indiana_tax_CountyAssessorImprovement___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CountyAssessorImprovement */
ALTER TABLE [indiana_tax].[CountyAssessorImprovement] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CountyAssessorImprovement */
UPDATE [indiana_tax].[CountyAssessorImprovement] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CountyAssessorImprovement */
ALTER TABLE [indiana_tax].[CountyAssessorImprovement] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CountyAssessorImprovement */
ALTER TABLE [indiana_tax].[CountyAssessorImprovement] ADD CONSTRAINT [DF_indiana_tax_CountyAssessorImprovement___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CountyAssessorImprovementSegment */
ALTER TABLE [indiana_tax].[CountyAssessorImprovementSegment] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CountyAssessorImprovementSegment */
UPDATE [indiana_tax].[CountyAssessorImprovementSegment] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CountyAssessorImprovementSegment */
ALTER TABLE [indiana_tax].[CountyAssessorImprovementSegment] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.CountyAssessorImprovementSegment */
ALTER TABLE [indiana_tax].[CountyAssessorImprovementSegment] ADD CONSTRAINT [DF_indiana_tax_CountyAssessorImprovementSegment___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CountyAssessorImprovementSegment */
ALTER TABLE [indiana_tax].[CountyAssessorImprovementSegment] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CountyAssessorImprovementSegment */
UPDATE [indiana_tax].[CountyAssessorImprovementSegment] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CountyAssessorImprovementSegment */
ALTER TABLE [indiana_tax].[CountyAssessorImprovementSegment] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.CountyAssessorImprovementSegment */
ALTER TABLE [indiana_tax].[CountyAssessorImprovementSegment] ADD CONSTRAINT [DF_indiana_tax_CountyAssessorImprovementSegment___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 35 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9e34b634-d66c-4425-a55e-b3c8cca194ff' OR (EntityID = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND Name = 'SourceDocumentID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9e34b634-d66c-4425-a55e-b3c8cca194ff',
            '43815D48-5A63-4FF9-BC25-232DBFB790FE', -- Entity: County Assessor Records
            100084,
            'SourceDocumentID',
            'Source Document ID',
            'The SourceDocument row for this parcel''s most recently fetched Property Record Card PDF. NULL until a PRC has been fetched for this parcel. Distinct from ReportRetrievedAt (a plain timestamp on this row) -- this links to the actual persisted PDF, its content hash, and its ExtractedText.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd96c6965-650d-41b1-be0a-d46eb3ff075d' OR (EntityID = '28C26F32-D3D2-47D6-A066-7A12C9EFC62B' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd96c6965-650d-41b1-be0a-d46eb3ff075d',
            '28C26F32-D3D2-47D6-A066-7A12C9EFC62B', -- Entity: County Assessor Improvements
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9085cf52-71fd-4a01-b7ce-1c1448dee1e5' OR (EntityID = '28C26F32-D3D2-47D6-A066-7A12C9EFC62B' AND Name = 'CountyAssessorRecordID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9085cf52-71fd-4a01-b7ce-1c1448dee1e5',
            '28C26F32-D3D2-47D6-A066-7A12C9EFC62B', -- Entity: County Assessor Improvements
            100002,
            'CountyAssessorRecordID',
            'County Assessor Record ID',
            'The parcel record this improvement belongs to.',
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
            '43815D48-5A63-4FF9-BC25-232DBFB790FE',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'fdbe9708-600d-4df6-93f5-9f071437a9c2' OR (EntityID = '28C26F32-D3D2-47D6-A066-7A12C9EFC62B' AND Name = 'CardNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'fdbe9708-600d-4df6-93f5-9f071437a9c2',
            '28C26F32-D3D2-47D6-A066-7A12C9EFC62B', -- Entity: County Assessor Improvements
            100003,
            'CardNumber',
            'Card Number',
            'The card page this row was reported on (e.g. "1", "1A"). A parcel can have multiple cards for complex properties.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8653eb7c-4b20-441d-81fc-42a59f2058ea' OR (EntityID = '28C26F32-D3D2-47D6-A066-7A12C9EFC62B' AND Name = 'Use')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '8653eb7c-4b20-441d-81fc-42a59f2058ea',
            '28C26F32-D3D2-47D6-A066-7A12C9EFC62B', -- Entity: County Assessor Improvements
            100004,
            'Use',
            'Use',
            'The structure type, e.g. "Building", "Paving -Asph", "Skyway enclosed walkway".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b8000225-d875-4ecf-af67-556432aa6111' OR (EntityID = '28C26F32-D3D2-47D6-A066-7A12C9EFC62B' AND Name = 'Grade')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b8000225-d875-4ecf-af67-556432aa6111',
            '28C26F32-D3D2-47D6-A066-7A12C9EFC62B', -- Entity: County Assessor Improvements
            100005,
            'Grade',
            'Grade',
            'Construction grade rating (e.g. "C", "B+").',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '82c4c4c8-eff2-483b-a54f-eb73a1063d1e' OR (EntityID = '28C26F32-D3D2-47D6-A066-7A12C9EFC62B' AND Name = 'YearConstructed')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '82c4c4c8-eff2-483b-a54f-eb73a1063d1e',
            '28C26F32-D3D2-47D6-A066-7A12C9EFC62B', -- Entity: County Assessor Improvements
            100006,
            'YearConstructed',
            'Year Constructed',
            'The year this structure was originally constructed, per the card.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4d4b10a3-984b-471e-bc31-88786528db32' OR (EntityID = '28C26F32-D3D2-47D6-A066-7A12C9EFC62B' AND Name = 'EffectiveYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4d4b10a3-984b-471e-bc31-88786528db32',
            '28C26F32-D3D2-47D6-A066-7A12C9EFC62B', -- Entity: County Assessor Improvements
            100007,
            'EffectiveYear',
            'Effective Year',
            'The effective year used for depreciation purposes (can differ from YearConstructed after a renovation).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9e419905-9509-4e2b-aa52-98012edc2602' OR (EntityID = '28C26F32-D3D2-47D6-A066-7A12C9EFC62B' AND Name = 'Condition')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9e419905-9509-4e2b-aa52-98012edc2602',
            '28C26F32-D3D2-47D6-A066-7A12C9EFC62B', -- Entity: County Assessor Improvements
            100008,
            'Condition',
            'Condition',
            'Condition rating letter (e.g. "A").',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7d4cec6e-bc2e-424e-83bd-21aa53f7aadc' OR (EntityID = '28C26F32-D3D2-47D6-A066-7A12C9EFC62B' AND Name = 'SizeOrArea')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7d4cec6e-bc2e-424e-83bd-21aa53f7aadc',
            '28C26F32-D3D2-47D6-A066-7A12C9EFC62B', -- Entity: County Assessor Improvements
            100009,
            'SizeOrArea',
            'Size Or Area',
            'The "Size or Area" figure on this structure''s summary row. For the Building row, this is the true total building square footage (already accounts for multi-floor segments) -- more reliable than CountyAssessorRecord.EstimatedSqFt sourced any other way.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '433814e1-6da7-4b24-858a-17ba70e6ef1c' OR (EntityID = '28C26F32-D3D2-47D6-A066-7A12C9EFC62B' AND Name = 'ReproductionCost')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '433814e1-6da7-4b24-858a-17ba70e6ef1c',
            '28C26F32-D3D2-47D6-A066-7A12C9EFC62B', -- Entity: County Assessor Improvements
            100010,
            'ReproductionCost',
            'Reproduction Cost',
            'The assessor''s estimated replacement cost for this structure, per the card''s cost-model computation.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a6848516-2059-48c6-bd73-0ca2cfbffa2a' OR (EntityID = '28C26F32-D3D2-47D6-A066-7A12C9EFC62B' AND Name = 'DepreciationObsolescence')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a6848516-2059-48c6-bd73-0ca2cfbffa2a',
            '28C26F32-D3D2-47D6-A066-7A12C9EFC62B', -- Entity: County Assessor Improvements
            100011,
            'DepreciationObsolescence',
            'Depreciation Obsolescence',
            'The "Dep/Obs" figure on the summary row -- combined physical depreciation and obsolescence deduction from reproduction cost. See CountyAssessorImprovementSegment for the per-floor breakdown of physical depreciation and obsolescence separately.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bbb49a4f-48f5-47e2-aeee-74fb0ea605bf' OR (EntityID = '28C26F32-D3D2-47D6-A066-7A12C9EFC62B' AND Name = 'RemainderValue')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bbb49a4f-48f5-47e2-aeee-74fb0ea605bf',
            '28C26F32-D3D2-47D6-A066-7A12C9EFC62B', -- Entity: County Assessor Improvements
            100012,
            'RemainderValue',
            'Remainder Value',
            'The "REM Val" (remainder value) figure -- reproduction cost less depreciation/obsolescence, before the trend factor is applied.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'aca970d2-f813-4821-be70-b24aa9775ba6' OR (EntityID = '28C26F32-D3D2-47D6-A066-7A12C9EFC62B' AND Name = 'PctComplete')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'aca970d2-f813-4821-be70-b24aa9775ba6',
            '28C26F32-D3D2-47D6-A066-7A12C9EFC62B', -- Entity: County Assessor Improvements
            100013,
            'PctComplete',
            'Pct Complete',
            'The "% Cmp" (percent complete) figure, for structures under construction. 100 for a finished structure.',
            'decimal',
            5,
            5,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a3b7ea50-df8c-45b9-a82b-661172ceb284' OR (EntityID = '28C26F32-D3D2-47D6-A066-7A12C9EFC62B' AND Name = 'TrendFactor')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a3b7ea50-df8c-45b9-a82b-661172ceb284',
            '28C26F32-D3D2-47D6-A066-7A12C9EFC62B', -- Entity: County Assessor Improvements
            100014,
            'TrendFactor',
            'Trend Factor',
            'The trend factor applied to remainder value to reach true tax value.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c2e04fb1-a58a-4649-8c8b-49a5527d4887' OR (EntityID = '28C26F32-D3D2-47D6-A066-7A12C9EFC62B' AND Name = 'TrueTaxValue')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c2e04fb1-a58a-4649-8c8b-49a5527d4887',
            '28C26F32-D3D2-47D6-A066-7A12C9EFC62B', -- Entity: County Assessor Improvements
            100015,
            'TrueTaxValue',
            'True Tax Value',
            'The "True Tax Value" figure -- this structure''s contribution to the parcel''s assessed improvement value.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a97b0150-5813-4b04-bea7-ff3addd41475' OR (EntityID = '28C26F32-D3D2-47D6-A066-7A12C9EFC62B' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a97b0150-5813-4b04-bea7-ff3addd41475',
            '28C26F32-D3D2-47D6-A066-7A12C9EFC62B', -- Entity: County Assessor Improvements
            100016,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8d74bcfa-7c44-4369-b5cb-4fdeff338105' OR (EntityID = '28C26F32-D3D2-47D6-A066-7A12C9EFC62B' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '8d74bcfa-7c44-4369-b5cb-4fdeff338105',
            '28C26F32-D3D2-47D6-A066-7A12C9EFC62B', -- Entity: County Assessor Improvements
            100017,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9357411a-06d4-44b8-9fa5-5d3bd4af6a25' OR (EntityID = '7CE61C65-B94B-4A49-B1E2-90587C347F3C' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9357411a-06d4-44b8-9fa5-5d3bd4af6a25',
            '7CE61C65-B94B-4A49-B1E2-90587C347F3C', -- Entity: County Assessor Improvement Segments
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9930ecbb-f0c5-4828-9388-ec19094c444d' OR (EntityID = '7CE61C65-B94B-4A49-B1E2-90587C347F3C' AND Name = 'CountyAssessorRecordID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9930ecbb-f0c5-4828-9388-ec19094c444d',
            '7CE61C65-B94B-4A49-B1E2-90587C347F3C', -- Entity: County Assessor Improvement Segments
            100002,
            'CountyAssessorRecordID',
            'County Assessor Record ID',
            'The parcel record this improvement segment belongs to. Segments are implicitly part of the "Building" structure line -- Paving/Skyway/etc. don''t carry their own per-floor breakdown, so there is no direct link to a specific CountyAssessorImprovement row.',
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
            '43815D48-5A63-4FF9-BC25-232DBFB790FE',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ab866649-e78d-4921-b4b1-1ca9b4652780' OR (EntityID = '7CE61C65-B94B-4A49-B1E2-90587C347F3C' AND Name = 'CardNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ab866649-e78d-4921-b4b1-1ca9b4652780',
            '7CE61C65-B94B-4A49-B1E2-90587C347F3C', -- Entity: County Assessor Improvement Segments
            100003,
            'CardNumber',
            'Card Number',
            'The card page this segment was reported on (e.g. "1", "1A").',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cfcc3763-aad2-440d-b205-83e836345963' OR (EntityID = '7CE61C65-B94B-4A49-B1E2-90587C347F3C' AND Name = 'SegmentIndex')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'cfcc3763-aad2-440d-b205-83e836345963',
            '7CE61C65-B94B-4A49-B1E2-90587C347F3C', -- Entity: County Assessor Improvement Segments
            100004,
            'SegmentIndex',
            'Segment Index',
            'The segment''s column position within its card (left to right), used to preserve the original ordering and as a stable identity within a card when re-parsing.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2f3e287a-f8f5-44b9-a95d-e356ae5ff153' OR (EntityID = '7CE61C65-B94B-4A49-B1E2-90587C347F3C' AND Name = 'Use')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2f3e287a-f8f5-44b9-a95d-e356ae5ff153',
            '7CE61C65-B94B-4A49-B1E2-90587C347F3C', -- Entity: County Assessor Improvement Segments
            100005,
            'Use',
            'Use',
            'The use classification for this segment, e.g. "Gen Office", "Utility".',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2358e79f-ba03-413f-96ed-b2b4661dfe9e' OR (EntityID = '7CE61C65-B94B-4A49-B1E2-90587C347F3C' AND Name = 'SqFtPerFloor')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2358e79f-ba03-413f-96ed-b2b4661dfe9e',
            '7CE61C65-B94B-4A49-B1E2-90587C347F3C', -- Entity: County Assessor Improvement Segments
            100006,
            'SqFtPerFloor',
            'Sq Ft Per Floor',
            'The "S.F. Area" / "Average Size" value for this segment -- the size of ONE floor of this type, not the segment total. See TotalSqFt.',
            'decimal',
            9,
            12,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2c221873-f9f7-416e-bbae-a97514279466' OR (EntityID = '7CE61C65-B94B-4A49-B1E2-90587C347F3C' AND Name = 'FloorCount')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2c221873-f9f7-416e-bbae-a97514279466',
            '7CE61C65-B94B-4A49-B1E2-90587C347F3C', -- Entity: County Assessor Improvement Segments
            100007,
            'FloorCount',
            'Floor Count',
            'The "Units" value from "Average Size / Units" -- how many floors carry this segment''s SqFtPerFloor. 1 for a single-floor segment.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '948e510a-f640-4b5b-b538-95666df307cb' OR (EntityID = '7CE61C65-B94B-4A49-B1E2-90587C347F3C' AND Name = 'TotalSqFt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '948e510a-f640-4b5b-b538-95666df307cb',
            '7CE61C65-B94B-4A49-B1E2-90587C347F3C', -- Entity: County Assessor Improvement Segments
            100008,
            'TotalSqFt',
            'Total Sq Ft',
            'Computed as SqFtPerFloor * FloorCount -- the true total square footage this segment contributes to the building. Always use this, never SqFtPerFloor alone, for any building-size or per-square-foot analysis.',
            'decimal',
            13,
            23,
            2,
            1,
            NULL,
            0,
            0,
            1,
            1,
            NULL,
            NULL,
            0,
            0,
            0,
            0,
            0,
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f10a3cc8-1c1c-4c1f-8521-d70913fff94c' OR (EntityID = '7CE61C65-B94B-4A49-B1E2-90587C347F3C' AND Name = 'ReproductionCost')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f10a3cc8-1c1c-4c1f-8521-d70913fff94c',
            '7CE61C65-B94B-4A49-B1E2-90587C347F3C', -- Entity: County Assessor Improvement Segments
            100009,
            'ReproductionCost',
            'Reproduction Cost',
            'The assessor''s estimated replacement cost for this segment, per the card''s cost-model computation.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '538edb45-ce7f-474a-b6bc-4809361cd800' OR (EntityID = '7CE61C65-B94B-4A49-B1E2-90587C347F3C' AND Name = 'PhysicalDepreciationPct')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '538edb45-ce7f-474a-b6bc-4809361cd800',
            '7CE61C65-B94B-4A49-B1E2-90587C347F3C', -- Entity: County Assessor Improvement Segments
            100010,
            'PhysicalDepreciationPct',
            'Physical Depreciation Pct',
            'The "Phys Dep" percentage from the "Phys Dep/ Yr Blt /Cond" field -- physical depreciation applied to this segment''s reproduction cost.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '60327b17-1575-425c-95e3-583bf78e26c2' OR (EntityID = '7CE61C65-B94B-4A49-B1E2-90587C347F3C' AND Name = 'YearConstructed')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '60327b17-1575-425c-95e3-583bf78e26c2',
            '7CE61C65-B94B-4A49-B1E2-90587C347F3C', -- Entity: County Assessor Improvement Segments
            100011,
            'YearConstructed',
            'Year Constructed',
            'The "Yr Blt" (year built) component of "Phys Dep/ Yr Blt /Cond" for this specific segment -- can differ segment-to-segment within the same structure (e.g. an addition).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '58713b69-2fdb-4b68-8797-7e3b5b79540f' OR (EntityID = '7CE61C65-B94B-4A49-B1E2-90587C347F3C' AND Name = 'EffectiveYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '58713b69-2fdb-4b68-8797-7e3b5b79540f',
            '7CE61C65-B94B-4A49-B1E2-90587C347F3C', -- Entity: County Assessor Improvement Segments
            100012,
            'EffectiveYear',
            'Effective Year',
            'The effective year used for this segment''s depreciation calculation.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6b00eb4e-5e52-4306-bc1c-e80cd962af87' OR (EntityID = '7CE61C65-B94B-4A49-B1E2-90587C347F3C' AND Name = 'Condition')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6b00eb4e-5e52-4306-bc1c-e80cd962af87',
            '7CE61C65-B94B-4A49-B1E2-90587C347F3C', -- Entity: County Assessor Improvement Segments
            100013,
            'Condition',
            'Condition',
            'The "Cond" (condition) component of "Phys Dep/ Yr Blt /Cond" -- a letter rating (e.g. "A") for this segment.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1f9a3a0c-aaa6-47cb-85b4-5a666c2c9e86' OR (EntityID = '7CE61C65-B94B-4A49-B1E2-90587C347F3C' AND Name = 'ObsolescencePct')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1f9a3a0c-aaa6-47cb-85b4-5a666c2c9e86',
            '7CE61C65-B94B-4A49-B1E2-90587C347F3C', -- Entity: County Assessor Improvement Segments
            100014,
            'ObsolescencePct',
            'Obsolescence Pct',
            'The "Obsolescence" figure for this segment -- a cost-model adjustment the county can apply to align reproduction-cost-based value with market value-in-use. NOTE (2026-08-23): the sample parcel used to design this table had Obsolescence=0 throughout, so the real-world format (percentage vs. dollar amount) of a non-zero value has not yet been directly confirmed -- verify against a parcel with an actual adjustment before relying on this column''s units. A parcel receiving this adjustment while comparable parcels don''t is a potential appeal-lead signal (see the related ResearchTask), but that scoring logic is not implemented by this column alone.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ba0469f2-82a1-41ee-82de-c072786f3076' OR (EntityID = '7CE61C65-B94B-4A49-B1E2-90587C347F3C' AND Name = 'RemainderValue')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ba0469f2-82a1-41ee-82de-c072786f3076',
            '7CE61C65-B94B-4A49-B1E2-90587C347F3C', -- Entity: County Assessor Improvement Segments
            100015,
            'RemainderValue',
            'Remainder Value',
            'The "Remainder Value" for this segment -- reproduction cost after physical depreciation and obsolescence.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c26e8d55-28ab-4b0f-a936-16f77dc1e060' OR (EntityID = '7CE61C65-B94B-4A49-B1E2-90587C347F3C' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c26e8d55-28ab-4b0f-a936-16f77dc1e060',
            '7CE61C65-B94B-4A49-B1E2-90587C347F3C', -- Entity: County Assessor Improvement Segments
            100016,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1b08fabf-156a-496e-9e17-13981da80f91' OR (EntityID = '7CE61C65-B94B-4A49-B1E2-90587C347F3C' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1b08fabf-156a-496e-9e17-13981da80f91',
            '7CE61C65-B94B-4A49-B1E2-90587C347F3C', -- Entity: County Assessor Improvement Segments
            100017,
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

/* SQL text to insert entity field value with ID 59f7518e-4b47-4445-bee0-44ec6024cea5 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('59f7518e-4b47-4445-bee0-44ec6024cea5', '87A89E7B-9AF6-4231-B9BC-CED6EFAB3A89', 6, 'PropertyRecordCard', 'PropertyRecordCard', GETUTCDATE(), GETUTCDATE());

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=7 WHERE ID='665D9FB7-5DDD-4DB1-816C-5A9043FA286F';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=8 WHERE ID='B035527C-561F-4884-8C1F-943ECBD7D1EE';

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=9 WHERE ID='906F415E-A30F-4349-81BE-C9D85C14A5FD';


/* Create Entity Relationship: Source Documents -> County Assessor Records (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'b5dd3f92-20dc-4983-a676-d70e828b0a60'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('b5dd3f92-20dc-4983-a676-d70e828b0a60', '30AF9254-9D7A-442A-A064-0B4448E21AB1', '43815D48-5A63-4FF9-BC25-232DBFB790FE', 'SourceDocumentID', 'One To Many', 1, 1, 7, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: County Assessor Records -> County Assessor Improvements (One To Many via CountyAssessorRecordID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'b6a71dc4-38e0-48cf-b6cb-18e9fa59fed1'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('b6a71dc4-38e0-48cf-b6cb-18e9fa59fed1', '43815D48-5A63-4FF9-BC25-232DBFB790FE', '28C26F32-D3D2-47D6-A066-7A12C9EFC62B', 'CountyAssessorRecordID', 'One To Many', 1, 1, 2, GETUTCDATE(), GETUTCDATE())
   END;
                    
/* Create Entity Relationship: County Assessor Records -> County Assessor Improvement Segments (One To Many via CountyAssessorRecordID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '747c2b5b-cca2-478b-a2e6-9f08cfdff663'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('747c2b5b-cca2-478b-a2e6-9f08cfdff663', '43815D48-5A63-4FF9-BC25-232DBFB790FE', '7CE61C65-B94B-4A49-B1E2-90587C347F3C', 'CountyAssessorRecordID', 'One To Many', 1, 1, 3, GETUTCDATE(), GETUTCDATE())
   END;

/* Index for Foreign Keys for CountyAssessorImprovementSegment */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Improvement Segments
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key CountyAssessorRecordID in table CountyAssessorImprovementSegment
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CountyAssessorImprovementSegment_CountyAssessorRecordID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CountyAssessorImprovementSegment]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CountyAssessorImprovementSegment_CountyAssessorRecordID ON [indiana_tax].[CountyAssessorImprovementSegment] ([CountyAssessorRecordID]);

/* SQL text to update entity field related entity name field map for entity field ID 9930ECBB-F0C5-4828-9388-EC19094C444D */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='9930ECBB-F0C5-4828-9388-EC19094C444D', @RelatedEntityNameFieldMap='CountyAssessorRecord';

/* Index for Foreign Keys for CountyAssessorImprovement */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Improvements
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key CountyAssessorRecordID in table CountyAssessorImprovement
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CountyAssessorImprovement_CountyAssessorRecordID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CountyAssessorImprovement]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CountyAssessorImprovement_CountyAssessorRecordID ON [indiana_tax].[CountyAssessorImprovement] ([CountyAssessorRecordID]);

/* SQL text to update entity field related entity name field map for entity field ID 9085CF52-71FD-4A01-B7CE-1C1448DEE1E5 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='9085CF52-71FD-4A01-B7CE-1C1448DEE1E5', @RelatedEntityNameFieldMap='CountyAssessorRecord';

/* Index for Foreign Keys for CountyAssessorRecord */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table CountyAssessorRecord
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CountyAssessorRecord_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CountyAssessorRecord]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CountyAssessorRecord_ParcelID ON [indiana_tax].[CountyAssessorRecord] ([ParcelID]);

-- Index for foreign key SourceRegistryID in table CountyAssessorRecord
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CountyAssessorRecord_SourceRegistryID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CountyAssessorRecord]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CountyAssessorRecord_SourceRegistryID ON [indiana_tax].[CountyAssessorRecord] ([SourceRegistryID]);

-- Index for foreign key SourceDocumentID in table CountyAssessorRecord
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CountyAssessorRecord_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CountyAssessorRecord]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CountyAssessorRecord_SourceDocumentID ON [indiana_tax].[CountyAssessorRecord] ([SourceDocumentID]);

/* Base View SQL for County Assessor Records */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: vwCountyAssessorRecords
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      County Assessor Records
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  CountyAssessorRecord
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwCountyAssessorRecords]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwCountyAssessorRecords];
GO

CREATE VIEW [indiana_tax].[vwCountyAssessorRecords]
AS
SELECT
    c.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    indianataxSourceRegistry_SourceRegistryID.[Name] AS [SourceRegistry],
    ${flyway:defaultSchema}_rgc.[Latitude] AS [${flyway:defaultSchema}_Latitude],
    ${flyway:defaultSchema}_rgc.[Longitude] AS [${flyway:defaultSchema}_Longitude]
FROM
    [indiana_tax].[CountyAssessorRecord] AS c
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [c].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[SourceRegistry] AS indianataxSourceRegistry_SourceRegistryID
  ON
    [c].[SourceRegistryID] = indianataxSourceRegistry_SourceRegistryID.[ID]
LEFT OUTER JOIN
    [${flyway:defaultSchema}].[vwRecordGeoCodes] AS ${flyway:defaultSchema}_rgc
  ON
    ${flyway:defaultSchema}_rgc.[EntityID] = '43815D48-5A63-4FF9-BC25-232DBFB790FE'
    AND ${flyway:defaultSchema}_rgc.[RecordID] = CAST([c].[ID] AS NVARCHAR(450))
    AND ${flyway:defaultSchema}_rgc.[LocationType] = 'Primary'
GO
GRANT SELECT ON [indiana_tax].[vwCountyAssessorRecords] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for County Assessor Records */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: Permissions for vwCountyAssessorRecords
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwCountyAssessorRecords] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for County Assessor Records */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: spCreateCountyAssessorRecord
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR CountyAssessorRecord
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateCountyAssessorRecord]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateCountyAssessorRecord];
GO

CREATE PROCEDURE [indiana_tax].[spCreateCountyAssessorRecord]
    @ID uniqueidentifier = NULL,
    @ParcelID uniqueidentifier,
    @CountyNumber smallint,
    @OwnerName_Clear bit = 0,
    @OwnerName nvarchar(500) = NULL,
    @OwnerAddress_Clear bit = 0,
    @OwnerAddress nvarchar(200) = NULL,
    @OwnerCity_Clear bit = 0,
    @OwnerCity nvarchar(100) = NULL,
    @OwnerState_Clear bit = 0,
    @OwnerState nvarchar(10) = NULL,
    @OwnerZip_Clear bit = 0,
    @OwnerZip nvarchar(20) = NULL,
    @PropertyClass_Clear bit = 0,
    @PropertyClass nvarchar(32) = NULL,
    @PropertySubClassDescription_Clear bit = 0,
    @PropertySubClassDescription nvarchar(64) = NULL,
    @AssessedLandAV_Clear bit = 0,
    @AssessedLandAV decimal(14, 2) = NULL,
    @AssessedImprovementAV_Clear bit = 0,
    @AssessedImprovementAV decimal(14, 2) = NULL,
    @AssessedTotalAV_Clear bit = 0,
    @AssessedTotalAV decimal(14, 2) = NULL,
    @CountyParcelID_Clear bit = 0,
    @CountyParcelID nvarchar(50) = NULL,
    @Neighborhood_Clear bit = 0,
    @Neighborhood nvarchar(32) = NULL,
    @TaxDistrictID_Clear bit = 0,
    @TaxDistrictID nvarchar(5) = NULL,
    @LegalDescription_Clear bit = 0,
    @LegalDescription nvarchar(1500) = NULL,
    @Acreage_Clear bit = 0,
    @Acreage nvarchar(10) = NULL,
    @EstimatedSqFt_Clear bit = 0,
    @EstimatedSqFt int = NULL,
    @Status_Clear bit = 0,
    @Status nvarchar(8) = NULL,
    @SourceModDate_Clear bit = 0,
    @SourceModDate datetimeoffset = NULL,
    @RetrievedAt datetimeoffset = NULL,
    @SourceRegistryID_Clear bit = 0,
    @SourceRegistryID uniqueidentifier = NULL,
    @YearBuilt_Clear bit = 0,
    @YearBuilt smallint = NULL,
    @LastAssessmentChangeDate_Clear bit = 0,
    @LastAssessmentChangeDate date = NULL,
    @TaxYear_Clear bit = 0,
    @TaxYear smallint = NULL,
    @GrossAssessment_Clear bit = 0,
    @GrossAssessment decimal(14, 2) = NULL,
    @DeductionsExemptionsTotal_Clear bit = 0,
    @DeductionsExemptionsTotal decimal(14, 2) = NULL,
    @NetAssessment_Clear bit = 0,
    @NetAssessment decimal(14, 2) = NULL,
    @TaxRate_Clear bit = 0,
    @TaxRate decimal(9, 6) = NULL,
    @NetAnnualTax_Clear bit = 0,
    @NetAnnualTax decimal(14, 2) = NULL,
    @CurrentTaxDue_Clear bit = 0,
    @CurrentTaxDue decimal(14, 2) = NULL,
    @DeedType_Clear bit = 0,
    @DeedType nvarchar(50) = NULL,
    @DeedDate_Clear bit = 0,
    @DeedDate date = NULL,
    @FileDate_Clear bit = 0,
    @FileDate date = NULL,
    @ReportRetrievedAt_Clear bit = 0,
    @ReportRetrievedAt datetimeoffset = NULL,
    @SqFtSource_Clear bit = 0,
    @SqFtSource nvarchar(20) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[CountyAssessorRecord]
            (
                [ID],
                [ParcelID],
                [CountyNumber],
                [OwnerName],
                [OwnerAddress],
                [OwnerCity],
                [OwnerState],
                [OwnerZip],
                [PropertyClass],
                [PropertySubClassDescription],
                [AssessedLandAV],
                [AssessedImprovementAV],
                [AssessedTotalAV],
                [CountyParcelID],
                [Neighborhood],
                [TaxDistrictID],
                [LegalDescription],
                [Acreage],
                [EstimatedSqFt],
                [Status],
                [SourceModDate],
                [RetrievedAt],
                [SourceRegistryID],
                [YearBuilt],
                [LastAssessmentChangeDate],
                [TaxYear],
                [GrossAssessment],
                [DeductionsExemptionsTotal],
                [NetAssessment],
                [TaxRate],
                [NetAnnualTax],
                [CurrentTaxDue],
                [DeedType],
                [DeedDate],
                [FileDate],
                [ReportRetrievedAt],
                [SqFtSource],
                [SourceDocumentID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ParcelID,
                @CountyNumber,
                CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, NULL) END,
                CASE WHEN @OwnerAddress_Clear = 1 THEN NULL ELSE ISNULL(@OwnerAddress, NULL) END,
                CASE WHEN @OwnerCity_Clear = 1 THEN NULL ELSE ISNULL(@OwnerCity, NULL) END,
                CASE WHEN @OwnerState_Clear = 1 THEN NULL ELSE ISNULL(@OwnerState, NULL) END,
                CASE WHEN @OwnerZip_Clear = 1 THEN NULL ELSE ISNULL(@OwnerZip, NULL) END,
                CASE WHEN @PropertyClass_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClass, NULL) END,
                CASE WHEN @PropertySubClassDescription_Clear = 1 THEN NULL ELSE ISNULL(@PropertySubClassDescription, NULL) END,
                CASE WHEN @AssessedLandAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedLandAV, NULL) END,
                CASE WHEN @AssessedImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedImprovementAV, NULL) END,
                CASE WHEN @AssessedTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedTotalAV, NULL) END,
                CASE WHEN @CountyParcelID_Clear = 1 THEN NULL ELSE ISNULL(@CountyParcelID, NULL) END,
                CASE WHEN @Neighborhood_Clear = 1 THEN NULL ELSE ISNULL(@Neighborhood, NULL) END,
                CASE WHEN @TaxDistrictID_Clear = 1 THEN NULL ELSE ISNULL(@TaxDistrictID, NULL) END,
                CASE WHEN @LegalDescription_Clear = 1 THEN NULL ELSE ISNULL(@LegalDescription, NULL) END,
                CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, NULL) END,
                CASE WHEN @EstimatedSqFt_Clear = 1 THEN NULL ELSE ISNULL(@EstimatedSqFt, NULL) END,
                CASE WHEN @Status_Clear = 1 THEN NULL ELSE ISNULL(@Status, NULL) END,
                CASE WHEN @SourceModDate_Clear = 1 THEN NULL ELSE ISNULL(@SourceModDate, NULL) END,
                ISNULL(@RetrievedAt, sysdatetimeoffset()),
                CASE WHEN @SourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@SourceRegistryID, NULL) END,
                CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, NULL) END,
                CASE WHEN @LastAssessmentChangeDate_Clear = 1 THEN NULL ELSE ISNULL(@LastAssessmentChangeDate, NULL) END,
                CASE WHEN @TaxYear_Clear = 1 THEN NULL ELSE ISNULL(@TaxYear, NULL) END,
                CASE WHEN @GrossAssessment_Clear = 1 THEN NULL ELSE ISNULL(@GrossAssessment, NULL) END,
                CASE WHEN @DeductionsExemptionsTotal_Clear = 1 THEN NULL ELSE ISNULL(@DeductionsExemptionsTotal, NULL) END,
                CASE WHEN @NetAssessment_Clear = 1 THEN NULL ELSE ISNULL(@NetAssessment, NULL) END,
                CASE WHEN @TaxRate_Clear = 1 THEN NULL ELSE ISNULL(@TaxRate, NULL) END,
                CASE WHEN @NetAnnualTax_Clear = 1 THEN NULL ELSE ISNULL(@NetAnnualTax, NULL) END,
                CASE WHEN @CurrentTaxDue_Clear = 1 THEN NULL ELSE ISNULL(@CurrentTaxDue, NULL) END,
                CASE WHEN @DeedType_Clear = 1 THEN NULL ELSE ISNULL(@DeedType, NULL) END,
                CASE WHEN @DeedDate_Clear = 1 THEN NULL ELSE ISNULL(@DeedDate, NULL) END,
                CASE WHEN @FileDate_Clear = 1 THEN NULL ELSE ISNULL(@FileDate, NULL) END,
                CASE WHEN @ReportRetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@ReportRetrievedAt, NULL) END,
                CASE WHEN @SqFtSource_Clear = 1 THEN NULL ELSE ISNULL(@SqFtSource, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[CountyAssessorRecord]
            (
                [ParcelID],
                [CountyNumber],
                [OwnerName],
                [OwnerAddress],
                [OwnerCity],
                [OwnerState],
                [OwnerZip],
                [PropertyClass],
                [PropertySubClassDescription],
                [AssessedLandAV],
                [AssessedImprovementAV],
                [AssessedTotalAV],
                [CountyParcelID],
                [Neighborhood],
                [TaxDistrictID],
                [LegalDescription],
                [Acreage],
                [EstimatedSqFt],
                [Status],
                [SourceModDate],
                [RetrievedAt],
                [SourceRegistryID],
                [YearBuilt],
                [LastAssessmentChangeDate],
                [TaxYear],
                [GrossAssessment],
                [DeductionsExemptionsTotal],
                [NetAssessment],
                [TaxRate],
                [NetAnnualTax],
                [CurrentTaxDue],
                [DeedType],
                [DeedDate],
                [FileDate],
                [ReportRetrievedAt],
                [SqFtSource],
                [SourceDocumentID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                @CountyNumber,
                CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, NULL) END,
                CASE WHEN @OwnerAddress_Clear = 1 THEN NULL ELSE ISNULL(@OwnerAddress, NULL) END,
                CASE WHEN @OwnerCity_Clear = 1 THEN NULL ELSE ISNULL(@OwnerCity, NULL) END,
                CASE WHEN @OwnerState_Clear = 1 THEN NULL ELSE ISNULL(@OwnerState, NULL) END,
                CASE WHEN @OwnerZip_Clear = 1 THEN NULL ELSE ISNULL(@OwnerZip, NULL) END,
                CASE WHEN @PropertyClass_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClass, NULL) END,
                CASE WHEN @PropertySubClassDescription_Clear = 1 THEN NULL ELSE ISNULL(@PropertySubClassDescription, NULL) END,
                CASE WHEN @AssessedLandAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedLandAV, NULL) END,
                CASE WHEN @AssessedImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedImprovementAV, NULL) END,
                CASE WHEN @AssessedTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedTotalAV, NULL) END,
                CASE WHEN @CountyParcelID_Clear = 1 THEN NULL ELSE ISNULL(@CountyParcelID, NULL) END,
                CASE WHEN @Neighborhood_Clear = 1 THEN NULL ELSE ISNULL(@Neighborhood, NULL) END,
                CASE WHEN @TaxDistrictID_Clear = 1 THEN NULL ELSE ISNULL(@TaxDistrictID, NULL) END,
                CASE WHEN @LegalDescription_Clear = 1 THEN NULL ELSE ISNULL(@LegalDescription, NULL) END,
                CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, NULL) END,
                CASE WHEN @EstimatedSqFt_Clear = 1 THEN NULL ELSE ISNULL(@EstimatedSqFt, NULL) END,
                CASE WHEN @Status_Clear = 1 THEN NULL ELSE ISNULL(@Status, NULL) END,
                CASE WHEN @SourceModDate_Clear = 1 THEN NULL ELSE ISNULL(@SourceModDate, NULL) END,
                ISNULL(@RetrievedAt, sysdatetimeoffset()),
                CASE WHEN @SourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@SourceRegistryID, NULL) END,
                CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, NULL) END,
                CASE WHEN @LastAssessmentChangeDate_Clear = 1 THEN NULL ELSE ISNULL(@LastAssessmentChangeDate, NULL) END,
                CASE WHEN @TaxYear_Clear = 1 THEN NULL ELSE ISNULL(@TaxYear, NULL) END,
                CASE WHEN @GrossAssessment_Clear = 1 THEN NULL ELSE ISNULL(@GrossAssessment, NULL) END,
                CASE WHEN @DeductionsExemptionsTotal_Clear = 1 THEN NULL ELSE ISNULL(@DeductionsExemptionsTotal, NULL) END,
                CASE WHEN @NetAssessment_Clear = 1 THEN NULL ELSE ISNULL(@NetAssessment, NULL) END,
                CASE WHEN @TaxRate_Clear = 1 THEN NULL ELSE ISNULL(@TaxRate, NULL) END,
                CASE WHEN @NetAnnualTax_Clear = 1 THEN NULL ELSE ISNULL(@NetAnnualTax, NULL) END,
                CASE WHEN @CurrentTaxDue_Clear = 1 THEN NULL ELSE ISNULL(@CurrentTaxDue, NULL) END,
                CASE WHEN @DeedType_Clear = 1 THEN NULL ELSE ISNULL(@DeedType, NULL) END,
                CASE WHEN @DeedDate_Clear = 1 THEN NULL ELSE ISNULL(@DeedDate, NULL) END,
                CASE WHEN @FileDate_Clear = 1 THEN NULL ELSE ISNULL(@FileDate, NULL) END,
                CASE WHEN @ReportRetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@ReportRetrievedAt, NULL) END,
                CASE WHEN @SqFtSource_Clear = 1 THEN NULL ELSE ISNULL(@SqFtSource, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwCountyAssessorRecords] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for County Assessor Records */

GRANT EXECUTE ON [indiana_tax].[spCreateCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for County Assessor Records */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: spUpdateCountyAssessorRecord
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR CountyAssessorRecord
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateCountyAssessorRecord]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateCountyAssessorRecord];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateCountyAssessorRecord]
    @ID uniqueidentifier,
    @ParcelID uniqueidentifier = NULL,
    @CountyNumber smallint = NULL,
    @OwnerName_Clear bit = 0,
    @OwnerName nvarchar(500) = NULL,
    @OwnerAddress_Clear bit = 0,
    @OwnerAddress nvarchar(200) = NULL,
    @OwnerCity_Clear bit = 0,
    @OwnerCity nvarchar(100) = NULL,
    @OwnerState_Clear bit = 0,
    @OwnerState nvarchar(10) = NULL,
    @OwnerZip_Clear bit = 0,
    @OwnerZip nvarchar(20) = NULL,
    @PropertyClass_Clear bit = 0,
    @PropertyClass nvarchar(32) = NULL,
    @PropertySubClassDescription_Clear bit = 0,
    @PropertySubClassDescription nvarchar(64) = NULL,
    @AssessedLandAV_Clear bit = 0,
    @AssessedLandAV decimal(14, 2) = NULL,
    @AssessedImprovementAV_Clear bit = 0,
    @AssessedImprovementAV decimal(14, 2) = NULL,
    @AssessedTotalAV_Clear bit = 0,
    @AssessedTotalAV decimal(14, 2) = NULL,
    @CountyParcelID_Clear bit = 0,
    @CountyParcelID nvarchar(50) = NULL,
    @Neighborhood_Clear bit = 0,
    @Neighborhood nvarchar(32) = NULL,
    @TaxDistrictID_Clear bit = 0,
    @TaxDistrictID nvarchar(5) = NULL,
    @LegalDescription_Clear bit = 0,
    @LegalDescription nvarchar(1500) = NULL,
    @Acreage_Clear bit = 0,
    @Acreage nvarchar(10) = NULL,
    @EstimatedSqFt_Clear bit = 0,
    @EstimatedSqFt int = NULL,
    @Status_Clear bit = 0,
    @Status nvarchar(8) = NULL,
    @SourceModDate_Clear bit = 0,
    @SourceModDate datetimeoffset = NULL,
    @RetrievedAt datetimeoffset = NULL,
    @SourceRegistryID_Clear bit = 0,
    @SourceRegistryID uniqueidentifier = NULL,
    @YearBuilt_Clear bit = 0,
    @YearBuilt smallint = NULL,
    @LastAssessmentChangeDate_Clear bit = 0,
    @LastAssessmentChangeDate date = NULL,
    @TaxYear_Clear bit = 0,
    @TaxYear smallint = NULL,
    @GrossAssessment_Clear bit = 0,
    @GrossAssessment decimal(14, 2) = NULL,
    @DeductionsExemptionsTotal_Clear bit = 0,
    @DeductionsExemptionsTotal decimal(14, 2) = NULL,
    @NetAssessment_Clear bit = 0,
    @NetAssessment decimal(14, 2) = NULL,
    @TaxRate_Clear bit = 0,
    @TaxRate decimal(9, 6) = NULL,
    @NetAnnualTax_Clear bit = 0,
    @NetAnnualTax decimal(14, 2) = NULL,
    @CurrentTaxDue_Clear bit = 0,
    @CurrentTaxDue decimal(14, 2) = NULL,
    @DeedType_Clear bit = 0,
    @DeedType nvarchar(50) = NULL,
    @DeedDate_Clear bit = 0,
    @DeedDate date = NULL,
    @FileDate_Clear bit = 0,
    @FileDate date = NULL,
    @ReportRetrievedAt_Clear bit = 0,
    @ReportRetrievedAt datetimeoffset = NULL,
    @SqFtSource_Clear bit = 0,
    @SqFtSource nvarchar(20) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CountyAssessorRecord]
    SET
        [ParcelID] = ISNULL(@ParcelID, [ParcelID]),
        [CountyNumber] = ISNULL(@CountyNumber, [CountyNumber]),
        [OwnerName] = CASE WHEN @OwnerName_Clear = 1 THEN NULL ELSE ISNULL(@OwnerName, [OwnerName]) END,
        [OwnerAddress] = CASE WHEN @OwnerAddress_Clear = 1 THEN NULL ELSE ISNULL(@OwnerAddress, [OwnerAddress]) END,
        [OwnerCity] = CASE WHEN @OwnerCity_Clear = 1 THEN NULL ELSE ISNULL(@OwnerCity, [OwnerCity]) END,
        [OwnerState] = CASE WHEN @OwnerState_Clear = 1 THEN NULL ELSE ISNULL(@OwnerState, [OwnerState]) END,
        [OwnerZip] = CASE WHEN @OwnerZip_Clear = 1 THEN NULL ELSE ISNULL(@OwnerZip, [OwnerZip]) END,
        [PropertyClass] = CASE WHEN @PropertyClass_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClass, [PropertyClass]) END,
        [PropertySubClassDescription] = CASE WHEN @PropertySubClassDescription_Clear = 1 THEN NULL ELSE ISNULL(@PropertySubClassDescription, [PropertySubClassDescription]) END,
        [AssessedLandAV] = CASE WHEN @AssessedLandAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedLandAV, [AssessedLandAV]) END,
        [AssessedImprovementAV] = CASE WHEN @AssessedImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedImprovementAV, [AssessedImprovementAV]) END,
        [AssessedTotalAV] = CASE WHEN @AssessedTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AssessedTotalAV, [AssessedTotalAV]) END,
        [CountyParcelID] = CASE WHEN @CountyParcelID_Clear = 1 THEN NULL ELSE ISNULL(@CountyParcelID, [CountyParcelID]) END,
        [Neighborhood] = CASE WHEN @Neighborhood_Clear = 1 THEN NULL ELSE ISNULL(@Neighborhood, [Neighborhood]) END,
        [TaxDistrictID] = CASE WHEN @TaxDistrictID_Clear = 1 THEN NULL ELSE ISNULL(@TaxDistrictID, [TaxDistrictID]) END,
        [LegalDescription] = CASE WHEN @LegalDescription_Clear = 1 THEN NULL ELSE ISNULL(@LegalDescription, [LegalDescription]) END,
        [Acreage] = CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, [Acreage]) END,
        [EstimatedSqFt] = CASE WHEN @EstimatedSqFt_Clear = 1 THEN NULL ELSE ISNULL(@EstimatedSqFt, [EstimatedSqFt]) END,
        [Status] = CASE WHEN @Status_Clear = 1 THEN NULL ELSE ISNULL(@Status, [Status]) END,
        [SourceModDate] = CASE WHEN @SourceModDate_Clear = 1 THEN NULL ELSE ISNULL(@SourceModDate, [SourceModDate]) END,
        [RetrievedAt] = ISNULL(@RetrievedAt, [RetrievedAt]),
        [SourceRegistryID] = CASE WHEN @SourceRegistryID_Clear = 1 THEN NULL ELSE ISNULL(@SourceRegistryID, [SourceRegistryID]) END,
        [YearBuilt] = CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, [YearBuilt]) END,
        [LastAssessmentChangeDate] = CASE WHEN @LastAssessmentChangeDate_Clear = 1 THEN NULL ELSE ISNULL(@LastAssessmentChangeDate, [LastAssessmentChangeDate]) END,
        [TaxYear] = CASE WHEN @TaxYear_Clear = 1 THEN NULL ELSE ISNULL(@TaxYear, [TaxYear]) END,
        [GrossAssessment] = CASE WHEN @GrossAssessment_Clear = 1 THEN NULL ELSE ISNULL(@GrossAssessment, [GrossAssessment]) END,
        [DeductionsExemptionsTotal] = CASE WHEN @DeductionsExemptionsTotal_Clear = 1 THEN NULL ELSE ISNULL(@DeductionsExemptionsTotal, [DeductionsExemptionsTotal]) END,
        [NetAssessment] = CASE WHEN @NetAssessment_Clear = 1 THEN NULL ELSE ISNULL(@NetAssessment, [NetAssessment]) END,
        [TaxRate] = CASE WHEN @TaxRate_Clear = 1 THEN NULL ELSE ISNULL(@TaxRate, [TaxRate]) END,
        [NetAnnualTax] = CASE WHEN @NetAnnualTax_Clear = 1 THEN NULL ELSE ISNULL(@NetAnnualTax, [NetAnnualTax]) END,
        [CurrentTaxDue] = CASE WHEN @CurrentTaxDue_Clear = 1 THEN NULL ELSE ISNULL(@CurrentTaxDue, [CurrentTaxDue]) END,
        [DeedType] = CASE WHEN @DeedType_Clear = 1 THEN NULL ELSE ISNULL(@DeedType, [DeedType]) END,
        [DeedDate] = CASE WHEN @DeedDate_Clear = 1 THEN NULL ELSE ISNULL(@DeedDate, [DeedDate]) END,
        [FileDate] = CASE WHEN @FileDate_Clear = 1 THEN NULL ELSE ISNULL(@FileDate, [FileDate]) END,
        [ReportRetrievedAt] = CASE WHEN @ReportRetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@ReportRetrievedAt, [ReportRetrievedAt]) END,
        [SqFtSource] = CASE WHEN @SqFtSource_Clear = 1 THEN NULL ELSE ISNULL(@SqFtSource, [SqFtSource]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwCountyAssessorRecords] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwCountyAssessorRecords]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the CountyAssessorRecord table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateCountyAssessorRecord]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateCountyAssessorRecord];
GO
CREATE TRIGGER [indiana_tax].trgUpdateCountyAssessorRecord
ON [indiana_tax].[CountyAssessorRecord]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CountyAssessorRecord]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[CountyAssessorRecord] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for County Assessor Records */

GRANT EXECUTE ON [indiana_tax].[spUpdateCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for County Assessor Records */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Records
-- Item: spDeleteCountyAssessorRecord
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR CountyAssessorRecord
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteCountyAssessorRecord]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteCountyAssessorRecord];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteCountyAssessorRecord]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[CountyAssessorRecord]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for County Assessor Records */

GRANT EXECUTE ON [indiana_tax].[spDeleteCountyAssessorRecord] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for County Assessor Improvement Segments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Improvement Segments
-- Item: vwCountyAssessorImprovementSegments
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      County Assessor Improvement Segments
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  CountyAssessorImprovementSegment
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwCountyAssessorImprovementSegments]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwCountyAssessorImprovementSegments];
GO

CREATE VIEW [indiana_tax].[vwCountyAssessorImprovementSegments]
AS
SELECT
    c.*,
    indianataxCountyAssessorRecord_CountyAssessorRecordID.[OwnerName] AS [CountyAssessorRecord]
FROM
    [indiana_tax].[CountyAssessorImprovementSegment] AS c
INNER JOIN
    [indiana_tax].[CountyAssessorRecord] AS indianataxCountyAssessorRecord_CountyAssessorRecordID
  ON
    [c].[CountyAssessorRecordID] = indianataxCountyAssessorRecord_CountyAssessorRecordID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwCountyAssessorImprovementSegments] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for County Assessor Improvement Segments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Improvement Segments
-- Item: Permissions for vwCountyAssessorImprovementSegments
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwCountyAssessorImprovementSegments] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for County Assessor Improvement Segments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Improvement Segments
-- Item: spCreateCountyAssessorImprovementSegment
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR CountyAssessorImprovementSegment
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateCountyAssessorImprovementSegment]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateCountyAssessorImprovementSegment];
GO

CREATE PROCEDURE [indiana_tax].[spCreateCountyAssessorImprovementSegment]
    @ID uniqueidentifier = NULL,
    @CountyAssessorRecordID uniqueidentifier,
    @CardNumber_Clear bit = 0,
    @CardNumber nvarchar(10) = NULL,
    @SegmentIndex_Clear bit = 0,
    @SegmentIndex int = NULL,
    @Use_Clear bit = 0,
    @Use nvarchar(50) = NULL,
    @SqFtPerFloor_Clear bit = 0,
    @SqFtPerFloor decimal(12, 2) = NULL,
    @FloorCount_Clear bit = 0,
    @FloorCount int = NULL,
    @ReproductionCost_Clear bit = 0,
    @ReproductionCost decimal(14, 2) = NULL,
    @PhysicalDepreciationPct_Clear bit = 0,
    @PhysicalDepreciationPct decimal(9, 4) = NULL,
    @YearConstructed_Clear bit = 0,
    @YearConstructed smallint = NULL,
    @EffectiveYear_Clear bit = 0,
    @EffectiveYear smallint = NULL,
    @Condition_Clear bit = 0,
    @Condition nvarchar(10) = NULL,
    @ObsolescencePct_Clear bit = 0,
    @ObsolescencePct decimal(9, 4) = NULL,
    @RemainderValue_Clear bit = 0,
    @RemainderValue decimal(14, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[CountyAssessorImprovementSegment]
            (
                [ID],
                [CountyAssessorRecordID],
                [CardNumber],
                [SegmentIndex],
                [Use],
                [SqFtPerFloor],
                [FloorCount],
                [ReproductionCost],
                [PhysicalDepreciationPct],
                [YearConstructed],
                [EffectiveYear],
                [Condition],
                [ObsolescencePct],
                [RemainderValue]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @CountyAssessorRecordID,
                CASE WHEN @CardNumber_Clear = 1 THEN NULL ELSE ISNULL(@CardNumber, NULL) END,
                CASE WHEN @SegmentIndex_Clear = 1 THEN NULL ELSE ISNULL(@SegmentIndex, NULL) END,
                CASE WHEN @Use_Clear = 1 THEN NULL ELSE ISNULL(@Use, NULL) END,
                CASE WHEN @SqFtPerFloor_Clear = 1 THEN NULL ELSE ISNULL(@SqFtPerFloor, NULL) END,
                CASE WHEN @FloorCount_Clear = 1 THEN NULL ELSE ISNULL(@FloorCount, NULL) END,
                CASE WHEN @ReproductionCost_Clear = 1 THEN NULL ELSE ISNULL(@ReproductionCost, NULL) END,
                CASE WHEN @PhysicalDepreciationPct_Clear = 1 THEN NULL ELSE ISNULL(@PhysicalDepreciationPct, NULL) END,
                CASE WHEN @YearConstructed_Clear = 1 THEN NULL ELSE ISNULL(@YearConstructed, NULL) END,
                CASE WHEN @EffectiveYear_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveYear, NULL) END,
                CASE WHEN @Condition_Clear = 1 THEN NULL ELSE ISNULL(@Condition, NULL) END,
                CASE WHEN @ObsolescencePct_Clear = 1 THEN NULL ELSE ISNULL(@ObsolescencePct, NULL) END,
                CASE WHEN @RemainderValue_Clear = 1 THEN NULL ELSE ISNULL(@RemainderValue, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[CountyAssessorImprovementSegment]
            (
                [CountyAssessorRecordID],
                [CardNumber],
                [SegmentIndex],
                [Use],
                [SqFtPerFloor],
                [FloorCount],
                [ReproductionCost],
                [PhysicalDepreciationPct],
                [YearConstructed],
                [EffectiveYear],
                [Condition],
                [ObsolescencePct],
                [RemainderValue]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @CountyAssessorRecordID,
                CASE WHEN @CardNumber_Clear = 1 THEN NULL ELSE ISNULL(@CardNumber, NULL) END,
                CASE WHEN @SegmentIndex_Clear = 1 THEN NULL ELSE ISNULL(@SegmentIndex, NULL) END,
                CASE WHEN @Use_Clear = 1 THEN NULL ELSE ISNULL(@Use, NULL) END,
                CASE WHEN @SqFtPerFloor_Clear = 1 THEN NULL ELSE ISNULL(@SqFtPerFloor, NULL) END,
                CASE WHEN @FloorCount_Clear = 1 THEN NULL ELSE ISNULL(@FloorCount, NULL) END,
                CASE WHEN @ReproductionCost_Clear = 1 THEN NULL ELSE ISNULL(@ReproductionCost, NULL) END,
                CASE WHEN @PhysicalDepreciationPct_Clear = 1 THEN NULL ELSE ISNULL(@PhysicalDepreciationPct, NULL) END,
                CASE WHEN @YearConstructed_Clear = 1 THEN NULL ELSE ISNULL(@YearConstructed, NULL) END,
                CASE WHEN @EffectiveYear_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveYear, NULL) END,
                CASE WHEN @Condition_Clear = 1 THEN NULL ELSE ISNULL(@Condition, NULL) END,
                CASE WHEN @ObsolescencePct_Clear = 1 THEN NULL ELSE ISNULL(@ObsolescencePct, NULL) END,
                CASE WHEN @RemainderValue_Clear = 1 THEN NULL ELSE ISNULL(@RemainderValue, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwCountyAssessorImprovementSegments] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateCountyAssessorImprovementSegment] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for County Assessor Improvement Segments */

GRANT EXECUTE ON [indiana_tax].[spCreateCountyAssessorImprovementSegment] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for County Assessor Improvement Segments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Improvement Segments
-- Item: spUpdateCountyAssessorImprovementSegment
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR CountyAssessorImprovementSegment
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateCountyAssessorImprovementSegment]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateCountyAssessorImprovementSegment];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateCountyAssessorImprovementSegment]
    @ID uniqueidentifier,
    @CountyAssessorRecordID uniqueidentifier = NULL,
    @CardNumber_Clear bit = 0,
    @CardNumber nvarchar(10) = NULL,
    @SegmentIndex_Clear bit = 0,
    @SegmentIndex int = NULL,
    @Use_Clear bit = 0,
    @Use nvarchar(50) = NULL,
    @SqFtPerFloor_Clear bit = 0,
    @SqFtPerFloor decimal(12, 2) = NULL,
    @FloorCount_Clear bit = 0,
    @FloorCount int = NULL,
    @ReproductionCost_Clear bit = 0,
    @ReproductionCost decimal(14, 2) = NULL,
    @PhysicalDepreciationPct_Clear bit = 0,
    @PhysicalDepreciationPct decimal(9, 4) = NULL,
    @YearConstructed_Clear bit = 0,
    @YearConstructed smallint = NULL,
    @EffectiveYear_Clear bit = 0,
    @EffectiveYear smallint = NULL,
    @Condition_Clear bit = 0,
    @Condition nvarchar(10) = NULL,
    @ObsolescencePct_Clear bit = 0,
    @ObsolescencePct decimal(9, 4) = NULL,
    @RemainderValue_Clear bit = 0,
    @RemainderValue decimal(14, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CountyAssessorImprovementSegment]
    SET
        [CountyAssessorRecordID] = ISNULL(@CountyAssessorRecordID, [CountyAssessorRecordID]),
        [CardNumber] = CASE WHEN @CardNumber_Clear = 1 THEN NULL ELSE ISNULL(@CardNumber, [CardNumber]) END,
        [SegmentIndex] = CASE WHEN @SegmentIndex_Clear = 1 THEN NULL ELSE ISNULL(@SegmentIndex, [SegmentIndex]) END,
        [Use] = CASE WHEN @Use_Clear = 1 THEN NULL ELSE ISNULL(@Use, [Use]) END,
        [SqFtPerFloor] = CASE WHEN @SqFtPerFloor_Clear = 1 THEN NULL ELSE ISNULL(@SqFtPerFloor, [SqFtPerFloor]) END,
        [FloorCount] = CASE WHEN @FloorCount_Clear = 1 THEN NULL ELSE ISNULL(@FloorCount, [FloorCount]) END,
        [ReproductionCost] = CASE WHEN @ReproductionCost_Clear = 1 THEN NULL ELSE ISNULL(@ReproductionCost, [ReproductionCost]) END,
        [PhysicalDepreciationPct] = CASE WHEN @PhysicalDepreciationPct_Clear = 1 THEN NULL ELSE ISNULL(@PhysicalDepreciationPct, [PhysicalDepreciationPct]) END,
        [YearConstructed] = CASE WHEN @YearConstructed_Clear = 1 THEN NULL ELSE ISNULL(@YearConstructed, [YearConstructed]) END,
        [EffectiveYear] = CASE WHEN @EffectiveYear_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveYear, [EffectiveYear]) END,
        [Condition] = CASE WHEN @Condition_Clear = 1 THEN NULL ELSE ISNULL(@Condition, [Condition]) END,
        [ObsolescencePct] = CASE WHEN @ObsolescencePct_Clear = 1 THEN NULL ELSE ISNULL(@ObsolescencePct, [ObsolescencePct]) END,
        [RemainderValue] = CASE WHEN @RemainderValue_Clear = 1 THEN NULL ELSE ISNULL(@RemainderValue, [RemainderValue]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwCountyAssessorImprovementSegments] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwCountyAssessorImprovementSegments]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateCountyAssessorImprovementSegment] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the CountyAssessorImprovementSegment table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateCountyAssessorImprovementSegment]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateCountyAssessorImprovementSegment];
GO
CREATE TRIGGER [indiana_tax].trgUpdateCountyAssessorImprovementSegment
ON [indiana_tax].[CountyAssessorImprovementSegment]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CountyAssessorImprovementSegment]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[CountyAssessorImprovementSegment] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for County Assessor Improvement Segments */

GRANT EXECUTE ON [indiana_tax].[spUpdateCountyAssessorImprovementSegment] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for County Assessor Improvement Segments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Improvement Segments
-- Item: spDeleteCountyAssessorImprovementSegment
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR CountyAssessorImprovementSegment
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteCountyAssessorImprovementSegment]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteCountyAssessorImprovementSegment];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteCountyAssessorImprovementSegment]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[CountyAssessorImprovementSegment]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteCountyAssessorImprovementSegment] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for County Assessor Improvement Segments */

GRANT EXECUTE ON [indiana_tax].[spDeleteCountyAssessorImprovementSegment] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for County Assessor Improvements */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Improvements
-- Item: vwCountyAssessorImprovements
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      County Assessor Improvements
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  CountyAssessorImprovement
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwCountyAssessorImprovements]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwCountyAssessorImprovements];
GO

CREATE VIEW [indiana_tax].[vwCountyAssessorImprovements]
AS
SELECT
    c.*,
    indianataxCountyAssessorRecord_CountyAssessorRecordID.[OwnerName] AS [CountyAssessorRecord]
FROM
    [indiana_tax].[CountyAssessorImprovement] AS c
INNER JOIN
    [indiana_tax].[CountyAssessorRecord] AS indianataxCountyAssessorRecord_CountyAssessorRecordID
  ON
    [c].[CountyAssessorRecordID] = indianataxCountyAssessorRecord_CountyAssessorRecordID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwCountyAssessorImprovements] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for County Assessor Improvements */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Improvements
-- Item: Permissions for vwCountyAssessorImprovements
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwCountyAssessorImprovements] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for County Assessor Improvements */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Improvements
-- Item: spCreateCountyAssessorImprovement
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR CountyAssessorImprovement
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateCountyAssessorImprovement]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateCountyAssessorImprovement];
GO

CREATE PROCEDURE [indiana_tax].[spCreateCountyAssessorImprovement]
    @ID uniqueidentifier = NULL,
    @CountyAssessorRecordID uniqueidentifier,
    @CardNumber_Clear bit = 0,
    @CardNumber nvarchar(10) = NULL,
    @Use_Clear bit = 0,
    @Use nvarchar(50) = NULL,
    @Grade_Clear bit = 0,
    @Grade nvarchar(10) = NULL,
    @YearConstructed_Clear bit = 0,
    @YearConstructed smallint = NULL,
    @EffectiveYear_Clear bit = 0,
    @EffectiveYear smallint = NULL,
    @Condition_Clear bit = 0,
    @Condition nvarchar(10) = NULL,
    @SizeOrArea_Clear bit = 0,
    @SizeOrArea decimal(14, 2) = NULL,
    @ReproductionCost_Clear bit = 0,
    @ReproductionCost decimal(14, 2) = NULL,
    @DepreciationObsolescence_Clear bit = 0,
    @DepreciationObsolescence decimal(14, 2) = NULL,
    @RemainderValue_Clear bit = 0,
    @RemainderValue decimal(14, 2) = NULL,
    @PctComplete_Clear bit = 0,
    @PctComplete decimal(5, 2) = NULL,
    @TrendFactor_Clear bit = 0,
    @TrendFactor decimal(9, 4) = NULL,
    @TrueTaxValue_Clear bit = 0,
    @TrueTaxValue decimal(14, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[CountyAssessorImprovement]
            (
                [ID],
                [CountyAssessorRecordID],
                [CardNumber],
                [Use],
                [Grade],
                [YearConstructed],
                [EffectiveYear],
                [Condition],
                [SizeOrArea],
                [ReproductionCost],
                [DepreciationObsolescence],
                [RemainderValue],
                [PctComplete],
                [TrendFactor],
                [TrueTaxValue]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @CountyAssessorRecordID,
                CASE WHEN @CardNumber_Clear = 1 THEN NULL ELSE ISNULL(@CardNumber, NULL) END,
                CASE WHEN @Use_Clear = 1 THEN NULL ELSE ISNULL(@Use, NULL) END,
                CASE WHEN @Grade_Clear = 1 THEN NULL ELSE ISNULL(@Grade, NULL) END,
                CASE WHEN @YearConstructed_Clear = 1 THEN NULL ELSE ISNULL(@YearConstructed, NULL) END,
                CASE WHEN @EffectiveYear_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveYear, NULL) END,
                CASE WHEN @Condition_Clear = 1 THEN NULL ELSE ISNULL(@Condition, NULL) END,
                CASE WHEN @SizeOrArea_Clear = 1 THEN NULL ELSE ISNULL(@SizeOrArea, NULL) END,
                CASE WHEN @ReproductionCost_Clear = 1 THEN NULL ELSE ISNULL(@ReproductionCost, NULL) END,
                CASE WHEN @DepreciationObsolescence_Clear = 1 THEN NULL ELSE ISNULL(@DepreciationObsolescence, NULL) END,
                CASE WHEN @RemainderValue_Clear = 1 THEN NULL ELSE ISNULL(@RemainderValue, NULL) END,
                CASE WHEN @PctComplete_Clear = 1 THEN NULL ELSE ISNULL(@PctComplete, NULL) END,
                CASE WHEN @TrendFactor_Clear = 1 THEN NULL ELSE ISNULL(@TrendFactor, NULL) END,
                CASE WHEN @TrueTaxValue_Clear = 1 THEN NULL ELSE ISNULL(@TrueTaxValue, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[CountyAssessorImprovement]
            (
                [CountyAssessorRecordID],
                [CardNumber],
                [Use],
                [Grade],
                [YearConstructed],
                [EffectiveYear],
                [Condition],
                [SizeOrArea],
                [ReproductionCost],
                [DepreciationObsolescence],
                [RemainderValue],
                [PctComplete],
                [TrendFactor],
                [TrueTaxValue]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @CountyAssessorRecordID,
                CASE WHEN @CardNumber_Clear = 1 THEN NULL ELSE ISNULL(@CardNumber, NULL) END,
                CASE WHEN @Use_Clear = 1 THEN NULL ELSE ISNULL(@Use, NULL) END,
                CASE WHEN @Grade_Clear = 1 THEN NULL ELSE ISNULL(@Grade, NULL) END,
                CASE WHEN @YearConstructed_Clear = 1 THEN NULL ELSE ISNULL(@YearConstructed, NULL) END,
                CASE WHEN @EffectiveYear_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveYear, NULL) END,
                CASE WHEN @Condition_Clear = 1 THEN NULL ELSE ISNULL(@Condition, NULL) END,
                CASE WHEN @SizeOrArea_Clear = 1 THEN NULL ELSE ISNULL(@SizeOrArea, NULL) END,
                CASE WHEN @ReproductionCost_Clear = 1 THEN NULL ELSE ISNULL(@ReproductionCost, NULL) END,
                CASE WHEN @DepreciationObsolescence_Clear = 1 THEN NULL ELSE ISNULL(@DepreciationObsolescence, NULL) END,
                CASE WHEN @RemainderValue_Clear = 1 THEN NULL ELSE ISNULL(@RemainderValue, NULL) END,
                CASE WHEN @PctComplete_Clear = 1 THEN NULL ELSE ISNULL(@PctComplete, NULL) END,
                CASE WHEN @TrendFactor_Clear = 1 THEN NULL ELSE ISNULL(@TrendFactor, NULL) END,
                CASE WHEN @TrueTaxValue_Clear = 1 THEN NULL ELSE ISNULL(@TrueTaxValue, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwCountyAssessorImprovements] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateCountyAssessorImprovement] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for County Assessor Improvements */

GRANT EXECUTE ON [indiana_tax].[spCreateCountyAssessorImprovement] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for County Assessor Improvements */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Improvements
-- Item: spUpdateCountyAssessorImprovement
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR CountyAssessorImprovement
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateCountyAssessorImprovement]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateCountyAssessorImprovement];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateCountyAssessorImprovement]
    @ID uniqueidentifier,
    @CountyAssessorRecordID uniqueidentifier = NULL,
    @CardNumber_Clear bit = 0,
    @CardNumber nvarchar(10) = NULL,
    @Use_Clear bit = 0,
    @Use nvarchar(50) = NULL,
    @Grade_Clear bit = 0,
    @Grade nvarchar(10) = NULL,
    @YearConstructed_Clear bit = 0,
    @YearConstructed smallint = NULL,
    @EffectiveYear_Clear bit = 0,
    @EffectiveYear smallint = NULL,
    @Condition_Clear bit = 0,
    @Condition nvarchar(10) = NULL,
    @SizeOrArea_Clear bit = 0,
    @SizeOrArea decimal(14, 2) = NULL,
    @ReproductionCost_Clear bit = 0,
    @ReproductionCost decimal(14, 2) = NULL,
    @DepreciationObsolescence_Clear bit = 0,
    @DepreciationObsolescence decimal(14, 2) = NULL,
    @RemainderValue_Clear bit = 0,
    @RemainderValue decimal(14, 2) = NULL,
    @PctComplete_Clear bit = 0,
    @PctComplete decimal(5, 2) = NULL,
    @TrendFactor_Clear bit = 0,
    @TrendFactor decimal(9, 4) = NULL,
    @TrueTaxValue_Clear bit = 0,
    @TrueTaxValue decimal(14, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CountyAssessorImprovement]
    SET
        [CountyAssessorRecordID] = ISNULL(@CountyAssessorRecordID, [CountyAssessorRecordID]),
        [CardNumber] = CASE WHEN @CardNumber_Clear = 1 THEN NULL ELSE ISNULL(@CardNumber, [CardNumber]) END,
        [Use] = CASE WHEN @Use_Clear = 1 THEN NULL ELSE ISNULL(@Use, [Use]) END,
        [Grade] = CASE WHEN @Grade_Clear = 1 THEN NULL ELSE ISNULL(@Grade, [Grade]) END,
        [YearConstructed] = CASE WHEN @YearConstructed_Clear = 1 THEN NULL ELSE ISNULL(@YearConstructed, [YearConstructed]) END,
        [EffectiveYear] = CASE WHEN @EffectiveYear_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveYear, [EffectiveYear]) END,
        [Condition] = CASE WHEN @Condition_Clear = 1 THEN NULL ELSE ISNULL(@Condition, [Condition]) END,
        [SizeOrArea] = CASE WHEN @SizeOrArea_Clear = 1 THEN NULL ELSE ISNULL(@SizeOrArea, [SizeOrArea]) END,
        [ReproductionCost] = CASE WHEN @ReproductionCost_Clear = 1 THEN NULL ELSE ISNULL(@ReproductionCost, [ReproductionCost]) END,
        [DepreciationObsolescence] = CASE WHEN @DepreciationObsolescence_Clear = 1 THEN NULL ELSE ISNULL(@DepreciationObsolescence, [DepreciationObsolescence]) END,
        [RemainderValue] = CASE WHEN @RemainderValue_Clear = 1 THEN NULL ELSE ISNULL(@RemainderValue, [RemainderValue]) END,
        [PctComplete] = CASE WHEN @PctComplete_Clear = 1 THEN NULL ELSE ISNULL(@PctComplete, [PctComplete]) END,
        [TrendFactor] = CASE WHEN @TrendFactor_Clear = 1 THEN NULL ELSE ISNULL(@TrendFactor, [TrendFactor]) END,
        [TrueTaxValue] = CASE WHEN @TrueTaxValue_Clear = 1 THEN NULL ELSE ISNULL(@TrueTaxValue, [TrueTaxValue]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwCountyAssessorImprovements] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwCountyAssessorImprovements]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateCountyAssessorImprovement] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the CountyAssessorImprovement table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateCountyAssessorImprovement]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateCountyAssessorImprovement];
GO
CREATE TRIGGER [indiana_tax].trgUpdateCountyAssessorImprovement
ON [indiana_tax].[CountyAssessorImprovement]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CountyAssessorImprovement]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[CountyAssessorImprovement] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for County Assessor Improvements */

GRANT EXECUTE ON [indiana_tax].[spUpdateCountyAssessorImprovement] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for County Assessor Improvements */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: County Assessor Improvements
-- Item: spDeleteCountyAssessorImprovement
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR CountyAssessorImprovement
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteCountyAssessorImprovement]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteCountyAssessorImprovement];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteCountyAssessorImprovement]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[CountyAssessorImprovement]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteCountyAssessorImprovement] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for County Assessor Improvements */

GRANT EXECUTE ON [indiana_tax].[spDeleteCountyAssessorImprovement] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5492dfa5-254f-403d-bff0-24240a327a21' OR (EntityID = '28C26F32-D3D2-47D6-A066-7A12C9EFC62B' AND Name = 'CountyAssessorRecord')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5492dfa5-254f-403d-bff0-24240a327a21',
            '28C26F32-D3D2-47D6-A066-7A12C9EFC62B', -- Entity: County Assessor Improvements
            100035,
            'CountyAssessorRecord',
            'County Assessor Record',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '681ee3e7-6b3d-4b7c-bfa8-c273233c85a9' OR (EntityID = '7CE61C65-B94B-4A49-B1E2-90587C347F3C' AND Name = 'CountyAssessorRecord')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '681ee3e7-6b3d-4b7c-bfa8-c273233c85a9',
            '7CE61C65-B94B-4A49-B1E2-90587C347F3C', -- Entity: County Assessor Improvement Segments
            100035,
            'CountyAssessorRecord',
            'County Assessor Record',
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
               WHERE ID = '8653EB7C-4B20-441D-81FC-42A59F2058EA'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'FDBE9708-600D-4DF6-93F5-9F071437A9C2'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '8653EB7C-4B20-441D-81FC-42A59F2058EA'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'B8000225-D875-4ECF-AF67-556432AA6111'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '82C4C4C8-EFF2-483B-A54F-EB73A1063D1E'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '9E419905-9509-4E2B-AA52-98012EDC2602'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '7D4CEC6E-BC2E-424E-83BD-21AA53F7AADC'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'C2E04FB1-A58A-4649-8C8B-49A5527D4887'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '8653EB7C-4B20-441D-81FC-42A59F2058EA'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '8653EB7C-4B20-441D-81FC-42A59F2058EA'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = '2F3E287A-F8F5-44B9-A95D-E356AE5FF153'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'AB866649-E78D-4921-B4B1-1CA9B4652780'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'CFCC3763-AAD2-440D-B205-83E836345963'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '2F3E287A-F8F5-44B9-A95D-E356AE5FF153'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '2358E79F-BA03-413F-96ED-B2B4661DFE9E'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '2C221873-F9F7-416E-BBAE-A97514279466'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '948E510A-F640-4B5B-B538-95666DF307CB'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '60327B17-1575-425C-95E3-583BF78E26C2'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '6B00EB4E-5E52-4306-BC1C-E80CD962AF87'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'AB866649-E78D-4921-B4B1-1CA9B4652780'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '2F3E287A-F8F5-44B9-A95D-E356AE5FF153'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '2F3E287A-F8F5-44B9-A95D-E356AE5FF153'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'AB866649-E78D-4921-B4B1-1CA9B4652780'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 18 fields */

-- UPDATE Entity Field Category Info County Assessor Improvements.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D96C6965-650D-41B1-BE0A-D46EB3FF075D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvements.CountyAssessorRecordID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'County Assessor Record',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9085CF52-71FD-4A01-B7CE-1C1448DEE1E5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvements.CardNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Reference',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FDBE9708-600D-4DF6-93F5-9F071437A9C2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvements.Use 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Structure Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Structure Type',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8653EB7C-4B20-441D-81FC-42A59F2058EA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvements.Grade 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Structure Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Construction Grade',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B8000225-D875-4ECF-AF67-556432AA6111' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvements.YearConstructed 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Structure Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '82C4C4C8-EFF2-483B-A54F-EB73A1063D1E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvements.EffectiveYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Structure Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4D4B10A3-984B-471E-BC31-88786528DB32' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvements.Condition 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Structure Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Condition Rating',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9E419905-9509-4E2B-AA52-98012EDC2602' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvements.SizeOrArea 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Structure Measurements',
   GeneratedFormSection = 'Category',
   DisplayName = 'Size or Area',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7D4CEC6E-BC2E-424E-83BD-21AA53F7AADC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvements.ReproductionCost 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Valuation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '433814E1-6DA7-4B24-858A-17BA70E6EF1C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvements.DepreciationObsolescence 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Depreciation/Obsolescence',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A6848516-2059-48C6-BD73-0CA2CFBFFA2A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvements.RemainderValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Valuation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BBB49A4F-48F5-47E2-AEEE-74FB0EA605BF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvements.PctComplete 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Structure Measurements',
   GeneratedFormSection = 'Category',
   DisplayName = 'Percent Complete',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'ACA970D2-F813-4821-BE70-B24AA9775BA6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvements.TrendFactor 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Valuation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A3B7EA50-DF8C-45B9-A82B-661172CEB284' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvements.TrueTaxValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Valuation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C2E04FB1-A58A-4649-8C8B-49A5527D4887' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvements.CountyAssessorRecord 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Reference',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Record',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5492DFA5-254F-403D-BFF0-24240A327A21' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvements.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A97B0150-5813-4B04-BEA7-FF3ADDD41475' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvements.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8D74BCFA-7C44-4369-B5CB-4FDEFF338105' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-building */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-building', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '28C26F32-D3D2-47D6-A066-7A12C9EFC62B';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('3091a4a2-6f4c-4e91-9c6d-caf62695e864', '28C26F32-D3D2-47D6-A066-7A12C9EFC62B', 'FieldCategoryInfo', '{"Property Reference":{"icon":"fa fa-link","description":"References and identifiers linking improvement to parcel assessment record and card"},"Structure Characteristics":{"icon":"fa fa-cube","description":"Physical attributes of the structure including type, grade, condition, and age"},"Structure Measurements":{"icon":"fa fa-ruler-combined","description":"Dimensional and size measurements of the improvement"},"Assessment Valuation":{"icon":"fa fa-dollar-sign","description":"Assessed values including cost, depreciation, and final tax value"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('1caf24ea-4a30-4aea-a394-7b753ac69f5c', '28C26F32-D3D2-47D6-A066-7A12C9EFC62B', 'FieldCategoryIcons', '{"Property Reference":"fa fa-link","Structure Characteristics":"fa fa-cube","Structure Measurements":"fa fa-ruler-combined","Assessment Valuation":"fa fa-dollar-sign","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '28C26F32-D3D2-47D6-A066-7A12C9EFC62B';

/* Set categories for 18 fields */

-- UPDATE Entity Field Category Info County Assessor Improvement Segments.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9357411A-06D4-44B8-9FA5-5D3BD4AF6A25' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvement Segments.CountyAssessorRecordID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   DisplayName = 'County Assessor Record',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9930ECBB-F0C5-4828-9388-EC19094C444D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvement Segments.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C26E8D55-28AB-4B0F-A936-16F77DC1E060' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvement Segments.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1B08FABF-156A-496E-9E17-13981DA80F91' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvement Segments.CountyAssessorRecord 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '681EE3E7-6B3D-4B7C-BFA8-C273233C85A9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvement Segments.CardNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Segment Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AB866649-E78D-4921-B4B1-1CA9B4652780' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvement Segments.SegmentIndex 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Segment Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CFCC3763-AAD2-440D-B205-83E836345963' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvement Segments.Use 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Segment Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Use Classification',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2F3E287A-F8F5-44B9-A95D-E356AE5FF153' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvement Segments.SqFtPerFloor 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Size and Area Calculation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Square Feet Per Floor',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2358E79F-BA03-413F-96ED-B2B4661DFE9E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvement Segments.FloorCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Size and Area Calculation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2C221873-F9F7-416E-BBAE-A97514279466' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvement Segments.TotalSqFt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Size and Area Calculation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Total Square Feet',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '948E510A-F640-4B5B-B538-95666DF307CB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvement Segments.YearConstructed 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Construction and Condition',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '60327B17-1575-425C-95E3-583BF78E26C2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvement Segments.EffectiveYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Construction and Condition',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '58713B69-2FDB-4B68-8797-7E3B5B79540F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvement Segments.Condition 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Construction and Condition',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6B00EB4E-5E52-4306-BC1C-E80CD962AF87' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvement Segments.ReproductionCost 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Cost and Valuation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F10A3CC8-1C1C-4C1F-8521-D70913FFF94C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvement Segments.PhysicalDepreciationPct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Cost and Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Physical Depreciation Percentage',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '538EDB45-CE7F-474A-B6BC-4809361CD800' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvement Segments.ObsolescencePct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Cost and Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Obsolescence Percentage',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1F9A3A0C-AAA6-47CB-85B4-5A666C2C9E86' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Improvement Segments.RemainderValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Cost and Valuation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BA0469F2-82A1-41EE-82DE-C072786F3076' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-ruler-combined */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-ruler-combined', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '7CE61C65-B94B-4A49-B1E2-90587C347F3C';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('f6d1b14f-8593-450c-b0d8-9849df63b448', '7CE61C65-B94B-4A49-B1E2-90587C347F3C', 'FieldCategoryInfo', '{"Segment Identification":{"icon":"fa fa-tag","description":"Segment source document, position, and use classification"},"Size and Area Calculation":{"icon":"fa fa-ruler-combined","description":"Square footage measurements per floor, floor count, and computed total area"},"Construction and Condition":{"icon":"fa fa-hammer","description":"Year built, effective year, and condition rating for depreciation modeling"},"Cost and Valuation":{"icon":"fa fa-dollar-sign","description":"Reproduction cost, depreciation, obsolescence, and final assessed value"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed identifiers, audit timestamps, and related entity references"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('b581ba6a-c8c6-4fdc-8363-31c68b729885', '7CE61C65-B94B-4A49-B1E2-90587C347F3C', 'FieldCategoryIcons', '{"Segment Identification":"fa fa-tag","Size and Area Calculation":"fa fa-ruler-combined","Construction and Condition":"fa fa-hammer","Cost and Valuation":"fa fa-dollar-sign","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '7CE61C65-B94B-4A49-B1E2-90587C347F3C';

/* Set categories for 44 fields */

-- UPDATE Entity Field Category Info County Assessor Records.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DD51C417-EBBC-487C-A05B-6D2C6D00700B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '194EF8B1-9C31-47EB-AD0A-2D3A0C37A263' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.CountyNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '23D122B6-FB91-40BC-8B0F-022A898F57A3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.CountyParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '53EDF39B-AC09-436A-8019-43453AE834AD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.SourceRegistryID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F6CD79C7-FE9D-46B3-B8D4-9EFF39C23DF6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.OwnerName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '57AE271B-AF4B-4719-A650-D447A7E1BEA7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.OwnerAddress 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoAddress',
   CodeType = NULL
WHERE 
   ID = '3BAC1919-5C39-4E29-9B2F-ED4FB1B880C2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.OwnerCity 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoCity',
   CodeType = NULL
WHERE 
   ID = '56690BB9-DACF-4A46-81AF-3AA95F283E06' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.OwnerState 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoStateProvince',
   CodeType = NULL
WHERE 
   ID = '50A1EECD-D0EA-4141-9742-26944141C4C7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.OwnerZip 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoPostalCode',
   CodeType = NULL
WHERE 
   ID = 'FD22DDBF-DF66-4925-B653-21657F8AE174' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.PropertyClass 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '30E498DB-FA9C-4A2D-9DF8-7B64AA21AAB7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.PropertySubClassDescription 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Property Subclass Description',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '53BDB1CC-5888-4353-8127-8B953D17BBA7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.Neighborhood 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B27FE1DB-4312-4F0A-A3E3-A79F05939209' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.TaxDistrictID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '93473612-8B46-4A54-996A-E263FFA61067' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.LegalDescription 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '09B4786E-CE22-4BB6-8AC0-BA4DBB8C16A5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.Acreage 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '536593F3-F6A8-4D91-AAA6-A3FDF6052460' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.EstimatedSqFt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Estimated Sq Ft',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F60AA594-B74D-4C6A-96F9-EED47A6E13E6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.SqFtSource 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Sq Ft Source',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AE00A369-7914-494B-8C84-9306BC2F3844' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.YearBuilt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CFD0FAF2-441D-44BD-AFB2-26FAE9F95DAD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.Status 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E2325162-DF08-46F5-B677-8C9188719C3C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.AssessedLandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '89666441-C26B-41FA-B11A-0DD8B7CC6534' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.AssessedImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8E4B39BF-CBDA-46A1-8313-3B63E405A7A5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.AssessedTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B6B555DF-07FE-4B07-A928-FE62A56A0DA9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.SourceModDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F2F8A630-5272-4053-8B7B-BD8C59EA2325' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.RetrievedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9CA4BD8D-7B48-463D-895C-F6EEB8A1165D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.LastAssessmentChangeDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '78C0D405-E2F3-4B36-8B4C-06B1C2BFD865' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.ReportRetrievedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '75DAE713-17D4-4707-9201-2C8E4D6B6B18' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.TaxYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9B8D25BA-912A-477A-9C64-13DA22293CDC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.GrossAssessment 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '26C65A1B-27DD-4652-B22A-3E32C6826249' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.DeductionsExemptionsTotal 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Deductions Exemptions Total',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A3A83D90-FC2E-4CC9-BAAB-13C17489C495' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.NetAssessment 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '918D4BEA-B7F0-42C9-B64B-32DA83D2E136' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.TaxRate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '10CBF6C8-92F0-451A-891D-37A31F5794B8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.NetAnnualTax 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B0785BB5-BE9B-4548-976F-6E9B32F89225' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.CurrentTaxDue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3215AAC4-A1AD-46F2-81A1-20FCFED3C15E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.DeedType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '06D62BBF-5E86-4997-9141-86F5005B6049' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.DeedDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B45FFEB3-CA05-4DFC-8939-9F38752C252D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.FileDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8318AEC7-FEAE-4C04-8918-30CCC433D69F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source Documents',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9E34B634-D66C-4425-A55E-B3C8CCA194FF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '348ACAEB-56DF-4662-808D-17E3E40EB851' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9BBB043A-91D5-4512-9FE9-79E6BAA3286D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9074B95F-478B-4607-A95A-6E0E5F471604' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.SourceRegistry 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C75DBD1B-A825-4C94-B7C2-32ED88D88E88' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.${flyway:defaultSchema}_Latitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoLatitude',
   CodeType = NULL
WHERE 
   ID = '6B59A92E-022F-4994-86CB-CBC4A186E4F6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info County Assessor Records.${flyway:defaultSchema}_Longitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoLongitude',
   CodeType = NULL
WHERE 
   ID = 'DE75612B-4F1A-4529-8C33-AFDF5CBD63B7' AND AutoUpdateCategory = 1;

/* Update FieldCategoryInfo setting for entity */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Source Documents":{"icon":"fa fa-file-pdf","description":"Links to extracted Property Record Card PDF documents and their content"}}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND [Name] = 'FieldCategoryInfo';

/* Update FieldCategoryIcons setting (legacy) */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Source Documents":"fa fa-file-pdf"}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = '43815D48-5A63-4FF9-BC25-232DBFB790FE' AND [Name] = 'FieldCategoryIcons';

