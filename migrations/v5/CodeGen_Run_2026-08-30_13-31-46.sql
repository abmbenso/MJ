/* SQL generated to create new entity Comparable Assessment Sets */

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
         'f6c3c1ce-9cf5-45ce-9ad1-e62c2b09d91d',
         'Comparable Assessment Sets',
         NULL,
         'A comparable-assessments (uniformity / equity) workup for one subject parcel: the ranked Neighborhood and County-wide lists of physically similar properties, the analyst''s include/exclude choices (ComparableAssessmentMember), and the headline per-unit comparison. Design: Indiana_Tax_Expert/docs/proposals/comparable-assessments.md.',
         NULL,
         'ComparableAssessmentSet',
         'vwComparableAssessmentSets',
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

/* SQL generated to add new entity Comparable Assessment Sets to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', 'f6c3c1ce-9cf5-45ce-9ad1-e62c2b09d91d', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Comparable Assessment Sets for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('f6c3c1ce-9cf5-45ce-9ad1-e62c2b09d91d', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Comparable Assessment Sets for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('f6c3c1ce-9cf5-45ce-9ad1-e62c2b09d91d', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Comparable Assessment Sets for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('f6c3c1ce-9cf5-45ce-9ad1-e62c2b09d91d', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity Comparable Assessment Members */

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
         'c8c0b4f9-211d-41fb-af2e-5169bd8aba43',
         'Comparable Assessment Members',
         NULL,
         'One comparable property within a ComparableAssessmentSet: its similarity score + component deltas, the analyst''s include flag, and a snapshot of its physical attributes and value tracks (Original / Appealed / Effective) for the set''s focus year.',
         NULL,
         'ComparableAssessmentMember',
         'vwComparableAssessmentMembers',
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

/* SQL generated to add new entity Comparable Assessment Members to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', 'c8c0b4f9-211d-41fb-af2e-5169bd8aba43', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Comparable Assessment Members for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('c8c0b4f9-211d-41fb-af2e-5169bd8aba43', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Comparable Assessment Members for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('c8c0b4f9-211d-41fb-af2e-5169bd8aba43', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Comparable Assessment Members for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('c8c0b4f9-211d-41fb-af2e-5169bd8aba43', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to drop default existing default constraints in entity indiana_tax.ComparableAssessmentMember */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'ComparableAssessmentMember'
AND c.name = '__mj_CreatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[ComparableAssessmentMember] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_CreatedAt in entity indiana_tax.ComparableAssessmentMember */
ALTER TABLE [indiana_tax].[ComparableAssessmentMember] ADD CONSTRAINT [DF_indiana_tax_ComparableAssessmentMember___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.ComparableAssessmentMember */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'ComparableAssessmentMember'
AND c.name = '__mj_UpdatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[ComparableAssessmentMember] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_UpdatedAt in entity indiana_tax.ComparableAssessmentMember */
ALTER TABLE [indiana_tax].[ComparableAssessmentMember] ADD CONSTRAINT [DF_indiana_tax_ComparableAssessmentMember___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.ComparableAssessmentSet */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'ComparableAssessmentSet'
AND c.name = '__mj_CreatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[ComparableAssessmentSet] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_CreatedAt in entity indiana_tax.ComparableAssessmentSet */
ALTER TABLE [indiana_tax].[ComparableAssessmentSet] ADD CONSTRAINT [DF_indiana_tax_ComparableAssessmentSet___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.ComparableAssessmentSet */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'ComparableAssessmentSet'
AND c.name = '__mj_UpdatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[ComparableAssessmentSet] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_UpdatedAt in entity indiana_tax.ComparableAssessmentSet */
ALTER TABLE [indiana_tax].[ComparableAssessmentSet] ADD CONSTRAINT [DF_indiana_tax_ComparableAssessmentSet___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];

/* SQL text to insert 52 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c7859763-1c5f-4fb8-a2cf-fc5d927da4ce' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c7859763-1c5f-4fb8-a2cf-fc5d927da4ce',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'fce14f70-f883-492e-8478-4e84f73c88d9' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'ComparableAssessmentSetID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'fce14f70-f883-492e-8478-4e84f73c88d9',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100002,
            'ComparableAssessmentSetID',
            'Comparable Assessment Set ID',
            'The set this comp belongs to.',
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
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '176a3cce-19a1-4a01-957e-900ce879e39e' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'ComparableParcelID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '176a3cce-19a1-4a01-957e-900ce879e39e',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100003,
            'ComparableParcelID',
            'Comparable Parcel ID',
            'The comparable parcel.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0ae427eb-df47-4cc5-9519-f1078662fd57' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'GeographyBucket')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0ae427eb-df47-4cc5-9519-f1078662fd57',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100004,
            'GeographyBucket',
            'Geography Bucket',
            'Which list this comp came from: Neighborhood (same code, ungated) or County (county-wide, strict physical gate).',
            'nvarchar',
            28,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '637875cc-9395-412f-9071-2f6f6df63e0e' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'SimilarityScore')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '637875cc-9395-412f-9071-2f6f6df63e0e',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100005,
            'SimilarityScore',
            'Similarity Score',
            'Weighted physical-similarity distance (lower = more similar).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '80439413-4691-4b37-bc0a-d536727c9850' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'SizeLnRatio')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '80439413-4691-4b37-bc0a-d536727c9850',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100006,
            'SizeLnRatio',
            'Size Ln Ratio',
            'abs(ln(subject building SF / comp building SF)) -- the size-match component, exposed for review.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '27cc03bb-f27d-4a92-a789-528b21aca7fd' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'EffectiveYearDelta')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '27cc03bb-f27d-4a92-a789-528b21aca7fd',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100007,
            'EffectiveYearDelta',
            'Effective Year Delta',
            'abs(subject effective year - comp effective year).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b7264c70-75e5-4ef6-83ab-f1428f365f7d' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'GradeDelta')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b7264c70-75e5-4ef6-83ab-f1428f365f7d',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100008,
            'GradeDelta',
            'Grade Delta',
            'abs difference of the mapped grade ordinal (C=3, C+=3.33, B=4, ...).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'fc674535-60bb-466c-8c83-90d8c96ad7cf' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'ClassMatchLevel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'fc674535-60bb-466c-8c83-90d8c96ad7cf',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100009,
            'ClassMatchLevel',
            'Class Match Level',
            'How closely the state class codes match: exact (5-digit), 3-digit, or group-only.',
            'nvarchar',
            24,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6c34ce9d-6541-4d41-b586-7cfd7ffc326e' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'SimilarityBreakdown')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6c34ce9d-6541-4d41-b586-7cfd7ffc326e',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100010,
            'SimilarityBreakdown',
            'Similarity Breakdown',
            'JSON: the full weighted-component breakdown behind SimilarityScore.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '88ffec94-09d8-4f14-9179-729fde051f0e' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'IsSelected')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '88ffec94-09d8-4f14-9179-729fde051f0e',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100011,
            'IsSelected',
            'Is Selected',
            'Analyst''s choice: is this comp included in the headline mean/median? Builder seeds this (Neighborhood + gated County members start selected).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bdccb8fd-b9b7-4fbe-b413-a3d86cf29e7a' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'SortOrder')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bdccb8fd-b9b7-4fbe-b413-a3d86cf29e7a',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100012,
            'SortOrder',
            'Sort Order',
            'Display order within the bucket (1 = most similar).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '031ab1d1-c2cf-4f35-91c7-efc0abf9ed7f' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'AnalystNote')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '031ab1d1-c2cf-4f35-91c7-efc0abf9ed7f',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100013,
            'AnalystNote',
            'Analyst Note',
            'Free-text note on this comp (why kept / dropped).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0341c610-d489-4b01-805d-d13a2c74e0a6' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'ComparableBuildingSqFt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0341c610-d489-4b01-805d-d13a2c74e0a6',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100014,
            'ComparableBuildingSqFt',
            'Comparable Building Sq Ft',
            'Snapshot: comp building SF at generation time.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c8c40f6e-4fec-4854-91a1-6a5bf631a7a0' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'ComparableUnitCount')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c8c40f6e-4fec-4854-91a1-6a5bf631a7a0',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100015,
            'ComparableUnitCount',
            'Comparable Unit Count',
            'Snapshot: comp unit count (trustworthy-filtered) at generation time.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7650df70-126e-4283-909a-127bb37f8efa' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'ComparableEffectiveYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7650df70-126e-4283-909a-127bb37f8efa',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100016,
            'ComparableEffectiveYear',
            'Comparable Effective Year',
            'Snapshot: comp effective year.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a2a86dd0-91c2-4545-a578-26ab55a96ff7' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'ComparableGradeCode')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a2a86dd0-91c2-4545-a578-26ab55a96ff7',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100017,
            'ComparableGradeCode',
            'Comparable Grade Code',
            'Snapshot: comp grade code.',
            'nvarchar',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '613dfb38-2335-4b01-856c-f92e7cae056d' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'DenomValue')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '613dfb38-2335-4b01-856c-f92e7cae056d',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100018,
            'DenomValue',
            'Denom Value',
            'The comp''s own denominator for the set''s unit of comparison.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3f732398-e13f-499f-b38d-bb716d57584f' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'OriginalAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3f732398-e13f-499f-b38d-bb716d57584f',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100019,
            'OriginalAV',
            'Original AV',
            'Comp as-noticed Original total AV for the focus year.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1e702f92-6745-411b-8d26-f17a84d7a68f' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'AppealedAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1e702f92-6745-411b-8d26-f17a84d7a68f',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100020,
            'AppealedAV',
            'Appealed AV',
            'Comp appealed total AV for the focus year (PTABOA After or IBTR/Final determination), NULL if the comp did not appeal that year.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '21e2026e-8651-4b04-a200-9e5ae811b6d7' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'AppealLevel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '21e2026e-8651-4b04-a200-9e5ae811b6d7',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100021,
            'AppealLevel',
            'Appeal Level',
            'Level the appealed value came from: PTABOA or IBTR/Final.',
            'nvarchar',
            32,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4ebfb81e-6424-480d-918f-19ab19fe0341' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'AppealPctChange')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4ebfb81e-6424-480d-918f-19ab19fe0341',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100022,
            'AppealPctChange',
            'Appeal Pct Change',
            'Percent change of the appealed value vs the pre-appeal base (negative = reduction).',
            'decimal',
            5,
            7,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ae1a175d-c60a-466c-87f8-495d3be6345c' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'AppealRepresentative')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ae1a175d-c60a-466c-87f8-495d3be6345c',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100023,
            'AppealRepresentative',
            'Appeal Representative',
            'Tax representative of record on the comp''s appeal, if any.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a4f709cb-0d45-47ee-89d6-ca017ae8890f' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'EffectiveAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a4f709cb-0d45-47ee-89d6-ca017ae8890f',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100024,
            'EffectiveAV',
            'Effective AV',
            'Comp Effective total AV for the focus year (Appealed if present else Original).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '80a29b10-a12b-44c0-8066-6f9dcd2be29b' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'OriginalPerUnit')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '80a29b10-a12b-44c0-8066-6f9dcd2be29b',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100025,
            'OriginalPerUnit',
            'Original Per Unit',
            'OriginalAV / DenomValue.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c83384a5-628f-44bc-b5db-ae16bbb83fcf' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'EffectivePerUnit')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c83384a5-628f-44bc-b5db-ae16bbb83fcf',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100026,
            'EffectivePerUnit',
            'Effective Per Unit',
            'EffectiveAV / DenomValue -- the value that flows into the headline mean/median when IsSelected.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6a41c9ac-53dc-4c22-9396-c967f25168d6' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6a41c9ac-53dc-4c22-9396-c967f25168d6',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6e00375b-6365-43f6-9e42-6cad4dcae992' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6e00375b-6365-43f6-9e42-6cad4dcae992',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a485944e-e3ce-491a-ab13-28a2b7257fa9' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a485944e-e3ce-491a-ab13-28a2b7257fa9',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '490bd9cc-70c9-4a31-bac5-293a3271b71f' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'SubjectParcelID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '490bd9cc-70c9-4a31-bac5-293a3271b71f',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100002,
            'SubjectParcelID',
            'Subject Parcel ID',
            'The subject parcel being analysed.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '04fd468d-ed07-44a8-a6fd-f5022e9c8e3c' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'FocusYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '04fd468d-ed07-44a8-a6fd-f5022e9c8e3c',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100003,
            'FocusYear',
            'Focus Year',
            'The assessment year the per-unit comparison is struck for.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f7a39988-fe91-459c-a1ee-3d493b8bc105' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'MethodologyVersion')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f7a39988-fe91-459c-a1ee-3d493b8bc105',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100004,
            'MethodologyVersion',
            'Methodology Version',
            'Version tag for the builder logic that produced this set (e.g. "comps-v1-2026-08-30"). Lets a re-run replace its own set without touching an earlier method''s.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f67af756-8947-49fe-bbdf-43c16d2ef1e1' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'PropertyTypeGroup')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f67af756-8947-49fe-bbdf-43c16d2ef1e1',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100005,
            'PropertyTypeGroup',
            'Property Type Group',
            'Rolled-up property category the comp pool was drawn from.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '905dbb07-baab-40f8-ab2f-9d79aaa65ce7' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'UnitOfComparison')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '905dbb07-baab-40f8-ab2f-9d79aaa65ce7',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100006,
            'UnitOfComparison',
            'Unit Of Comparison',
            'Unit of comparison: $/SF (default), $/unit (multifamily with a trustworthy unit count), or $/acre (land).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ac662fca-2b6d-45d9-a9a5-40d06722451c' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'HeadlineTrack')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ac662fca-2b6d-45d9-a9a5-40d06722451c',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100007,
            'HeadlineTrack',
            'Headline Track',
            'Which value track drives the headline: Original (as-noticed), Appealed (post-PTABOA/IBTR), or Effective (Appealed if present else Original). Default Effective -- the hardest benchmark for the county to rebut.',
            'nvarchar',
            20,
            0,
            0,
            0,
            'Effective',
            0,
            1,
            0,
            0,
            NULL,
            NULL,
            0,
            0,
            0,
            0,
            0,
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c8acf4d6-d2ee-43b5-998f-e6d4e4f8881e' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'SubjectDenomValue')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c8acf4d6-d2ee-43b5-998f-e6d4e4f8881e',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100008,
            'SubjectDenomValue',
            'Subject Denom Value',
            'The subject''s denominator for the unit of comparison (building SF, unit count, or acres).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '302f9e45-14fb-42c5-b693-ecc53923ca43' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'SubjectOriginalAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '302f9e45-14fb-42c5-b693-ecc53923ca43',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100009,
            'SubjectOriginalAV',
            'Subject Original AV',
            'Subject as-noticed Original total AV for the focus year.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '81af29b0-0820-4be9-870a-afd31c6c778c' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'SubjectEffectiveAV')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '81af29b0-0820-4be9-870a-afd31c6c778c',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100010,
            'SubjectEffectiveAV',
            'Subject Effective AV',
            'Subject Effective total AV for the focus year (Appealed if the subject itself has a PTABOA/IBTR result, else Original).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7ce6c67e-8328-43ab-a267-bb7d0b7274f9' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'SubjectPerUnitEffective')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7ce6c67e-8328-43ab-a267-bb7d0b7274f9',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100011,
            'SubjectPerUnitEffective',
            'Subject Per Unit Effective',
            'SubjectEffectiveAV / SubjectDenomValue -- the number the comp means/medians are measured against.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f623b737-b9f8-4210-bb72-06727b600113' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'NeighborhoodCode')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f623b737-b9f8-4210-bb72-06727b600113',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100012,
            'NeighborhoodCode',
            'Neighborhood Code',
            'The subject''s CountyAssessorRecord.Neighborhood code -- the pool for the Neighborhood list.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3378c931-3ea1-4938-970d-8839408d7261' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'NeighborhoodCompCount')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3378c931-3ea1-4938-970d-8839408d7261',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100013,
            'NeighborhoodCompCount',
            'Neighborhood Comp Count',
            'Count of Neighborhood-list members with a usable per-unit value (basis for the mean/median).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5ee47918-6ebc-4cdc-9761-c60b23f790db' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'NeighborhoodMeanPerUnit')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5ee47918-6ebc-4cdc-9761-c60b23f790db',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100014,
            'NeighborhoodMeanPerUnit',
            'Neighborhood Mean Per Unit',
            'Mean Effective per-unit value across the Neighborhood list (focus year). Can mislead when the neighborhood is thin and building sizes vary widely -- prefer the median.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f258f061-68b1-4452-8b81-a7970deeec6a' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'NeighborhoodMedianPerUnit')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f258f061-68b1-4452-8b81-a7970deeec6a',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100015,
            'NeighborhoodMedianPerUnit',
            'Neighborhood Median Per Unit',
            'Median Effective per-unit value across the Neighborhood list (focus year).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f63fe8d4-ac5b-4467-a033-eb37548f333d' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'CountyCompCount')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f63fe8d4-ac5b-4467-a033-eb37548f333d',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100016,
            'CountyCompCount',
            'County Comp Count',
            'Count of County-list members with a usable per-unit value.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1303ec75-0cc2-4a43-a870-38b64772c2b2' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'CountyMeanPerUnit')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1303ec75-0cc2-4a43-a870-38b64772c2b2',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100017,
            'CountyMeanPerUnit',
            'County Mean Per Unit',
            'Mean Effective per-unit value across the County-wide list (focus year).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e9fe55f9-fbe2-4e72-9310-eb34424712b7' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'CountyMedianPerUnit')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e9fe55f9-fbe2-4e72-9310-eb34424712b7',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100018,
            'CountyMedianPerUnit',
            'County Median Per Unit',
            'Median Effective per-unit value across the County-wide list (focus year).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'acfb090d-2f00-4641-8dc8-9a6a128a5b42' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'SubjectPercentile')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'acfb090d-2f00-4641-8dc8-9a6a128a5b42',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100019,
            'SubjectPercentile',
            'Subject Percentile',
            'Percentile the subject''s per-unit value sits at within the combined comp set (0-100; higher = more over-assessed relative to peers).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '56d5fd56-f31a-4e9f-9f4f-f67b286f3478' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'Status')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '56d5fd56-f31a-4e9f-9f4f-f67b286f3478',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100020,
            'Status',
            'Status',
            'Draft (builder output, not yet reviewed) or Final (analyst has reviewed the selections).',
            'nvarchar',
            20,
            0,
            0,
            0,
            'Draft',
            0,
            1,
            0,
            0,
            NULL,
            NULL,
            0,
            0,
            0,
            0,
            0,
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '93c5e416-7d67-4406-92b4-8947a87a2bcc' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'AnalystNote')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '93c5e416-7d67-4406-92b4-8947a87a2bcc',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100021,
            'AnalystNote',
            'Analyst Note',
            'Free-text analyst / agent notes on the set.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6d54ddad-bff0-425e-9eb0-65044dd86145' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'GeneratedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6d54ddad-bff0-425e-9eb0-65044dd86145',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100022,
            'GeneratedAt',
            'Generated At',
            'When the builder generated this set.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'dde3a35d-5b3a-4ddd-8e94-78555083c487' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'dde3a35d-5b3a-4ddd-8e94-78555083c487',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100023,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '18d64f39-208c-43e3-b6c9-27a67cdcc05f' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '18d64f39-208c-43e3-b6c9-27a67cdcc05f',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100024,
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

/* SQL text to insert entity field value with ID 61439a12-9a0b-4a61-accc-1c877c1e5faf */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('61439a12-9a0b-4a61-accc-1c877c1e5faf', '905DBB07-BAAB-40F8-AB2F-9D79AAA65CE7', 1, '$/SF', '$/SF', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 351ea8a7-b75e-4a18-bbb2-6c2c5f22b834 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('351ea8a7-b75e-4a18-bbb2-6c2c5f22b834', '905DBB07-BAAB-40F8-AB2F-9D79AAA65CE7', 2, '$/acre', '$/acre', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID ad6d807f-559c-4d6e-aff2-5ecabaecd6e9 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('ad6d807f-559c-4d6e-aff2-5ecabaecd6e9', '905DBB07-BAAB-40F8-AB2F-9D79AAA65CE7', 3, '$/unit', '$/unit', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 905DBB07-BAAB-40F8-AB2F-9D79AAA65CE7 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='905DBB07-BAAB-40F8-AB2F-9D79AAA65CE7';

/* SQL text to insert entity field value with ID 08ab911b-517e-448d-a5d3-ced08d409b44 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('08ab911b-517e-448d-a5d3-ced08d409b44', 'AC662FCA-2B6D-45D9-A9A5-40D06722451C', 1, 'Appealed', 'Appealed', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID f22bb8ce-5d9a-49d4-834e-29f3b8e33858 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('f22bb8ce-5d9a-49d4-834e-29f3b8e33858', 'AC662FCA-2B6D-45D9-A9A5-40D06722451C', 2, 'Effective', 'Effective', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID e583e302-bba3-4d4d-9fa0-355bf09e8396 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('e583e302-bba3-4d4d-9fa0-355bf09e8396', 'AC662FCA-2B6D-45D9-A9A5-40D06722451C', 3, 'Original', 'Original', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID AC662FCA-2B6D-45D9-A9A5-40D06722451C */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='AC662FCA-2B6D-45D9-A9A5-40D06722451C';

/* SQL text to insert entity field value with ID 66a2c8d1-0855-4b14-b50f-a967e48a30bd */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('66a2c8d1-0855-4b14-b50f-a967e48a30bd', '56D5FD56-F31A-4E9F-9F4F-F67B286F3478', 1, 'Draft', 'Draft', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID e7655886-8220-4a93-b483-0e720678b961 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('e7655886-8220-4a93-b483-0e720678b961', '56D5FD56-F31A-4E9F-9F4F-F67B286F3478', 2, 'Final', 'Final', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 56D5FD56-F31A-4E9F-9F4F-F67B286F3478 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='56D5FD56-F31A-4E9F-9F4F-F67B286F3478';

/* SQL text to insert entity field value with ID aaf685a6-911f-4f65-b5d2-6e2e13223e84 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('aaf685a6-911f-4f65-b5d2-6e2e13223e84', '0AE427EB-DF47-4CC5-9519-F1078662FD57', 1, 'County', 'County', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 9545b993-27b2-4073-b760-60b8cc654fb8 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('9545b993-27b2-4073-b760-60b8cc654fb8', '0AE427EB-DF47-4CC5-9519-F1078662FD57', 2, 'Neighborhood', 'Neighborhood', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 0AE427EB-DF47-4CC5-9519-F1078662FD57 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='0AE427EB-DF47-4CC5-9519-F1078662FD57';

/* SQL text to insert entity field value with ID c32e212e-b04a-4875-abd9-7192e256c8fe */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('c32e212e-b04a-4875-abd9-7192e256c8fe', 'FC674535-60BB-466C-8C83-90D8C96AD7CF', 1, '3-digit', '3-digit', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID a8aa3d72-7933-4395-888c-6d8024e280fe */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('a8aa3d72-7933-4395-888c-6d8024e280fe', 'FC674535-60BB-466C-8C83-90D8C96AD7CF', 2, 'exact', 'exact', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 356bd0c7-b156-4269-abd6-7daddfbf52e9 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('356bd0c7-b156-4269-abd6-7daddfbf52e9', 'FC674535-60BB-466C-8C83-90D8C96AD7CF', 3, 'group-only', 'group-only', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID FC674535-60BB-466C-8C83-90D8C96AD7CF */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='FC674535-60BB-466C-8C83-90D8C96AD7CF';


/* Create Entity Relationship: Parcels -> Comparable Assessment Sets (One To Many via SubjectParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'aa2cc06b-e899-4e2e-9d88-7e30d04cf2c9'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('aa2cc06b-e899-4e2e-9d88-7e30d04cf2c9', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', 'SubjectParcelID', 'One To Many', 1, 1, 12, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Parcels -> Comparable Assessment Members (One To Many via ComparableParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '75f655c7-0ec3-40fd-b8a9-814e96d6f899'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('75f655c7-0ec3-40fd-b8a9-814e96d6f899', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', 'ComparableParcelID', 'One To Many', 1, 1, 13, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Comparable Assessment Sets -> Comparable Assessment Members (One To Many via ComparableAssessmentSetID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'e5e93b41-8fbe-48cc-8296-c1c430b65764'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('e5e93b41-8fbe-48cc-8296-c1c430b65764', 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', 'ComparableAssessmentSetID', 'One To Many', 1, 1, 1, GETUTCDATE(), GETUTCDATE())
   END;

/* Index for Foreign Keys for ComparableAssessmentMember */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Comparable Assessment Members
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ComparableAssessmentSetID in table ComparableAssessmentMember
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ComparableAssessmentMember_ComparableAssessmentSetID' 
    AND object_id = OBJECT_ID('[indiana_tax].[ComparableAssessmentMember]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ComparableAssessmentMember_ComparableAssessmentSetID ON [indiana_tax].[ComparableAssessmentMember] ([ComparableAssessmentSetID]);

-- Index for foreign key ComparableParcelID in table ComparableAssessmentMember
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ComparableAssessmentMember_ComparableParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[ComparableAssessmentMember]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ComparableAssessmentMember_ComparableParcelID ON [indiana_tax].[ComparableAssessmentMember] ([ComparableParcelID]);

/* SQL text to update entity field related entity name field map for entity field ID 176A3CCE-19A1-4A01-957E-900CE879E39E */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='176A3CCE-19A1-4A01-957E-900CE879E39E', @RelatedEntityNameFieldMap='ComparableParcel';

/* Index for Foreign Keys for ComparableAssessmentSet */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Comparable Assessment Sets
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key SubjectParcelID in table ComparableAssessmentSet
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ComparableAssessmentSet_SubjectParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[ComparableAssessmentSet]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ComparableAssessmentSet_SubjectParcelID ON [indiana_tax].[ComparableAssessmentSet] ([SubjectParcelID]);

/* SQL text to update entity field related entity name field map for entity field ID 490BD9CC-70C9-4A31-BAC5-293A3271B71F */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='490BD9CC-70C9-4A31-BAC5-293A3271B71F', @RelatedEntityNameFieldMap='SubjectParcel';

/* Base View SQL for Comparable Assessment Sets */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Comparable Assessment Sets
-- Item: vwComparableAssessmentSets
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Comparable Assessment Sets
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  ComparableAssessmentSet
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwComparableAssessmentSets]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwComparableAssessmentSets];
GO

CREATE VIEW [indiana_tax].[vwComparableAssessmentSets]
AS
SELECT
    c.*,
    indianataxParcel_SubjectParcelID.[ParcelNumber] AS [SubjectParcel]
FROM
    [indiana_tax].[ComparableAssessmentSet] AS c
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_SubjectParcelID
  ON
    [c].[SubjectParcelID] = indianataxParcel_SubjectParcelID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwComparableAssessmentSets] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Comparable Assessment Sets */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Comparable Assessment Sets
-- Item: Permissions for vwComparableAssessmentSets
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwComparableAssessmentSets] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Comparable Assessment Sets */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Comparable Assessment Sets
-- Item: spCreateComparableAssessmentSet
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR ComparableAssessmentSet
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateComparableAssessmentSet]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateComparableAssessmentSet];
GO

CREATE PROCEDURE [indiana_tax].[spCreateComparableAssessmentSet]
    @ID uniqueidentifier = NULL,
    @SubjectParcelID uniqueidentifier,
    @FocusYear smallint,
    @MethodologyVersion nvarchar(30),
    @PropertyTypeGroup_Clear bit = 0,
    @PropertyTypeGroup nvarchar(30) = NULL,
    @UnitOfComparison nvarchar(10),
    @HeadlineTrack nvarchar(10) = NULL,
    @SubjectDenomValue_Clear bit = 0,
    @SubjectDenomValue decimal(14, 2) = NULL,
    @SubjectOriginalAV_Clear bit = 0,
    @SubjectOriginalAV decimal(14, 2) = NULL,
    @SubjectEffectiveAV_Clear bit = 0,
    @SubjectEffectiveAV decimal(14, 2) = NULL,
    @SubjectPerUnitEffective_Clear bit = 0,
    @SubjectPerUnitEffective decimal(14, 2) = NULL,
    @NeighborhoodCode_Clear bit = 0,
    @NeighborhoodCode nvarchar(120) = NULL,
    @NeighborhoodCompCount_Clear bit = 0,
    @NeighborhoodCompCount int = NULL,
    @NeighborhoodMeanPerUnit_Clear bit = 0,
    @NeighborhoodMeanPerUnit decimal(14, 2) = NULL,
    @NeighborhoodMedianPerUnit_Clear bit = 0,
    @NeighborhoodMedianPerUnit decimal(14, 2) = NULL,
    @CountyCompCount_Clear bit = 0,
    @CountyCompCount int = NULL,
    @CountyMeanPerUnit_Clear bit = 0,
    @CountyMeanPerUnit decimal(14, 2) = NULL,
    @CountyMedianPerUnit_Clear bit = 0,
    @CountyMedianPerUnit decimal(14, 2) = NULL,
    @SubjectPercentile_Clear bit = 0,
    @SubjectPercentile smallint = NULL,
    @Status nvarchar(10) = NULL,
    @AnalystNote_Clear bit = 0,
    @AnalystNote nvarchar(MAX) = NULL,
    @GeneratedAt_Clear bit = 0,
    @GeneratedAt datetimeoffset = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[ComparableAssessmentSet]
            (
                [ID],
                [SubjectParcelID],
                [FocusYear],
                [MethodologyVersion],
                [PropertyTypeGroup],
                [UnitOfComparison],
                [HeadlineTrack],
                [SubjectDenomValue],
                [SubjectOriginalAV],
                [SubjectEffectiveAV],
                [SubjectPerUnitEffective],
                [NeighborhoodCode],
                [NeighborhoodCompCount],
                [NeighborhoodMeanPerUnit],
                [NeighborhoodMedianPerUnit],
                [CountyCompCount],
                [CountyMeanPerUnit],
                [CountyMedianPerUnit],
                [SubjectPercentile],
                [Status],
                [AnalystNote],
                [GeneratedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @SubjectParcelID,
                @FocusYear,
                @MethodologyVersion,
                CASE WHEN @PropertyTypeGroup_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeGroup, NULL) END,
                @UnitOfComparison,
                ISNULL(@HeadlineTrack, 'Effective'),
                CASE WHEN @SubjectDenomValue_Clear = 1 THEN NULL ELSE ISNULL(@SubjectDenomValue, NULL) END,
                CASE WHEN @SubjectOriginalAV_Clear = 1 THEN NULL ELSE ISNULL(@SubjectOriginalAV, NULL) END,
                CASE WHEN @SubjectEffectiveAV_Clear = 1 THEN NULL ELSE ISNULL(@SubjectEffectiveAV, NULL) END,
                CASE WHEN @SubjectPerUnitEffective_Clear = 1 THEN NULL ELSE ISNULL(@SubjectPerUnitEffective, NULL) END,
                CASE WHEN @NeighborhoodCode_Clear = 1 THEN NULL ELSE ISNULL(@NeighborhoodCode, NULL) END,
                CASE WHEN @NeighborhoodCompCount_Clear = 1 THEN NULL ELSE ISNULL(@NeighborhoodCompCount, NULL) END,
                CASE WHEN @NeighborhoodMeanPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@NeighborhoodMeanPerUnit, NULL) END,
                CASE WHEN @NeighborhoodMedianPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@NeighborhoodMedianPerUnit, NULL) END,
                CASE WHEN @CountyCompCount_Clear = 1 THEN NULL ELSE ISNULL(@CountyCompCount, NULL) END,
                CASE WHEN @CountyMeanPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CountyMeanPerUnit, NULL) END,
                CASE WHEN @CountyMedianPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CountyMedianPerUnit, NULL) END,
                CASE WHEN @SubjectPercentile_Clear = 1 THEN NULL ELSE ISNULL(@SubjectPercentile, NULL) END,
                ISNULL(@Status, 'Draft'),
                CASE WHEN @AnalystNote_Clear = 1 THEN NULL ELSE ISNULL(@AnalystNote, NULL) END,
                CASE WHEN @GeneratedAt_Clear = 1 THEN NULL ELSE ISNULL(@GeneratedAt, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[ComparableAssessmentSet]
            (
                [SubjectParcelID],
                [FocusYear],
                [MethodologyVersion],
                [PropertyTypeGroup],
                [UnitOfComparison],
                [HeadlineTrack],
                [SubjectDenomValue],
                [SubjectOriginalAV],
                [SubjectEffectiveAV],
                [SubjectPerUnitEffective],
                [NeighborhoodCode],
                [NeighborhoodCompCount],
                [NeighborhoodMeanPerUnit],
                [NeighborhoodMedianPerUnit],
                [CountyCompCount],
                [CountyMeanPerUnit],
                [CountyMedianPerUnit],
                [SubjectPercentile],
                [Status],
                [AnalystNote],
                [GeneratedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @SubjectParcelID,
                @FocusYear,
                @MethodologyVersion,
                CASE WHEN @PropertyTypeGroup_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeGroup, NULL) END,
                @UnitOfComparison,
                ISNULL(@HeadlineTrack, 'Effective'),
                CASE WHEN @SubjectDenomValue_Clear = 1 THEN NULL ELSE ISNULL(@SubjectDenomValue, NULL) END,
                CASE WHEN @SubjectOriginalAV_Clear = 1 THEN NULL ELSE ISNULL(@SubjectOriginalAV, NULL) END,
                CASE WHEN @SubjectEffectiveAV_Clear = 1 THEN NULL ELSE ISNULL(@SubjectEffectiveAV, NULL) END,
                CASE WHEN @SubjectPerUnitEffective_Clear = 1 THEN NULL ELSE ISNULL(@SubjectPerUnitEffective, NULL) END,
                CASE WHEN @NeighborhoodCode_Clear = 1 THEN NULL ELSE ISNULL(@NeighborhoodCode, NULL) END,
                CASE WHEN @NeighborhoodCompCount_Clear = 1 THEN NULL ELSE ISNULL(@NeighborhoodCompCount, NULL) END,
                CASE WHEN @NeighborhoodMeanPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@NeighborhoodMeanPerUnit, NULL) END,
                CASE WHEN @NeighborhoodMedianPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@NeighborhoodMedianPerUnit, NULL) END,
                CASE WHEN @CountyCompCount_Clear = 1 THEN NULL ELSE ISNULL(@CountyCompCount, NULL) END,
                CASE WHEN @CountyMeanPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CountyMeanPerUnit, NULL) END,
                CASE WHEN @CountyMedianPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CountyMedianPerUnit, NULL) END,
                CASE WHEN @SubjectPercentile_Clear = 1 THEN NULL ELSE ISNULL(@SubjectPercentile, NULL) END,
                ISNULL(@Status, 'Draft'),
                CASE WHEN @AnalystNote_Clear = 1 THEN NULL ELSE ISNULL(@AnalystNote, NULL) END,
                CASE WHEN @GeneratedAt_Clear = 1 THEN NULL ELSE ISNULL(@GeneratedAt, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwComparableAssessmentSets] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateComparableAssessmentSet] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Comparable Assessment Sets */

GRANT EXECUTE ON [indiana_tax].[spCreateComparableAssessmentSet] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Comparable Assessment Sets */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Comparable Assessment Sets
-- Item: spUpdateComparableAssessmentSet
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR ComparableAssessmentSet
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateComparableAssessmentSet]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateComparableAssessmentSet];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateComparableAssessmentSet]
    @ID uniqueidentifier,
    @SubjectParcelID uniqueidentifier = NULL,
    @FocusYear smallint = NULL,
    @MethodologyVersion nvarchar(30) = NULL,
    @PropertyTypeGroup_Clear bit = 0,
    @PropertyTypeGroup nvarchar(30) = NULL,
    @UnitOfComparison nvarchar(10) = NULL,
    @HeadlineTrack nvarchar(10) = NULL,
    @SubjectDenomValue_Clear bit = 0,
    @SubjectDenomValue decimal(14, 2) = NULL,
    @SubjectOriginalAV_Clear bit = 0,
    @SubjectOriginalAV decimal(14, 2) = NULL,
    @SubjectEffectiveAV_Clear bit = 0,
    @SubjectEffectiveAV decimal(14, 2) = NULL,
    @SubjectPerUnitEffective_Clear bit = 0,
    @SubjectPerUnitEffective decimal(14, 2) = NULL,
    @NeighborhoodCode_Clear bit = 0,
    @NeighborhoodCode nvarchar(120) = NULL,
    @NeighborhoodCompCount_Clear bit = 0,
    @NeighborhoodCompCount int = NULL,
    @NeighborhoodMeanPerUnit_Clear bit = 0,
    @NeighborhoodMeanPerUnit decimal(14, 2) = NULL,
    @NeighborhoodMedianPerUnit_Clear bit = 0,
    @NeighborhoodMedianPerUnit decimal(14, 2) = NULL,
    @CountyCompCount_Clear bit = 0,
    @CountyCompCount int = NULL,
    @CountyMeanPerUnit_Clear bit = 0,
    @CountyMeanPerUnit decimal(14, 2) = NULL,
    @CountyMedianPerUnit_Clear bit = 0,
    @CountyMedianPerUnit decimal(14, 2) = NULL,
    @SubjectPercentile_Clear bit = 0,
    @SubjectPercentile smallint = NULL,
    @Status nvarchar(10) = NULL,
    @AnalystNote_Clear bit = 0,
    @AnalystNote nvarchar(MAX) = NULL,
    @GeneratedAt_Clear bit = 0,
    @GeneratedAt datetimeoffset = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ComparableAssessmentSet]
    SET
        [SubjectParcelID] = ISNULL(@SubjectParcelID, [SubjectParcelID]),
        [FocusYear] = ISNULL(@FocusYear, [FocusYear]),
        [MethodologyVersion] = ISNULL(@MethodologyVersion, [MethodologyVersion]),
        [PropertyTypeGroup] = CASE WHEN @PropertyTypeGroup_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeGroup, [PropertyTypeGroup]) END,
        [UnitOfComparison] = ISNULL(@UnitOfComparison, [UnitOfComparison]),
        [HeadlineTrack] = ISNULL(@HeadlineTrack, [HeadlineTrack]),
        [SubjectDenomValue] = CASE WHEN @SubjectDenomValue_Clear = 1 THEN NULL ELSE ISNULL(@SubjectDenomValue, [SubjectDenomValue]) END,
        [SubjectOriginalAV] = CASE WHEN @SubjectOriginalAV_Clear = 1 THEN NULL ELSE ISNULL(@SubjectOriginalAV, [SubjectOriginalAV]) END,
        [SubjectEffectiveAV] = CASE WHEN @SubjectEffectiveAV_Clear = 1 THEN NULL ELSE ISNULL(@SubjectEffectiveAV, [SubjectEffectiveAV]) END,
        [SubjectPerUnitEffective] = CASE WHEN @SubjectPerUnitEffective_Clear = 1 THEN NULL ELSE ISNULL(@SubjectPerUnitEffective, [SubjectPerUnitEffective]) END,
        [NeighborhoodCode] = CASE WHEN @NeighborhoodCode_Clear = 1 THEN NULL ELSE ISNULL(@NeighborhoodCode, [NeighborhoodCode]) END,
        [NeighborhoodCompCount] = CASE WHEN @NeighborhoodCompCount_Clear = 1 THEN NULL ELSE ISNULL(@NeighborhoodCompCount, [NeighborhoodCompCount]) END,
        [NeighborhoodMeanPerUnit] = CASE WHEN @NeighborhoodMeanPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@NeighborhoodMeanPerUnit, [NeighborhoodMeanPerUnit]) END,
        [NeighborhoodMedianPerUnit] = CASE WHEN @NeighborhoodMedianPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@NeighborhoodMedianPerUnit, [NeighborhoodMedianPerUnit]) END,
        [CountyCompCount] = CASE WHEN @CountyCompCount_Clear = 1 THEN NULL ELSE ISNULL(@CountyCompCount, [CountyCompCount]) END,
        [CountyMeanPerUnit] = CASE WHEN @CountyMeanPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CountyMeanPerUnit, [CountyMeanPerUnit]) END,
        [CountyMedianPerUnit] = CASE WHEN @CountyMedianPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@CountyMedianPerUnit, [CountyMedianPerUnit]) END,
        [SubjectPercentile] = CASE WHEN @SubjectPercentile_Clear = 1 THEN NULL ELSE ISNULL(@SubjectPercentile, [SubjectPercentile]) END,
        [Status] = ISNULL(@Status, [Status]),
        [AnalystNote] = CASE WHEN @AnalystNote_Clear = 1 THEN NULL ELSE ISNULL(@AnalystNote, [AnalystNote]) END,
        [GeneratedAt] = CASE WHEN @GeneratedAt_Clear = 1 THEN NULL ELSE ISNULL(@GeneratedAt, [GeneratedAt]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwComparableAssessmentSets] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwComparableAssessmentSets]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateComparableAssessmentSet] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the ComparableAssessmentSet table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateComparableAssessmentSet]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateComparableAssessmentSet];
GO
CREATE TRIGGER [indiana_tax].trgUpdateComparableAssessmentSet
ON [indiana_tax].[ComparableAssessmentSet]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ComparableAssessmentSet]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[ComparableAssessmentSet] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Comparable Assessment Sets */

GRANT EXECUTE ON [indiana_tax].[spUpdateComparableAssessmentSet] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Comparable Assessment Sets */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Comparable Assessment Sets
-- Item: spDeleteComparableAssessmentSet
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR ComparableAssessmentSet
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteComparableAssessmentSet]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteComparableAssessmentSet];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteComparableAssessmentSet]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[ComparableAssessmentSet]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteComparableAssessmentSet] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Comparable Assessment Sets */

GRANT EXECUTE ON [indiana_tax].[spDeleteComparableAssessmentSet] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for Comparable Assessment Members */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Comparable Assessment Members
-- Item: vwComparableAssessmentMembers
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Comparable Assessment Members
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  ComparableAssessmentMember
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwComparableAssessmentMembers]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwComparableAssessmentMembers];
GO

CREATE VIEW [indiana_tax].[vwComparableAssessmentMembers]
AS
SELECT
    c.*,
    indianataxParcel_ComparableParcelID.[ParcelNumber] AS [ComparableParcel]
FROM
    [indiana_tax].[ComparableAssessmentMember] AS c
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ComparableParcelID
  ON
    [c].[ComparableParcelID] = indianataxParcel_ComparableParcelID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwComparableAssessmentMembers] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Comparable Assessment Members */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Comparable Assessment Members
-- Item: Permissions for vwComparableAssessmentMembers
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwComparableAssessmentMembers] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Comparable Assessment Members */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Comparable Assessment Members
-- Item: spCreateComparableAssessmentMember
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR ComparableAssessmentMember
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateComparableAssessmentMember]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateComparableAssessmentMember];
GO

CREATE PROCEDURE [indiana_tax].[spCreateComparableAssessmentMember]
    @ID uniqueidentifier = NULL,
    @ComparableAssessmentSetID uniqueidentifier,
    @ComparableParcelID uniqueidentifier,
    @GeographyBucket nvarchar(14),
    @SimilarityScore_Clear bit = 0,
    @SimilarityScore decimal(9, 4) = NULL,
    @SizeLnRatio_Clear bit = 0,
    @SizeLnRatio decimal(9, 4) = NULL,
    @EffectiveYearDelta_Clear bit = 0,
    @EffectiveYearDelta smallint = NULL,
    @GradeDelta_Clear bit = 0,
    @GradeDelta decimal(5, 2) = NULL,
    @ClassMatchLevel_Clear bit = 0,
    @ClassMatchLevel nvarchar(12) = NULL,
    @SimilarityBreakdown_Clear bit = 0,
    @SimilarityBreakdown nvarchar(MAX) = NULL,
    @IsSelected bit = NULL,
    @SortOrder_Clear bit = 0,
    @SortOrder int = NULL,
    @AnalystNote_Clear bit = 0,
    @AnalystNote nvarchar(MAX) = NULL,
    @ComparableBuildingSqFt_Clear bit = 0,
    @ComparableBuildingSqFt int = NULL,
    @ComparableUnitCount_Clear bit = 0,
    @ComparableUnitCount decimal(12, 2) = NULL,
    @ComparableEffectiveYear_Clear bit = 0,
    @ComparableEffectiveYear smallint = NULL,
    @ComparableGradeCode_Clear bit = 0,
    @ComparableGradeCode nvarchar(8) = NULL,
    @DenomValue_Clear bit = 0,
    @DenomValue decimal(14, 2) = NULL,
    @OriginalAV_Clear bit = 0,
    @OriginalAV decimal(14, 2) = NULL,
    @AppealedAV_Clear bit = 0,
    @AppealedAV decimal(14, 2) = NULL,
    @AppealLevel_Clear bit = 0,
    @AppealLevel nvarchar(16) = NULL,
    @AppealPctChange_Clear bit = 0,
    @AppealPctChange decimal(7, 2) = NULL,
    @AppealRepresentative_Clear bit = 0,
    @AppealRepresentative nvarchar(200) = NULL,
    @EffectiveAV_Clear bit = 0,
    @EffectiveAV decimal(14, 2) = NULL,
    @OriginalPerUnit_Clear bit = 0,
    @OriginalPerUnit decimal(14, 2) = NULL,
    @EffectivePerUnit_Clear bit = 0,
    @EffectivePerUnit decimal(14, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[ComparableAssessmentMember]
            (
                [ID],
                [ComparableAssessmentSetID],
                [ComparableParcelID],
                [GeographyBucket],
                [SimilarityScore],
                [SizeLnRatio],
                [EffectiveYearDelta],
                [GradeDelta],
                [ClassMatchLevel],
                [SimilarityBreakdown],
                [IsSelected],
                [SortOrder],
                [AnalystNote],
                [ComparableBuildingSqFt],
                [ComparableUnitCount],
                [ComparableEffectiveYear],
                [ComparableGradeCode],
                [DenomValue],
                [OriginalAV],
                [AppealedAV],
                [AppealLevel],
                [AppealPctChange],
                [AppealRepresentative],
                [EffectiveAV],
                [OriginalPerUnit],
                [EffectivePerUnit]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ComparableAssessmentSetID,
                @ComparableParcelID,
                @GeographyBucket,
                CASE WHEN @SimilarityScore_Clear = 1 THEN NULL ELSE ISNULL(@SimilarityScore, NULL) END,
                CASE WHEN @SizeLnRatio_Clear = 1 THEN NULL ELSE ISNULL(@SizeLnRatio, NULL) END,
                CASE WHEN @EffectiveYearDelta_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveYearDelta, NULL) END,
                CASE WHEN @GradeDelta_Clear = 1 THEN NULL ELSE ISNULL(@GradeDelta, NULL) END,
                CASE WHEN @ClassMatchLevel_Clear = 1 THEN NULL ELSE ISNULL(@ClassMatchLevel, NULL) END,
                CASE WHEN @SimilarityBreakdown_Clear = 1 THEN NULL ELSE ISNULL(@SimilarityBreakdown, NULL) END,
                ISNULL(@IsSelected, 0),
                CASE WHEN @SortOrder_Clear = 1 THEN NULL ELSE ISNULL(@SortOrder, NULL) END,
                CASE WHEN @AnalystNote_Clear = 1 THEN NULL ELSE ISNULL(@AnalystNote, NULL) END,
                CASE WHEN @ComparableBuildingSqFt_Clear = 1 THEN NULL ELSE ISNULL(@ComparableBuildingSqFt, NULL) END,
                CASE WHEN @ComparableUnitCount_Clear = 1 THEN NULL ELSE ISNULL(@ComparableUnitCount, NULL) END,
                CASE WHEN @ComparableEffectiveYear_Clear = 1 THEN NULL ELSE ISNULL(@ComparableEffectiveYear, NULL) END,
                CASE WHEN @ComparableGradeCode_Clear = 1 THEN NULL ELSE ISNULL(@ComparableGradeCode, NULL) END,
                CASE WHEN @DenomValue_Clear = 1 THEN NULL ELSE ISNULL(@DenomValue, NULL) END,
                CASE WHEN @OriginalAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalAV, NULL) END,
                CASE WHEN @AppealedAV_Clear = 1 THEN NULL ELSE ISNULL(@AppealedAV, NULL) END,
                CASE WHEN @AppealLevel_Clear = 1 THEN NULL ELSE ISNULL(@AppealLevel, NULL) END,
                CASE WHEN @AppealPctChange_Clear = 1 THEN NULL ELSE ISNULL(@AppealPctChange, NULL) END,
                CASE WHEN @AppealRepresentative_Clear = 1 THEN NULL ELSE ISNULL(@AppealRepresentative, NULL) END,
                CASE WHEN @EffectiveAV_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveAV, NULL) END,
                CASE WHEN @OriginalPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@OriginalPerUnit, NULL) END,
                CASE WHEN @EffectivePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@EffectivePerUnit, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[ComparableAssessmentMember]
            (
                [ComparableAssessmentSetID],
                [ComparableParcelID],
                [GeographyBucket],
                [SimilarityScore],
                [SizeLnRatio],
                [EffectiveYearDelta],
                [GradeDelta],
                [ClassMatchLevel],
                [SimilarityBreakdown],
                [IsSelected],
                [SortOrder],
                [AnalystNote],
                [ComparableBuildingSqFt],
                [ComparableUnitCount],
                [ComparableEffectiveYear],
                [ComparableGradeCode],
                [DenomValue],
                [OriginalAV],
                [AppealedAV],
                [AppealLevel],
                [AppealPctChange],
                [AppealRepresentative],
                [EffectiveAV],
                [OriginalPerUnit],
                [EffectivePerUnit]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ComparableAssessmentSetID,
                @ComparableParcelID,
                @GeographyBucket,
                CASE WHEN @SimilarityScore_Clear = 1 THEN NULL ELSE ISNULL(@SimilarityScore, NULL) END,
                CASE WHEN @SizeLnRatio_Clear = 1 THEN NULL ELSE ISNULL(@SizeLnRatio, NULL) END,
                CASE WHEN @EffectiveYearDelta_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveYearDelta, NULL) END,
                CASE WHEN @GradeDelta_Clear = 1 THEN NULL ELSE ISNULL(@GradeDelta, NULL) END,
                CASE WHEN @ClassMatchLevel_Clear = 1 THEN NULL ELSE ISNULL(@ClassMatchLevel, NULL) END,
                CASE WHEN @SimilarityBreakdown_Clear = 1 THEN NULL ELSE ISNULL(@SimilarityBreakdown, NULL) END,
                ISNULL(@IsSelected, 0),
                CASE WHEN @SortOrder_Clear = 1 THEN NULL ELSE ISNULL(@SortOrder, NULL) END,
                CASE WHEN @AnalystNote_Clear = 1 THEN NULL ELSE ISNULL(@AnalystNote, NULL) END,
                CASE WHEN @ComparableBuildingSqFt_Clear = 1 THEN NULL ELSE ISNULL(@ComparableBuildingSqFt, NULL) END,
                CASE WHEN @ComparableUnitCount_Clear = 1 THEN NULL ELSE ISNULL(@ComparableUnitCount, NULL) END,
                CASE WHEN @ComparableEffectiveYear_Clear = 1 THEN NULL ELSE ISNULL(@ComparableEffectiveYear, NULL) END,
                CASE WHEN @ComparableGradeCode_Clear = 1 THEN NULL ELSE ISNULL(@ComparableGradeCode, NULL) END,
                CASE WHEN @DenomValue_Clear = 1 THEN NULL ELSE ISNULL(@DenomValue, NULL) END,
                CASE WHEN @OriginalAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalAV, NULL) END,
                CASE WHEN @AppealedAV_Clear = 1 THEN NULL ELSE ISNULL(@AppealedAV, NULL) END,
                CASE WHEN @AppealLevel_Clear = 1 THEN NULL ELSE ISNULL(@AppealLevel, NULL) END,
                CASE WHEN @AppealPctChange_Clear = 1 THEN NULL ELSE ISNULL(@AppealPctChange, NULL) END,
                CASE WHEN @AppealRepresentative_Clear = 1 THEN NULL ELSE ISNULL(@AppealRepresentative, NULL) END,
                CASE WHEN @EffectiveAV_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveAV, NULL) END,
                CASE WHEN @OriginalPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@OriginalPerUnit, NULL) END,
                CASE WHEN @EffectivePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@EffectivePerUnit, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwComparableAssessmentMembers] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateComparableAssessmentMember] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Comparable Assessment Members */

GRANT EXECUTE ON [indiana_tax].[spCreateComparableAssessmentMember] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Comparable Assessment Members */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Comparable Assessment Members
-- Item: spUpdateComparableAssessmentMember
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR ComparableAssessmentMember
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateComparableAssessmentMember]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateComparableAssessmentMember];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateComparableAssessmentMember]
    @ID uniqueidentifier,
    @ComparableAssessmentSetID uniqueidentifier = NULL,
    @ComparableParcelID uniqueidentifier = NULL,
    @GeographyBucket nvarchar(14) = NULL,
    @SimilarityScore_Clear bit = 0,
    @SimilarityScore decimal(9, 4) = NULL,
    @SizeLnRatio_Clear bit = 0,
    @SizeLnRatio decimal(9, 4) = NULL,
    @EffectiveYearDelta_Clear bit = 0,
    @EffectiveYearDelta smallint = NULL,
    @GradeDelta_Clear bit = 0,
    @GradeDelta decimal(5, 2) = NULL,
    @ClassMatchLevel_Clear bit = 0,
    @ClassMatchLevel nvarchar(12) = NULL,
    @SimilarityBreakdown_Clear bit = 0,
    @SimilarityBreakdown nvarchar(MAX) = NULL,
    @IsSelected bit = NULL,
    @SortOrder_Clear bit = 0,
    @SortOrder int = NULL,
    @AnalystNote_Clear bit = 0,
    @AnalystNote nvarchar(MAX) = NULL,
    @ComparableBuildingSqFt_Clear bit = 0,
    @ComparableBuildingSqFt int = NULL,
    @ComparableUnitCount_Clear bit = 0,
    @ComparableUnitCount decimal(12, 2) = NULL,
    @ComparableEffectiveYear_Clear bit = 0,
    @ComparableEffectiveYear smallint = NULL,
    @ComparableGradeCode_Clear bit = 0,
    @ComparableGradeCode nvarchar(8) = NULL,
    @DenomValue_Clear bit = 0,
    @DenomValue decimal(14, 2) = NULL,
    @OriginalAV_Clear bit = 0,
    @OriginalAV decimal(14, 2) = NULL,
    @AppealedAV_Clear bit = 0,
    @AppealedAV decimal(14, 2) = NULL,
    @AppealLevel_Clear bit = 0,
    @AppealLevel nvarchar(16) = NULL,
    @AppealPctChange_Clear bit = 0,
    @AppealPctChange decimal(7, 2) = NULL,
    @AppealRepresentative_Clear bit = 0,
    @AppealRepresentative nvarchar(200) = NULL,
    @EffectiveAV_Clear bit = 0,
    @EffectiveAV decimal(14, 2) = NULL,
    @OriginalPerUnit_Clear bit = 0,
    @OriginalPerUnit decimal(14, 2) = NULL,
    @EffectivePerUnit_Clear bit = 0,
    @EffectivePerUnit decimal(14, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ComparableAssessmentMember]
    SET
        [ComparableAssessmentSetID] = ISNULL(@ComparableAssessmentSetID, [ComparableAssessmentSetID]),
        [ComparableParcelID] = ISNULL(@ComparableParcelID, [ComparableParcelID]),
        [GeographyBucket] = ISNULL(@GeographyBucket, [GeographyBucket]),
        [SimilarityScore] = CASE WHEN @SimilarityScore_Clear = 1 THEN NULL ELSE ISNULL(@SimilarityScore, [SimilarityScore]) END,
        [SizeLnRatio] = CASE WHEN @SizeLnRatio_Clear = 1 THEN NULL ELSE ISNULL(@SizeLnRatio, [SizeLnRatio]) END,
        [EffectiveYearDelta] = CASE WHEN @EffectiveYearDelta_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveYearDelta, [EffectiveYearDelta]) END,
        [GradeDelta] = CASE WHEN @GradeDelta_Clear = 1 THEN NULL ELSE ISNULL(@GradeDelta, [GradeDelta]) END,
        [ClassMatchLevel] = CASE WHEN @ClassMatchLevel_Clear = 1 THEN NULL ELSE ISNULL(@ClassMatchLevel, [ClassMatchLevel]) END,
        [SimilarityBreakdown] = CASE WHEN @SimilarityBreakdown_Clear = 1 THEN NULL ELSE ISNULL(@SimilarityBreakdown, [SimilarityBreakdown]) END,
        [IsSelected] = ISNULL(@IsSelected, [IsSelected]),
        [SortOrder] = CASE WHEN @SortOrder_Clear = 1 THEN NULL ELSE ISNULL(@SortOrder, [SortOrder]) END,
        [AnalystNote] = CASE WHEN @AnalystNote_Clear = 1 THEN NULL ELSE ISNULL(@AnalystNote, [AnalystNote]) END,
        [ComparableBuildingSqFt] = CASE WHEN @ComparableBuildingSqFt_Clear = 1 THEN NULL ELSE ISNULL(@ComparableBuildingSqFt, [ComparableBuildingSqFt]) END,
        [ComparableUnitCount] = CASE WHEN @ComparableUnitCount_Clear = 1 THEN NULL ELSE ISNULL(@ComparableUnitCount, [ComparableUnitCount]) END,
        [ComparableEffectiveYear] = CASE WHEN @ComparableEffectiveYear_Clear = 1 THEN NULL ELSE ISNULL(@ComparableEffectiveYear, [ComparableEffectiveYear]) END,
        [ComparableGradeCode] = CASE WHEN @ComparableGradeCode_Clear = 1 THEN NULL ELSE ISNULL(@ComparableGradeCode, [ComparableGradeCode]) END,
        [DenomValue] = CASE WHEN @DenomValue_Clear = 1 THEN NULL ELSE ISNULL(@DenomValue, [DenomValue]) END,
        [OriginalAV] = CASE WHEN @OriginalAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalAV, [OriginalAV]) END,
        [AppealedAV] = CASE WHEN @AppealedAV_Clear = 1 THEN NULL ELSE ISNULL(@AppealedAV, [AppealedAV]) END,
        [AppealLevel] = CASE WHEN @AppealLevel_Clear = 1 THEN NULL ELSE ISNULL(@AppealLevel, [AppealLevel]) END,
        [AppealPctChange] = CASE WHEN @AppealPctChange_Clear = 1 THEN NULL ELSE ISNULL(@AppealPctChange, [AppealPctChange]) END,
        [AppealRepresentative] = CASE WHEN @AppealRepresentative_Clear = 1 THEN NULL ELSE ISNULL(@AppealRepresentative, [AppealRepresentative]) END,
        [EffectiveAV] = CASE WHEN @EffectiveAV_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveAV, [EffectiveAV]) END,
        [OriginalPerUnit] = CASE WHEN @OriginalPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@OriginalPerUnit, [OriginalPerUnit]) END,
        [EffectivePerUnit] = CASE WHEN @EffectivePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@EffectivePerUnit, [EffectivePerUnit]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwComparableAssessmentMembers] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwComparableAssessmentMembers]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateComparableAssessmentMember] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the ComparableAssessmentMember table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateComparableAssessmentMember]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateComparableAssessmentMember];
GO
CREATE TRIGGER [indiana_tax].trgUpdateComparableAssessmentMember
ON [indiana_tax].[ComparableAssessmentMember]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[ComparableAssessmentMember]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[ComparableAssessmentMember] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Comparable Assessment Members */

GRANT EXECUTE ON [indiana_tax].[spUpdateComparableAssessmentMember] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Comparable Assessment Members */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Comparable Assessment Members
-- Item: spDeleteComparableAssessmentMember
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR ComparableAssessmentMember
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteComparableAssessmentMember]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteComparableAssessmentMember];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteComparableAssessmentMember]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[ComparableAssessmentMember]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteComparableAssessmentMember] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Comparable Assessment Members */

GRANT EXECUTE ON [indiana_tax].[spDeleteComparableAssessmentMember] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ed66d3e6-398a-48f9-a014-13baf783dac1' OR (EntityID = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43' AND Name = 'ComparableParcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ed66d3e6-398a-48f9-a014-13baf783dac1',
            'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', -- Entity: Comparable Assessment Members
            100057,
            'ComparableParcel',
            'Comparable Parcel',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4078e438-deef-4410-a609-0dc61baebb72' OR (EntityID = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D' AND Name = 'SubjectParcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4078e438-deef-4410-a609-0dc61baebb72',
            'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', -- Entity: Comparable Assessment Sets
            100049,
            'SubjectParcel',
            'Subject Parcel',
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

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '0AE427EB-DF47-4CC5-9519-F1078662FD57'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '637875CC-9395-412F-9071-2F6F6DF63E0E'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '88FFEC94-09D8-4F14-9179-729FDE051F0E'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'A2A86DD0-91C2-4545-A578-26AB55A96FF7'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'C83384A5-628F-44BC-B5DB-AE16BBB83FCF'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'ED66D3E6-398A-48F9-A014-13BAF783DAC1'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '0AE427EB-DF47-4CC5-9519-F1078662FD57'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'A2A86DD0-91C2-4545-A578-26AB55A96FF7'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'ED66D3E6-398A-48F9-A014-13BAF783DAC1'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'ED66D3E6-398A-48F9-A014-13BAF783DAC1'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '0AE427EB-DF47-4CC5-9519-F1078662FD57'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'A2A86DD0-91C2-4545-A578-26AB55A96FF7'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '490BD9CC-70C9-4A31-BAC5-293A3271B71F'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '04FD468D-ED07-44A8-A6FD-F5022E9C8E3C'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'F67AF756-8947-49FE-BBDF-43C16D2EF1E1'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '905DBB07-BAAB-40F8-AB2F-9D79AAA65CE7'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'F258F061-68B1-4452-8B81-A7970DEEEC6A'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'E9FE55F9-FBE2-4E72-9310-EB34424712B7'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'ACFB090D-2F00-4641-8DC8-9A6A128A5B42'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '56D5FD56-F31A-4E9F-9F4F-F67B286F3478'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'F67AF756-8947-49FE-BBDF-43C16D2EF1E1'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'F623B737-B9F8-4210-BB72-06727B600113'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '56D5FD56-F31A-4E9F-9F4F-F67B286F3478'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '490BD9CC-70C9-4A31-BAC5-293A3271B71F'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'F623B737-B9F8-4210-BB72-06727B600113'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'F67AF756-8947-49FE-BBDF-43C16D2EF1E1'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '56D5FD56-F31A-4E9F-9F4F-F67B286F3478'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 25 fields */

-- UPDATE Entity Field Category Info Comparable Assessment Sets.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A485944E-E3CE-491A-AB13-28A2B7257FA9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.SubjectParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Subject',
   GeneratedFormSection = 'Category',
   DisplayName = 'Subject Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '490BD9CC-70C9-4A31-BAC5-293A3271B71F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.FocusYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Subject',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '04FD468D-ED07-44A8-A6FD-F5022E9C8E3C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.MethodologyVersion 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Configuration',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F7A39988-FE91-459C-A1EE-3D493B8BC105' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.PropertyTypeGroup 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Configuration',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F67AF756-8947-49FE-BBDF-43C16D2EF1E1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.UnitOfComparison 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Configuration',
   GeneratedFormSection = 'Category',
   DisplayName = 'Unit of Comparison',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '905DBB07-BAAB-40F8-AB2F-9D79AAA65CE7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.HeadlineTrack 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Configuration',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AC662FCA-2B6D-45D9-A9A5-40D06722451C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.SubjectDenomValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Subject Property Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Subject Denominator Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C8ACF4D6-D2EE-43B5-998F-E6D4E4F8881E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.SubjectOriginalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Subject Property Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Subject Original Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '302F9E45-14FB-42C5-B693-ECC53923CA43' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.SubjectEffectiveAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Subject Property Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Subject Effective Assessed Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '81AF29B0-0820-4BE9-870A-AFD31C6C778C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.SubjectPerUnitEffective 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Subject Property Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Subject Per-Unit Effective Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7CE6C67E-8328-43AB-A267-BB7D0B7274F9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.NeighborhoodCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Neighborhood Comparables',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = 'F623B737-B9F8-4210-BB72-06727B600113' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.NeighborhoodCompCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Neighborhood Comparables',
   GeneratedFormSection = 'Category',
   DisplayName = 'Neighborhood Comparable Count',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3378C931-3EA1-4938-970D-8839408D7261' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.NeighborhoodMeanPerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Neighborhood Comparables',
   GeneratedFormSection = 'Category',
   DisplayName = 'Neighborhood Mean Per-Unit Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5EE47918-6EBC-4CDC-9761-C60B23F790DB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.NeighborhoodMedianPerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Neighborhood Comparables',
   GeneratedFormSection = 'Category',
   DisplayName = 'Neighborhood Median Per-Unit Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F258F061-68B1-4452-8B81-A7970DEEEC6A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.CountyCompCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'County-wide Comparables',
   GeneratedFormSection = 'Category',
   DisplayName = 'County Comparable Count',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F63FE8D4-AC5B-4467-A033-EB37548F333D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.CountyMeanPerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'County-wide Comparables',
   GeneratedFormSection = 'Category',
   DisplayName = 'County Mean Per-Unit Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1303EC75-0CC2-4A43-A870-38B64772C2B2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.CountyMedianPerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'County-wide Comparables',
   GeneratedFormSection = 'Category',
   DisplayName = 'County Median Per-Unit Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E9FE55F9-FBE2-4E72-9310-EB34424712B7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.SubjectPercentile 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Comparative Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'ACFB090D-2F00-4641-8DC8-9A6A128A5B42' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.Status 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Comparative Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '56D5FD56-F31A-4E9F-9F4F-F67B286F3478' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.AnalystNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Comparative Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '93C5E416-7D67-4406-92B4-8947A87A2BCC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.GeneratedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6D54DDAD-BFF0-425E-9EB0-65044DD86145' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DDE3A35D-5B3A-4DDD-8E94-78555083C487' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '18D64F39-208C-43E3-B6C9-27A67CDCC05F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Sets.SubjectParcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4078E438-DEEF-4410-A609-0DC61BAEBB72' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-chart-bar */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-chart-bar', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('f2b77eee-2922-449e-ba7f-89725aa007ef', 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', 'FieldCategoryInfo', '{"Assessment Subject":{"icon":"fa fa-home","description":"Identifies the subject parcel and assessment period being analyzed"},"Assessment Configuration":{"icon":"fa fa-cog","description":"Builder methodology, property classification, and comparison metrics configuration"},"Subject Property Valuation":{"icon":"fa fa-dollar-sign","description":"Subject property assessed values and per-unit valuation metrics"},"Neighborhood Comparables":{"icon":"fa fa-map-marker-alt","description":"Neighborhood-level comparable properties analysis with statistical measures"},"County-wide Comparables":{"icon":"fa fa-chart-line","description":"County-level comparable properties analysis with statistical measures"},"Comparative Analysis":{"icon":"fa fa-balance-scale","description":"Percentile position, review status, and analyst commentary on the assessment set"},"System Metadata":{"icon":"fa fa-database","description":"System-managed audit, timestamp, and framework tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('77771aa4-e7bb-43e8-8a91-fd5bab38f4d7', 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D', 'FieldCategoryIcons', '{"Assessment Subject":"fa fa-home","Assessment Configuration":"fa fa-cog","Subject Property Valuation":"fa fa-dollar-sign","Neighborhood Comparables":"fa fa-map-marker-alt","County-wide Comparables":"fa fa-chart-line","Comparative Analysis":"fa fa-balance-scale","System Metadata":"fa fa-database"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = 'F6C3C1CE-9CF5-45CE-9AD1-E62C2B09D91D';

/* Set categories for 29 fields */

-- UPDATE Entity Field Category Info Comparable Assessment Members.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C7859763-1C5F-4FB8-A2CF-FC5D927DA4CE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.ComparableAssessmentSetID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Set Association',
   GeneratedFormSection = 'Category',
   DisplayName = 'Assessment Set',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FCE14F70-F883-492E-8478-4E84F73C88D9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.ComparableParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Set Association',
   GeneratedFormSection = 'Category',
   DisplayName = 'Comparable Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '176A3CCE-19A1-4A01-957E-900CE879E39E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.ComparableParcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Set Association',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'ED66D3E6-398A-48F9-A014-13BAF783DAC1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.GeographyBucket 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Similarity Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0AE427EB-DF47-4CC5-9519-F1078662FD57' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.SimilarityScore 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Similarity Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '637875CC-9395-412F-9071-2F6F6DF63E0E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.SizeLnRatio 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Similarity Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '80439413-4691-4B37-BC0A-D536727C9850' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.EffectiveYearDelta 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Similarity Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '27CC03BB-F27D-4A92-A789-528B21ACA7FD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.GradeDelta 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Similarity Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B7264C70-75E5-4EF6-83AB-F1428F365F7D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.ClassMatchLevel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Similarity Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FC674535-60BB-466C-8C83-90D8C96AD7CF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.SimilarityBreakdown 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Similarity Analysis',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = '6C34CE9D-6541-4D41-B586-7CFD7FFC326E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.SortOrder 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Analyst Review',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BDCCB8FD-B9B7-4FBE-B413-A3D86CF29E7A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.IsSelected 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Analyst Review',
   GeneratedFormSection = 'Category',
   DisplayName = 'Selected',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '88FFEC94-09D8-4F14-9179-729FDE051F0E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.AnalystNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Analyst Review',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '031AB1D1-C2CF-4F35-91C7-EFC0ABF9ED7F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.ComparableBuildingSqFt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Attributes',
   GeneratedFormSection = 'Category',
   DisplayName = 'Building Square Feet',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0341C610-D489-4B01-805D-D13A2C74E0A6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.ComparableUnitCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Attributes',
   GeneratedFormSection = 'Category',
   DisplayName = 'Unit Count',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C8C40F6E-4FEC-4854-91A1-6A5BF631A7A0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.ComparableEffectiveYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Attributes',
   GeneratedFormSection = 'Category',
   DisplayName = 'Effective Year',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7650DF70-126E-4283-909A-127BB37F8EFA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.ComparableGradeCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Attributes',
   GeneratedFormSection = 'Category',
   DisplayName = 'Grade Code',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A2A86DD0-91C2-4545-A578-26AB55A96FF7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.DenomValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Denominator Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '613DFB38-2335-4B01-856C-F92E7CAE056D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.OriginalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Original Assessment Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3F732398-E13F-499F-B38D-BB716D57584F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.AppealedAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Appealed Assessment Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1E702F92-6745-411B-8D26-F17A84D7A68F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.AppealLevel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '21E2026E-8651-4B04-A200-9E5AE811B6D7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.AppealPctChange 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Appeal Percent Change',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4EBFB81E-6424-480D-918F-19AB19FE0341' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.AppealRepresentative 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Appeal Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AE1A175D-C60A-466C-87F8-495D3BE6345C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.EffectiveAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Effective Assessment Value',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A4F709CB-0D45-47EE-89D6-CA017AE8890F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.OriginalPerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Metrics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '80A29B10-A12B-44C0-8066-6F9DCD2BE29B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.EffectivePerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Metrics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C83384A5-628F-44BC-B5DB-AE16BBB83FCF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6A41C9AC-53DC-4C22-9396-C967F25168D6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Comparable Assessment Members.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6E00375B-6365-43F6-9E42-6CAD4DCAE992' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-balance-scale */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-balance-scale', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('6a671f22-241c-4eab-868a-db1248fadc3d', 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', 'FieldCategoryInfo', '{"Assessment Set Association":{"icon":"fa fa-link","description":"References linking this comparable member to its parent assessment set and the comparable parcel property"},"Similarity Analysis":{"icon":"fa fa-chart-bar","description":"Weighted similarity metrics and component deltas comparing comparable to subject property"},"Analyst Review":{"icon":"fa fa-user-check","description":"Analyst decisions on inclusion in calculations, display order, and supporting notes"},"Property Attributes":{"icon":"fa fa-home","description":"Snapshot of comparable property physical characteristics at generation time"},"Valuation Metrics":{"icon":"fa fa-dollar-sign","description":"Assessment values and per-unit calculations for original, appealed, and effective valuations"},"Appeal Information":{"icon":"fa fa-gavel","description":"Details on appeal determination level, value changes, and representative information"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('6823cb00-b70f-4893-98c3-1e61f260af9a', 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43', 'FieldCategoryIcons', '{"Assessment Set Association":"fa fa-link","Similarity Analysis":"fa fa-chart-bar","Analyst Review":"fa fa-user-check","Property Attributes":"fa fa-home","Valuation Metrics":"fa fa-dollar-sign","Appeal Information":"fa fa-gavel","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = 'C8C0B4F9-211D-41FB-AF2E-5169BD8ABA43';

