/* SQL generated to create new entity DLGF Buildings */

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
         '31277fc0-2707-4e34-b264-651fad944bf3',
         'DLGF Buildings',
         NULL,
         'DLGF/GIO statewide geodatabase BUILDING table, C&I slice (class 300-499, all 92 counties). One row per building. Independent of the PRC-sourced CountyAssessorImprovement -- kept separate as a cross-check source. Every row carries SourceDocumentID (the gdb, DocumentType StatewideParcelDataset).',
         NULL,
         'DLGFBuilding',
         'vwDLGFBuildings',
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

/* SQL generated to add new entity DLGF Buildings to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '31277fc0-2707-4e34-b264-651fad944bf3', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity DLGF Buildings for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('31277fc0-2707-4e34-b264-651fad944bf3', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity DLGF Buildings for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('31277fc0-2707-4e34-b264-651fad944bf3', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity DLGF Buildings for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('31277fc0-2707-4e34-b264-651fad944bf3', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity DLGF Building Details */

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
         '71032967-ee8d-4e83-8905-1fab9c3239f9',
         'DLGF Building Details',
         NULL,
         'DLGF/GIO statewide geodatabase BUILDINGDETAIL table, C&I slice. Floor/section pricing rows within a building (use code, SF, SF rate, framing, sprinkler, unit config).',
         NULL,
         'DLGFBuildingDetail',
         'vwDLGFBuildingDetails',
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

/* SQL generated to add new entity DLGF Building Details to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '71032967-ee8d-4e83-8905-1fab9c3239f9', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity DLGF Building Details for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('71032967-ee8d-4e83-8905-1fab9c3239f9', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity DLGF Building Details for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('71032967-ee8d-4e83-8905-1fab9c3239f9', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity DLGF Building Details for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('71032967-ee8d-4e83-8905-1fab9c3239f9', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity DLGF Improvements */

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
         'c048498e-29e6-4b79-8c07-df9d59116ec1',
         'DLGF Improvements',
         NULL,
         'DLGF/GIO statewide geodatabase IMPROVE table, C&I slice. One row per improvement -- carries grade, year/effective-year built, condition, ReplacementCost and physical/obsolescence depreciation (the cost-approach RCN inputs, OPP-22) plus the AV cap-tier split.',
         NULL,
         'DLGFImprovement',
         'vwDLGFImprovements',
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

/* SQL generated to add new entity DLGF Improvements to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', 'c048498e-29e6-4b79-8c07-df9d59116ec1', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity DLGF Improvements for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('c048498e-29e6-4b79-8c07-df9d59116ec1', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity DLGF Improvements for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('c048498e-29e6-4b79-8c07-df9d59116ec1', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity DLGF Improvements for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('c048498e-29e6-4b79-8c07-df9d59116ec1', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity DLGF Lands */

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
         '61240b6c-b8c6-44ab-a5eb-46f6735f04c0',
         'DLGF Lands',
         NULL,
         'DLGF/GIO statewide geodatabase LAND table, C&I slice. One row per land segment (frontage/depth, base rate, acreage, SF, soil, influence factors, AV cap-tier split).',
         NULL,
         'DLGFLand',
         'vwDLGFLands',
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

/* SQL generated to add new entity DLGF Lands to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '61240b6c-b8c6-44ab-a5eb-46f6735f04c0', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity DLGF Lands for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('61240b6c-b8c6-44ab-a5eb-46f6735f04c0', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity DLGF Lands for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('61240b6c-b8c6-44ab-a5eb-46f6735f04c0', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity DLGF Lands for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('61240b6c-b8c6-44ab-a5eb-46f6735f04c0', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to drop default existing default constraints in entity indiana_tax.DLGFBuildingDetail */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'DLGFBuildingDetail'
AND c.name = '__mj_CreatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[DLGFBuildingDetail] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_CreatedAt in entity indiana_tax.DLGFBuildingDetail */
ALTER TABLE [indiana_tax].[DLGFBuildingDetail] ADD CONSTRAINT [DF_indiana_tax_DLGFBuildingDetail___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.DLGFBuildingDetail */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'DLGFBuildingDetail'
AND c.name = '__mj_UpdatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[DLGFBuildingDetail] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_UpdatedAt in entity indiana_tax.DLGFBuildingDetail */
ALTER TABLE [indiana_tax].[DLGFBuildingDetail] ADD CONSTRAINT [DF_indiana_tax_DLGFBuildingDetail___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.DLGFLand */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'DLGFLand'
AND c.name = '__mj_CreatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[DLGFLand] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_CreatedAt in entity indiana_tax.DLGFLand */
ALTER TABLE [indiana_tax].[DLGFLand] ADD CONSTRAINT [DF_indiana_tax_DLGFLand___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.DLGFLand */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'DLGFLand'
AND c.name = '__mj_UpdatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[DLGFLand] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_UpdatedAt in entity indiana_tax.DLGFLand */
ALTER TABLE [indiana_tax].[DLGFLand] ADD CONSTRAINT [DF_indiana_tax_DLGFLand___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.DLGFBuilding */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'DLGFBuilding'
AND c.name = '__mj_CreatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[DLGFBuilding] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_CreatedAt in entity indiana_tax.DLGFBuilding */
ALTER TABLE [indiana_tax].[DLGFBuilding] ADD CONSTRAINT [DF_indiana_tax_DLGFBuilding___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.DLGFBuilding */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'DLGFBuilding'
AND c.name = '__mj_UpdatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[DLGFBuilding] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_UpdatedAt in entity indiana_tax.DLGFBuilding */
ALTER TABLE [indiana_tax].[DLGFBuilding] ADD CONSTRAINT [DF_indiana_tax_DLGFBuilding___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.DLGFImprovement */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'DLGFImprovement'
AND c.name = '__mj_CreatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[DLGFImprovement] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_CreatedAt in entity indiana_tax.DLGFImprovement */
ALTER TABLE [indiana_tax].[DLGFImprovement] ADD CONSTRAINT [DF_indiana_tax_DLGFImprovement___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.DLGFImprovement */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'DLGFImprovement'
AND c.name = '__mj_UpdatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[DLGFImprovement] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_UpdatedAt in entity indiana_tax.DLGFImprovement */
ALTER TABLE [indiana_tax].[DLGFImprovement] ADD CONSTRAINT [DF_indiana_tax_DLGFImprovement___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];

/* SQL text to insert 97 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3337909e-8f72-4269-b9bf-88a230d69145' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3337909e-8f72-4269-b9bf-88a230d69145',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '12451eae-9920-4467-91bf-6e53e5def9db' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'ParcelID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '12451eae-9920-4467-91bf-6e53e5def9db',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100002,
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
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'fac84983-ff0d-47f6-9663-fc9d03531bd3' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'SourceDocumentID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'fac84983-ff0d-47f6-9663-fc9d03531bd3',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100003,
            'SourceDocumentID',
            'Source Document ID',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'de79cf50-fbde-4e0d-bdc5-e0cc9404015b' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'SourceYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'de79cf50-fbde-4e0d-bdc5-e0cc9404015b',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100004,
            'SourceYear',
            'Source Year',
            NULL,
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
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd47f1db7-e738-4ef4-9228-898e196f2550' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'BuildingNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd47f1db7-e738-4ef4-9228-898e196f2550',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100005,
            'BuildingNumber',
            'Building Number',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f23d3411-5e29-4e9f-9a8b-c348c669fac0' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'FloorNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f23d3411-5e29-4e9f-9a8b-c348c669fac0',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100006,
            'FloorNumber',
            'Floor Number',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e82eeab8-cf65-47c8-8f89-beabcbcd4bb1' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'SectionLetterOrNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e82eeab8-cf65-47c8-8f89-beabcbcd4bb1',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100007,
            'SectionLetterOrNumber',
            'Section Letter Or Number',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '68cbd912-09a4-4dac-ba37-e1d85259c863' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'PricingKey')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '68cbd912-09a4-4dac-ba37-e1d85259c863',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100008,
            'PricingKey',
            'Pricing Key',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '68d47094-8e26-43fe-ac33-87270eec458a' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'UseCode')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '68d47094-8e26-43fe-ac33-87270eec458a',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100009,
            'UseCode',
            'Use Code',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1fc2b784-bd15-41bf-8568-bb0cfbdd6808' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'SquareFootArea')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1fc2b784-bd15-41bf-8568-bb0cfbdd6808',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100010,
            'SquareFootArea',
            'Square Foot Area',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '39d42793-4c44-4dce-9403-1aa6fd170727' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'SquareFootRate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '39d42793-4c44-4dce-9403-1aa6fd170727',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100011,
            'SquareFootRate',
            'Square Foot Rate',
            NULL,
            'decimal',
            9,
            14,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '915331e5-2bb9-4d4a-b8fb-1f96c27b47f3' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'FramingType')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '915331e5-2bb9-4d4a-b8fb-1f96c27b47f3',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100012,
            'FramingType',
            'Framing Type',
            NULL,
            'decimal',
            5,
            9,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0a867233-2999-445c-8cc8-826a4c96978f' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'WallType')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0a867233-2999-445c-8cc8-826a4c96978f',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100013,
            'WallType',
            'Wall Type',
            NULL,
            'decimal',
            5,
            9,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7e16ff42-2f0e-4e52-8dfb-781b5047c757' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'WallHeight')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7e16ff42-2f0e-4e52-8dfb-781b5047c757',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100014,
            'WallHeight',
            'Wall Height',
            NULL,
            'decimal',
            5,
            9,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '280649ee-684e-4a11-8e27-5bf73491920b' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'HeatingACValueAdjustment')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '280649ee-684e-4a11-8e27-5bf73491920b',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100015,
            'HeatingACValueAdjustment',
            'Heating AC Value Adjustment',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9d32534e-41de-4192-b33d-d60491e235a7' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'SprinklerValueAdjustment')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9d32534e-41de-4192-b33d-d60491e235a7',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100016,
            'SprinklerValueAdjustment',
            'Sprinkler Value Adjustment',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0159ecc4-acf9-4ce6-bf15-3d39797f2eb6' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'AverageDepthForStripRetail')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0159ecc4-acf9-4ce6-bf15-3d39797f2eb6',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100017,
            'AverageDepthForStripRetail',
            'Average Depth For Strip Retail',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3204868b-747b-4dc8-8326-259ae1bb35ad' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'IndividuallyOwnedUnit')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3204868b-747b-4dc8-8326-259ae1bb35ad',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100018,
            'IndividuallyOwnedUnit',
            'Individually Owned Unit',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0d18f3d9-c484-4ddc-af41-e500f38ab2ec' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'IndividuallyOwnedUnitSize')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0d18f3d9-c484-4ddc-af41-e500f38ab2ec',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100019,
            'IndividuallyOwnedUnitSize',
            'Individually Owned Unit Size',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5dd516bb-38b0-4f3e-9dc0-0b3558cd5fe8' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'ConfigurationCode')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5dd516bb-38b0-4f3e-9dc0-0b3558cd5fe8',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100020,
            'ConfigurationCode',
            'Configuration Code',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f70bc30e-c0e6-4ba0-834b-04af159a39fe' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'NumberOfUnits')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f70bc30e-c0e6-4ba0-834b-04af159a39fe',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100021,
            'NumberOfUnits',
            'Number Of Units',
            NULL,
            'decimal',
            5,
            9,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'da4816ff-7bc2-4cca-8485-0e0ce9c3cba0' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'AverageUnitSize')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'da4816ff-7bc2-4cca-8485-0e0ce9c3cba0',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100022,
            'AverageUnitSize',
            'Average Unit Size',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9b35346c-58d5-415a-b6e5-3a5141e9cdb7' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'ImprovementInstanceNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9b35346c-58d5-415a-b6e5-3a5141e9cdb7',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100023,
            'ImprovementInstanceNumber',
            'Improvement Instance Number',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7132a93f-0c25-4167-9387-fa5ee2430312' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'BuildingInstanceNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7132a93f-0c25-4167-9387-fa5ee2430312',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100024,
            'BuildingInstanceNumber',
            'Building Instance Number',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd20b473b-3217-44c9-bb3c-4e39f4d4ddc6' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'BuildingDetailInstanceNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd20b473b-3217-44c9-bb3c-4e39f4d4ddc6',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100025,
            'BuildingDetailInstanceNumber',
            'Building Detail Instance Number',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ad592629-8cd7-467a-8b77-1a519784d2c3' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ad592629-8cd7-467a-8b77-1a519784d2c3',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100026,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c9f7e2f7-29a2-4d2e-b19b-c972fa975e7a' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c9f7e2f7-29a2-4d2e-b19b-c972fa975e7a',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100027,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '60a4273e-9858-47f6-8c29-06dadd7ade87' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '60a4273e-9858-47f6-8c29-06dadd7ade87',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e2520b27-78eb-4b83-96e9-752e61c1d810' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'ParcelID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e2520b27-78eb-4b83-96e9-752e61c1d810',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100002,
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
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'db61a2f6-3955-49b3-8afd-9baabb1d9095' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'SourceDocumentID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'db61a2f6-3955-49b3-8afd-9baabb1d9095',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100003,
            'SourceDocumentID',
            'Source Document ID',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8f0233e8-f7fb-4f3e-9029-dedf5f101cd1' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'SourceYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '8f0233e8-f7fb-4f3e-9029-dedf5f101cd1',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100004,
            'SourceYear',
            'Source Year',
            NULL,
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
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f3888ca2-10d4-44ed-b23e-074370c9fbc0' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'LandInstanceNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f3888ca2-10d4-44ed-b23e-074370c9fbc0',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100005,
            'LandInstanceNumber',
            'Land Instance Number',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5d8d66e4-2d2a-457e-add1-de243c9539f8' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'LandLotTypeCode')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5d8d66e4-2d2a-457e-add1-de243c9539f8',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100006,
            'LandLotTypeCode',
            'Land Lot Type Code',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'fd7501cc-ad9e-4de8-a6d6-341a75fadb89' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'ActualFrontage')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'fd7501cc-ad9e-4de8-a6d6-341a75fadb89',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100007,
            'ActualFrontage',
            'Actual Frontage',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd115ab3c-d60b-4b2e-b73f-f7c89943bf88' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'EffectiveFrontage')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd115ab3c-d60b-4b2e-b73f-f7c89943bf88',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100008,
            'EffectiveFrontage',
            'Effective Frontage',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '68b9359a-671e-4618-8eba-89b043d3f73c' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'EffectiveDepth')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '68b9359a-671e-4618-8eba-89b043d3f73c',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100009,
            'EffectiveDepth',
            'Effective Depth',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '42085c38-c992-4b3b-bdf4-6ccfd19c61eb' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'BaseRate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '42085c38-c992-4b3b-bdf4-6ccfd19c61eb',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100010,
            'BaseRate',
            'Base Rate',
            NULL,
            'decimal',
            9,
            14,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4198cb60-395f-4125-87f1-fa03345903c3' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'AppraisedValue')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4198cb60-395f-4125-87f1-fa03345903c3',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100011,
            'AppraisedValue',
            'Appraised Value',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6566e3c5-0736-41b2-9a4c-4fed28c85fc4' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'Acreage')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6566e3c5-0736-41b2-9a4c-4fed28c85fc4',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100012,
            'Acreage',
            'Acreage',
            NULL,
            'decimal',
            9,
            14,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3100a655-0ee0-49a3-be64-d321dbdbf2ef' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'SquareFeet')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3100a655-0ee0-49a3-be64-d321dbdbf2ef',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100013,
            'SquareFeet',
            'Square Feet',
            NULL,
            'decimal',
            9,
            16,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '73860285-52b3-4e6e-bf1c-be61b403a037' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'SoilID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '73860285-52b3-4e6e-bf1c-be61b403a037',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100014,
            'SoilID',
            'Soil ID',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c7e8a0fc-02e6-4030-844d-45ef24ffd09e' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'SoilProductivityFactor')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c7e8a0fc-02e6-4030-844d-45ef24ffd09e',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100015,
            'SoilProductivityFactor',
            'Soil Productivity Factor',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '345d3029-2545-42c6-bda2-dedd57e5e995' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'InfluenceFactorCode1')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '345d3029-2545-42c6-bda2-dedd57e5e995',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100016,
            'InfluenceFactorCode1',
            'Influence Factor Code 1',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '72bfccdc-eb20-4aa2-95e3-3378e99c99d6' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'InfluenceFactor1')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '72bfccdc-eb20-4aa2-95e3-3378e99c99d6',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100017,
            'InfluenceFactor1',
            'Influence Factor 1',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '23c3a83a-5e74-4a5e-bba1-1024af05749f' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'InfluenceFactorCode2')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '23c3a83a-5e74-4a5e-bba1-1024af05749f',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100018,
            'InfluenceFactorCode2',
            'Influence Factor Code 2',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cb602097-a4b3-41f1-a361-6f09a5e545cd' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'InfluenceFactor2')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'cb602097-a4b3-41f1-a361-6f09a5e545cd',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100019,
            'InfluenceFactor2',
            'Influence Factor 2',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1d49edcf-3d4f-4926-990a-504f671708a5' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'InfluenceFactorCode3')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1d49edcf-3d4f-4926-990a-504f671708a5',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100020,
            'InfluenceFactorCode3',
            'Influence Factor Code 3',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '280637b3-003b-43d3-b011-eb542791442b' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'InfluenceFactor3')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '280637b3-003b-43d3-b011-eb542791442b',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100021,
            'InfluenceFactor3',
            'Influence Factor 3',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e6fff691-d3b5-4f3c-81ef-4c541a7e1caf' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'DepthFactor')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e6fff691-d3b5-4f3c-81ef-4c541a7e1caf',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100022,
            'DepthFactor',
            'Depth Factor',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd6f4033d-792a-4a19-b129-d4c3cac4090b' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'AcreageFactor')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd6f4033d-792a-4a19-b129-d4c3cac4090b',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100023,
            'AcreageFactor',
            'Acreage Factor',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b8a4e9b2-ee88-417d-927f-44fd74bef5f6' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'AVLand1PercentCap')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b8a4e9b2-ee88-417d-927f-44fd74bef5f6',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100024,
            'AVLand1PercentCap',
            'AV Land 1 Percent Cap',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '024b9e4c-c7cb-4df8-a363-3a44c378c744' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'AVLand2PercentCap')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '024b9e4c-c7cb-4df8-a363-3a44c378c744',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100025,
            'AVLand2PercentCap',
            'AV Land 2 Percent Cap',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6d01c5c5-ea82-4321-99ae-5c8d76889bcb' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'AVLand3PercentCap')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6d01c5c5-ea82-4321-99ae-5c8d76889bcb',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100026,
            'AVLand3PercentCap',
            'AV Land 3 Percent Cap',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b605865c-c455-4b8c-82da-3ae63ebdeaeb' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b605865c-c455-4b8c-82da-3ae63ebdeaeb',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1ad9d4e6-24dc-4b42-9a84-378423c6f76a' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1ad9d4e6-24dc-4b42-9a84-378423c6f76a',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9d91e25d-b0fb-4df6-9e32-085602c5edfe' OR (EntityID = '31277FC0-2707-4E34-B264-651FAD944BF3' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9d91e25d-b0fb-4df6-9e32-085602c5edfe',
            '31277FC0-2707-4E34-B264-651FAD944BF3', -- Entity: DLGF Buildings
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2d2905aa-14df-4bfc-a124-fbe137bbf903' OR (EntityID = '31277FC0-2707-4E34-B264-651FAD944BF3' AND Name = 'ParcelID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2d2905aa-14df-4bfc-a124-fbe137bbf903',
            '31277FC0-2707-4E34-B264-651FAD944BF3', -- Entity: DLGF Buildings
            100002,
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
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1e050e07-38b5-4d0b-9ca2-51b145915b33' OR (EntityID = '31277FC0-2707-4E34-B264-651FAD944BF3' AND Name = 'SourceDocumentID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1e050e07-38b5-4d0b-9ca2-51b145915b33',
            '31277FC0-2707-4E34-B264-651FAD944BF3', -- Entity: DLGF Buildings
            100003,
            'SourceDocumentID',
            'Source Document ID',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '145321dc-53f6-44b7-8448-56b9cf540adf' OR (EntityID = '31277FC0-2707-4E34-B264-651FAD944BF3' AND Name = 'SourceYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '145321dc-53f6-44b7-8448-56b9cf540adf',
            '31277FC0-2707-4E34-B264-651FAD944BF3', -- Entity: DLGF Buildings
            100004,
            'SourceYear',
            'Source Year',
            NULL,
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
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bb800c53-4131-4751-9293-f128e97b7dc5' OR (EntityID = '31277FC0-2707-4E34-B264-651FAD944BF3' AND Name = 'BuildingNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bb800c53-4131-4751-9293-f128e97b7dc5',
            '31277FC0-2707-4E34-B264-651FAD944BF3', -- Entity: DLGF Buildings
            100005,
            'BuildingNumber',
            'Building Number',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '17441f64-153a-4938-9b52-87fe8af89e30' OR (EntityID = '31277FC0-2707-4E34-B264-651FAD944BF3' AND Name = 'PricingKeyPredominantUse')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '17441f64-153a-4938-9b52-87fe8af89e30',
            '31277FC0-2707-4E34-B264-651FAD944BF3', -- Entity: DLGF Buildings
            100006,
            'PricingKeyPredominantUse',
            'Pricing Key Predominant Use',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4d7335fb-41a7-41e6-a353-055f73e1f940' OR (EntityID = '31277FC0-2707-4E34-B264-651FAD944BF3' AND Name = 'NumberOfFloors')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4d7335fb-41a7-41e6-a353-055f73e1f940',
            '31277FC0-2707-4E34-B264-651FAD944BF3', -- Entity: DLGF Buildings
            100007,
            'NumberOfFloors',
            'Number Of Floors',
            NULL,
            'decimal',
            5,
            6,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '01d7813e-07b8-4de4-b02d-47a39dfecd75' OR (EntityID = '31277FC0-2707-4E34-B264-651FAD944BF3' AND Name = 'TotalSquareFootArea')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '01d7813e-07b8-4de4-b02d-47a39dfecd75',
            '31277FC0-2707-4E34-B264-651FAD944BF3', -- Entity: DLGF Buildings
            100008,
            'TotalSquareFootArea',
            'Total Square Foot Area',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7a75a246-1b22-467e-8ecf-0d64b445e029' OR (EntityID = '31277FC0-2707-4E34-B264-651FAD944BF3' AND Name = 'TotalBaseValue')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7a75a246-1b22-467e-8ecf-0d64b445e029',
            '31277FC0-2707-4E34-B264-651FAD944BF3', -- Entity: DLGF Buildings
            100009,
            'TotalBaseValue',
            'Total Base Value',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'aec18ce3-54eb-435f-b91f-1f94edc68a96' OR (EntityID = '31277FC0-2707-4E34-B264-651FAD944BF3' AND Name = 'PlumbingFixturesValue')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'aec18ce3-54eb-435f-b91f-1f94edc68a96',
            '31277FC0-2707-4E34-B264-651FAD944BF3', -- Entity: DLGF Buildings
            100010,
            'PlumbingFixturesValue',
            'Plumbing Fixtures Value',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0cf9a509-99be-4f13-9e18-2f82ee2cf8aa' OR (EntityID = '31277FC0-2707-4E34-B264-651FAD944BF3' AND Name = 'SpecialFeaturesValue')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0cf9a509-99be-4f13-9e18-2f82ee2cf8aa',
            '31277FC0-2707-4E34-B264-651FAD944BF3', -- Entity: DLGF Buildings
            100011,
            'SpecialFeaturesValue',
            'Special Features Value',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '82bdda9f-dc1d-41b7-a1e0-1dbba7b60367' OR (EntityID = '31277FC0-2707-4E34-B264-651FAD944BF3' AND Name = 'ExteriorFeaturesValue')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '82bdda9f-dc1d-41b7-a1e0-1dbba7b60367',
            '31277FC0-2707-4E34-B264-651FAD944BF3', -- Entity: DLGF Buildings
            100012,
            'ExteriorFeaturesValue',
            'Exterior Features Value',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e4d28e5d-cc3a-4dbe-b3e4-488072247331' OR (EntityID = '31277FC0-2707-4E34-B264-651FAD944BF3' AND Name = 'ImprovementInstanceNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e4d28e5d-cc3a-4dbe-b3e4-488072247331',
            '31277FC0-2707-4E34-B264-651FAD944BF3', -- Entity: DLGF Buildings
            100013,
            'ImprovementInstanceNumber',
            'Improvement Instance Number',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5b11bb97-51ba-482b-81de-1f2f6e6bb05a' OR (EntityID = '31277FC0-2707-4E34-B264-651FAD944BF3' AND Name = 'BuildingInstanceNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5b11bb97-51ba-482b-81de-1f2f6e6bb05a',
            '31277FC0-2707-4E34-B264-651FAD944BF3', -- Entity: DLGF Buildings
            100014,
            'BuildingInstanceNumber',
            'Building Instance Number',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '80f24f53-3eb8-4454-927a-fa1b5d6109c2' OR (EntityID = '31277FC0-2707-4E34-B264-651FAD944BF3' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '80f24f53-3eb8-4454-927a-fa1b5d6109c2',
            '31277FC0-2707-4E34-B264-651FAD944BF3', -- Entity: DLGF Buildings
            100015,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9f8eef1f-e559-4ef7-a030-4b8b79d1cb70' OR (EntityID = '31277FC0-2707-4E34-B264-651FAD944BF3' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9f8eef1f-e559-4ef7-a030-4b8b79d1cb70',
            '31277FC0-2707-4E34-B264-651FAD944BF3', -- Entity: DLGF Buildings
            100016,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '825996ce-b130-49fe-a0a4-240520c5e3e8' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '825996ce-b130-49fe-a0a4-240520c5e3e8',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0bf1ff15-32a0-4b7d-b73d-d529e34efd63' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'ParcelID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0bf1ff15-32a0-4b7d-b73d-d529e34efd63',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100002,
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
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '84a92814-e1e9-4342-bd2f-e7377682deba' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'SourceDocumentID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '84a92814-e1e9-4342-bd2f-e7377682deba',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100003,
            'SourceDocumentID',
            'Source Document ID',
            'The SourceDocument for the DLGF geodatabase pull this row came from (DocumentType StatewideParcelDataset).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8b788e7d-0b4e-4a25-93eb-250b4583bbbd' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'SourceYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '8b788e7d-0b4e-4a25-93eb-250b4583bbbd',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100004,
            'SourceYear',
            'Source Year',
            NULL,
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
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '030569ef-4e4f-45d0-8929-e79e3f3cd63e' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'DwellingOrBuildingNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '030569ef-4e4f-45d0-8929-e79e3f3cd63e',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100005,
            'DwellingOrBuildingNumber',
            'Dwelling Or Building Number',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '25fa177e-858f-407b-a0e6-02c6cb471f0a' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'ImprovementInstanceNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '25fa177e-858f-407b-a0e6-02c6cb471f0a',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100006,
            'ImprovementInstanceNumber',
            'Improvement Instance Number',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3b2754a1-e647-4324-9a01-5faa4985174f' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'ImprovementTypeCode')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3b2754a1-e647-4324-9a01-5faa4985174f',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100007,
            'ImprovementTypeCode',
            'Improvement Type Code',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '94a32351-76b1-4d9b-8af6-fe8109569ed7' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'StoryHeightOrHeight')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '94a32351-76b1-4d9b-8af6-fe8109569ed7',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100008,
            'StoryHeightOrHeight',
            'Story Height Or Height',
            NULL,
            'decimal',
            5,
            9,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e6305ac4-80c0-4ea2-9dda-7a740c17cd9d' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'ConstructionTypeCode')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e6305ac4-80c0-4ea2-9dda-7a740c17cd9d',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100009,
            'ConstructionTypeCode',
            'Construction Type Code',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '481b2196-e723-4524-865d-eab9863a26b0' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'YearConstructed')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '481b2196-e723-4524-865d-eab9863a26b0',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100010,
            'YearConstructed',
            'Year Constructed',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '92704e7d-935c-4413-9644-21a5a5c32fe1' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'YearRemodeled')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '92704e7d-935c-4413-9644-21a5a5c32fe1',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100011,
            'YearRemodeled',
            'Year Remodeled',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f1ca7bf4-527c-40c8-9904-22094e8838b7' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'EffectiveConstructionYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f1ca7bf4-527c-40c8-9904-22094e8838b7',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100012,
            'EffectiveConstructionYear',
            'Effective Construction Year',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f382beae-6b7e-4d7c-8b6d-bbf507fa917b' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'Grade')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f382beae-6b7e-4d7c-8b6d-bbf507fa917b',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100013,
            'Grade',
            'Grade',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cfd7485a-2655-41ba-aa04-4fb6d7b63c12' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'ConditionCode')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'cfd7485a-2655-41ba-aa04-4fb6d7b63c12',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100014,
            'ConditionCode',
            'Condition Code',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '51feceeb-607a-4d75-a63f-12adff908142' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'NeighborhoodCode')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '51feceeb-607a-4d75-a63f-12adff908142',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100015,
            'NeighborhoodCode',
            'Neighborhood Code',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3d3348e6-b683-4693-8860-ad101b1f0b83' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'ImprovementSize')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3d3348e6-b683-4693-8860-ad101b1f0b83',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100016,
            'ImprovementSize',
            'Improvement Size',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ac73e4d3-bfce-41bc-b469-790c887d79f2' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'ReplacementCost')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ac73e4d3-bfce-41bc-b469-790c887d79f2',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100017,
            'ReplacementCost',
            'Replacement Cost',
            'Replacement cost new for this improvement (before depreciation). A cost-approach input.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '763bb8cd-ea0e-44f9-ab51-d7961a33b04e' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'AppraisedValue')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '763bb8cd-ea0e-44f9-ab51-d7961a33b04e',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100018,
            'AppraisedValue',
            'Appraised Value',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a986d00b-5310-4e40-b26f-e54c4dcfaa49' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'PhysicalDepreciationPct')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a986d00b-5310-4e40-b26f-e54c4dcfaa49',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100019,
            'PhysicalDepreciationPct',
            'Physical Depreciation Pct',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5249ecfd-f630-4337-8446-138b2478e0e5' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'ObsolescenceDepreciationPct')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5249ecfd-f630-4337-8446-138b2478e0e5',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100020,
            'ObsolescenceDepreciationPct',
            'Obsolescence Depreciation Pct',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2c61c83e-0759-4a0d-92e7-bb9be1d27470' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'PercentComplete')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2c61c83e-0759-4a0d-92e7-bb9be1d27470',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100021,
            'PercentComplete',
            'Percent Complete',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '369ea847-3bb6-412d-be7b-61292b3adfd5' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'AVImprovements1PercentCap')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '369ea847-3bb6-412d-be7b-61292b3adfd5',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100022,
            'AVImprovements1PercentCap',
            'AV Improvements 1 Percent Cap',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5eaafe75-7432-4dce-829e-11ef8cc40885' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'AVImprovements2PercentCap')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5eaafe75-7432-4dce-829e-11ef8cc40885',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100023,
            'AVImprovements2PercentCap',
            'AV Improvements 2 Percent Cap',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '022ed489-927b-41ea-a4af-2181f3b147d6' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'AVImprovements3PercentCap')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '022ed489-927b-41ea-a4af-2181f3b147d6',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100024,
            'AVImprovements3PercentCap',
            'AV Improvements 3 Percent Cap',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0ee961d7-23d1-4179-9dab-0c79164b3a2a' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0ee961d7-23d1-4179-9dab-0c79164b3a2a',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100025,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ac494e59-e3b6-4b43-b403-a3e11abba551' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ac494e59-e3b6-4b43-b403-a3e11abba551',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100026,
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


/* Create Entity Relationship: Source Documents -> DLGF Building Details (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '39090c75-44ee-4283-b85e-1777dab2b20e'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('39090c75-44ee-4283-b85e-1777dab2b20e', '30AF9254-9D7A-442A-A064-0B4448E21AB1', '71032967-EE8D-4E83-8905-1FAB9C3239F9', 'SourceDocumentID', 'One To Many', 1, 1, 19, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Source Documents -> DLGF Lands (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '8af506dc-ca7d-4160-b40a-69c2fe14cb5b'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('8af506dc-ca7d-4160-b40a-69c2fe14cb5b', '30AF9254-9D7A-442A-A064-0B4448E21AB1', '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', 'SourceDocumentID', 'One To Many', 1, 1, 20, GETUTCDATE(), GETUTCDATE())
   END;
                    
/* Create Entity Relationship: Source Documents -> DLGF Buildings (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'c3c8adc4-88ca-4434-9d7d-b4c298dad793'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('c3c8adc4-88ca-4434-9d7d-b4c298dad793', '30AF9254-9D7A-442A-A064-0B4448E21AB1', '31277FC0-2707-4E34-B264-651FAD944BF3', 'SourceDocumentID', 'One To Many', 1, 1, 21, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Source Documents -> DLGF Improvements (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '4a8225f4-11b7-46fe-a6d9-d263833aa6f1'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('4a8225f4-11b7-46fe-a6d9-d263833aa6f1', '30AF9254-9D7A-442A-A064-0B4448E21AB1', 'C048498E-29E6-4B79-8C07-DF9D59116EC1', 'SourceDocumentID', 'One To Many', 1, 1, 22, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Parcels -> DLGF Improvements (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '38853849-f821-496b-9e1a-9e545e01d2d6'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('38853849-f821-496b-9e1a-9e545e01d2d6', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', 'C048498E-29E6-4B79-8C07-DF9D59116EC1', 'ParcelID', 'One To Many', 1, 1, 15, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Parcels -> DLGF Lands (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '0d218b8c-d64f-4305-ace8-ae41c0ac1ab4'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('0d218b8c-d64f-4305-ace8-ae41c0ac1ab4', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', 'ParcelID', 'One To Many', 1, 1, 16, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Parcels -> DLGF Building Details (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '6229c56f-51eb-480f-a998-7fa9c1401845'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('6229c56f-51eb-480f-a998-7fa9c1401845', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', '71032967-EE8D-4E83-8905-1FAB9C3239F9', 'ParcelID', 'One To Many', 1, 1, 17, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Parcels -> DLGF Buildings (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '75039016-fdc3-41f2-8c12-6293139b689f'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('75039016-fdc3-41f2-8c12-6293139b689f', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', '31277FC0-2707-4E34-B264-651FAD944BF3', 'ParcelID', 'One To Many', 1, 1, 18, GETUTCDATE(), GETUTCDATE())
   END;

/* Index for Foreign Keys for DLGFBuildingDetail */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Building Details
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table DLGFBuildingDetail
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_DLGFBuildingDetail_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[DLGFBuildingDetail]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_DLGFBuildingDetail_ParcelID ON [indiana_tax].[DLGFBuildingDetail] ([ParcelID]);

-- Index for foreign key SourceDocumentID in table DLGFBuildingDetail
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_DLGFBuildingDetail_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[DLGFBuildingDetail]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_DLGFBuildingDetail_SourceDocumentID ON [indiana_tax].[DLGFBuildingDetail] ([SourceDocumentID]);

/* SQL text to update entity field related entity name field map for entity field ID 12451EAE-9920-4467-91BF-6E53E5DEF9DB */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='12451EAE-9920-4467-91BF-6E53E5DEF9DB', @RelatedEntityNameFieldMap='Parcel';

/* Index for Foreign Keys for DLGFBuilding */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Buildings
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table DLGFBuilding
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_DLGFBuilding_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[DLGFBuilding]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_DLGFBuilding_ParcelID ON [indiana_tax].[DLGFBuilding] ([ParcelID]);

-- Index for foreign key SourceDocumentID in table DLGFBuilding
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_DLGFBuilding_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[DLGFBuilding]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_DLGFBuilding_SourceDocumentID ON [indiana_tax].[DLGFBuilding] ([SourceDocumentID]);

/* SQL text to update entity field related entity name field map for entity field ID 2D2905AA-14DF-4BFC-A124-FBE137BBF903 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='2D2905AA-14DF-4BFC-A124-FBE137BBF903', @RelatedEntityNameFieldMap='Parcel';

/* Index for Foreign Keys for DLGFImprovement */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Improvements
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table DLGFImprovement
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_DLGFImprovement_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[DLGFImprovement]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_DLGFImprovement_ParcelID ON [indiana_tax].[DLGFImprovement] ([ParcelID]);

-- Index for foreign key SourceDocumentID in table DLGFImprovement
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_DLGFImprovement_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[DLGFImprovement]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_DLGFImprovement_SourceDocumentID ON [indiana_tax].[DLGFImprovement] ([SourceDocumentID]);

/* SQL text to update entity field related entity name field map for entity field ID 0BF1FF15-32A0-4B7D-B73D-D529E34EFD63 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='0BF1FF15-32A0-4B7D-B73D-D529E34EFD63', @RelatedEntityNameFieldMap='Parcel';

/* Index for Foreign Keys for DLGFLand */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Lands
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table DLGFLand
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_DLGFLand_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[DLGFLand]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_DLGFLand_ParcelID ON [indiana_tax].[DLGFLand] ([ParcelID]);

-- Index for foreign key SourceDocumentID in table DLGFLand
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_DLGFLand_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[DLGFLand]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_DLGFLand_SourceDocumentID ON [indiana_tax].[DLGFLand] ([SourceDocumentID]);

/* SQL text to update entity field related entity name field map for entity field ID E2520B27-78EB-4B83-96E9-752E61C1D810 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='E2520B27-78EB-4B83-96E9-752E61C1D810', @RelatedEntityNameFieldMap='Parcel';

/* Base View SQL for DLGF Building Details */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Building Details
-- Item: vwDLGFBuildingDetails
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      DLGF Building Details
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  DLGFBuildingDetail
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwDLGFBuildingDetails]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwDLGFBuildingDetails];
GO

CREATE VIEW [indiana_tax].[vwDLGFBuildingDetails]
AS
SELECT
    d.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel]
FROM
    [indiana_tax].[DLGFBuildingDetail] AS d
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [d].[ParcelID] = indianataxParcel_ParcelID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwDLGFBuildingDetails] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for DLGF Building Details */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Building Details
-- Item: Permissions for vwDLGFBuildingDetails
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwDLGFBuildingDetails] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for DLGF Building Details */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Building Details
-- Item: spCreateDLGFBuildingDetail
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR DLGFBuildingDetail
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateDLGFBuildingDetail]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateDLGFBuildingDetail];
GO

CREATE PROCEDURE [indiana_tax].[spCreateDLGFBuildingDetail]
    @ID uniqueidentifier = NULL,
    @ParcelID uniqueidentifier,
    @SourceDocumentID uniqueidentifier,
    @SourceYear smallint,
    @BuildingNumber_Clear bit = 0,
    @BuildingNumber nvarchar(20) = NULL,
    @FloorNumber_Clear bit = 0,
    @FloorNumber nvarchar(10) = NULL,
    @SectionLetterOrNumber_Clear bit = 0,
    @SectionLetterOrNumber nvarchar(10) = NULL,
    @PricingKey_Clear bit = 0,
    @PricingKey nvarchar(20) = NULL,
    @UseCode_Clear bit = 0,
    @UseCode nvarchar(20) = NULL,
    @SquareFootArea_Clear bit = 0,
    @SquareFootArea decimal(14, 2) = NULL,
    @SquareFootRate_Clear bit = 0,
    @SquareFootRate decimal(14, 4) = NULL,
    @FramingType_Clear bit = 0,
    @FramingType decimal(9, 2) = NULL,
    @WallType_Clear bit = 0,
    @WallType decimal(9, 2) = NULL,
    @WallHeight_Clear bit = 0,
    @WallHeight decimal(9, 2) = NULL,
    @HeatingACValueAdjustment_Clear bit = 0,
    @HeatingACValueAdjustment decimal(14, 2) = NULL,
    @SprinklerValueAdjustment_Clear bit = 0,
    @SprinklerValueAdjustment decimal(14, 2) = NULL,
    @AverageDepthForStripRetail_Clear bit = 0,
    @AverageDepthForStripRetail nvarchar(20) = NULL,
    @IndividuallyOwnedUnit_Clear bit = 0,
    @IndividuallyOwnedUnit nvarchar(10) = NULL,
    @IndividuallyOwnedUnitSize_Clear bit = 0,
    @IndividuallyOwnedUnitSize decimal(14, 2) = NULL,
    @ConfigurationCode_Clear bit = 0,
    @ConfigurationCode nvarchar(20) = NULL,
    @NumberOfUnits_Clear bit = 0,
    @NumberOfUnits decimal(9, 2) = NULL,
    @AverageUnitSize_Clear bit = 0,
    @AverageUnitSize decimal(14, 2) = NULL,
    @ImprovementInstanceNumber_Clear bit = 0,
    @ImprovementInstanceNumber int = NULL,
    @BuildingInstanceNumber_Clear bit = 0,
    @BuildingInstanceNumber int = NULL,
    @BuildingDetailInstanceNumber_Clear bit = 0,
    @BuildingDetailInstanceNumber int = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[DLGFBuildingDetail]
            (
                [ID],
                [ParcelID],
                [SourceDocumentID],
                [SourceYear],
                [BuildingNumber],
                [FloorNumber],
                [SectionLetterOrNumber],
                [PricingKey],
                [UseCode],
                [SquareFootArea],
                [SquareFootRate],
                [FramingType],
                [WallType],
                [WallHeight],
                [HeatingACValueAdjustment],
                [SprinklerValueAdjustment],
                [AverageDepthForStripRetail],
                [IndividuallyOwnedUnit],
                [IndividuallyOwnedUnitSize],
                [ConfigurationCode],
                [NumberOfUnits],
                [AverageUnitSize],
                [ImprovementInstanceNumber],
                [BuildingInstanceNumber],
                [BuildingDetailInstanceNumber]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ParcelID,
                @SourceDocumentID,
                @SourceYear,
                CASE WHEN @BuildingNumber_Clear = 1 THEN NULL ELSE ISNULL(@BuildingNumber, NULL) END,
                CASE WHEN @FloorNumber_Clear = 1 THEN NULL ELSE ISNULL(@FloorNumber, NULL) END,
                CASE WHEN @SectionLetterOrNumber_Clear = 1 THEN NULL ELSE ISNULL(@SectionLetterOrNumber, NULL) END,
                CASE WHEN @PricingKey_Clear = 1 THEN NULL ELSE ISNULL(@PricingKey, NULL) END,
                CASE WHEN @UseCode_Clear = 1 THEN NULL ELSE ISNULL(@UseCode, NULL) END,
                CASE WHEN @SquareFootArea_Clear = 1 THEN NULL ELSE ISNULL(@SquareFootArea, NULL) END,
                CASE WHEN @SquareFootRate_Clear = 1 THEN NULL ELSE ISNULL(@SquareFootRate, NULL) END,
                CASE WHEN @FramingType_Clear = 1 THEN NULL ELSE ISNULL(@FramingType, NULL) END,
                CASE WHEN @WallType_Clear = 1 THEN NULL ELSE ISNULL(@WallType, NULL) END,
                CASE WHEN @WallHeight_Clear = 1 THEN NULL ELSE ISNULL(@WallHeight, NULL) END,
                CASE WHEN @HeatingACValueAdjustment_Clear = 1 THEN NULL ELSE ISNULL(@HeatingACValueAdjustment, NULL) END,
                CASE WHEN @SprinklerValueAdjustment_Clear = 1 THEN NULL ELSE ISNULL(@SprinklerValueAdjustment, NULL) END,
                CASE WHEN @AverageDepthForStripRetail_Clear = 1 THEN NULL ELSE ISNULL(@AverageDepthForStripRetail, NULL) END,
                CASE WHEN @IndividuallyOwnedUnit_Clear = 1 THEN NULL ELSE ISNULL(@IndividuallyOwnedUnit, NULL) END,
                CASE WHEN @IndividuallyOwnedUnitSize_Clear = 1 THEN NULL ELSE ISNULL(@IndividuallyOwnedUnitSize, NULL) END,
                CASE WHEN @ConfigurationCode_Clear = 1 THEN NULL ELSE ISNULL(@ConfigurationCode, NULL) END,
                CASE WHEN @NumberOfUnits_Clear = 1 THEN NULL ELSE ISNULL(@NumberOfUnits, NULL) END,
                CASE WHEN @AverageUnitSize_Clear = 1 THEN NULL ELSE ISNULL(@AverageUnitSize, NULL) END,
                CASE WHEN @ImprovementInstanceNumber_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementInstanceNumber, NULL) END,
                CASE WHEN @BuildingInstanceNumber_Clear = 1 THEN NULL ELSE ISNULL(@BuildingInstanceNumber, NULL) END,
                CASE WHEN @BuildingDetailInstanceNumber_Clear = 1 THEN NULL ELSE ISNULL(@BuildingDetailInstanceNumber, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[DLGFBuildingDetail]
            (
                [ParcelID],
                [SourceDocumentID],
                [SourceYear],
                [BuildingNumber],
                [FloorNumber],
                [SectionLetterOrNumber],
                [PricingKey],
                [UseCode],
                [SquareFootArea],
                [SquareFootRate],
                [FramingType],
                [WallType],
                [WallHeight],
                [HeatingACValueAdjustment],
                [SprinklerValueAdjustment],
                [AverageDepthForStripRetail],
                [IndividuallyOwnedUnit],
                [IndividuallyOwnedUnitSize],
                [ConfigurationCode],
                [NumberOfUnits],
                [AverageUnitSize],
                [ImprovementInstanceNumber],
                [BuildingInstanceNumber],
                [BuildingDetailInstanceNumber]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                @SourceDocumentID,
                @SourceYear,
                CASE WHEN @BuildingNumber_Clear = 1 THEN NULL ELSE ISNULL(@BuildingNumber, NULL) END,
                CASE WHEN @FloorNumber_Clear = 1 THEN NULL ELSE ISNULL(@FloorNumber, NULL) END,
                CASE WHEN @SectionLetterOrNumber_Clear = 1 THEN NULL ELSE ISNULL(@SectionLetterOrNumber, NULL) END,
                CASE WHEN @PricingKey_Clear = 1 THEN NULL ELSE ISNULL(@PricingKey, NULL) END,
                CASE WHEN @UseCode_Clear = 1 THEN NULL ELSE ISNULL(@UseCode, NULL) END,
                CASE WHEN @SquareFootArea_Clear = 1 THEN NULL ELSE ISNULL(@SquareFootArea, NULL) END,
                CASE WHEN @SquareFootRate_Clear = 1 THEN NULL ELSE ISNULL(@SquareFootRate, NULL) END,
                CASE WHEN @FramingType_Clear = 1 THEN NULL ELSE ISNULL(@FramingType, NULL) END,
                CASE WHEN @WallType_Clear = 1 THEN NULL ELSE ISNULL(@WallType, NULL) END,
                CASE WHEN @WallHeight_Clear = 1 THEN NULL ELSE ISNULL(@WallHeight, NULL) END,
                CASE WHEN @HeatingACValueAdjustment_Clear = 1 THEN NULL ELSE ISNULL(@HeatingACValueAdjustment, NULL) END,
                CASE WHEN @SprinklerValueAdjustment_Clear = 1 THEN NULL ELSE ISNULL(@SprinklerValueAdjustment, NULL) END,
                CASE WHEN @AverageDepthForStripRetail_Clear = 1 THEN NULL ELSE ISNULL(@AverageDepthForStripRetail, NULL) END,
                CASE WHEN @IndividuallyOwnedUnit_Clear = 1 THEN NULL ELSE ISNULL(@IndividuallyOwnedUnit, NULL) END,
                CASE WHEN @IndividuallyOwnedUnitSize_Clear = 1 THEN NULL ELSE ISNULL(@IndividuallyOwnedUnitSize, NULL) END,
                CASE WHEN @ConfigurationCode_Clear = 1 THEN NULL ELSE ISNULL(@ConfigurationCode, NULL) END,
                CASE WHEN @NumberOfUnits_Clear = 1 THEN NULL ELSE ISNULL(@NumberOfUnits, NULL) END,
                CASE WHEN @AverageUnitSize_Clear = 1 THEN NULL ELSE ISNULL(@AverageUnitSize, NULL) END,
                CASE WHEN @ImprovementInstanceNumber_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementInstanceNumber, NULL) END,
                CASE WHEN @BuildingInstanceNumber_Clear = 1 THEN NULL ELSE ISNULL(@BuildingInstanceNumber, NULL) END,
                CASE WHEN @BuildingDetailInstanceNumber_Clear = 1 THEN NULL ELSE ISNULL(@BuildingDetailInstanceNumber, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwDLGFBuildingDetails] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateDLGFBuildingDetail] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for DLGF Building Details */

GRANT EXECUTE ON [indiana_tax].[spCreateDLGFBuildingDetail] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for DLGF Building Details */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Building Details
-- Item: spUpdateDLGFBuildingDetail
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR DLGFBuildingDetail
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateDLGFBuildingDetail]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateDLGFBuildingDetail];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateDLGFBuildingDetail]
    @ID uniqueidentifier,
    @ParcelID uniqueidentifier = NULL,
    @SourceDocumentID uniqueidentifier = NULL,
    @SourceYear smallint = NULL,
    @BuildingNumber_Clear bit = 0,
    @BuildingNumber nvarchar(20) = NULL,
    @FloorNumber_Clear bit = 0,
    @FloorNumber nvarchar(10) = NULL,
    @SectionLetterOrNumber_Clear bit = 0,
    @SectionLetterOrNumber nvarchar(10) = NULL,
    @PricingKey_Clear bit = 0,
    @PricingKey nvarchar(20) = NULL,
    @UseCode_Clear bit = 0,
    @UseCode nvarchar(20) = NULL,
    @SquareFootArea_Clear bit = 0,
    @SquareFootArea decimal(14, 2) = NULL,
    @SquareFootRate_Clear bit = 0,
    @SquareFootRate decimal(14, 4) = NULL,
    @FramingType_Clear bit = 0,
    @FramingType decimal(9, 2) = NULL,
    @WallType_Clear bit = 0,
    @WallType decimal(9, 2) = NULL,
    @WallHeight_Clear bit = 0,
    @WallHeight decimal(9, 2) = NULL,
    @HeatingACValueAdjustment_Clear bit = 0,
    @HeatingACValueAdjustment decimal(14, 2) = NULL,
    @SprinklerValueAdjustment_Clear bit = 0,
    @SprinklerValueAdjustment decimal(14, 2) = NULL,
    @AverageDepthForStripRetail_Clear bit = 0,
    @AverageDepthForStripRetail nvarchar(20) = NULL,
    @IndividuallyOwnedUnit_Clear bit = 0,
    @IndividuallyOwnedUnit nvarchar(10) = NULL,
    @IndividuallyOwnedUnitSize_Clear bit = 0,
    @IndividuallyOwnedUnitSize decimal(14, 2) = NULL,
    @ConfigurationCode_Clear bit = 0,
    @ConfigurationCode nvarchar(20) = NULL,
    @NumberOfUnits_Clear bit = 0,
    @NumberOfUnits decimal(9, 2) = NULL,
    @AverageUnitSize_Clear bit = 0,
    @AverageUnitSize decimal(14, 2) = NULL,
    @ImprovementInstanceNumber_Clear bit = 0,
    @ImprovementInstanceNumber int = NULL,
    @BuildingInstanceNumber_Clear bit = 0,
    @BuildingInstanceNumber int = NULL,
    @BuildingDetailInstanceNumber_Clear bit = 0,
    @BuildingDetailInstanceNumber int = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[DLGFBuildingDetail]
    SET
        [ParcelID] = ISNULL(@ParcelID, [ParcelID]),
        [SourceDocumentID] = ISNULL(@SourceDocumentID, [SourceDocumentID]),
        [SourceYear] = ISNULL(@SourceYear, [SourceYear]),
        [BuildingNumber] = CASE WHEN @BuildingNumber_Clear = 1 THEN NULL ELSE ISNULL(@BuildingNumber, [BuildingNumber]) END,
        [FloorNumber] = CASE WHEN @FloorNumber_Clear = 1 THEN NULL ELSE ISNULL(@FloorNumber, [FloorNumber]) END,
        [SectionLetterOrNumber] = CASE WHEN @SectionLetterOrNumber_Clear = 1 THEN NULL ELSE ISNULL(@SectionLetterOrNumber, [SectionLetterOrNumber]) END,
        [PricingKey] = CASE WHEN @PricingKey_Clear = 1 THEN NULL ELSE ISNULL(@PricingKey, [PricingKey]) END,
        [UseCode] = CASE WHEN @UseCode_Clear = 1 THEN NULL ELSE ISNULL(@UseCode, [UseCode]) END,
        [SquareFootArea] = CASE WHEN @SquareFootArea_Clear = 1 THEN NULL ELSE ISNULL(@SquareFootArea, [SquareFootArea]) END,
        [SquareFootRate] = CASE WHEN @SquareFootRate_Clear = 1 THEN NULL ELSE ISNULL(@SquareFootRate, [SquareFootRate]) END,
        [FramingType] = CASE WHEN @FramingType_Clear = 1 THEN NULL ELSE ISNULL(@FramingType, [FramingType]) END,
        [WallType] = CASE WHEN @WallType_Clear = 1 THEN NULL ELSE ISNULL(@WallType, [WallType]) END,
        [WallHeight] = CASE WHEN @WallHeight_Clear = 1 THEN NULL ELSE ISNULL(@WallHeight, [WallHeight]) END,
        [HeatingACValueAdjustment] = CASE WHEN @HeatingACValueAdjustment_Clear = 1 THEN NULL ELSE ISNULL(@HeatingACValueAdjustment, [HeatingACValueAdjustment]) END,
        [SprinklerValueAdjustment] = CASE WHEN @SprinklerValueAdjustment_Clear = 1 THEN NULL ELSE ISNULL(@SprinklerValueAdjustment, [SprinklerValueAdjustment]) END,
        [AverageDepthForStripRetail] = CASE WHEN @AverageDepthForStripRetail_Clear = 1 THEN NULL ELSE ISNULL(@AverageDepthForStripRetail, [AverageDepthForStripRetail]) END,
        [IndividuallyOwnedUnit] = CASE WHEN @IndividuallyOwnedUnit_Clear = 1 THEN NULL ELSE ISNULL(@IndividuallyOwnedUnit, [IndividuallyOwnedUnit]) END,
        [IndividuallyOwnedUnitSize] = CASE WHEN @IndividuallyOwnedUnitSize_Clear = 1 THEN NULL ELSE ISNULL(@IndividuallyOwnedUnitSize, [IndividuallyOwnedUnitSize]) END,
        [ConfigurationCode] = CASE WHEN @ConfigurationCode_Clear = 1 THEN NULL ELSE ISNULL(@ConfigurationCode, [ConfigurationCode]) END,
        [NumberOfUnits] = CASE WHEN @NumberOfUnits_Clear = 1 THEN NULL ELSE ISNULL(@NumberOfUnits, [NumberOfUnits]) END,
        [AverageUnitSize] = CASE WHEN @AverageUnitSize_Clear = 1 THEN NULL ELSE ISNULL(@AverageUnitSize, [AverageUnitSize]) END,
        [ImprovementInstanceNumber] = CASE WHEN @ImprovementInstanceNumber_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementInstanceNumber, [ImprovementInstanceNumber]) END,
        [BuildingInstanceNumber] = CASE WHEN @BuildingInstanceNumber_Clear = 1 THEN NULL ELSE ISNULL(@BuildingInstanceNumber, [BuildingInstanceNumber]) END,
        [BuildingDetailInstanceNumber] = CASE WHEN @BuildingDetailInstanceNumber_Clear = 1 THEN NULL ELSE ISNULL(@BuildingDetailInstanceNumber, [BuildingDetailInstanceNumber]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwDLGFBuildingDetails] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwDLGFBuildingDetails]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateDLGFBuildingDetail] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the DLGFBuildingDetail table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateDLGFBuildingDetail]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateDLGFBuildingDetail];
GO
CREATE TRIGGER [indiana_tax].trgUpdateDLGFBuildingDetail
ON [indiana_tax].[DLGFBuildingDetail]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[DLGFBuildingDetail]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[DLGFBuildingDetail] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for DLGF Building Details */

GRANT EXECUTE ON [indiana_tax].[spUpdateDLGFBuildingDetail] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for DLGF Building Details */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Building Details
-- Item: spDeleteDLGFBuildingDetail
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR DLGFBuildingDetail
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteDLGFBuildingDetail]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteDLGFBuildingDetail];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteDLGFBuildingDetail]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[DLGFBuildingDetail]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteDLGFBuildingDetail] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for DLGF Building Details */

GRANT EXECUTE ON [indiana_tax].[spDeleteDLGFBuildingDetail] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for DLGF Buildings */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Buildings
-- Item: vwDLGFBuildings
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      DLGF Buildings
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  DLGFBuilding
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwDLGFBuildings]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwDLGFBuildings];
GO

CREATE VIEW [indiana_tax].[vwDLGFBuildings]
AS
SELECT
    d.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel]
FROM
    [indiana_tax].[DLGFBuilding] AS d
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [d].[ParcelID] = indianataxParcel_ParcelID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwDLGFBuildings] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for DLGF Buildings */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Buildings
-- Item: Permissions for vwDLGFBuildings
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwDLGFBuildings] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for DLGF Buildings */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Buildings
-- Item: spCreateDLGFBuilding
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR DLGFBuilding
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateDLGFBuilding]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateDLGFBuilding];
GO

CREATE PROCEDURE [indiana_tax].[spCreateDLGFBuilding]
    @ID uniqueidentifier = NULL,
    @ParcelID uniqueidentifier,
    @SourceDocumentID uniqueidentifier,
    @SourceYear smallint,
    @BuildingNumber_Clear bit = 0,
    @BuildingNumber nvarchar(20) = NULL,
    @PricingKeyPredominantUse_Clear bit = 0,
    @PricingKeyPredominantUse nvarchar(20) = NULL,
    @NumberOfFloors_Clear bit = 0,
    @NumberOfFloors decimal(6, 2) = NULL,
    @TotalSquareFootArea_Clear bit = 0,
    @TotalSquareFootArea decimal(14, 2) = NULL,
    @TotalBaseValue_Clear bit = 0,
    @TotalBaseValue decimal(14, 2) = NULL,
    @PlumbingFixturesValue_Clear bit = 0,
    @PlumbingFixturesValue decimal(14, 2) = NULL,
    @SpecialFeaturesValue_Clear bit = 0,
    @SpecialFeaturesValue decimal(14, 2) = NULL,
    @ExteriorFeaturesValue_Clear bit = 0,
    @ExteriorFeaturesValue decimal(14, 2) = NULL,
    @ImprovementInstanceNumber_Clear bit = 0,
    @ImprovementInstanceNumber int = NULL,
    @BuildingInstanceNumber_Clear bit = 0,
    @BuildingInstanceNumber int = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[DLGFBuilding]
            (
                [ID],
                [ParcelID],
                [SourceDocumentID],
                [SourceYear],
                [BuildingNumber],
                [PricingKeyPredominantUse],
                [NumberOfFloors],
                [TotalSquareFootArea],
                [TotalBaseValue],
                [PlumbingFixturesValue],
                [SpecialFeaturesValue],
                [ExteriorFeaturesValue],
                [ImprovementInstanceNumber],
                [BuildingInstanceNumber]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ParcelID,
                @SourceDocumentID,
                @SourceYear,
                CASE WHEN @BuildingNumber_Clear = 1 THEN NULL ELSE ISNULL(@BuildingNumber, NULL) END,
                CASE WHEN @PricingKeyPredominantUse_Clear = 1 THEN NULL ELSE ISNULL(@PricingKeyPredominantUse, NULL) END,
                CASE WHEN @NumberOfFloors_Clear = 1 THEN NULL ELSE ISNULL(@NumberOfFloors, NULL) END,
                CASE WHEN @TotalSquareFootArea_Clear = 1 THEN NULL ELSE ISNULL(@TotalSquareFootArea, NULL) END,
                CASE WHEN @TotalBaseValue_Clear = 1 THEN NULL ELSE ISNULL(@TotalBaseValue, NULL) END,
                CASE WHEN @PlumbingFixturesValue_Clear = 1 THEN NULL ELSE ISNULL(@PlumbingFixturesValue, NULL) END,
                CASE WHEN @SpecialFeaturesValue_Clear = 1 THEN NULL ELSE ISNULL(@SpecialFeaturesValue, NULL) END,
                CASE WHEN @ExteriorFeaturesValue_Clear = 1 THEN NULL ELSE ISNULL(@ExteriorFeaturesValue, NULL) END,
                CASE WHEN @ImprovementInstanceNumber_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementInstanceNumber, NULL) END,
                CASE WHEN @BuildingInstanceNumber_Clear = 1 THEN NULL ELSE ISNULL(@BuildingInstanceNumber, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[DLGFBuilding]
            (
                [ParcelID],
                [SourceDocumentID],
                [SourceYear],
                [BuildingNumber],
                [PricingKeyPredominantUse],
                [NumberOfFloors],
                [TotalSquareFootArea],
                [TotalBaseValue],
                [PlumbingFixturesValue],
                [SpecialFeaturesValue],
                [ExteriorFeaturesValue],
                [ImprovementInstanceNumber],
                [BuildingInstanceNumber]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                @SourceDocumentID,
                @SourceYear,
                CASE WHEN @BuildingNumber_Clear = 1 THEN NULL ELSE ISNULL(@BuildingNumber, NULL) END,
                CASE WHEN @PricingKeyPredominantUse_Clear = 1 THEN NULL ELSE ISNULL(@PricingKeyPredominantUse, NULL) END,
                CASE WHEN @NumberOfFloors_Clear = 1 THEN NULL ELSE ISNULL(@NumberOfFloors, NULL) END,
                CASE WHEN @TotalSquareFootArea_Clear = 1 THEN NULL ELSE ISNULL(@TotalSquareFootArea, NULL) END,
                CASE WHEN @TotalBaseValue_Clear = 1 THEN NULL ELSE ISNULL(@TotalBaseValue, NULL) END,
                CASE WHEN @PlumbingFixturesValue_Clear = 1 THEN NULL ELSE ISNULL(@PlumbingFixturesValue, NULL) END,
                CASE WHEN @SpecialFeaturesValue_Clear = 1 THEN NULL ELSE ISNULL(@SpecialFeaturesValue, NULL) END,
                CASE WHEN @ExteriorFeaturesValue_Clear = 1 THEN NULL ELSE ISNULL(@ExteriorFeaturesValue, NULL) END,
                CASE WHEN @ImprovementInstanceNumber_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementInstanceNumber, NULL) END,
                CASE WHEN @BuildingInstanceNumber_Clear = 1 THEN NULL ELSE ISNULL(@BuildingInstanceNumber, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwDLGFBuildings] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateDLGFBuilding] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for DLGF Buildings */

GRANT EXECUTE ON [indiana_tax].[spCreateDLGFBuilding] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for DLGF Buildings */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Buildings
-- Item: spUpdateDLGFBuilding
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR DLGFBuilding
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateDLGFBuilding]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateDLGFBuilding];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateDLGFBuilding]
    @ID uniqueidentifier,
    @ParcelID uniqueidentifier = NULL,
    @SourceDocumentID uniqueidentifier = NULL,
    @SourceYear smallint = NULL,
    @BuildingNumber_Clear bit = 0,
    @BuildingNumber nvarchar(20) = NULL,
    @PricingKeyPredominantUse_Clear bit = 0,
    @PricingKeyPredominantUse nvarchar(20) = NULL,
    @NumberOfFloors_Clear bit = 0,
    @NumberOfFloors decimal(6, 2) = NULL,
    @TotalSquareFootArea_Clear bit = 0,
    @TotalSquareFootArea decimal(14, 2) = NULL,
    @TotalBaseValue_Clear bit = 0,
    @TotalBaseValue decimal(14, 2) = NULL,
    @PlumbingFixturesValue_Clear bit = 0,
    @PlumbingFixturesValue decimal(14, 2) = NULL,
    @SpecialFeaturesValue_Clear bit = 0,
    @SpecialFeaturesValue decimal(14, 2) = NULL,
    @ExteriorFeaturesValue_Clear bit = 0,
    @ExteriorFeaturesValue decimal(14, 2) = NULL,
    @ImprovementInstanceNumber_Clear bit = 0,
    @ImprovementInstanceNumber int = NULL,
    @BuildingInstanceNumber_Clear bit = 0,
    @BuildingInstanceNumber int = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[DLGFBuilding]
    SET
        [ParcelID] = ISNULL(@ParcelID, [ParcelID]),
        [SourceDocumentID] = ISNULL(@SourceDocumentID, [SourceDocumentID]),
        [SourceYear] = ISNULL(@SourceYear, [SourceYear]),
        [BuildingNumber] = CASE WHEN @BuildingNumber_Clear = 1 THEN NULL ELSE ISNULL(@BuildingNumber, [BuildingNumber]) END,
        [PricingKeyPredominantUse] = CASE WHEN @PricingKeyPredominantUse_Clear = 1 THEN NULL ELSE ISNULL(@PricingKeyPredominantUse, [PricingKeyPredominantUse]) END,
        [NumberOfFloors] = CASE WHEN @NumberOfFloors_Clear = 1 THEN NULL ELSE ISNULL(@NumberOfFloors, [NumberOfFloors]) END,
        [TotalSquareFootArea] = CASE WHEN @TotalSquareFootArea_Clear = 1 THEN NULL ELSE ISNULL(@TotalSquareFootArea, [TotalSquareFootArea]) END,
        [TotalBaseValue] = CASE WHEN @TotalBaseValue_Clear = 1 THEN NULL ELSE ISNULL(@TotalBaseValue, [TotalBaseValue]) END,
        [PlumbingFixturesValue] = CASE WHEN @PlumbingFixturesValue_Clear = 1 THEN NULL ELSE ISNULL(@PlumbingFixturesValue, [PlumbingFixturesValue]) END,
        [SpecialFeaturesValue] = CASE WHEN @SpecialFeaturesValue_Clear = 1 THEN NULL ELSE ISNULL(@SpecialFeaturesValue, [SpecialFeaturesValue]) END,
        [ExteriorFeaturesValue] = CASE WHEN @ExteriorFeaturesValue_Clear = 1 THEN NULL ELSE ISNULL(@ExteriorFeaturesValue, [ExteriorFeaturesValue]) END,
        [ImprovementInstanceNumber] = CASE WHEN @ImprovementInstanceNumber_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementInstanceNumber, [ImprovementInstanceNumber]) END,
        [BuildingInstanceNumber] = CASE WHEN @BuildingInstanceNumber_Clear = 1 THEN NULL ELSE ISNULL(@BuildingInstanceNumber, [BuildingInstanceNumber]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwDLGFBuildings] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwDLGFBuildings]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateDLGFBuilding] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the DLGFBuilding table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateDLGFBuilding]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateDLGFBuilding];
GO
CREATE TRIGGER [indiana_tax].trgUpdateDLGFBuilding
ON [indiana_tax].[DLGFBuilding]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[DLGFBuilding]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[DLGFBuilding] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for DLGF Buildings */

GRANT EXECUTE ON [indiana_tax].[spUpdateDLGFBuilding] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for DLGF Buildings */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Buildings
-- Item: spDeleteDLGFBuilding
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR DLGFBuilding
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteDLGFBuilding]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteDLGFBuilding];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteDLGFBuilding]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[DLGFBuilding]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteDLGFBuilding] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for DLGF Buildings */

GRANT EXECUTE ON [indiana_tax].[spDeleteDLGFBuilding] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for DLGF Improvements */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Improvements
-- Item: vwDLGFImprovements
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      DLGF Improvements
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  DLGFImprovement
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwDLGFImprovements]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwDLGFImprovements];
GO

CREATE VIEW [indiana_tax].[vwDLGFImprovements]
AS
SELECT
    d.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel]
FROM
    [indiana_tax].[DLGFImprovement] AS d
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [d].[ParcelID] = indianataxParcel_ParcelID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwDLGFImprovements] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for DLGF Improvements */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Improvements
-- Item: Permissions for vwDLGFImprovements
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwDLGFImprovements] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for DLGF Improvements */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Improvements
-- Item: spCreateDLGFImprovement
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR DLGFImprovement
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateDLGFImprovement]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateDLGFImprovement];
GO

CREATE PROCEDURE [indiana_tax].[spCreateDLGFImprovement]
    @ID uniqueidentifier = NULL,
    @ParcelID uniqueidentifier,
    @SourceDocumentID uniqueidentifier,
    @SourceYear smallint,
    @DwellingOrBuildingNumber_Clear bit = 0,
    @DwellingOrBuildingNumber nvarchar(20) = NULL,
    @ImprovementInstanceNumber_Clear bit = 0,
    @ImprovementInstanceNumber nvarchar(10) = NULL,
    @ImprovementTypeCode_Clear bit = 0,
    @ImprovementTypeCode nvarchar(20) = NULL,
    @StoryHeightOrHeight_Clear bit = 0,
    @StoryHeightOrHeight decimal(9, 2) = NULL,
    @ConstructionTypeCode_Clear bit = 0,
    @ConstructionTypeCode nvarchar(20) = NULL,
    @YearConstructed_Clear bit = 0,
    @YearConstructed nvarchar(10) = NULL,
    @YearRemodeled_Clear bit = 0,
    @YearRemodeled nvarchar(10) = NULL,
    @EffectiveConstructionYear_Clear bit = 0,
    @EffectiveConstructionYear nvarchar(10) = NULL,
    @Grade_Clear bit = 0,
    @Grade nvarchar(10) = NULL,
    @ConditionCode_Clear bit = 0,
    @ConditionCode nvarchar(10) = NULL,
    @NeighborhoodCode_Clear bit = 0,
    @NeighborhoodCode nvarchar(30) = NULL,
    @ImprovementSize_Clear bit = 0,
    @ImprovementSize decimal(14, 2) = NULL,
    @ReplacementCost_Clear bit = 0,
    @ReplacementCost decimal(14, 2) = NULL,
    @AppraisedValue_Clear bit = 0,
    @AppraisedValue decimal(14, 2) = NULL,
    @PhysicalDepreciationPct_Clear bit = 0,
    @PhysicalDepreciationPct decimal(9, 4) = NULL,
    @ObsolescenceDepreciationPct_Clear bit = 0,
    @ObsolescenceDepreciationPct decimal(9, 4) = NULL,
    @PercentComplete_Clear bit = 0,
    @PercentComplete decimal(9, 4) = NULL,
    @AVImprovements1PercentCap_Clear bit = 0,
    @AVImprovements1PercentCap decimal(14, 2) = NULL,
    @AVImprovements2PercentCap_Clear bit = 0,
    @AVImprovements2PercentCap decimal(14, 2) = NULL,
    @AVImprovements3PercentCap_Clear bit = 0,
    @AVImprovements3PercentCap decimal(14, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[DLGFImprovement]
            (
                [ID],
                [ParcelID],
                [SourceDocumentID],
                [SourceYear],
                [DwellingOrBuildingNumber],
                [ImprovementInstanceNumber],
                [ImprovementTypeCode],
                [StoryHeightOrHeight],
                [ConstructionTypeCode],
                [YearConstructed],
                [YearRemodeled],
                [EffectiveConstructionYear],
                [Grade],
                [ConditionCode],
                [NeighborhoodCode],
                [ImprovementSize],
                [ReplacementCost],
                [AppraisedValue],
                [PhysicalDepreciationPct],
                [ObsolescenceDepreciationPct],
                [PercentComplete],
                [AVImprovements1PercentCap],
                [AVImprovements2PercentCap],
                [AVImprovements3PercentCap]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ParcelID,
                @SourceDocumentID,
                @SourceYear,
                CASE WHEN @DwellingOrBuildingNumber_Clear = 1 THEN NULL ELSE ISNULL(@DwellingOrBuildingNumber, NULL) END,
                CASE WHEN @ImprovementInstanceNumber_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementInstanceNumber, NULL) END,
                CASE WHEN @ImprovementTypeCode_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementTypeCode, NULL) END,
                CASE WHEN @StoryHeightOrHeight_Clear = 1 THEN NULL ELSE ISNULL(@StoryHeightOrHeight, NULL) END,
                CASE WHEN @ConstructionTypeCode_Clear = 1 THEN NULL ELSE ISNULL(@ConstructionTypeCode, NULL) END,
                CASE WHEN @YearConstructed_Clear = 1 THEN NULL ELSE ISNULL(@YearConstructed, NULL) END,
                CASE WHEN @YearRemodeled_Clear = 1 THEN NULL ELSE ISNULL(@YearRemodeled, NULL) END,
                CASE WHEN @EffectiveConstructionYear_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveConstructionYear, NULL) END,
                CASE WHEN @Grade_Clear = 1 THEN NULL ELSE ISNULL(@Grade, NULL) END,
                CASE WHEN @ConditionCode_Clear = 1 THEN NULL ELSE ISNULL(@ConditionCode, NULL) END,
                CASE WHEN @NeighborhoodCode_Clear = 1 THEN NULL ELSE ISNULL(@NeighborhoodCode, NULL) END,
                CASE WHEN @ImprovementSize_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementSize, NULL) END,
                CASE WHEN @ReplacementCost_Clear = 1 THEN NULL ELSE ISNULL(@ReplacementCost, NULL) END,
                CASE WHEN @AppraisedValue_Clear = 1 THEN NULL ELSE ISNULL(@AppraisedValue, NULL) END,
                CASE WHEN @PhysicalDepreciationPct_Clear = 1 THEN NULL ELSE ISNULL(@PhysicalDepreciationPct, NULL) END,
                CASE WHEN @ObsolescenceDepreciationPct_Clear = 1 THEN NULL ELSE ISNULL(@ObsolescenceDepreciationPct, NULL) END,
                CASE WHEN @PercentComplete_Clear = 1 THEN NULL ELSE ISNULL(@PercentComplete, NULL) END,
                CASE WHEN @AVImprovements1PercentCap_Clear = 1 THEN NULL ELSE ISNULL(@AVImprovements1PercentCap, NULL) END,
                CASE WHEN @AVImprovements2PercentCap_Clear = 1 THEN NULL ELSE ISNULL(@AVImprovements2PercentCap, NULL) END,
                CASE WHEN @AVImprovements3PercentCap_Clear = 1 THEN NULL ELSE ISNULL(@AVImprovements3PercentCap, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[DLGFImprovement]
            (
                [ParcelID],
                [SourceDocumentID],
                [SourceYear],
                [DwellingOrBuildingNumber],
                [ImprovementInstanceNumber],
                [ImprovementTypeCode],
                [StoryHeightOrHeight],
                [ConstructionTypeCode],
                [YearConstructed],
                [YearRemodeled],
                [EffectiveConstructionYear],
                [Grade],
                [ConditionCode],
                [NeighborhoodCode],
                [ImprovementSize],
                [ReplacementCost],
                [AppraisedValue],
                [PhysicalDepreciationPct],
                [ObsolescenceDepreciationPct],
                [PercentComplete],
                [AVImprovements1PercentCap],
                [AVImprovements2PercentCap],
                [AVImprovements3PercentCap]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                @SourceDocumentID,
                @SourceYear,
                CASE WHEN @DwellingOrBuildingNumber_Clear = 1 THEN NULL ELSE ISNULL(@DwellingOrBuildingNumber, NULL) END,
                CASE WHEN @ImprovementInstanceNumber_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementInstanceNumber, NULL) END,
                CASE WHEN @ImprovementTypeCode_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementTypeCode, NULL) END,
                CASE WHEN @StoryHeightOrHeight_Clear = 1 THEN NULL ELSE ISNULL(@StoryHeightOrHeight, NULL) END,
                CASE WHEN @ConstructionTypeCode_Clear = 1 THEN NULL ELSE ISNULL(@ConstructionTypeCode, NULL) END,
                CASE WHEN @YearConstructed_Clear = 1 THEN NULL ELSE ISNULL(@YearConstructed, NULL) END,
                CASE WHEN @YearRemodeled_Clear = 1 THEN NULL ELSE ISNULL(@YearRemodeled, NULL) END,
                CASE WHEN @EffectiveConstructionYear_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveConstructionYear, NULL) END,
                CASE WHEN @Grade_Clear = 1 THEN NULL ELSE ISNULL(@Grade, NULL) END,
                CASE WHEN @ConditionCode_Clear = 1 THEN NULL ELSE ISNULL(@ConditionCode, NULL) END,
                CASE WHEN @NeighborhoodCode_Clear = 1 THEN NULL ELSE ISNULL(@NeighborhoodCode, NULL) END,
                CASE WHEN @ImprovementSize_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementSize, NULL) END,
                CASE WHEN @ReplacementCost_Clear = 1 THEN NULL ELSE ISNULL(@ReplacementCost, NULL) END,
                CASE WHEN @AppraisedValue_Clear = 1 THEN NULL ELSE ISNULL(@AppraisedValue, NULL) END,
                CASE WHEN @PhysicalDepreciationPct_Clear = 1 THEN NULL ELSE ISNULL(@PhysicalDepreciationPct, NULL) END,
                CASE WHEN @ObsolescenceDepreciationPct_Clear = 1 THEN NULL ELSE ISNULL(@ObsolescenceDepreciationPct, NULL) END,
                CASE WHEN @PercentComplete_Clear = 1 THEN NULL ELSE ISNULL(@PercentComplete, NULL) END,
                CASE WHEN @AVImprovements1PercentCap_Clear = 1 THEN NULL ELSE ISNULL(@AVImprovements1PercentCap, NULL) END,
                CASE WHEN @AVImprovements2PercentCap_Clear = 1 THEN NULL ELSE ISNULL(@AVImprovements2PercentCap, NULL) END,
                CASE WHEN @AVImprovements3PercentCap_Clear = 1 THEN NULL ELSE ISNULL(@AVImprovements3PercentCap, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwDLGFImprovements] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateDLGFImprovement] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for DLGF Improvements */

GRANT EXECUTE ON [indiana_tax].[spCreateDLGFImprovement] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for DLGF Improvements */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Improvements
-- Item: spUpdateDLGFImprovement
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR DLGFImprovement
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateDLGFImprovement]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateDLGFImprovement];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateDLGFImprovement]
    @ID uniqueidentifier,
    @ParcelID uniqueidentifier = NULL,
    @SourceDocumentID uniqueidentifier = NULL,
    @SourceYear smallint = NULL,
    @DwellingOrBuildingNumber_Clear bit = 0,
    @DwellingOrBuildingNumber nvarchar(20) = NULL,
    @ImprovementInstanceNumber_Clear bit = 0,
    @ImprovementInstanceNumber nvarchar(10) = NULL,
    @ImprovementTypeCode_Clear bit = 0,
    @ImprovementTypeCode nvarchar(20) = NULL,
    @StoryHeightOrHeight_Clear bit = 0,
    @StoryHeightOrHeight decimal(9, 2) = NULL,
    @ConstructionTypeCode_Clear bit = 0,
    @ConstructionTypeCode nvarchar(20) = NULL,
    @YearConstructed_Clear bit = 0,
    @YearConstructed nvarchar(10) = NULL,
    @YearRemodeled_Clear bit = 0,
    @YearRemodeled nvarchar(10) = NULL,
    @EffectiveConstructionYear_Clear bit = 0,
    @EffectiveConstructionYear nvarchar(10) = NULL,
    @Grade_Clear bit = 0,
    @Grade nvarchar(10) = NULL,
    @ConditionCode_Clear bit = 0,
    @ConditionCode nvarchar(10) = NULL,
    @NeighborhoodCode_Clear bit = 0,
    @NeighborhoodCode nvarchar(30) = NULL,
    @ImprovementSize_Clear bit = 0,
    @ImprovementSize decimal(14, 2) = NULL,
    @ReplacementCost_Clear bit = 0,
    @ReplacementCost decimal(14, 2) = NULL,
    @AppraisedValue_Clear bit = 0,
    @AppraisedValue decimal(14, 2) = NULL,
    @PhysicalDepreciationPct_Clear bit = 0,
    @PhysicalDepreciationPct decimal(9, 4) = NULL,
    @ObsolescenceDepreciationPct_Clear bit = 0,
    @ObsolescenceDepreciationPct decimal(9, 4) = NULL,
    @PercentComplete_Clear bit = 0,
    @PercentComplete decimal(9, 4) = NULL,
    @AVImprovements1PercentCap_Clear bit = 0,
    @AVImprovements1PercentCap decimal(14, 2) = NULL,
    @AVImprovements2PercentCap_Clear bit = 0,
    @AVImprovements2PercentCap decimal(14, 2) = NULL,
    @AVImprovements3PercentCap_Clear bit = 0,
    @AVImprovements3PercentCap decimal(14, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[DLGFImprovement]
    SET
        [ParcelID] = ISNULL(@ParcelID, [ParcelID]),
        [SourceDocumentID] = ISNULL(@SourceDocumentID, [SourceDocumentID]),
        [SourceYear] = ISNULL(@SourceYear, [SourceYear]),
        [DwellingOrBuildingNumber] = CASE WHEN @DwellingOrBuildingNumber_Clear = 1 THEN NULL ELSE ISNULL(@DwellingOrBuildingNumber, [DwellingOrBuildingNumber]) END,
        [ImprovementInstanceNumber] = CASE WHEN @ImprovementInstanceNumber_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementInstanceNumber, [ImprovementInstanceNumber]) END,
        [ImprovementTypeCode] = CASE WHEN @ImprovementTypeCode_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementTypeCode, [ImprovementTypeCode]) END,
        [StoryHeightOrHeight] = CASE WHEN @StoryHeightOrHeight_Clear = 1 THEN NULL ELSE ISNULL(@StoryHeightOrHeight, [StoryHeightOrHeight]) END,
        [ConstructionTypeCode] = CASE WHEN @ConstructionTypeCode_Clear = 1 THEN NULL ELSE ISNULL(@ConstructionTypeCode, [ConstructionTypeCode]) END,
        [YearConstructed] = CASE WHEN @YearConstructed_Clear = 1 THEN NULL ELSE ISNULL(@YearConstructed, [YearConstructed]) END,
        [YearRemodeled] = CASE WHEN @YearRemodeled_Clear = 1 THEN NULL ELSE ISNULL(@YearRemodeled, [YearRemodeled]) END,
        [EffectiveConstructionYear] = CASE WHEN @EffectiveConstructionYear_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveConstructionYear, [EffectiveConstructionYear]) END,
        [Grade] = CASE WHEN @Grade_Clear = 1 THEN NULL ELSE ISNULL(@Grade, [Grade]) END,
        [ConditionCode] = CASE WHEN @ConditionCode_Clear = 1 THEN NULL ELSE ISNULL(@ConditionCode, [ConditionCode]) END,
        [NeighborhoodCode] = CASE WHEN @NeighborhoodCode_Clear = 1 THEN NULL ELSE ISNULL(@NeighborhoodCode, [NeighborhoodCode]) END,
        [ImprovementSize] = CASE WHEN @ImprovementSize_Clear = 1 THEN NULL ELSE ISNULL(@ImprovementSize, [ImprovementSize]) END,
        [ReplacementCost] = CASE WHEN @ReplacementCost_Clear = 1 THEN NULL ELSE ISNULL(@ReplacementCost, [ReplacementCost]) END,
        [AppraisedValue] = CASE WHEN @AppraisedValue_Clear = 1 THEN NULL ELSE ISNULL(@AppraisedValue, [AppraisedValue]) END,
        [PhysicalDepreciationPct] = CASE WHEN @PhysicalDepreciationPct_Clear = 1 THEN NULL ELSE ISNULL(@PhysicalDepreciationPct, [PhysicalDepreciationPct]) END,
        [ObsolescenceDepreciationPct] = CASE WHEN @ObsolescenceDepreciationPct_Clear = 1 THEN NULL ELSE ISNULL(@ObsolescenceDepreciationPct, [ObsolescenceDepreciationPct]) END,
        [PercentComplete] = CASE WHEN @PercentComplete_Clear = 1 THEN NULL ELSE ISNULL(@PercentComplete, [PercentComplete]) END,
        [AVImprovements1PercentCap] = CASE WHEN @AVImprovements1PercentCap_Clear = 1 THEN NULL ELSE ISNULL(@AVImprovements1PercentCap, [AVImprovements1PercentCap]) END,
        [AVImprovements2PercentCap] = CASE WHEN @AVImprovements2PercentCap_Clear = 1 THEN NULL ELSE ISNULL(@AVImprovements2PercentCap, [AVImprovements2PercentCap]) END,
        [AVImprovements3PercentCap] = CASE WHEN @AVImprovements3PercentCap_Clear = 1 THEN NULL ELSE ISNULL(@AVImprovements3PercentCap, [AVImprovements3PercentCap]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwDLGFImprovements] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwDLGFImprovements]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateDLGFImprovement] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the DLGFImprovement table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateDLGFImprovement]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateDLGFImprovement];
GO
CREATE TRIGGER [indiana_tax].trgUpdateDLGFImprovement
ON [indiana_tax].[DLGFImprovement]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[DLGFImprovement]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[DLGFImprovement] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for DLGF Improvements */

GRANT EXECUTE ON [indiana_tax].[spUpdateDLGFImprovement] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for DLGF Improvements */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Improvements
-- Item: spDeleteDLGFImprovement
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR DLGFImprovement
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteDLGFImprovement]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteDLGFImprovement];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteDLGFImprovement]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[DLGFImprovement]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteDLGFImprovement] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for DLGF Improvements */

GRANT EXECUTE ON [indiana_tax].[spDeleteDLGFImprovement] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for DLGF Lands */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Lands
-- Item: vwDLGFLands
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      DLGF Lands
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  DLGFLand
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwDLGFLands]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwDLGFLands];
GO

CREATE VIEW [indiana_tax].[vwDLGFLands]
AS
SELECT
    d.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel]
FROM
    [indiana_tax].[DLGFLand] AS d
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [d].[ParcelID] = indianataxParcel_ParcelID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwDLGFLands] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for DLGF Lands */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Lands
-- Item: Permissions for vwDLGFLands
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwDLGFLands] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for DLGF Lands */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Lands
-- Item: spCreateDLGFLand
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR DLGFLand
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateDLGFLand]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateDLGFLand];
GO

CREATE PROCEDURE [indiana_tax].[spCreateDLGFLand]
    @ID uniqueidentifier = NULL,
    @ParcelID uniqueidentifier,
    @SourceDocumentID uniqueidentifier,
    @SourceYear smallint,
    @LandInstanceNumber_Clear bit = 0,
    @LandInstanceNumber nvarchar(10) = NULL,
    @LandLotTypeCode_Clear bit = 0,
    @LandLotTypeCode nvarchar(10) = NULL,
    @ActualFrontage_Clear bit = 0,
    @ActualFrontage decimal(12, 2) = NULL,
    @EffectiveFrontage_Clear bit = 0,
    @EffectiveFrontage decimal(12, 2) = NULL,
    @EffectiveDepth_Clear bit = 0,
    @EffectiveDepth decimal(12, 2) = NULL,
    @BaseRate_Clear bit = 0,
    @BaseRate decimal(14, 4) = NULL,
    @AppraisedValue_Clear bit = 0,
    @AppraisedValue decimal(14, 2) = NULL,
    @Acreage_Clear bit = 0,
    @Acreage decimal(14, 4) = NULL,
    @SquareFeet_Clear bit = 0,
    @SquareFeet decimal(16, 2) = NULL,
    @SoilID_Clear bit = 0,
    @SoilID nvarchar(20) = NULL,
    @SoilProductivityFactor_Clear bit = 0,
    @SoilProductivityFactor decimal(9, 4) = NULL,
    @InfluenceFactorCode1_Clear bit = 0,
    @InfluenceFactorCode1 nvarchar(10) = NULL,
    @InfluenceFactor1_Clear bit = 0,
    @InfluenceFactor1 decimal(9, 4) = NULL,
    @InfluenceFactorCode2_Clear bit = 0,
    @InfluenceFactorCode2 nvarchar(10) = NULL,
    @InfluenceFactor2_Clear bit = 0,
    @InfluenceFactor2 decimal(9, 4) = NULL,
    @InfluenceFactorCode3_Clear bit = 0,
    @InfluenceFactorCode3 nvarchar(10) = NULL,
    @InfluenceFactor3_Clear bit = 0,
    @InfluenceFactor3 decimal(9, 4) = NULL,
    @DepthFactor_Clear bit = 0,
    @DepthFactor decimal(9, 4) = NULL,
    @AcreageFactor_Clear bit = 0,
    @AcreageFactor decimal(9, 4) = NULL,
    @AVLand1PercentCap_Clear bit = 0,
    @AVLand1PercentCap decimal(14, 2) = NULL,
    @AVLand2PercentCap_Clear bit = 0,
    @AVLand2PercentCap decimal(14, 2) = NULL,
    @AVLand3PercentCap_Clear bit = 0,
    @AVLand3PercentCap decimal(14, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[DLGFLand]
            (
                [ID],
                [ParcelID],
                [SourceDocumentID],
                [SourceYear],
                [LandInstanceNumber],
                [LandLotTypeCode],
                [ActualFrontage],
                [EffectiveFrontage],
                [EffectiveDepth],
                [BaseRate],
                [AppraisedValue],
                [Acreage],
                [SquareFeet],
                [SoilID],
                [SoilProductivityFactor],
                [InfluenceFactorCode1],
                [InfluenceFactor1],
                [InfluenceFactorCode2],
                [InfluenceFactor2],
                [InfluenceFactorCode3],
                [InfluenceFactor3],
                [DepthFactor],
                [AcreageFactor],
                [AVLand1PercentCap],
                [AVLand2PercentCap],
                [AVLand3PercentCap]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ParcelID,
                @SourceDocumentID,
                @SourceYear,
                CASE WHEN @LandInstanceNumber_Clear = 1 THEN NULL ELSE ISNULL(@LandInstanceNumber, NULL) END,
                CASE WHEN @LandLotTypeCode_Clear = 1 THEN NULL ELSE ISNULL(@LandLotTypeCode, NULL) END,
                CASE WHEN @ActualFrontage_Clear = 1 THEN NULL ELSE ISNULL(@ActualFrontage, NULL) END,
                CASE WHEN @EffectiveFrontage_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveFrontage, NULL) END,
                CASE WHEN @EffectiveDepth_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveDepth, NULL) END,
                CASE WHEN @BaseRate_Clear = 1 THEN NULL ELSE ISNULL(@BaseRate, NULL) END,
                CASE WHEN @AppraisedValue_Clear = 1 THEN NULL ELSE ISNULL(@AppraisedValue, NULL) END,
                CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, NULL) END,
                CASE WHEN @SquareFeet_Clear = 1 THEN NULL ELSE ISNULL(@SquareFeet, NULL) END,
                CASE WHEN @SoilID_Clear = 1 THEN NULL ELSE ISNULL(@SoilID, NULL) END,
                CASE WHEN @SoilProductivityFactor_Clear = 1 THEN NULL ELSE ISNULL(@SoilProductivityFactor, NULL) END,
                CASE WHEN @InfluenceFactorCode1_Clear = 1 THEN NULL ELSE ISNULL(@InfluenceFactorCode1, NULL) END,
                CASE WHEN @InfluenceFactor1_Clear = 1 THEN NULL ELSE ISNULL(@InfluenceFactor1, NULL) END,
                CASE WHEN @InfluenceFactorCode2_Clear = 1 THEN NULL ELSE ISNULL(@InfluenceFactorCode2, NULL) END,
                CASE WHEN @InfluenceFactor2_Clear = 1 THEN NULL ELSE ISNULL(@InfluenceFactor2, NULL) END,
                CASE WHEN @InfluenceFactorCode3_Clear = 1 THEN NULL ELSE ISNULL(@InfluenceFactorCode3, NULL) END,
                CASE WHEN @InfluenceFactor3_Clear = 1 THEN NULL ELSE ISNULL(@InfluenceFactor3, NULL) END,
                CASE WHEN @DepthFactor_Clear = 1 THEN NULL ELSE ISNULL(@DepthFactor, NULL) END,
                CASE WHEN @AcreageFactor_Clear = 1 THEN NULL ELSE ISNULL(@AcreageFactor, NULL) END,
                CASE WHEN @AVLand1PercentCap_Clear = 1 THEN NULL ELSE ISNULL(@AVLand1PercentCap, NULL) END,
                CASE WHEN @AVLand2PercentCap_Clear = 1 THEN NULL ELSE ISNULL(@AVLand2PercentCap, NULL) END,
                CASE WHEN @AVLand3PercentCap_Clear = 1 THEN NULL ELSE ISNULL(@AVLand3PercentCap, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[DLGFLand]
            (
                [ParcelID],
                [SourceDocumentID],
                [SourceYear],
                [LandInstanceNumber],
                [LandLotTypeCode],
                [ActualFrontage],
                [EffectiveFrontage],
                [EffectiveDepth],
                [BaseRate],
                [AppraisedValue],
                [Acreage],
                [SquareFeet],
                [SoilID],
                [SoilProductivityFactor],
                [InfluenceFactorCode1],
                [InfluenceFactor1],
                [InfluenceFactorCode2],
                [InfluenceFactor2],
                [InfluenceFactorCode3],
                [InfluenceFactor3],
                [DepthFactor],
                [AcreageFactor],
                [AVLand1PercentCap],
                [AVLand2PercentCap],
                [AVLand3PercentCap]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                @SourceDocumentID,
                @SourceYear,
                CASE WHEN @LandInstanceNumber_Clear = 1 THEN NULL ELSE ISNULL(@LandInstanceNumber, NULL) END,
                CASE WHEN @LandLotTypeCode_Clear = 1 THEN NULL ELSE ISNULL(@LandLotTypeCode, NULL) END,
                CASE WHEN @ActualFrontage_Clear = 1 THEN NULL ELSE ISNULL(@ActualFrontage, NULL) END,
                CASE WHEN @EffectiveFrontage_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveFrontage, NULL) END,
                CASE WHEN @EffectiveDepth_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveDepth, NULL) END,
                CASE WHEN @BaseRate_Clear = 1 THEN NULL ELSE ISNULL(@BaseRate, NULL) END,
                CASE WHEN @AppraisedValue_Clear = 1 THEN NULL ELSE ISNULL(@AppraisedValue, NULL) END,
                CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, NULL) END,
                CASE WHEN @SquareFeet_Clear = 1 THEN NULL ELSE ISNULL(@SquareFeet, NULL) END,
                CASE WHEN @SoilID_Clear = 1 THEN NULL ELSE ISNULL(@SoilID, NULL) END,
                CASE WHEN @SoilProductivityFactor_Clear = 1 THEN NULL ELSE ISNULL(@SoilProductivityFactor, NULL) END,
                CASE WHEN @InfluenceFactorCode1_Clear = 1 THEN NULL ELSE ISNULL(@InfluenceFactorCode1, NULL) END,
                CASE WHEN @InfluenceFactor1_Clear = 1 THEN NULL ELSE ISNULL(@InfluenceFactor1, NULL) END,
                CASE WHEN @InfluenceFactorCode2_Clear = 1 THEN NULL ELSE ISNULL(@InfluenceFactorCode2, NULL) END,
                CASE WHEN @InfluenceFactor2_Clear = 1 THEN NULL ELSE ISNULL(@InfluenceFactor2, NULL) END,
                CASE WHEN @InfluenceFactorCode3_Clear = 1 THEN NULL ELSE ISNULL(@InfluenceFactorCode3, NULL) END,
                CASE WHEN @InfluenceFactor3_Clear = 1 THEN NULL ELSE ISNULL(@InfluenceFactor3, NULL) END,
                CASE WHEN @DepthFactor_Clear = 1 THEN NULL ELSE ISNULL(@DepthFactor, NULL) END,
                CASE WHEN @AcreageFactor_Clear = 1 THEN NULL ELSE ISNULL(@AcreageFactor, NULL) END,
                CASE WHEN @AVLand1PercentCap_Clear = 1 THEN NULL ELSE ISNULL(@AVLand1PercentCap, NULL) END,
                CASE WHEN @AVLand2PercentCap_Clear = 1 THEN NULL ELSE ISNULL(@AVLand2PercentCap, NULL) END,
                CASE WHEN @AVLand3PercentCap_Clear = 1 THEN NULL ELSE ISNULL(@AVLand3PercentCap, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwDLGFLands] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateDLGFLand] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for DLGF Lands */

GRANT EXECUTE ON [indiana_tax].[spCreateDLGFLand] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for DLGF Lands */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Lands
-- Item: spUpdateDLGFLand
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR DLGFLand
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateDLGFLand]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateDLGFLand];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateDLGFLand]
    @ID uniqueidentifier,
    @ParcelID uniqueidentifier = NULL,
    @SourceDocumentID uniqueidentifier = NULL,
    @SourceYear smallint = NULL,
    @LandInstanceNumber_Clear bit = 0,
    @LandInstanceNumber nvarchar(10) = NULL,
    @LandLotTypeCode_Clear bit = 0,
    @LandLotTypeCode nvarchar(10) = NULL,
    @ActualFrontage_Clear bit = 0,
    @ActualFrontage decimal(12, 2) = NULL,
    @EffectiveFrontage_Clear bit = 0,
    @EffectiveFrontage decimal(12, 2) = NULL,
    @EffectiveDepth_Clear bit = 0,
    @EffectiveDepth decimal(12, 2) = NULL,
    @BaseRate_Clear bit = 0,
    @BaseRate decimal(14, 4) = NULL,
    @AppraisedValue_Clear bit = 0,
    @AppraisedValue decimal(14, 2) = NULL,
    @Acreage_Clear bit = 0,
    @Acreage decimal(14, 4) = NULL,
    @SquareFeet_Clear bit = 0,
    @SquareFeet decimal(16, 2) = NULL,
    @SoilID_Clear bit = 0,
    @SoilID nvarchar(20) = NULL,
    @SoilProductivityFactor_Clear bit = 0,
    @SoilProductivityFactor decimal(9, 4) = NULL,
    @InfluenceFactorCode1_Clear bit = 0,
    @InfluenceFactorCode1 nvarchar(10) = NULL,
    @InfluenceFactor1_Clear bit = 0,
    @InfluenceFactor1 decimal(9, 4) = NULL,
    @InfluenceFactorCode2_Clear bit = 0,
    @InfluenceFactorCode2 nvarchar(10) = NULL,
    @InfluenceFactor2_Clear bit = 0,
    @InfluenceFactor2 decimal(9, 4) = NULL,
    @InfluenceFactorCode3_Clear bit = 0,
    @InfluenceFactorCode3 nvarchar(10) = NULL,
    @InfluenceFactor3_Clear bit = 0,
    @InfluenceFactor3 decimal(9, 4) = NULL,
    @DepthFactor_Clear bit = 0,
    @DepthFactor decimal(9, 4) = NULL,
    @AcreageFactor_Clear bit = 0,
    @AcreageFactor decimal(9, 4) = NULL,
    @AVLand1PercentCap_Clear bit = 0,
    @AVLand1PercentCap decimal(14, 2) = NULL,
    @AVLand2PercentCap_Clear bit = 0,
    @AVLand2PercentCap decimal(14, 2) = NULL,
    @AVLand3PercentCap_Clear bit = 0,
    @AVLand3PercentCap decimal(14, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[DLGFLand]
    SET
        [ParcelID] = ISNULL(@ParcelID, [ParcelID]),
        [SourceDocumentID] = ISNULL(@SourceDocumentID, [SourceDocumentID]),
        [SourceYear] = ISNULL(@SourceYear, [SourceYear]),
        [LandInstanceNumber] = CASE WHEN @LandInstanceNumber_Clear = 1 THEN NULL ELSE ISNULL(@LandInstanceNumber, [LandInstanceNumber]) END,
        [LandLotTypeCode] = CASE WHEN @LandLotTypeCode_Clear = 1 THEN NULL ELSE ISNULL(@LandLotTypeCode, [LandLotTypeCode]) END,
        [ActualFrontage] = CASE WHEN @ActualFrontage_Clear = 1 THEN NULL ELSE ISNULL(@ActualFrontage, [ActualFrontage]) END,
        [EffectiveFrontage] = CASE WHEN @EffectiveFrontage_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveFrontage, [EffectiveFrontage]) END,
        [EffectiveDepth] = CASE WHEN @EffectiveDepth_Clear = 1 THEN NULL ELSE ISNULL(@EffectiveDepth, [EffectiveDepth]) END,
        [BaseRate] = CASE WHEN @BaseRate_Clear = 1 THEN NULL ELSE ISNULL(@BaseRate, [BaseRate]) END,
        [AppraisedValue] = CASE WHEN @AppraisedValue_Clear = 1 THEN NULL ELSE ISNULL(@AppraisedValue, [AppraisedValue]) END,
        [Acreage] = CASE WHEN @Acreage_Clear = 1 THEN NULL ELSE ISNULL(@Acreage, [Acreage]) END,
        [SquareFeet] = CASE WHEN @SquareFeet_Clear = 1 THEN NULL ELSE ISNULL(@SquareFeet, [SquareFeet]) END,
        [SoilID] = CASE WHEN @SoilID_Clear = 1 THEN NULL ELSE ISNULL(@SoilID, [SoilID]) END,
        [SoilProductivityFactor] = CASE WHEN @SoilProductivityFactor_Clear = 1 THEN NULL ELSE ISNULL(@SoilProductivityFactor, [SoilProductivityFactor]) END,
        [InfluenceFactorCode1] = CASE WHEN @InfluenceFactorCode1_Clear = 1 THEN NULL ELSE ISNULL(@InfluenceFactorCode1, [InfluenceFactorCode1]) END,
        [InfluenceFactor1] = CASE WHEN @InfluenceFactor1_Clear = 1 THEN NULL ELSE ISNULL(@InfluenceFactor1, [InfluenceFactor1]) END,
        [InfluenceFactorCode2] = CASE WHEN @InfluenceFactorCode2_Clear = 1 THEN NULL ELSE ISNULL(@InfluenceFactorCode2, [InfluenceFactorCode2]) END,
        [InfluenceFactor2] = CASE WHEN @InfluenceFactor2_Clear = 1 THEN NULL ELSE ISNULL(@InfluenceFactor2, [InfluenceFactor2]) END,
        [InfluenceFactorCode3] = CASE WHEN @InfluenceFactorCode3_Clear = 1 THEN NULL ELSE ISNULL(@InfluenceFactorCode3, [InfluenceFactorCode3]) END,
        [InfluenceFactor3] = CASE WHEN @InfluenceFactor3_Clear = 1 THEN NULL ELSE ISNULL(@InfluenceFactor3, [InfluenceFactor3]) END,
        [DepthFactor] = CASE WHEN @DepthFactor_Clear = 1 THEN NULL ELSE ISNULL(@DepthFactor, [DepthFactor]) END,
        [AcreageFactor] = CASE WHEN @AcreageFactor_Clear = 1 THEN NULL ELSE ISNULL(@AcreageFactor, [AcreageFactor]) END,
        [AVLand1PercentCap] = CASE WHEN @AVLand1PercentCap_Clear = 1 THEN NULL ELSE ISNULL(@AVLand1PercentCap, [AVLand1PercentCap]) END,
        [AVLand2PercentCap] = CASE WHEN @AVLand2PercentCap_Clear = 1 THEN NULL ELSE ISNULL(@AVLand2PercentCap, [AVLand2PercentCap]) END,
        [AVLand3PercentCap] = CASE WHEN @AVLand3PercentCap_Clear = 1 THEN NULL ELSE ISNULL(@AVLand3PercentCap, [AVLand3PercentCap]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwDLGFLands] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwDLGFLands]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateDLGFLand] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the DLGFLand table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateDLGFLand]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateDLGFLand];
GO
CREATE TRIGGER [indiana_tax].trgUpdateDLGFLand
ON [indiana_tax].[DLGFLand]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[DLGFLand]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[DLGFLand] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for DLGF Lands */

GRANT EXECUTE ON [indiana_tax].[spUpdateDLGFLand] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for DLGF Lands */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: DLGF Lands
-- Item: spDeleteDLGFLand
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR DLGFLand
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteDLGFLand]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteDLGFLand];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteDLGFLand]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[DLGFLand]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteDLGFLand] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for DLGF Lands */

GRANT EXECUTE ON [indiana_tax].[spDeleteDLGFLand] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 4 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd0a16107-ca90-43db-be4e-03ddd115b7a2' OR (EntityID = '71032967-EE8D-4E83-8905-1FAB9C3239F9' AND Name = 'Parcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd0a16107-ca90-43db-be4e-03ddd115b7a2',
            '71032967-EE8D-4E83-8905-1FAB9C3239F9', -- Entity: DLGF Building Details
            100055,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '67f3ec2c-e670-4b07-9369-3f18b0c31361' OR (EntityID = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0' AND Name = 'Parcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '67f3ec2c-e670-4b07-9369-3f18b0c31361',
            '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', -- Entity: DLGF Lands
            100057,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2820b0cd-75d7-4cb1-ba77-687534ded85b' OR (EntityID = '31277FC0-2707-4E34-B264-651FAD944BF3' AND Name = 'Parcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2820b0cd-75d7-4cb1-ba77-687534ded85b',
            '31277FC0-2707-4E34-B264-651FAD944BF3', -- Entity: DLGF Buildings
            100033,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '454062e5-f5a2-463d-bd71-7300f373a74c' OR (EntityID = 'C048498E-29E6-4B79-8C07-DF9D59116EC1' AND Name = 'Parcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '454062e5-f5a2-463d-bd71-7300f373a74c',
            'C048498E-29E6-4B79-8C07-DF9D59116EC1', -- Entity: DLGF Improvements
            100053,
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

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = 'BB800C53-4131-4751-9293-F128E97B7DC5'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'BB800C53-4131-4751-9293-F128E97B7DC5'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '17441F64-153A-4938-9B52-87FE8AF89E30'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '4D7335FB-41A7-41E6-A353-055F73E1F940'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '01D7813E-07B8-4DE4-B02D-47A39DFECD75'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '7A75A246-1B22-467E-8ECF-0D64B445E029'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '2820B0CD-75D7-4CB1-BA77-687534DED85B'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'BB800C53-4131-4751-9293-F128E97B7DC5'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '17441F64-153A-4938-9B52-87FE8AF89E30'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '2820B0CD-75D7-4CB1-BA77-687534DED85B'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'BB800C53-4131-4751-9293-F128E97B7DC5'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '2820B0CD-75D7-4CB1-BA77-687534DED85B'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '17441F64-153A-4938-9B52-87FE8AF89E30'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = '030569EF-4E4F-45D0-8929-E79E3F3CD63E'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '030569EF-4E4F-45D0-8929-E79E3F3CD63E'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '25FA177E-858F-407B-A0E6-02C6CB471F0A'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '3B2754A1-E647-4324-9A01-5FAA4985174F'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '481B2196-E723-4524-865D-EAB9863A26B0'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'F382BEAE-6B7E-4D7C-8B6D-BBF507FA917B'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'CFD7485A-2655-41BA-AA04-4FB6D7B63C12'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'AC73E4D3-BFCE-41BC-B469-790C887D79F2'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '030569EF-4E4F-45D0-8929-E79E3F3CD63E'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '25FA177E-858F-407B-A0E6-02C6CB471F0A'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '3B2754A1-E647-4324-9A01-5FAA4985174F'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'F382BEAE-6B7E-4D7C-8B6D-BBF507FA917B'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'CFD7485A-2655-41BA-AA04-4FB6D7B63C12'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '030569EF-4E4F-45D0-8929-E79E3F3CD63E'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '25FA177E-858F-407B-A0E6-02C6CB471F0A'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '3B2754A1-E647-4324-9A01-5FAA4985174F'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'F382BEAE-6B7E-4D7C-8B6D-BBF507FA917B'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'CFD7485A-2655-41BA-AA04-4FB6D7B63C12'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = 'F3888CA2-10D4-44ED-B23E-074370C9FBC0'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'F3888CA2-10D4-44ED-B23E-074370C9FBC0'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '5D8D66E4-2D2A-457E-ADD1-DE243C9539F8'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '42085C38-C992-4B3B-BDF4-6CCFD19C61EB'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '4198CB60-395F-4125-87F1-FA03345903C3'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '6566E3C5-0736-41B2-9A4C-4FED28C85FC4'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '3100A655-0EE0-49A3-BE64-D321DBDBF2EF'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'F3888CA2-10D4-44ED-B23E-074370C9FBC0'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '5D8D66E4-2D2A-457E-ADD1-DE243C9539F8'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '73860285-52B3-4E6E-BF1C-BE61B403A037'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'F3888CA2-10D4-44ED-B23E-074370C9FBC0'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '5D8D66E4-2D2A-457E-ADD1-DE243C9539F8'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '73860285-52B3-4E6E-BF1C-BE61B403A037'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = 'D47F1DB7-E738-4EF4-9228-898E196F2550'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'D47F1DB7-E738-4EF4-9228-898E196F2550'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'F23D3411-5E29-4E9F-9A8B-C348C669FAC0'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'E82EEAB8-CF65-47C8-8F89-BEABCBCD4BB1'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '68D47094-8E26-43FE-AC33-87270EEC458A'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '1FC2B784-BD15-41BF-8568-BB0CFBDD6808'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '39D42793-4C44-4DCE-9403-1AA6FD170727'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'D47F1DB7-E738-4EF4-9228-898E196F2550'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '68CBD912-09A4-4DAC-BA37-E1D85259C863'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '68D47094-8E26-43FE-AC33-87270EEC458A'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'D47F1DB7-E738-4EF4-9228-898E196F2550'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '68D47094-8E26-43FE-AC33-87270EEC458A'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '68CBD912-09A4-4DAC-BA37-E1D85259C863'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 17 fields */

-- UPDATE Entity Field Category Info DLGF Buildings.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9D91E25D-B0FB-4DF6-9E32-085602C5EDFE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Buildings.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2D2905AA-14DF-4BFC-A124-FBE137BBF903' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Buildings.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Source',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1E050E07-38B5-4D0B-9CA2-51B145915B33' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Buildings.SourceYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Source',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '145321DC-53F6-44B7-8448-56B9CF540ADF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Buildings.BuildingNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BB800C53-4131-4751-9293-F128E97B7DC5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Buildings.PricingKeyPredominantUse 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building Classification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '17441F64-153A-4938-9B52-87FE8AF89E30' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Buildings.NumberOfFloors 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Number of Floors',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4D7335FB-41A7-41E6-A353-055F73E1F940' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Buildings.TotalSquareFootArea 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '01D7813E-07B8-4DE4-B02D-47A39DFECD75' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Buildings.TotalBaseValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Components',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7A75A246-1B22-467E-8ECF-0D64B445E029' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Buildings.PlumbingFixturesValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Components',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AEC18CE3-54EB-435F-B91F-1F94EDC68A96' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Buildings.SpecialFeaturesValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Components',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0CF9A509-99BE-4F13-9E18-2F82EE2CF8AA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Buildings.ExteriorFeaturesValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Components',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '82BDDA9F-DC1D-41B7-A1E0-1DBBA7B60367' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Buildings.ImprovementInstanceNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E4D28E5D-CC3A-4DBE-B3E4-488072247331' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Buildings.BuildingInstanceNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5B11BB97-51BA-482B-81DE-1F2F6E6BB05A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Buildings.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '80F24F53-3EB8-4454-927A-FA1B5D6109C2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Buildings.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9F8EEF1F-E559-4EF7-A030-4B8B79D1CB70' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Buildings.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2820B0CD-75D7-4CB1-BA77-687534DED85B' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-building */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-building', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '31277FC0-2707-4E34-B264-651FAD944BF3';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('e34c4978-f51a-45c2-9a6b-ce55a2a2dc42', '31277FC0-2707-4E34-B264-651FAD944BF3', 'FieldCategoryInfo', '{"Building Identification":{"icon":"fa fa-home","description":"Building identifiers, numbering, and parcel linkage"},"Building Classification":{"icon":"fa fa-tag","description":"Commercial and Industrial property classification for assessment purposes"},"Building Characteristics":{"icon":"fa fa-ruler-combined","description":"Physical dimensions and measurements of the building structure"},"Valuation Components":{"icon":"fa fa-dollar-sign","description":"Component values including base, plumbing, special features, and exterior elements"},"Data Source":{"icon":"fa fa-database","description":"Source document and year information for data provenance tracking"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('3e170b0d-b86f-47f1-8bfc-ee527d136384', '31277FC0-2707-4E34-B264-651FAD944BF3', 'FieldCategoryIcons', '{"Building Identification":"fa fa-home","Building Classification":"fa fa-tag","Building Characteristics":"fa fa-ruler-combined","Valuation Components":"fa fa-dollar-sign","Data Source":"fa fa-database","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '31277FC0-2707-4E34-B264-651FAD944BF3';

/* Set categories for 28 fields */

-- UPDATE Entity Field Category Info DLGF Building Details.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3337909E-8F72-4269-B9BF-88A230D69145' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '12451EAE-9920-4467-91BF-6E53E5DEF9DB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FAC84983-FF0D-47F6-9663-FC9D03531BD3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.SourceYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DE79CF50-FBDE-4E0D-BDC5-E0CC9404015B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.BuildingNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D47F1DB7-E738-4EF4-9228-898E196F2550' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.FloorNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Section and Floor Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F23D3411-5E29-4E9F-9A8B-C348C669FAC0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.SectionLetterOrNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Section and Floor Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Section Letter or Number',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E82EEAB8-CF65-47C8-8F89-BEABCBCD4BB1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.PricingKey 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Pricing Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '68CBD912-09A4-4DAC-BA37-E1D85259C863' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.UseCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '68D47094-8E26-43FE-AC33-87270EEC458A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.SquareFootArea 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Pricing Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1FC2B784-BD15-41BF-8568-BB0CFBDD6808' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.SquareFootRate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Pricing Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '39D42793-4C44-4DCE-9403-1AA6FD170727' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.FramingType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '915331E5-2BB9-4D4A-B8FB-1F96C27B47F3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.WallType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0A867233-2999-445C-8CC8-826A4C96978F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.WallHeight 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7E16FF42-2F0E-4E52-8DFB-781B5047C757' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.HeatingACValueAdjustment 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Value Adjustments',
   GeneratedFormSection = 'Category',
   DisplayName = 'Heating/AC Value Adjustment',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '280649EE-684E-4A11-8E27-5BF73491920B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.SprinklerValueAdjustment 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Value Adjustments',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9D32534E-41DE-4192-B33D-D60491E235A7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.AverageDepthForStripRetail 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Average Depth for Strip Retail',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0159ECC4-ACF9-4CE6-BF15-3D39797F2EB6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.IndividuallyOwnedUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Unit Configuration',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3204868B-747B-4DC8-8326-259AE1BB35AD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.IndividuallyOwnedUnitSize 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Unit Configuration',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0D18F3D9-C484-4DDC-AF41-E500F38AB2EC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.ConfigurationCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Unit Configuration',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5DD516BB-38B0-4F3E-9DC0-0B3558CD5FE8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.NumberOfUnits 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Unit Configuration',
   GeneratedFormSection = 'Category',
   DisplayName = 'Number of Units',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F70BC30E-C0E6-4BA0-834B-04AF159A39FE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.AverageUnitSize 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Unit Configuration',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DA4816FF-7BC2-4CCA-8485-0E0CE9C3CBA0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.ImprovementInstanceNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9B35346C-58D5-415A-B6E5-3A5141E9CDB7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.BuildingInstanceNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7132A93F-0C25-4167-9387-FA5EE2430312' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.BuildingDetailInstanceNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D20B473B-3217-44C9-BB3C-4E39F4D4DDC6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AD592629-8CD7-467A-8B77-1A519784D2C3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C9F7E2F7-29A2-4D2E-B19B-C972FA975E7A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Building Details.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Building Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Reference',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D0A16107-CA90-43DB-BE4E-03DDD115B7A2' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-building */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-building', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '71032967-EE8D-4E83-8905-1FAB9C3239F9';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('c3a21839-df0c-4c0a-b88c-f07b361b5d17', '71032967-EE8D-4E83-8905-1FAB9C3239F9', 'FieldCategoryInfo', '{"Building Identification":{"icon":"fa fa-home","description":"Core identifiers for building within parcel including building number and parcel reference"},"Section and Floor Details":{"icon":"fa fa-layer-group","description":"Floor and section location information for multi-story and multi-section buildings"},"Building Characteristics":{"icon":"fa fa-hammer","description":"Construction materials, dimensions, and use classification for valuation"},"Pricing Details":{"icon":"fa fa-dollar-sign","description":"Square footage, rates, and pricing keys used for property valuation"},"Value Adjustments":{"icon":"fa fa-sliders-h","description":"Adjustment factors for mechanical systems affecting property value"},"Unit Configuration":{"icon":"fa fa-th","description":"Multi-unit configuration including unit count, size, and ownership structure"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit, instance tracking, and technical reference fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('a39c7f01-e198-4460-8fab-dae4d9d71623', '71032967-EE8D-4E83-8905-1FAB9C3239F9', 'FieldCategoryIcons', '{"Building Identification":"fa fa-home","Section and Floor Details":"fa fa-layer-group","Building Characteristics":"fa fa-hammer","Pricing Details":"fa fa-dollar-sign","Value Adjustments":"fa fa-sliders-h","Unit Configuration":"fa fa-th","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '71032967-EE8D-4E83-8905-1FAB9C3239F9';

/* Set categories for 29 fields */

-- UPDATE Entity Field Category Info DLGF Lands.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '60A4273E-9858-47F6-8C29-06DADD7ADE87' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Land Segment Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E2520B27-78EB-4B83-96E9-752E61C1D810' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Land Segment Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DB61A2F6-3955-49B3-8AFD-9BAABB1D9095' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.SourceYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Land Segment Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8F0233E8-F7FB-4F3E-9029-DEDF5F101CD1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.LandInstanceNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Land Segment Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F3888CA2-10D4-44ED-B23E-074370C9FBC0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.LandLotTypeCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Land Segment Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '5D8D66E4-2D2A-457E-ADD1-DE243C9539F8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.ActualFrontage 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Physical Dimensions',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FD7501CC-AD9E-4DE8-A6D6-341A75FADB89' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.EffectiveFrontage 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Physical Dimensions',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D115AB3C-D60B-4B2E-B73F-F7C89943BF88' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.EffectiveDepth 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Physical Dimensions',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '68B9359A-671E-4618-8EBA-89B043D3F73C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.Acreage 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Physical Dimensions',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6566E3C5-0736-41B2-9A4C-4FED28C85FC4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.SquareFeet 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Physical Dimensions',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3100A655-0EE0-49A3-BE64-D321DBDBF2EF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.BaseRate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation and Assessment',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '42085C38-C992-4B3B-BDF4-6CCFD19C61EB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.AppraisedValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation and Assessment',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4198CB60-395F-4125-87F1-FA03345903C3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.SoilID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Soil and Land Quality',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '73860285-52B3-4E6E-BF1C-BE61B403A037' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.SoilProductivityFactor 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Soil and Land Quality',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C7E8A0FC-02E6-4030-844D-45EF24FFD09E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.InfluenceFactorCode1 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Adjustments',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '345D3029-2545-42C6-BDA2-DEDD57E5E995' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.InfluenceFactor1 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Adjustments',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '72BFCCDC-EB20-4AA2-95E3-3378E99C99D6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.InfluenceFactorCode2 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Adjustments',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '23C3A83A-5E74-4A5E-BBA1-1024AF05749F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.InfluenceFactor2 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Adjustments',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CB602097-A4B3-41F1-A361-6F09A5E545CD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.InfluenceFactorCode3 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Adjustments',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '1D49EDCF-3D4F-4926-990A-504F671708A5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.InfluenceFactor3 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Adjustments',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '280637B3-003B-43D3-B011-EB542791442B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.DepthFactor 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Adjustments',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E6FFF691-D3B5-4F3C-81EF-4C541A7E1CAF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.AcreageFactor 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Adjustments',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D6F4033D-792A-4A19-B129-D4C3CAC4090B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.AVLand1PercentCap 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Value Caps',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B8A4E9B2-EE88-417D-927F-44FD74BEF5F6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.AVLand2PercentCap 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Value Caps',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '024B9E4C-C7CB-4DF8-A363-3A44C378C744' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.AVLand3PercentCap 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Value Caps',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6D01C5C5-EA82-4321-99AE-5C8D76889BCB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Land Segment Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Reference',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '67F3EC2C-E670-4B07-9369-3F18B0C31361' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B605865C-C455-4B8C-82DA-3AE63EBDEAEB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Lands.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1AD9D4E6-24DC-4B42-9A84-378423C6F76A' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-map */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-map', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('6e80fbf4-2516-4d90-8f2d-4d984391cada', '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', 'FieldCategoryInfo', '{"Land Segment Identification":{"icon":"fa fa-tag","description":"Core identifiers and references for the land segment including parcel, source, and instance information"},"Physical Dimensions":{"icon":"fa fa-ruler-combined","description":"Land segment measurements including frontage, depth, acreage, and square footage"},"Soil and Land Quality":{"icon":"fa fa-leaf","description":"Soil classification and productivity factors affecting land value"},"Valuation and Assessment":{"icon":"fa fa-chart-line","description":"Base rates and appraised values for land segment assessment"},"Valuation Adjustments":{"icon":"fa fa-sliders-h","description":"Influence factors and multipliers applied to base valuation including depth and acreage adjustments"},"Assessment Value Caps":{"icon":"fa fa-percent","description":"Tiered percentage caps applied to appraised value for tax assessment purposes"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields for record management"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('e32239fd-f1e4-4f42-a205-cb0e58d263f6', '61240B6C-B8C6-44AB-A5EB-46F6735F04C0', 'FieldCategoryIcons', '{"Land Segment Identification":"fa fa-tag","Physical Dimensions":"fa fa-ruler-combined","Soil and Land Quality":"fa fa-leaf","Valuation and Assessment":"fa fa-chart-line","Valuation Adjustments":"fa fa-sliders-h","Assessment Value Caps":"fa fa-percent","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '61240B6C-B8C6-44AB-A5EB-46F6735F04C0';

/* Set categories for 27 fields */

-- UPDATE Entity Field Category Info DLGF Improvements.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '825996CE-B130-49FE-A0A4-240520C5E3E8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0BF1FF15-32A0-4B7D-B73D-D529E34EFD63' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '84A92814-E1E9-4342-BD2F-E7377682DEBA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.SourceYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8B788E7D-0B4E-4A25-93EB-250B4583BBBD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0EE961D7-23D1-4179-9DAB-0C79164B3A2A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AC494E59-E3B6-4B43-B403-A3E11ABBA551' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.DwellingOrBuildingNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Improvement Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Dwelling or Building Number',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '030569EF-4E4F-45D0-8929-E79E3F3CD63E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.ImprovementInstanceNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Improvement Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '25FA177E-858F-407B-A0E6-02C6CB471F0A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.ImprovementTypeCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Improvement Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Improvement Type',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '3B2754A1-E647-4324-9A01-5FAA4985174F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Improvement Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '454062E5-F5A2-463D-BD71-7300F373A74C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.ConstructionTypeCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Physical Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Construction Type',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = 'E6305AC4-80C0-4EA2-9DDA-7A740C17CD9D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.StoryHeightOrHeight 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Physical Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Story Height or Height',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '94A32351-76B1-4D9B-8AF6-FE8109569ED7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.ImprovementSize 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Physical Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3D3348E6-B683-4693-8860-AD101B1F0B83' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.Grade 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Condition and Quality',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F382BEAE-6B7E-4D7C-8B6D-BBF507FA917B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.ConditionCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Condition and Quality',
   GeneratedFormSection = 'Category',
   DisplayName = 'Condition',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = 'CFD7485A-2655-41BA-AA04-4FB6D7B63C12' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.YearConstructed 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Construction History',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '481B2196-E723-4524-865D-EAB9863A26B0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.YearRemodeled 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Construction History',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '92704E7D-935C-4413-9644-21A5A5C32FE1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.EffectiveConstructionYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Construction History',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F1CA7BF4-527C-40C8-9904-22094E8838B7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.NeighborhoodCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Location Context',
   GeneratedFormSection = 'Category',
   DisplayName = 'Neighborhood',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '51FECEEB-607A-4D75-A63F-12ADFF908142' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.ReplacementCost 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation and Depreciation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AC73E4D3-BFCE-41BC-B469-790C887D79F2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.PhysicalDepreciationPct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation and Depreciation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Physical Depreciation %',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A986D00B-5310-4E40-B26F-E54C4DCFAA49' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.ObsolescenceDepreciationPct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation and Depreciation',
   GeneratedFormSection = 'Category',
   DisplayName = 'Obsolescence Depreciation %',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5249ECFD-F630-4337-8446-138B2478E0E5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.AppraisedValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation and Depreciation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '763BB8CD-EA0E-44F9-AB51-D7961A33B04E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.PercentComplete 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation and Depreciation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2C61C83E-0759-4A0D-92E7-BB9BE1D27470' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.AVImprovements1PercentCap 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Cap Allocation',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Improvements Tier 1 % Cap',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '369EA847-3BB6-412D-BE7B-61292B3ADFD5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.AVImprovements2PercentCap 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Cap Allocation',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Improvements Tier 2 % Cap',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5EAAFE75-7432-4DCE-829E-11EF8CC40885' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info DLGF Improvements.AVImprovements3PercentCap 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Cap Allocation',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Improvements Tier 3 % Cap',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '022ED489-927B-41EA-A4AF-2181F3B147D6' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-building */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-building', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = 'C048498E-29E6-4B79-8C07-DF9D59116EC1';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('2668734d-16f2-44cf-a663-10988459f094', 'C048498E-29E6-4B79-8C07-DF9D59116EC1', 'FieldCategoryInfo', '{"Improvement Identification":{"icon":"fa fa-tag","description":"Unique identifiers and classification codes for the improvement record"},"Physical Characteristics":{"icon":"fa fa-ruler-combined","description":"Physical attributes including construction type, height, and size"},"Condition and Quality":{"icon":"fa fa-check-circle","description":"Quality grade and physical condition assessment"},"Construction History":{"icon":"fa fa-calendar","description":"Construction dates including original build, remodel, and effective age years"},"Location Context":{"icon":"fa fa-map-marker-alt","description":"Neighborhood and market context classification"},"Valuation and Depreciation":{"icon":"fa fa-dollar-sign","description":"Cost approach valuation inputs including replacement cost, depreciation, and appraised value"},"Assessment Cap Allocation":{"icon":"fa fa-chart-pie","description":"Assessed value cap tier splits for Indiana property tax calculations"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed identifiers, audit fields, and data source tracking"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('6562fff4-78ef-45ed-aac9-45e04929c1b7', 'C048498E-29E6-4B79-8C07-DF9D59116EC1', 'FieldCategoryIcons', '{"Improvement Identification":"fa fa-tag","Physical Characteristics":"fa fa-ruler-combined","Condition and Quality":"fa fa-check-circle","Construction History":"fa fa-calendar","Location Context":"fa fa-map-marker-alt","Valuation and Depreciation":"fa fa-dollar-sign","Assessment Cap Allocation":"fa fa-chart-pie","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = 'C048498E-29E6-4B79-8C07-DF9D59116EC1';

