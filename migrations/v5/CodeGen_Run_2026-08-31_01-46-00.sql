/* SQL generated to create new entity Co Star Income Inputs */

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
         'd84b19b0-05cc-454f-812e-10b49accf8c2',
         'Co Star Income Inputs',
         NULL,
         'One row per CoStar property-inventory record (from /Users/abebenson/Projects/CoStar_Data exports): direct rent / vacancy / concession / physical inputs for a pro-forma income approach. Distinct from CoStarProperty (CoStar *sales* exports). Design: Indiana_Tax_Expert/docs/proposals/income-approach-costar.md.',
         NULL,
         'CoStarIncomeInput',
         'vwCoStarIncomeInputs',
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

/* SQL generated to add new entity Co Star Income Inputs to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', 'd84b19b0-05cc-454f-812e-10b49accf8c2', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Co Star Income Inputs for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('d84b19b0-05cc-454f-812e-10b49accf8c2', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Co Star Income Inputs for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('d84b19b0-05cc-454f-812e-10b49accf8c2', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Co Star Income Inputs for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('d84b19b0-05cc-454f-812e-10b49accf8c2', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to drop default existing default constraints in entity indiana_tax.CoStarIncomeInput */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'CoStarIncomeInput'
AND c.name = '__mj_CreatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[CoStarIncomeInput] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_CreatedAt in entity indiana_tax.CoStarIncomeInput */
ALTER TABLE [indiana_tax].[CoStarIncomeInput] ADD CONSTRAINT [DF_indiana_tax_CoStarIncomeInput___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.CoStarIncomeInput */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'CoStarIncomeInput'
AND c.name = '__mj_UpdatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[CoStarIncomeInput] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_UpdatedAt in entity indiana_tax.CoStarIncomeInput */
ALTER TABLE [indiana_tax].[CoStarIncomeInput] ADD CONSTRAINT [DF_indiana_tax_CoStarIncomeInput___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];

/* SQL text to insert 37 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0c8bba57-0b2b-4f53-8018-c43738567454' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'ID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0c8bba57-0b2b-4f53-8018-c43738567454',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0b6f0cc7-2276-493e-a770-98a6b895fa87' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'CoStarPropertyID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0b6f0cc7-2276-493e-a770-98a6b895fa87',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100002,
            'CoStarPropertyID',
            'Co Star Property ID',
            'CoStar''s PropertyID for the record.',
            'bigint',
            8,
            19,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f311d1a0-1a8d-41bf-97cd-b1e1b17d9190' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'ParcelID')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f311d1a0-1a8d-41bf-97cd-b1e1b17d9190',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100003,
            'ParcelID',
            'Parcel ID',
            'Resolved Parcel (matched on Parcel Number 1(Min)); NULL when off-book.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'aa416210-daa0-4c11-9dd3-6283d7979815' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'ParcelNumberMin')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'aa416210-daa0-4c11-9dd3-6283d7979815',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100004,
            'ParcelNumberMin',
            'Parcel Number Min',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '351fafe7-9195-43c1-93e5-e8a7f9cbb982' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'ParcelNumberMax')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '351fafe7-9195-43c1-93e5-e8a7f9cbb982',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100005,
            'ParcelNumberMax',
            'Parcel Number Max',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b990de2d-4dd8-4356-838c-7e853bbb8811' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'MultiParcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'b990de2d-4dd8-4356-838c-7e853bbb8811',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100006,
            'MultiParcel',
            'Multi Parcel',
            'Property spans more than one parcel (Min <> Max).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'df81617b-405b-4114-a254-057b5363665b' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'PropertyTypeGroup')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'df81617b-405b-4114-a254-057b5363665b',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100007,
            'PropertyTypeGroup',
            'Property Type Group',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bf087e71-dbb4-48a3-8310-968ed8cad41a' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'CoStarPropertyType')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bf087e71-dbb4-48a3-8310-968ed8cad41a',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100008,
            'CoStarPropertyType',
            'Co Star Property Type',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8fc27318-08b7-4532-a8cc-39c059995459' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'SecondaryType')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '8fc27318-08b7-4532-a8cc-39c059995459',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100009,
            'SecondaryType',
            'Secondary Type',
            NULL,
            'nvarchar',
            160,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8d951c38-cf85-4513-be9a-be002c3f433e' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'Submarket')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '8d951c38-cf85-4513-be9a-be002c3f433e',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100010,
            'Submarket',
            'Submarket',
            NULL,
            'nvarchar',
            160,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '784e6072-ea5d-44f6-a5b8-9815487e7ef4' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'City')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '784e6072-ea5d-44f6-a5b8-9815487e7ef4',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100011,
            'City',
            'City',
            NULL,
            'nvarchar',
            160,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd8ce0162-f31a-43dc-88c0-e006a302ff22' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'PropertyName')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd8ce0162-f31a-43dc-88c0-e006a302ff22',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100012,
            'PropertyName',
            'Property Name',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3e42827e-2311-4be6-b396-a8ce1abedbb0' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'PropertyAddress')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3e42827e-2311-4be6-b396-a8ce1abedbb0',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100013,
            'PropertyAddress',
            'Property Address',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '93490b98-e0de-4a97-8686-353e6dcb9777' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'StarRating')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '93490b98-e0de-4a97-8686-353e6dcb9777',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100014,
            'StarRating',
            'Star Rating',
            NULL,
            'decimal',
            5,
            2,
            1,
            1,
            NULL,
            0,
            1,
            0,
            0,
            NULL,
            NULL,
            0,
            0,
            0,
            0,
            0,
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '446edcba-731f-49e2-8aa3-215b0b55d077' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'YearBuilt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '446edcba-731f-49e2-8aa3-215b0b55d077',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100015,
            'YearBuilt',
            'Year Built',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c51fcf01-850d-4d6c-b30f-61cd84651e13' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'YearRenovated')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c51fcf01-850d-4d6c-b30f-61cd84651e13',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100016,
            'YearRenovated',
            'Year Renovated',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '35eb72ef-fd66-44d2-89b7-e7ae16ff4c21' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'Units')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '35eb72ef-fd66-44d2-89b7-e7ae16ff4c21',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100017,
            'Units',
            'Units',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ed4bfce3-ce04-46d8-b9b9-cee5711a5cf3' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'RBA')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ed4bfce3-ce04-46d8-b9b9-cee5711a5cf3',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100018,
            'RBA',
            'Rba',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '8dc357bb-21e2-4b2f-ae08-62ad97f8862c' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'Rooms')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '8dc357bb-21e2-4b2f-ae08-62ad97f8862c',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100019,
            'Rooms',
            'Rooms',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f8f226b6-1582-4e11-bad1-34fecf7cbb5b' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'Beds')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f8f226b6-1582-4e11-bad1-34fecf7cbb5b',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100020,
            'Beds',
            'Beds',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd4189b00-ec29-4d46-adde-c2d56b33b800' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'AvgEffectiveRentPerUnit')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'd4189b00-ec29-4d46-adde-c2d56b33b800',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100021,
            'AvgEffectiveRentPerUnit',
            'Avg Effective Rent Per Unit',
            'Average EFFECTIVE rent per unit, MONTHLY (net of concessions), as CoStar reports it. Annualise x 12 for the pro forma.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '823eafec-c4d0-49a4-a67a-43b75fc5f328' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'AvgAskingRentPerUnit')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '823eafec-c4d0-49a4-a67a-43b75fc5f328',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100022,
            'AvgAskingRentPerUnit',
            'Avg Asking Rent Per Unit',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '76c4cfe5-51c3-4b6e-815d-0f26dec44f3a' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'AvgEffectiveRentPerSF')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '76c4cfe5-51c3-4b6e-815d-0f26dec44f3a',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100023,
            'AvgEffectiveRentPerSF',
            'Avg Effective Rent Per SF',
            NULL,
            'decimal',
            5,
            8,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'fe218784-be85-4b61-8264-32c97f4883b2' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'AvgAskingRentPerSF')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'fe218784-be85-4b61-8264-32c97f4883b2',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100024,
            'AvgAskingRentPerSF',
            'Avg Asking Rent Per SF',
            NULL,
            'decimal',
            5,
            8,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e2177081-cac6-47f0-bd74-206dea5df2f0' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'ConcessionsPct')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e2177081-cac6-47f0-bd74-206dea5df2f0',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100025,
            'ConcessionsPct',
            'Concessions Pct',
            NULL,
            'decimal',
            5,
            6,
            3,
            1,
            NULL,
            0,
            1,
            0,
            0,
            NULL,
            NULL,
            0,
            0,
            0,
            0,
            0,
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bda140ce-7bba-47c5-a419-0e501613c372' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'VacancyPct')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'bda140ce-7bba-47c5-a419-0e501613c372',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100026,
            'VacancyPct',
            'Vacancy Pct',
            'Vacancy percent (0-100) as reported by CoStar.',
            'decimal',
            5,
            6,
            3,
            1,
            NULL,
            0,
            1,
            0,
            0,
            NULL,
            NULL,
            0,
            0,
            0,
            0,
            0,
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '750a4a92-e24f-4055-9654-54595c1b17f6' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'PercentLeased')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '750a4a92-e24f-4055-9654-54595c1b17f6',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100027,
            'PercentLeased',
            'Percent Leased',
            'Percent leased (0-100); office/retail/industrial where vacancy is not reported.',
            'decimal',
            5,
            6,
            3,
            1,
            NULL,
            0,
            1,
            0,
            0,
            NULL,
            NULL,
            0,
            0,
            0,
            0,
            0,
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '83bfbddd-0a81-4076-9ef2-dd13fc35b4d5' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'RentPerSFYrLow')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '83bfbddd-0a81-4076-9ef2-dd13fc35b4d5',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100028,
            'RentPerSFYrLow',
            'Rent Per SF Yr Low',
            NULL,
            'decimal',
            5,
            8,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7b0c339c-424a-4740-bf4f-20d97bb56724' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'RentPerSFYrHigh')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7b0c339c-424a-4740-bf4f-20d97bb56724',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100029,
            'RentPerSFYrHigh',
            'Rent Per SF Yr High',
            NULL,
            'decimal',
            5,
            8,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6aa0e5ac-49e7-489c-a9a4-eddb7d91272a' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'AverageWeightedRent')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6aa0e5ac-49e7-489c-a9a4-eddb7d91272a',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100030,
            'AverageWeightedRent',
            'Average Weighted Rent',
            NULL,
            'decimal',
            5,
            8,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1537b6c1-0932-490f-9d43-564352b3acee' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'CapRate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1537b6c1-0932-490f-9d43-564352b3acee',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100031,
            'CapRate',
            'Cap Rate',
            'CoStar cap rate where disclosed on the inventory record (rare -- usually NULL).',
            'decimal',
            5,
            6,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4b998421-d14c-494e-8c4a-7c31b4f1b7fc' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'TaxesTotal')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '4b998421-d14c-494e-8c4a-7c31b4f1b7fc',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100032,
            'TaxesTotal',
            'Taxes Total',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0a19e7aa-55c3-4749-9295-051fe63a6a53' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'LastSalePrice')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '0a19e7aa-55c3-4749-9295-051fe63a6a53',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100033,
            'LastSalePrice',
            'Last Sale Price',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e2575235-cde6-4f3e-8c33-5e1787f172d3' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'LastSaleDate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e2575235-cde6-4f3e-8c33-5e1787f172d3',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100034,
            'LastSaleDate',
            'Last Sale Date',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '7ba5fe47-40ad-4ede-838d-9be8e7c4937e' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'SourceFile')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '7ba5fe47-40ad-4ede-838d-9be8e7c4937e',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100035,
            'SourceFile',
            'Source File',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '184e692e-b48f-465d-b977-88664d84d602' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '184e692e-b48f-465d-b977-88664d84d602',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100036,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '85ff81d2-bea2-4152-ac47-64a7b011eac5' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '85ff81d2-bea2-4152-ac47-64a7b011eac5',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100037,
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


/* Create Entity Relationship: Parcels -> Co Star Income Inputs (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'b5c9fd30-c598-4d4a-a024-51d3bef0a4bf'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('b5c9fd30-c598-4d4a-a024-51d3bef0a4bf', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', 'D84B19B0-05CC-454F-812E-10B49ACCF8C2', 'ParcelID', 'One To Many', 1, 1, 14, GETUTCDATE(), GETUTCDATE())
   END;

/* Index for Foreign Keys for CoStarIncomeInput */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Income Inputs
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table CoStarIncomeInput
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CoStarIncomeInput_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CoStarIncomeInput]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CoStarIncomeInput_ParcelID ON [indiana_tax].[CoStarIncomeInput] ([ParcelID]);

/* SQL text to update entity field related entity name field map for entity field ID F311D1A0-1A8D-41BF-97CD-B1E1B17D9190 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='F311D1A0-1A8D-41BF-97CD-B1E1B17D9190', @RelatedEntityNameFieldMap='Parcel';

/* Base View SQL for Co Star Income Inputs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Income Inputs
-- Item: vwCoStarIncomeInputs
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Co Star Income Inputs
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  CoStarIncomeInput
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwCoStarIncomeInputs]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwCoStarIncomeInputs];
GO

CREATE VIEW [indiana_tax].[vwCoStarIncomeInputs]
AS
SELECT
    c.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel]
FROM
    [indiana_tax].[CoStarIncomeInput] AS c
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [c].[ParcelID] = indianataxParcel_ParcelID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwCoStarIncomeInputs] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Co Star Income Inputs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Income Inputs
-- Item: Permissions for vwCoStarIncomeInputs
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwCoStarIncomeInputs] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Co Star Income Inputs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Income Inputs
-- Item: spCreateCoStarIncomeInput
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR CoStarIncomeInput
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateCoStarIncomeInput]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateCoStarIncomeInput];
GO

CREATE PROCEDURE [indiana_tax].[spCreateCoStarIncomeInput]
    @ID uniqueidentifier = NULL,
    @CoStarPropertyID bigint,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @ParcelNumberMin_Clear bit = 0,
    @ParcelNumberMin nvarchar(30) = NULL,
    @ParcelNumberMax_Clear bit = 0,
    @ParcelNumberMax nvarchar(30) = NULL,
    @MultiParcel bit = NULL,
    @PropertyTypeGroup_Clear bit = 0,
    @PropertyTypeGroup nvarchar(20) = NULL,
    @CoStarPropertyType_Clear bit = 0,
    @CoStarPropertyType nvarchar(60) = NULL,
    @SecondaryType_Clear bit = 0,
    @SecondaryType nvarchar(80) = NULL,
    @Submarket_Clear bit = 0,
    @Submarket nvarchar(80) = NULL,
    @City_Clear bit = 0,
    @City nvarchar(80) = NULL,
    @PropertyName_Clear bit = 0,
    @PropertyName nvarchar(200) = NULL,
    @PropertyAddress_Clear bit = 0,
    @PropertyAddress nvarchar(200) = NULL,
    @StarRating_Clear bit = 0,
    @StarRating decimal(2, 1) = NULL,
    @YearBuilt_Clear bit = 0,
    @YearBuilt smallint = NULL,
    @YearRenovated_Clear bit = 0,
    @YearRenovated smallint = NULL,
    @Units_Clear bit = 0,
    @Units int = NULL,
    @RBA_Clear bit = 0,
    @RBA int = NULL,
    @Rooms_Clear bit = 0,
    @Rooms int = NULL,
    @Beds_Clear bit = 0,
    @Beds int = NULL,
    @AvgEffectiveRentPerUnit_Clear bit = 0,
    @AvgEffectiveRentPerUnit decimal(10, 2) = NULL,
    @AvgAskingRentPerUnit_Clear bit = 0,
    @AvgAskingRentPerUnit decimal(10, 2) = NULL,
    @AvgEffectiveRentPerSF_Clear bit = 0,
    @AvgEffectiveRentPerSF decimal(8, 2) = NULL,
    @AvgAskingRentPerSF_Clear bit = 0,
    @AvgAskingRentPerSF decimal(8, 2) = NULL,
    @ConcessionsPct_Clear bit = 0,
    @ConcessionsPct decimal(6, 3) = NULL,
    @VacancyPct_Clear bit = 0,
    @VacancyPct decimal(6, 3) = NULL,
    @PercentLeased_Clear bit = 0,
    @PercentLeased decimal(6, 3) = NULL,
    @RentPerSFYrLow_Clear bit = 0,
    @RentPerSFYrLow decimal(8, 2) = NULL,
    @RentPerSFYrHigh_Clear bit = 0,
    @RentPerSFYrHigh decimal(8, 2) = NULL,
    @AverageWeightedRent_Clear bit = 0,
    @AverageWeightedRent decimal(8, 2) = NULL,
    @CapRate_Clear bit = 0,
    @CapRate decimal(6, 4) = NULL,
    @TaxesTotal_Clear bit = 0,
    @TaxesTotal decimal(14, 2) = NULL,
    @LastSalePrice_Clear bit = 0,
    @LastSalePrice decimal(14, 2) = NULL,
    @LastSaleDate_Clear bit = 0,
    @LastSaleDate date = NULL,
    @SourceFile_Clear bit = 0,
    @SourceFile nvarchar(120) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[CoStarIncomeInput]
            (
                [ID],
                [CoStarPropertyID],
                [ParcelID],
                [ParcelNumberMin],
                [ParcelNumberMax],
                [MultiParcel],
                [PropertyTypeGroup],
                [CoStarPropertyType],
                [SecondaryType],
                [Submarket],
                [City],
                [PropertyName],
                [PropertyAddress],
                [StarRating],
                [YearBuilt],
                [YearRenovated],
                [Units],
                [RBA],
                [Rooms],
                [Beds],
                [AvgEffectiveRentPerUnit],
                [AvgAskingRentPerUnit],
                [AvgEffectiveRentPerSF],
                [AvgAskingRentPerSF],
                [ConcessionsPct],
                [VacancyPct],
                [PercentLeased],
                [RentPerSFYrLow],
                [RentPerSFYrHigh],
                [AverageWeightedRent],
                [CapRate],
                [TaxesTotal],
                [LastSalePrice],
                [LastSaleDate],
                [SourceFile]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @CoStarPropertyID,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @ParcelNumberMin_Clear = 1 THEN NULL ELSE ISNULL(@ParcelNumberMin, NULL) END,
                CASE WHEN @ParcelNumberMax_Clear = 1 THEN NULL ELSE ISNULL(@ParcelNumberMax, NULL) END,
                ISNULL(@MultiParcel, 0),
                CASE WHEN @PropertyTypeGroup_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeGroup, NULL) END,
                CASE WHEN @CoStarPropertyType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyType, NULL) END,
                CASE WHEN @SecondaryType_Clear = 1 THEN NULL ELSE ISNULL(@SecondaryType, NULL) END,
                CASE WHEN @Submarket_Clear = 1 THEN NULL ELSE ISNULL(@Submarket, NULL) END,
                CASE WHEN @City_Clear = 1 THEN NULL ELSE ISNULL(@City, NULL) END,
                CASE WHEN @PropertyName_Clear = 1 THEN NULL ELSE ISNULL(@PropertyName, NULL) END,
                CASE WHEN @PropertyAddress_Clear = 1 THEN NULL ELSE ISNULL(@PropertyAddress, NULL) END,
                CASE WHEN @StarRating_Clear = 1 THEN NULL ELSE ISNULL(@StarRating, NULL) END,
                CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, NULL) END,
                CASE WHEN @YearRenovated_Clear = 1 THEN NULL ELSE ISNULL(@YearRenovated, NULL) END,
                CASE WHEN @Units_Clear = 1 THEN NULL ELSE ISNULL(@Units, NULL) END,
                CASE WHEN @RBA_Clear = 1 THEN NULL ELSE ISNULL(@RBA, NULL) END,
                CASE WHEN @Rooms_Clear = 1 THEN NULL ELSE ISNULL(@Rooms, NULL) END,
                CASE WHEN @Beds_Clear = 1 THEN NULL ELSE ISNULL(@Beds, NULL) END,
                CASE WHEN @AvgEffectiveRentPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AvgEffectiveRentPerUnit, NULL) END,
                CASE WHEN @AvgAskingRentPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AvgAskingRentPerUnit, NULL) END,
                CASE WHEN @AvgEffectiveRentPerSF_Clear = 1 THEN NULL ELSE ISNULL(@AvgEffectiveRentPerSF, NULL) END,
                CASE WHEN @AvgAskingRentPerSF_Clear = 1 THEN NULL ELSE ISNULL(@AvgAskingRentPerSF, NULL) END,
                CASE WHEN @ConcessionsPct_Clear = 1 THEN NULL ELSE ISNULL(@ConcessionsPct, NULL) END,
                CASE WHEN @VacancyPct_Clear = 1 THEN NULL ELSE ISNULL(@VacancyPct, NULL) END,
                CASE WHEN @PercentLeased_Clear = 1 THEN NULL ELSE ISNULL(@PercentLeased, NULL) END,
                CASE WHEN @RentPerSFYrLow_Clear = 1 THEN NULL ELSE ISNULL(@RentPerSFYrLow, NULL) END,
                CASE WHEN @RentPerSFYrHigh_Clear = 1 THEN NULL ELSE ISNULL(@RentPerSFYrHigh, NULL) END,
                CASE WHEN @AverageWeightedRent_Clear = 1 THEN NULL ELSE ISNULL(@AverageWeightedRent, NULL) END,
                CASE WHEN @CapRate_Clear = 1 THEN NULL ELSE ISNULL(@CapRate, NULL) END,
                CASE WHEN @TaxesTotal_Clear = 1 THEN NULL ELSE ISNULL(@TaxesTotal, NULL) END,
                CASE WHEN @LastSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@LastSalePrice, NULL) END,
                CASE WHEN @LastSaleDate_Clear = 1 THEN NULL ELSE ISNULL(@LastSaleDate, NULL) END,
                CASE WHEN @SourceFile_Clear = 1 THEN NULL ELSE ISNULL(@SourceFile, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[CoStarIncomeInput]
            (
                [CoStarPropertyID],
                [ParcelID],
                [ParcelNumberMin],
                [ParcelNumberMax],
                [MultiParcel],
                [PropertyTypeGroup],
                [CoStarPropertyType],
                [SecondaryType],
                [Submarket],
                [City],
                [PropertyName],
                [PropertyAddress],
                [StarRating],
                [YearBuilt],
                [YearRenovated],
                [Units],
                [RBA],
                [Rooms],
                [Beds],
                [AvgEffectiveRentPerUnit],
                [AvgAskingRentPerUnit],
                [AvgEffectiveRentPerSF],
                [AvgAskingRentPerSF],
                [ConcessionsPct],
                [VacancyPct],
                [PercentLeased],
                [RentPerSFYrLow],
                [RentPerSFYrHigh],
                [AverageWeightedRent],
                [CapRate],
                [TaxesTotal],
                [LastSalePrice],
                [LastSaleDate],
                [SourceFile]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @CoStarPropertyID,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @ParcelNumberMin_Clear = 1 THEN NULL ELSE ISNULL(@ParcelNumberMin, NULL) END,
                CASE WHEN @ParcelNumberMax_Clear = 1 THEN NULL ELSE ISNULL(@ParcelNumberMax, NULL) END,
                ISNULL(@MultiParcel, 0),
                CASE WHEN @PropertyTypeGroup_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeGroup, NULL) END,
                CASE WHEN @CoStarPropertyType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyType, NULL) END,
                CASE WHEN @SecondaryType_Clear = 1 THEN NULL ELSE ISNULL(@SecondaryType, NULL) END,
                CASE WHEN @Submarket_Clear = 1 THEN NULL ELSE ISNULL(@Submarket, NULL) END,
                CASE WHEN @City_Clear = 1 THEN NULL ELSE ISNULL(@City, NULL) END,
                CASE WHEN @PropertyName_Clear = 1 THEN NULL ELSE ISNULL(@PropertyName, NULL) END,
                CASE WHEN @PropertyAddress_Clear = 1 THEN NULL ELSE ISNULL(@PropertyAddress, NULL) END,
                CASE WHEN @StarRating_Clear = 1 THEN NULL ELSE ISNULL(@StarRating, NULL) END,
                CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, NULL) END,
                CASE WHEN @YearRenovated_Clear = 1 THEN NULL ELSE ISNULL(@YearRenovated, NULL) END,
                CASE WHEN @Units_Clear = 1 THEN NULL ELSE ISNULL(@Units, NULL) END,
                CASE WHEN @RBA_Clear = 1 THEN NULL ELSE ISNULL(@RBA, NULL) END,
                CASE WHEN @Rooms_Clear = 1 THEN NULL ELSE ISNULL(@Rooms, NULL) END,
                CASE WHEN @Beds_Clear = 1 THEN NULL ELSE ISNULL(@Beds, NULL) END,
                CASE WHEN @AvgEffectiveRentPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AvgEffectiveRentPerUnit, NULL) END,
                CASE WHEN @AvgAskingRentPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AvgAskingRentPerUnit, NULL) END,
                CASE WHEN @AvgEffectiveRentPerSF_Clear = 1 THEN NULL ELSE ISNULL(@AvgEffectiveRentPerSF, NULL) END,
                CASE WHEN @AvgAskingRentPerSF_Clear = 1 THEN NULL ELSE ISNULL(@AvgAskingRentPerSF, NULL) END,
                CASE WHEN @ConcessionsPct_Clear = 1 THEN NULL ELSE ISNULL(@ConcessionsPct, NULL) END,
                CASE WHEN @VacancyPct_Clear = 1 THEN NULL ELSE ISNULL(@VacancyPct, NULL) END,
                CASE WHEN @PercentLeased_Clear = 1 THEN NULL ELSE ISNULL(@PercentLeased, NULL) END,
                CASE WHEN @RentPerSFYrLow_Clear = 1 THEN NULL ELSE ISNULL(@RentPerSFYrLow, NULL) END,
                CASE WHEN @RentPerSFYrHigh_Clear = 1 THEN NULL ELSE ISNULL(@RentPerSFYrHigh, NULL) END,
                CASE WHEN @AverageWeightedRent_Clear = 1 THEN NULL ELSE ISNULL(@AverageWeightedRent, NULL) END,
                CASE WHEN @CapRate_Clear = 1 THEN NULL ELSE ISNULL(@CapRate, NULL) END,
                CASE WHEN @TaxesTotal_Clear = 1 THEN NULL ELSE ISNULL(@TaxesTotal, NULL) END,
                CASE WHEN @LastSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@LastSalePrice, NULL) END,
                CASE WHEN @LastSaleDate_Clear = 1 THEN NULL ELSE ISNULL(@LastSaleDate, NULL) END,
                CASE WHEN @SourceFile_Clear = 1 THEN NULL ELSE ISNULL(@SourceFile, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwCoStarIncomeInputs] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateCoStarIncomeInput] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Co Star Income Inputs */

GRANT EXECUTE ON [indiana_tax].[spCreateCoStarIncomeInput] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Co Star Income Inputs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Income Inputs
-- Item: spUpdateCoStarIncomeInput
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR CoStarIncomeInput
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateCoStarIncomeInput]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateCoStarIncomeInput];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateCoStarIncomeInput]
    @ID uniqueidentifier,
    @CoStarPropertyID bigint = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @ParcelNumberMin_Clear bit = 0,
    @ParcelNumberMin nvarchar(30) = NULL,
    @ParcelNumberMax_Clear bit = 0,
    @ParcelNumberMax nvarchar(30) = NULL,
    @MultiParcel bit = NULL,
    @PropertyTypeGroup_Clear bit = 0,
    @PropertyTypeGroup nvarchar(20) = NULL,
    @CoStarPropertyType_Clear bit = 0,
    @CoStarPropertyType nvarchar(60) = NULL,
    @SecondaryType_Clear bit = 0,
    @SecondaryType nvarchar(80) = NULL,
    @Submarket_Clear bit = 0,
    @Submarket nvarchar(80) = NULL,
    @City_Clear bit = 0,
    @City nvarchar(80) = NULL,
    @PropertyName_Clear bit = 0,
    @PropertyName nvarchar(200) = NULL,
    @PropertyAddress_Clear bit = 0,
    @PropertyAddress nvarchar(200) = NULL,
    @StarRating_Clear bit = 0,
    @StarRating decimal(2, 1) = NULL,
    @YearBuilt_Clear bit = 0,
    @YearBuilt smallint = NULL,
    @YearRenovated_Clear bit = 0,
    @YearRenovated smallint = NULL,
    @Units_Clear bit = 0,
    @Units int = NULL,
    @RBA_Clear bit = 0,
    @RBA int = NULL,
    @Rooms_Clear bit = 0,
    @Rooms int = NULL,
    @Beds_Clear bit = 0,
    @Beds int = NULL,
    @AvgEffectiveRentPerUnit_Clear bit = 0,
    @AvgEffectiveRentPerUnit decimal(10, 2) = NULL,
    @AvgAskingRentPerUnit_Clear bit = 0,
    @AvgAskingRentPerUnit decimal(10, 2) = NULL,
    @AvgEffectiveRentPerSF_Clear bit = 0,
    @AvgEffectiveRentPerSF decimal(8, 2) = NULL,
    @AvgAskingRentPerSF_Clear bit = 0,
    @AvgAskingRentPerSF decimal(8, 2) = NULL,
    @ConcessionsPct_Clear bit = 0,
    @ConcessionsPct decimal(6, 3) = NULL,
    @VacancyPct_Clear bit = 0,
    @VacancyPct decimal(6, 3) = NULL,
    @PercentLeased_Clear bit = 0,
    @PercentLeased decimal(6, 3) = NULL,
    @RentPerSFYrLow_Clear bit = 0,
    @RentPerSFYrLow decimal(8, 2) = NULL,
    @RentPerSFYrHigh_Clear bit = 0,
    @RentPerSFYrHigh decimal(8, 2) = NULL,
    @AverageWeightedRent_Clear bit = 0,
    @AverageWeightedRent decimal(8, 2) = NULL,
    @CapRate_Clear bit = 0,
    @CapRate decimal(6, 4) = NULL,
    @TaxesTotal_Clear bit = 0,
    @TaxesTotal decimal(14, 2) = NULL,
    @LastSalePrice_Clear bit = 0,
    @LastSalePrice decimal(14, 2) = NULL,
    @LastSaleDate_Clear bit = 0,
    @LastSaleDate date = NULL,
    @SourceFile_Clear bit = 0,
    @SourceFile nvarchar(120) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CoStarIncomeInput]
    SET
        [CoStarPropertyID] = ISNULL(@CoStarPropertyID, [CoStarPropertyID]),
        [ParcelID] = CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, [ParcelID]) END,
        [ParcelNumberMin] = CASE WHEN @ParcelNumberMin_Clear = 1 THEN NULL ELSE ISNULL(@ParcelNumberMin, [ParcelNumberMin]) END,
        [ParcelNumberMax] = CASE WHEN @ParcelNumberMax_Clear = 1 THEN NULL ELSE ISNULL(@ParcelNumberMax, [ParcelNumberMax]) END,
        [MultiParcel] = ISNULL(@MultiParcel, [MultiParcel]),
        [PropertyTypeGroup] = CASE WHEN @PropertyTypeGroup_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeGroup, [PropertyTypeGroup]) END,
        [CoStarPropertyType] = CASE WHEN @CoStarPropertyType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyType, [CoStarPropertyType]) END,
        [SecondaryType] = CASE WHEN @SecondaryType_Clear = 1 THEN NULL ELSE ISNULL(@SecondaryType, [SecondaryType]) END,
        [Submarket] = CASE WHEN @Submarket_Clear = 1 THEN NULL ELSE ISNULL(@Submarket, [Submarket]) END,
        [City] = CASE WHEN @City_Clear = 1 THEN NULL ELSE ISNULL(@City, [City]) END,
        [PropertyName] = CASE WHEN @PropertyName_Clear = 1 THEN NULL ELSE ISNULL(@PropertyName, [PropertyName]) END,
        [PropertyAddress] = CASE WHEN @PropertyAddress_Clear = 1 THEN NULL ELSE ISNULL(@PropertyAddress, [PropertyAddress]) END,
        [StarRating] = CASE WHEN @StarRating_Clear = 1 THEN NULL ELSE ISNULL(@StarRating, [StarRating]) END,
        [YearBuilt] = CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, [YearBuilt]) END,
        [YearRenovated] = CASE WHEN @YearRenovated_Clear = 1 THEN NULL ELSE ISNULL(@YearRenovated, [YearRenovated]) END,
        [Units] = CASE WHEN @Units_Clear = 1 THEN NULL ELSE ISNULL(@Units, [Units]) END,
        [RBA] = CASE WHEN @RBA_Clear = 1 THEN NULL ELSE ISNULL(@RBA, [RBA]) END,
        [Rooms] = CASE WHEN @Rooms_Clear = 1 THEN NULL ELSE ISNULL(@Rooms, [Rooms]) END,
        [Beds] = CASE WHEN @Beds_Clear = 1 THEN NULL ELSE ISNULL(@Beds, [Beds]) END,
        [AvgEffectiveRentPerUnit] = CASE WHEN @AvgEffectiveRentPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AvgEffectiveRentPerUnit, [AvgEffectiveRentPerUnit]) END,
        [AvgAskingRentPerUnit] = CASE WHEN @AvgAskingRentPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AvgAskingRentPerUnit, [AvgAskingRentPerUnit]) END,
        [AvgEffectiveRentPerSF] = CASE WHEN @AvgEffectiveRentPerSF_Clear = 1 THEN NULL ELSE ISNULL(@AvgEffectiveRentPerSF, [AvgEffectiveRentPerSF]) END,
        [AvgAskingRentPerSF] = CASE WHEN @AvgAskingRentPerSF_Clear = 1 THEN NULL ELSE ISNULL(@AvgAskingRentPerSF, [AvgAskingRentPerSF]) END,
        [ConcessionsPct] = CASE WHEN @ConcessionsPct_Clear = 1 THEN NULL ELSE ISNULL(@ConcessionsPct, [ConcessionsPct]) END,
        [VacancyPct] = CASE WHEN @VacancyPct_Clear = 1 THEN NULL ELSE ISNULL(@VacancyPct, [VacancyPct]) END,
        [PercentLeased] = CASE WHEN @PercentLeased_Clear = 1 THEN NULL ELSE ISNULL(@PercentLeased, [PercentLeased]) END,
        [RentPerSFYrLow] = CASE WHEN @RentPerSFYrLow_Clear = 1 THEN NULL ELSE ISNULL(@RentPerSFYrLow, [RentPerSFYrLow]) END,
        [RentPerSFYrHigh] = CASE WHEN @RentPerSFYrHigh_Clear = 1 THEN NULL ELSE ISNULL(@RentPerSFYrHigh, [RentPerSFYrHigh]) END,
        [AverageWeightedRent] = CASE WHEN @AverageWeightedRent_Clear = 1 THEN NULL ELSE ISNULL(@AverageWeightedRent, [AverageWeightedRent]) END,
        [CapRate] = CASE WHEN @CapRate_Clear = 1 THEN NULL ELSE ISNULL(@CapRate, [CapRate]) END,
        [TaxesTotal] = CASE WHEN @TaxesTotal_Clear = 1 THEN NULL ELSE ISNULL(@TaxesTotal, [TaxesTotal]) END,
        [LastSalePrice] = CASE WHEN @LastSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@LastSalePrice, [LastSalePrice]) END,
        [LastSaleDate] = CASE WHEN @LastSaleDate_Clear = 1 THEN NULL ELSE ISNULL(@LastSaleDate, [LastSaleDate]) END,
        [SourceFile] = CASE WHEN @SourceFile_Clear = 1 THEN NULL ELSE ISNULL(@SourceFile, [SourceFile]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwCoStarIncomeInputs] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwCoStarIncomeInputs]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateCoStarIncomeInput] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the CoStarIncomeInput table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateCoStarIncomeInput]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateCoStarIncomeInput];
GO
CREATE TRIGGER [indiana_tax].trgUpdateCoStarIncomeInput
ON [indiana_tax].[CoStarIncomeInput]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CoStarIncomeInput]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[CoStarIncomeInput] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Co Star Income Inputs */

GRANT EXECUTE ON [indiana_tax].[spUpdateCoStarIncomeInput] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Co Star Income Inputs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Income Inputs
-- Item: spDeleteCoStarIncomeInput
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR CoStarIncomeInput
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteCoStarIncomeInput]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteCoStarIncomeInput];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteCoStarIncomeInput]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[CoStarIncomeInput]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteCoStarIncomeInput] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Co Star Income Inputs */

GRANT EXECUTE ON [indiana_tax].[spDeleteCoStarIncomeInput] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 1 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a1020943-c7d2-4ea7-a57d-147dea3d4bc2' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = 'Parcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a1020943-c7d2-4ea7-a57d-147dea3d4bc2',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100075,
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

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = 'D8CE0162-F31A-43DC-88C0-E006A302FF22'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'DF81617B-405B-4114-A254-057B5363665B'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '784E6072-EA5D-44F6-A5B8-9815487E7EF4'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'D8CE0162-F31A-43DC-88C0-E006A302FF22'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '3E42827E-2311-4BE6-B396-A8CE1ABEDBB0'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '35EB72EF-FD66-44D2-89B7-E7AE16FF4C21'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'D4189B00-EC29-4D46-ADDE-C2D56B33B800'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'BDA140CE-7BBA-47C5-A419-0E501613C372'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '8D951C38-CF85-4513-BE9A-BE002C3F433E'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '784E6072-EA5D-44F6-A5B8-9815487E7EF4'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'D8CE0162-F31A-43DC-88C0-E006A302FF22'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '3E42827E-2311-4BE6-B396-A8CE1ABEDBB0'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'D8CE0162-F31A-43DC-88C0-E006A302FF22'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '784E6072-EA5D-44F6-A5B8-9815487E7EF4'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '8D951C38-CF85-4513-BE9A-BE002C3F433E'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '0B6F0CC7-2276-493E-A770-98A6B895FA87'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 38 fields */

-- UPDATE Entity Field Category Info Co Star Income Inputs.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0C8BBA57-0B2B-4F53-8018-C43738567454' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.CoStarPropertyID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'CoStar Property ID',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0B6F0CC7-2276-493E-A770-98A6B895FA87' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F311D1A0-1A8D-41BF-97CD-B1E1B17D9190' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.ParcelNumberMin 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AA416210-DAA0-4C11-9DD3-6283D7979815' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.ParcelNumberMax 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '351FAFE7-9195-43C1-93E5-E8A7F9CBB982' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.MultiParcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Multi-Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B990DE2D-4DD8-4356-838C-7E853BBB8811' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Number',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A1020943-C7D2-4EA7-A57D-147DEA3D4BC2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.PropertyTypeGroup 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DF81617B-405B-4114-A254-057B5363665B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.CoStarPropertyType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'CoStar Property Type',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BF087E71-DBB4-48A3-8310-968ED8CAD41A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.SecondaryType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8FC27318-08B7-4532-A8CC-39C059995459' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.PropertyName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D8CE0162-F31A-43DC-88C0-E006A302FF22' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.PropertyAddress 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoAddress',
   CodeType = NULL
WHERE 
   ID = '3E42827E-2311-4BE6-B396-A8CE1ABEDBB0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.City 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoCity',
   CodeType = NULL
WHERE 
   ID = '784E6072-EA5D-44F6-A5B8-9815487E7EF4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.Submarket 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8D951C38-CF85-4513-BE9A-BE002C3F433E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.YearBuilt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '446EDCBA-731F-49E2-8AA3-215B0B55D077' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.YearRenovated 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C51FCF01-850D-4D6C-B30F-61CD84651E13' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.StarRating 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '93490B98-E0DE-4A97-8686-353E6DCB9777' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.Units 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Physical Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '35EB72EF-FD66-44D2-89B7-E7AE16FF4C21' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.RBA 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Physical Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'RBA (Sq Ft)',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'ED4BFCE3-CE04-46D8-B9B9-CEE5711A5CF3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.Rooms 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Physical Characteristics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8DC357BB-21E2-4B2F-AE08-62AD97F8862C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.Beds 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Physical Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Bedrooms',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F8F226B6-1582-4E11-BAD1-34FECF7CBB5B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.AvgEffectiveRentPerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Income Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Avg Effective Rent Per Unit (Monthly)',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D4189B00-EC29-4D46-ADDE-C2D56B33B800' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.AvgAskingRentPerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Income Metrics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '823EAFEC-C4D0-49A4-A67A-43B75FC5F328' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.AvgEffectiveRentPerSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Income Metrics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '76C4CFE5-51C3-4B6E-815D-0F26DEC44F3A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.AvgAskingRentPerSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Income Metrics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FE218784-BE85-4B61-8264-32C97F4883B2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.RentPerSFYrLow 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Income Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Rent Per SF Year (Low)',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '83BFBDDD-0A81-4076-9EF2-DD13FC35B4D5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.RentPerSFYrHigh 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Income Metrics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Rent Per SF Year (High)',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7B0C339C-424A-4740-BF4F-20D97BB56724' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.AverageWeightedRent 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Income Metrics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6AA0E5AC-49E7-489C-A9A4-EDDB7D91272A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.ConcessionsPct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Occupancy and Concessions',
   GeneratedFormSection = 'Category',
   DisplayName = 'Concessions %',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E2177081-CAC6-47F0-BD74-206DEA5DF2F0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.VacancyPct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Occupancy and Concessions',
   GeneratedFormSection = 'Category',
   DisplayName = 'Vacancy %',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BDA140CE-7BBA-47C5-A419-0E501613C372' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.PercentLeased 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Occupancy and Concessions',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '750A4A92-E24F-4055-9654-54595C1B17F6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.CapRate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Income Metrics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1537B6C1-0932-490F-9D43-564352B3ACEE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.TaxesTotal 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Financial Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Total Taxes',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4B998421-D14C-494E-8C4A-7C31B4F1B7FC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.LastSalePrice 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Financial Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0A19E7AA-55C3-4749-9295-051FE63A6A53' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.LastSaleDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Financial Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E2575235-CDE6-4F3E-8C33-5E1787F172D3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.SourceFile 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7BA5FE47-40AD-4EDE-838D-9BE8E7C4937E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '184E692E-B48F-465D-B977-88664D84D602' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Co Star Income Inputs.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '85FF81D2-BEA2-4152-AC47-64A7B011EAC5' AND AutoUpdateCategory = 1;

/* Set SupportsGeoCoding = true for Co Star Income Inputs */

            UPDATE [${flyway:defaultSchema}].[Entity]
            SET [SupportsGeoCoding] = 1
            WHERE [ID] = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND [AutoUpdateSupportsGeoCoding] = 1;

/* Set entity icon to fa fa-building */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-building', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('f902c4a0-3b98-44b8-8505-9707d4dd3174', 'D84B19B0-05CC-454F-812E-10B49ACCF8C2', 'FieldCategoryInfo', '{"Property Identification":{"icon":"fa fa-map-marker-alt","description":"CoStar and parcel identifiers linking property records across systems"},"Property Details":{"icon":"fa fa-home","description":"Property name, address, type classification, age, and market position"},"Physical Characteristics":{"icon":"fa fa-ruler-combined","description":"Building dimensions including units, rentable area, rooms, and bedrooms"},"Income Metrics":{"icon":"fa fa-dollar-sign","description":"Rent rates (effective and asking), per-unit and per-SF metrics, and capitalization rates"},"Occupancy and Concessions":{"icon":"fa fa-chart-pie","description":"Vacancy rates, lease percentages, and concession amounts"},"Financial Information":{"icon":"fa fa-file-invoice-dollar","description":"Property taxes, sales history, and transaction pricing"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit timestamps and data source references"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('45cbf06a-70fe-4e16-8ccb-92036ba3d715', 'D84B19B0-05CC-454F-812E-10B49ACCF8C2', 'FieldCategoryIcons', '{"Property Identification":"fa fa-map-marker-alt","Property Details":"fa fa-home","Physical Characteristics":"fa fa-ruler-combined","Income Metrics":"fa fa-dollar-sign","Occupancy and Concessions":"fa fa-chart-pie","Financial Information":"fa fa-file-invoice-dollar","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2';

/* Index for Foreign Keys for CoStarIncomeInput */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Income Inputs
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table CoStarIncomeInput
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_CoStarIncomeInput_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[CoStarIncomeInput]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_CoStarIncomeInput_ParcelID ON [indiana_tax].[CoStarIncomeInput] ([ParcelID]);

/* Base View SQL for Co Star Income Inputs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Income Inputs
-- Item: vwCoStarIncomeInputs
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Co Star Income Inputs
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  CoStarIncomeInput
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwCoStarIncomeInputs]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwCoStarIncomeInputs];
GO

CREATE VIEW [indiana_tax].[vwCoStarIncomeInputs]
AS
SELECT
    c.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    ${flyway:defaultSchema}_rgc.[Latitude] AS [${flyway:defaultSchema}_Latitude],
    ${flyway:defaultSchema}_rgc.[Longitude] AS [${flyway:defaultSchema}_Longitude]
FROM
    [indiana_tax].[CoStarIncomeInput] AS c
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [c].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [${flyway:defaultSchema}].[vwRecordGeoCodes] AS ${flyway:defaultSchema}_rgc
  ON
    ${flyway:defaultSchema}_rgc.[EntityID] = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2'
    AND ${flyway:defaultSchema}_rgc.[RecordID] = CAST([c].[ID] AS NVARCHAR(450))
    AND ${flyway:defaultSchema}_rgc.[LocationType] = 'Primary'
GO
GRANT SELECT ON [indiana_tax].[vwCoStarIncomeInputs] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Co Star Income Inputs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Income Inputs
-- Item: Permissions for vwCoStarIncomeInputs
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwCoStarIncomeInputs] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Co Star Income Inputs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Income Inputs
-- Item: spCreateCoStarIncomeInput
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR CoStarIncomeInput
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateCoStarIncomeInput]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateCoStarIncomeInput];
GO

CREATE PROCEDURE [indiana_tax].[spCreateCoStarIncomeInput]
    @ID uniqueidentifier = NULL,
    @CoStarPropertyID bigint,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @ParcelNumberMin_Clear bit = 0,
    @ParcelNumberMin nvarchar(30) = NULL,
    @ParcelNumberMax_Clear bit = 0,
    @ParcelNumberMax nvarchar(30) = NULL,
    @MultiParcel bit = NULL,
    @PropertyTypeGroup_Clear bit = 0,
    @PropertyTypeGroup nvarchar(20) = NULL,
    @CoStarPropertyType_Clear bit = 0,
    @CoStarPropertyType nvarchar(60) = NULL,
    @SecondaryType_Clear bit = 0,
    @SecondaryType nvarchar(80) = NULL,
    @Submarket_Clear bit = 0,
    @Submarket nvarchar(80) = NULL,
    @City_Clear bit = 0,
    @City nvarchar(80) = NULL,
    @PropertyName_Clear bit = 0,
    @PropertyName nvarchar(200) = NULL,
    @PropertyAddress_Clear bit = 0,
    @PropertyAddress nvarchar(200) = NULL,
    @StarRating_Clear bit = 0,
    @StarRating decimal(2, 1) = NULL,
    @YearBuilt_Clear bit = 0,
    @YearBuilt smallint = NULL,
    @YearRenovated_Clear bit = 0,
    @YearRenovated smallint = NULL,
    @Units_Clear bit = 0,
    @Units int = NULL,
    @RBA_Clear bit = 0,
    @RBA int = NULL,
    @Rooms_Clear bit = 0,
    @Rooms int = NULL,
    @Beds_Clear bit = 0,
    @Beds int = NULL,
    @AvgEffectiveRentPerUnit_Clear bit = 0,
    @AvgEffectiveRentPerUnit decimal(10, 2) = NULL,
    @AvgAskingRentPerUnit_Clear bit = 0,
    @AvgAskingRentPerUnit decimal(10, 2) = NULL,
    @AvgEffectiveRentPerSF_Clear bit = 0,
    @AvgEffectiveRentPerSF decimal(8, 2) = NULL,
    @AvgAskingRentPerSF_Clear bit = 0,
    @AvgAskingRentPerSF decimal(8, 2) = NULL,
    @ConcessionsPct_Clear bit = 0,
    @ConcessionsPct decimal(6, 3) = NULL,
    @VacancyPct_Clear bit = 0,
    @VacancyPct decimal(6, 3) = NULL,
    @PercentLeased_Clear bit = 0,
    @PercentLeased decimal(6, 3) = NULL,
    @RentPerSFYrLow_Clear bit = 0,
    @RentPerSFYrLow decimal(8, 2) = NULL,
    @RentPerSFYrHigh_Clear bit = 0,
    @RentPerSFYrHigh decimal(8, 2) = NULL,
    @AverageWeightedRent_Clear bit = 0,
    @AverageWeightedRent decimal(8, 2) = NULL,
    @CapRate_Clear bit = 0,
    @CapRate decimal(6, 4) = NULL,
    @TaxesTotal_Clear bit = 0,
    @TaxesTotal decimal(14, 2) = NULL,
    @LastSalePrice_Clear bit = 0,
    @LastSalePrice decimal(14, 2) = NULL,
    @LastSaleDate_Clear bit = 0,
    @LastSaleDate date = NULL,
    @SourceFile_Clear bit = 0,
    @SourceFile nvarchar(120) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[CoStarIncomeInput]
            (
                [ID],
                [CoStarPropertyID],
                [ParcelID],
                [ParcelNumberMin],
                [ParcelNumberMax],
                [MultiParcel],
                [PropertyTypeGroup],
                [CoStarPropertyType],
                [SecondaryType],
                [Submarket],
                [City],
                [PropertyName],
                [PropertyAddress],
                [StarRating],
                [YearBuilt],
                [YearRenovated],
                [Units],
                [RBA],
                [Rooms],
                [Beds],
                [AvgEffectiveRentPerUnit],
                [AvgAskingRentPerUnit],
                [AvgEffectiveRentPerSF],
                [AvgAskingRentPerSF],
                [ConcessionsPct],
                [VacancyPct],
                [PercentLeased],
                [RentPerSFYrLow],
                [RentPerSFYrHigh],
                [AverageWeightedRent],
                [CapRate],
                [TaxesTotal],
                [LastSalePrice],
                [LastSaleDate],
                [SourceFile]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @CoStarPropertyID,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @ParcelNumberMin_Clear = 1 THEN NULL ELSE ISNULL(@ParcelNumberMin, NULL) END,
                CASE WHEN @ParcelNumberMax_Clear = 1 THEN NULL ELSE ISNULL(@ParcelNumberMax, NULL) END,
                ISNULL(@MultiParcel, 0),
                CASE WHEN @PropertyTypeGroup_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeGroup, NULL) END,
                CASE WHEN @CoStarPropertyType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyType, NULL) END,
                CASE WHEN @SecondaryType_Clear = 1 THEN NULL ELSE ISNULL(@SecondaryType, NULL) END,
                CASE WHEN @Submarket_Clear = 1 THEN NULL ELSE ISNULL(@Submarket, NULL) END,
                CASE WHEN @City_Clear = 1 THEN NULL ELSE ISNULL(@City, NULL) END,
                CASE WHEN @PropertyName_Clear = 1 THEN NULL ELSE ISNULL(@PropertyName, NULL) END,
                CASE WHEN @PropertyAddress_Clear = 1 THEN NULL ELSE ISNULL(@PropertyAddress, NULL) END,
                CASE WHEN @StarRating_Clear = 1 THEN NULL ELSE ISNULL(@StarRating, NULL) END,
                CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, NULL) END,
                CASE WHEN @YearRenovated_Clear = 1 THEN NULL ELSE ISNULL(@YearRenovated, NULL) END,
                CASE WHEN @Units_Clear = 1 THEN NULL ELSE ISNULL(@Units, NULL) END,
                CASE WHEN @RBA_Clear = 1 THEN NULL ELSE ISNULL(@RBA, NULL) END,
                CASE WHEN @Rooms_Clear = 1 THEN NULL ELSE ISNULL(@Rooms, NULL) END,
                CASE WHEN @Beds_Clear = 1 THEN NULL ELSE ISNULL(@Beds, NULL) END,
                CASE WHEN @AvgEffectiveRentPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AvgEffectiveRentPerUnit, NULL) END,
                CASE WHEN @AvgAskingRentPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AvgAskingRentPerUnit, NULL) END,
                CASE WHEN @AvgEffectiveRentPerSF_Clear = 1 THEN NULL ELSE ISNULL(@AvgEffectiveRentPerSF, NULL) END,
                CASE WHEN @AvgAskingRentPerSF_Clear = 1 THEN NULL ELSE ISNULL(@AvgAskingRentPerSF, NULL) END,
                CASE WHEN @ConcessionsPct_Clear = 1 THEN NULL ELSE ISNULL(@ConcessionsPct, NULL) END,
                CASE WHEN @VacancyPct_Clear = 1 THEN NULL ELSE ISNULL(@VacancyPct, NULL) END,
                CASE WHEN @PercentLeased_Clear = 1 THEN NULL ELSE ISNULL(@PercentLeased, NULL) END,
                CASE WHEN @RentPerSFYrLow_Clear = 1 THEN NULL ELSE ISNULL(@RentPerSFYrLow, NULL) END,
                CASE WHEN @RentPerSFYrHigh_Clear = 1 THEN NULL ELSE ISNULL(@RentPerSFYrHigh, NULL) END,
                CASE WHEN @AverageWeightedRent_Clear = 1 THEN NULL ELSE ISNULL(@AverageWeightedRent, NULL) END,
                CASE WHEN @CapRate_Clear = 1 THEN NULL ELSE ISNULL(@CapRate, NULL) END,
                CASE WHEN @TaxesTotal_Clear = 1 THEN NULL ELSE ISNULL(@TaxesTotal, NULL) END,
                CASE WHEN @LastSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@LastSalePrice, NULL) END,
                CASE WHEN @LastSaleDate_Clear = 1 THEN NULL ELSE ISNULL(@LastSaleDate, NULL) END,
                CASE WHEN @SourceFile_Clear = 1 THEN NULL ELSE ISNULL(@SourceFile, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[CoStarIncomeInput]
            (
                [CoStarPropertyID],
                [ParcelID],
                [ParcelNumberMin],
                [ParcelNumberMax],
                [MultiParcel],
                [PropertyTypeGroup],
                [CoStarPropertyType],
                [SecondaryType],
                [Submarket],
                [City],
                [PropertyName],
                [PropertyAddress],
                [StarRating],
                [YearBuilt],
                [YearRenovated],
                [Units],
                [RBA],
                [Rooms],
                [Beds],
                [AvgEffectiveRentPerUnit],
                [AvgAskingRentPerUnit],
                [AvgEffectiveRentPerSF],
                [AvgAskingRentPerSF],
                [ConcessionsPct],
                [VacancyPct],
                [PercentLeased],
                [RentPerSFYrLow],
                [RentPerSFYrHigh],
                [AverageWeightedRent],
                [CapRate],
                [TaxesTotal],
                [LastSalePrice],
                [LastSaleDate],
                [SourceFile]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @CoStarPropertyID,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @ParcelNumberMin_Clear = 1 THEN NULL ELSE ISNULL(@ParcelNumberMin, NULL) END,
                CASE WHEN @ParcelNumberMax_Clear = 1 THEN NULL ELSE ISNULL(@ParcelNumberMax, NULL) END,
                ISNULL(@MultiParcel, 0),
                CASE WHEN @PropertyTypeGroup_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeGroup, NULL) END,
                CASE WHEN @CoStarPropertyType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyType, NULL) END,
                CASE WHEN @SecondaryType_Clear = 1 THEN NULL ELSE ISNULL(@SecondaryType, NULL) END,
                CASE WHEN @Submarket_Clear = 1 THEN NULL ELSE ISNULL(@Submarket, NULL) END,
                CASE WHEN @City_Clear = 1 THEN NULL ELSE ISNULL(@City, NULL) END,
                CASE WHEN @PropertyName_Clear = 1 THEN NULL ELSE ISNULL(@PropertyName, NULL) END,
                CASE WHEN @PropertyAddress_Clear = 1 THEN NULL ELSE ISNULL(@PropertyAddress, NULL) END,
                CASE WHEN @StarRating_Clear = 1 THEN NULL ELSE ISNULL(@StarRating, NULL) END,
                CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, NULL) END,
                CASE WHEN @YearRenovated_Clear = 1 THEN NULL ELSE ISNULL(@YearRenovated, NULL) END,
                CASE WHEN @Units_Clear = 1 THEN NULL ELSE ISNULL(@Units, NULL) END,
                CASE WHEN @RBA_Clear = 1 THEN NULL ELSE ISNULL(@RBA, NULL) END,
                CASE WHEN @Rooms_Clear = 1 THEN NULL ELSE ISNULL(@Rooms, NULL) END,
                CASE WHEN @Beds_Clear = 1 THEN NULL ELSE ISNULL(@Beds, NULL) END,
                CASE WHEN @AvgEffectiveRentPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AvgEffectiveRentPerUnit, NULL) END,
                CASE WHEN @AvgAskingRentPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AvgAskingRentPerUnit, NULL) END,
                CASE WHEN @AvgEffectiveRentPerSF_Clear = 1 THEN NULL ELSE ISNULL(@AvgEffectiveRentPerSF, NULL) END,
                CASE WHEN @AvgAskingRentPerSF_Clear = 1 THEN NULL ELSE ISNULL(@AvgAskingRentPerSF, NULL) END,
                CASE WHEN @ConcessionsPct_Clear = 1 THEN NULL ELSE ISNULL(@ConcessionsPct, NULL) END,
                CASE WHEN @VacancyPct_Clear = 1 THEN NULL ELSE ISNULL(@VacancyPct, NULL) END,
                CASE WHEN @PercentLeased_Clear = 1 THEN NULL ELSE ISNULL(@PercentLeased, NULL) END,
                CASE WHEN @RentPerSFYrLow_Clear = 1 THEN NULL ELSE ISNULL(@RentPerSFYrLow, NULL) END,
                CASE WHEN @RentPerSFYrHigh_Clear = 1 THEN NULL ELSE ISNULL(@RentPerSFYrHigh, NULL) END,
                CASE WHEN @AverageWeightedRent_Clear = 1 THEN NULL ELSE ISNULL(@AverageWeightedRent, NULL) END,
                CASE WHEN @CapRate_Clear = 1 THEN NULL ELSE ISNULL(@CapRate, NULL) END,
                CASE WHEN @TaxesTotal_Clear = 1 THEN NULL ELSE ISNULL(@TaxesTotal, NULL) END,
                CASE WHEN @LastSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@LastSalePrice, NULL) END,
                CASE WHEN @LastSaleDate_Clear = 1 THEN NULL ELSE ISNULL(@LastSaleDate, NULL) END,
                CASE WHEN @SourceFile_Clear = 1 THEN NULL ELSE ISNULL(@SourceFile, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwCoStarIncomeInputs] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateCoStarIncomeInput] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Co Star Income Inputs */

GRANT EXECUTE ON [indiana_tax].[spCreateCoStarIncomeInput] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Co Star Income Inputs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Income Inputs
-- Item: spUpdateCoStarIncomeInput
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR CoStarIncomeInput
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateCoStarIncomeInput]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateCoStarIncomeInput];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateCoStarIncomeInput]
    @ID uniqueidentifier,
    @CoStarPropertyID bigint = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @ParcelNumberMin_Clear bit = 0,
    @ParcelNumberMin nvarchar(30) = NULL,
    @ParcelNumberMax_Clear bit = 0,
    @ParcelNumberMax nvarchar(30) = NULL,
    @MultiParcel bit = NULL,
    @PropertyTypeGroup_Clear bit = 0,
    @PropertyTypeGroup nvarchar(20) = NULL,
    @CoStarPropertyType_Clear bit = 0,
    @CoStarPropertyType nvarchar(60) = NULL,
    @SecondaryType_Clear bit = 0,
    @SecondaryType nvarchar(80) = NULL,
    @Submarket_Clear bit = 0,
    @Submarket nvarchar(80) = NULL,
    @City_Clear bit = 0,
    @City nvarchar(80) = NULL,
    @PropertyName_Clear bit = 0,
    @PropertyName nvarchar(200) = NULL,
    @PropertyAddress_Clear bit = 0,
    @PropertyAddress nvarchar(200) = NULL,
    @StarRating_Clear bit = 0,
    @StarRating decimal(2, 1) = NULL,
    @YearBuilt_Clear bit = 0,
    @YearBuilt smallint = NULL,
    @YearRenovated_Clear bit = 0,
    @YearRenovated smallint = NULL,
    @Units_Clear bit = 0,
    @Units int = NULL,
    @RBA_Clear bit = 0,
    @RBA int = NULL,
    @Rooms_Clear bit = 0,
    @Rooms int = NULL,
    @Beds_Clear bit = 0,
    @Beds int = NULL,
    @AvgEffectiveRentPerUnit_Clear bit = 0,
    @AvgEffectiveRentPerUnit decimal(10, 2) = NULL,
    @AvgAskingRentPerUnit_Clear bit = 0,
    @AvgAskingRentPerUnit decimal(10, 2) = NULL,
    @AvgEffectiveRentPerSF_Clear bit = 0,
    @AvgEffectiveRentPerSF decimal(8, 2) = NULL,
    @AvgAskingRentPerSF_Clear bit = 0,
    @AvgAskingRentPerSF decimal(8, 2) = NULL,
    @ConcessionsPct_Clear bit = 0,
    @ConcessionsPct decimal(6, 3) = NULL,
    @VacancyPct_Clear bit = 0,
    @VacancyPct decimal(6, 3) = NULL,
    @PercentLeased_Clear bit = 0,
    @PercentLeased decimal(6, 3) = NULL,
    @RentPerSFYrLow_Clear bit = 0,
    @RentPerSFYrLow decimal(8, 2) = NULL,
    @RentPerSFYrHigh_Clear bit = 0,
    @RentPerSFYrHigh decimal(8, 2) = NULL,
    @AverageWeightedRent_Clear bit = 0,
    @AverageWeightedRent decimal(8, 2) = NULL,
    @CapRate_Clear bit = 0,
    @CapRate decimal(6, 4) = NULL,
    @TaxesTotal_Clear bit = 0,
    @TaxesTotal decimal(14, 2) = NULL,
    @LastSalePrice_Clear bit = 0,
    @LastSalePrice decimal(14, 2) = NULL,
    @LastSaleDate_Clear bit = 0,
    @LastSaleDate date = NULL,
    @SourceFile_Clear bit = 0,
    @SourceFile nvarchar(120) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CoStarIncomeInput]
    SET
        [CoStarPropertyID] = ISNULL(@CoStarPropertyID, [CoStarPropertyID]),
        [ParcelID] = CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, [ParcelID]) END,
        [ParcelNumberMin] = CASE WHEN @ParcelNumberMin_Clear = 1 THEN NULL ELSE ISNULL(@ParcelNumberMin, [ParcelNumberMin]) END,
        [ParcelNumberMax] = CASE WHEN @ParcelNumberMax_Clear = 1 THEN NULL ELSE ISNULL(@ParcelNumberMax, [ParcelNumberMax]) END,
        [MultiParcel] = ISNULL(@MultiParcel, [MultiParcel]),
        [PropertyTypeGroup] = CASE WHEN @PropertyTypeGroup_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeGroup, [PropertyTypeGroup]) END,
        [CoStarPropertyType] = CASE WHEN @CoStarPropertyType_Clear = 1 THEN NULL ELSE ISNULL(@CoStarPropertyType, [CoStarPropertyType]) END,
        [SecondaryType] = CASE WHEN @SecondaryType_Clear = 1 THEN NULL ELSE ISNULL(@SecondaryType, [SecondaryType]) END,
        [Submarket] = CASE WHEN @Submarket_Clear = 1 THEN NULL ELSE ISNULL(@Submarket, [Submarket]) END,
        [City] = CASE WHEN @City_Clear = 1 THEN NULL ELSE ISNULL(@City, [City]) END,
        [PropertyName] = CASE WHEN @PropertyName_Clear = 1 THEN NULL ELSE ISNULL(@PropertyName, [PropertyName]) END,
        [PropertyAddress] = CASE WHEN @PropertyAddress_Clear = 1 THEN NULL ELSE ISNULL(@PropertyAddress, [PropertyAddress]) END,
        [StarRating] = CASE WHEN @StarRating_Clear = 1 THEN NULL ELSE ISNULL(@StarRating, [StarRating]) END,
        [YearBuilt] = CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, [YearBuilt]) END,
        [YearRenovated] = CASE WHEN @YearRenovated_Clear = 1 THEN NULL ELSE ISNULL(@YearRenovated, [YearRenovated]) END,
        [Units] = CASE WHEN @Units_Clear = 1 THEN NULL ELSE ISNULL(@Units, [Units]) END,
        [RBA] = CASE WHEN @RBA_Clear = 1 THEN NULL ELSE ISNULL(@RBA, [RBA]) END,
        [Rooms] = CASE WHEN @Rooms_Clear = 1 THEN NULL ELSE ISNULL(@Rooms, [Rooms]) END,
        [Beds] = CASE WHEN @Beds_Clear = 1 THEN NULL ELSE ISNULL(@Beds, [Beds]) END,
        [AvgEffectiveRentPerUnit] = CASE WHEN @AvgEffectiveRentPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AvgEffectiveRentPerUnit, [AvgEffectiveRentPerUnit]) END,
        [AvgAskingRentPerUnit] = CASE WHEN @AvgAskingRentPerUnit_Clear = 1 THEN NULL ELSE ISNULL(@AvgAskingRentPerUnit, [AvgAskingRentPerUnit]) END,
        [AvgEffectiveRentPerSF] = CASE WHEN @AvgEffectiveRentPerSF_Clear = 1 THEN NULL ELSE ISNULL(@AvgEffectiveRentPerSF, [AvgEffectiveRentPerSF]) END,
        [AvgAskingRentPerSF] = CASE WHEN @AvgAskingRentPerSF_Clear = 1 THEN NULL ELSE ISNULL(@AvgAskingRentPerSF, [AvgAskingRentPerSF]) END,
        [ConcessionsPct] = CASE WHEN @ConcessionsPct_Clear = 1 THEN NULL ELSE ISNULL(@ConcessionsPct, [ConcessionsPct]) END,
        [VacancyPct] = CASE WHEN @VacancyPct_Clear = 1 THEN NULL ELSE ISNULL(@VacancyPct, [VacancyPct]) END,
        [PercentLeased] = CASE WHEN @PercentLeased_Clear = 1 THEN NULL ELSE ISNULL(@PercentLeased, [PercentLeased]) END,
        [RentPerSFYrLow] = CASE WHEN @RentPerSFYrLow_Clear = 1 THEN NULL ELSE ISNULL(@RentPerSFYrLow, [RentPerSFYrLow]) END,
        [RentPerSFYrHigh] = CASE WHEN @RentPerSFYrHigh_Clear = 1 THEN NULL ELSE ISNULL(@RentPerSFYrHigh, [RentPerSFYrHigh]) END,
        [AverageWeightedRent] = CASE WHEN @AverageWeightedRent_Clear = 1 THEN NULL ELSE ISNULL(@AverageWeightedRent, [AverageWeightedRent]) END,
        [CapRate] = CASE WHEN @CapRate_Clear = 1 THEN NULL ELSE ISNULL(@CapRate, [CapRate]) END,
        [TaxesTotal] = CASE WHEN @TaxesTotal_Clear = 1 THEN NULL ELSE ISNULL(@TaxesTotal, [TaxesTotal]) END,
        [LastSalePrice] = CASE WHEN @LastSalePrice_Clear = 1 THEN NULL ELSE ISNULL(@LastSalePrice, [LastSalePrice]) END,
        [LastSaleDate] = CASE WHEN @LastSaleDate_Clear = 1 THEN NULL ELSE ISNULL(@LastSaleDate, [LastSaleDate]) END,
        [SourceFile] = CASE WHEN @SourceFile_Clear = 1 THEN NULL ELSE ISNULL(@SourceFile, [SourceFile]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwCoStarIncomeInputs] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwCoStarIncomeInputs]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateCoStarIncomeInput] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the CoStarIncomeInput table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateCoStarIncomeInput]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateCoStarIncomeInput];
GO
CREATE TRIGGER [indiana_tax].trgUpdateCoStarIncomeInput
ON [indiana_tax].[CoStarIncomeInput]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[CoStarIncomeInput]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[CoStarIncomeInput] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Co Star Income Inputs */

GRANT EXECUTE ON [indiana_tax].[spUpdateCoStarIncomeInput] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Co Star Income Inputs */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Co Star Income Inputs
-- Item: spDeleteCoStarIncomeInput
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR CoStarIncomeInput
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteCoStarIncomeInput]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteCoStarIncomeInput];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteCoStarIncomeInput]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[CoStarIncomeInput]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteCoStarIncomeInput] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Co Star Income Inputs */

GRANT EXECUTE ON [indiana_tax].[spDeleteCoStarIncomeInput] TO [cdp_Developer], [cdp_Integration];

/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a4ca9d25-9d00-425e-9c3d-755058b81ad4' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = '${flyway:defaultSchema}_Latitude')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a4ca9d25-9d00-425e-9c3d-755058b81ad4',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100077,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '46020d2f-3282-4d57-84e8-71d7025f1beb' OR (EntityID = 'D84B19B0-05CC-454F-812E-10B49ACCF8C2' AND Name = '${flyway:defaultSchema}_Longitude')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '46020d2f-3282-4d57-84e8-71d7025f1beb',
            'D84B19B0-05CC-454F-812E-10B49ACCF8C2', -- Entity: Co Star Income Inputs
            100078,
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
UPDATE [${flyway:defaultSchema}].[EntityField] SET [ExtendedType] = 'GeoLatitude' WHERE [Name] = '${flyway:defaultSchema}_Latitude' AND [ExtendedType] IS NULL AND [EntityID] IN ('D84B19B0-05CC-454F-812E-10B49ACCF8C2');

/* Set ExtendedType=GeoLongitude on virtual geo fields */
UPDATE [${flyway:defaultSchema}].[EntityField] SET [ExtendedType] = 'GeoLongitude' WHERE [Name] = '${flyway:defaultSchema}_Longitude' AND [ExtendedType] IS NULL AND [EntityID] IN ('D84B19B0-05CC-454F-812E-10B49ACCF8C2');

