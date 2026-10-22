/* SQL generated to create new entity Property Class Maps */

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
         '1e7cb1b8-650f-4477-9b64-26a25e0eaec7',
         'Property Class Maps',
         NULL,
         'Maps an Indiana DLGF real-property class code (3 digits) to a coarse PropertyTypeGroup for comp grouping. The single source of truth for classification; consumed by the ParcelPhysicalProfile view and the SaleTransaction / ValuationAnalysis loaders. DLGF-only -- CoStar type is a separate, CoStar-labelled datapoint and never merged here. Design: Indiana_Tax_Expert/docs/proposals/property-type-classification.md.',
         NULL,
         'PropertyClassMap',
         'vwPropertyClassMaps',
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

/* SQL generated to add new entity Property Class Maps to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '1e7cb1b8-650f-4477-9b64-26a25e0eaec7', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Property Class Maps for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('1e7cb1b8-650f-4477-9b64-26a25e0eaec7', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Property Class Maps for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('1e7cb1b8-650f-4477-9b64-26a25e0eaec7', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Property Class Maps for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('1e7cb1b8-650f-4477-9b64-26a25e0eaec7', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to drop default existing default constraints in entity indiana_tax.PropertyClassMap */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'PropertyClassMap'
AND c.name = '__mj_CreatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[PropertyClassMap] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_CreatedAt in entity indiana_tax.PropertyClassMap */
ALTER TABLE [indiana_tax].[PropertyClassMap] ADD CONSTRAINT [DF_indiana_tax_PropertyClassMap___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];

/* SQL text to drop default existing default constraints in entity indiana_tax.PropertyClassMap */
DECLARE @constraintName NVARCHAR(255);

SELECT @constraintName = d.name
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
JOIN sys.default_constraints d ON c.default_object_id = d.object_id
WHERE s.name = 'indiana_tax'
AND t.name = 'PropertyClassMap'
AND c.name = '__mj_UpdatedAt';

IF @constraintName IS NOT NULL
BEGIN
    EXEC('ALTER TABLE [indiana_tax].[PropertyClassMap] DROP CONSTRAINT ' + @constraintName);
END;

/* SQL text to add default constraint for special date field __mj_UpdatedAt in entity indiana_tax.PropertyClassMap */
ALTER TABLE [indiana_tax].[PropertyClassMap] ADD CONSTRAINT [DF_indiana_tax_PropertyClassMap___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];

/* SQL text to insert 6 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2aeecd94-94df-4c77-a76f-fd3c2a0fc6cb' OR (EntityID = '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7' AND Name = 'Code')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2aeecd94-94df-4c77-a76f-fd3c2a0fc6cb',
            '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7', -- Entity: Property Class Maps
            100001,
            'Code',
            'Code',
            'The 3-digit DLGF real-property class code (e.g. "449").',
            'char',
            3,
            0,
            0,
            0,
            NULL,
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
            1,
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '791b9f6c-394f-4b4a-9ebb-cc2940a6a475' OR (EntityID = '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7' AND Name = 'Label')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '791b9f6c-394f-4b4a-9ebb-cc2940a6a475',
            '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7', -- Entity: Property Class Maps
            100002,
            'Label',
            'Label',
            'The DLGF label for the code (from Marion''s PropertySubClassDescription).',
            'nvarchar',
            240,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ed3b6738-a2f9-45ff-bcd8-7e38fa8f3087' OR (EntityID = '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7' AND Name = 'TypeGroup')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ed3b6738-a2f9-45ff-bcd8-7e38fa8f3087',
            '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7', -- Entity: Property Class Maps
            100003,
            'TypeGroup',
            'Type Group',
            'Coarse group: Retail / Office / Industrial / Multifamily / Hospitality / Land / Special / Parking / Other.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ac64e549-dd64-4e68-893f-379fed7b5265' OR (EntityID = '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7' AND Name = 'Notes')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ac64e549-dd64-4e68-893f-379fed7b5265',
            '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7', -- Entity: Property Class Maps
            100004,
            'Notes',
            'Notes',
            'Rationale / borderline-call note for this mapping.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3b6a09fd-88d6-4446-ba3d-be08ebc99ab6' OR (EntityID = '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7' AND Name = '__mj_CreatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3b6a09fd-88d6-4446-ba3d-be08ebc99ab6',
            '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7', -- Entity: Property Class Maps
            100005,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cfa88732-3789-4cd5-baf4-68063beefac7' OR (EntityID = '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7' AND Name = '__mj_UpdatedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'cfa88732-3789-4cd5-baf4-68063beefac7',
            '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7', -- Entity: Property Class Maps
            100006,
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

/* SQL text to insert entity field value with ID bbaa6c07-4f2e-410e-9d88-55a83563ad8f */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('bbaa6c07-4f2e-410e-9d88-55a83563ad8f', 'ED3B6738-A2F9-45FF-BCD8-7E38FA8F3087', 1, 'Hospitality', 'Hospitality', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID ddd0cef2-a90d-4ecb-97c0-7190c621cf42 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('ddd0cef2-a90d-4ecb-97c0-7190c621cf42', 'ED3B6738-A2F9-45FF-BCD8-7E38FA8F3087', 2, 'Industrial', 'Industrial', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID c5a7ef43-924e-4276-a6ec-72a82ed6a314 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('c5a7ef43-924e-4276-a6ec-72a82ed6a314', 'ED3B6738-A2F9-45FF-BCD8-7E38FA8F3087', 3, 'Land', 'Land', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID f6733761-4ffc-460d-b9d9-619951e9fa9a */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('f6733761-4ffc-460d-b9d9-619951e9fa9a', 'ED3B6738-A2F9-45FF-BCD8-7E38FA8F3087', 4, 'Multifamily', 'Multifamily', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 87f2df02-bba6-4862-b4a3-6b6bb437adeb */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('87f2df02-bba6-4862-b4a3-6b6bb437adeb', 'ED3B6738-A2F9-45FF-BCD8-7E38FA8F3087', 5, 'Office', 'Office', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID f1f23f4a-8f9d-4004-934d-e5a1132bbc27 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('f1f23f4a-8f9d-4004-934d-e5a1132bbc27', 'ED3B6738-A2F9-45FF-BCD8-7E38FA8F3087', 6, 'Other', 'Other', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID b0d3a581-0c53-4820-9cea-d74e47c0d9d0 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('b0d3a581-0c53-4820-9cea-d74e47c0d9d0', 'ED3B6738-A2F9-45FF-BCD8-7E38FA8F3087', 7, 'Parking', 'Parking', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID e4ec8f09-a816-49d6-affb-f46804db7ed4 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('e4ec8f09-a816-49d6-affb-f46804db7ed4', 'ED3B6738-A2F9-45FF-BCD8-7E38FA8F3087', 8, 'Retail', 'Retail', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 8229fe23-f967-41d6-b4a9-ffdb1b443a86 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('8229fe23-f967-41d6-b4a9-ffdb1b443a86', 'ED3B6738-A2F9-45FF-BCD8-7E38FA8F3087', 9, 'Special', 'Special', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID ED3B6738-A2F9-45FF-BCD8-7E38FA8F3087 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='ED3B6738-A2F9-45FF-BCD8-7E38FA8F3087';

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
    @Notes nvarchar(400) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    INSERT INTO
    [indiana_tax].[PropertyClassMap]
        (
            [Label],
                [TypeGroup],
                [Notes],
                [Code]
        )
    VALUES
        (
            @Label,
                @TypeGroup,
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END,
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
    @Notes nvarchar(400) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[PropertyClassMap]
    SET
        [Label] = ISNULL(@Label, [Label]),
        [TypeGroup] = ISNULL(@TypeGroup, [TypeGroup]),
        [Notes] = CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, [Notes]) END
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

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = '791B9F6C-394F-4B4A-9EBB-CC2940A6A475'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '2AEECD94-94DF-4C77-A76F-FD3C2A0FC6CB'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '791B9F6C-394F-4B4A-9EBB-CC2940A6A475'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'ED3B6738-A2F9-45FF-BCD8-7E38FA8F3087'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '791B9F6C-394F-4B4A-9EBB-CC2940A6A475'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '2AEECD94-94DF-4C77-A76F-FD3C2A0FC6CB'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '791B9F6C-394F-4B4A-9EBB-CC2940A6A475'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 6 fields */

-- UPDATE Entity Field Category Info Property Class Maps.Code 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Classification',
   GeneratedFormSection = 'Category',
   DisplayName = 'DLGF Code',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = '2AEECD94-94DF-4C77-A76F-FD3C2A0FC6CB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Property Class Maps.Label 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Classification',
   GeneratedFormSection = 'Category',
   DisplayName = 'DLGF Label',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '791B9F6C-394F-4B4A-9EBB-CC2940A6A475' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Property Class Maps.TypeGroup 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Classification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Property Type Group',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'ED3B6738-A2F9-45FF-BCD8-7E38FA8F3087' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Property Class Maps.Notes 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Classification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Classification Notes',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'AC64E549-DD64-4E68-893F-379FED7B5265' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Property Class Maps.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3B6A09FD-88D6-4446-BA3D-BE08EBC99AB6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Property Class Maps.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CFA88732-3789-4CD5-BAF4-68063BEEFAC7' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-map */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-map', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('246a38fb-05c5-49f7-9242-9ed0b31233b2', '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7', 'FieldCategoryInfo', '{"Property Classification":{"icon":"fa fa-map","description":"DLGF property class code mapping to coarse property type groups for comp analysis"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('af992407-fa70-4741-aef1-49b184a21a0d', '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7', 'FieldCategoryIcons', '{"Property Classification":"fa fa-map","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=false for NEW entity (category: reference, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 0, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '1E7CB1B8-650F-4477-9B64-26A25E0EAEC7';

