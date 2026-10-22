/* SQL text to insert 5 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e6c2991c-da7e-4c85-b524-c3821b9116d8' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'Latitude')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e6c2991c-da7e-4c85-b524-c3821b9116d8',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100025,
            'Latitude',
            'Latitude',
            'Parcel centroid latitude (WGS84), from the IndianaMap parcel boundaries Feature Service.',
            'float',
            8,
            53,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2e7638c4-530c-45d1-adeb-558987374d6c' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'Longitude')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2e7638c4-530c-45d1-adeb-558987374d6c',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100026,
            'Longitude',
            'Longitude',
            'Parcel centroid longitude (WGS84), from the IndianaMap parcel boundaries Feature Service.',
            'float',
            8,
            53,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'ba530f9c-8b85-4ef3-98c3-f6c87f238250' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'CountyFIPS')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'ba530f9c-8b85-4ef3-98c3-f6c87f238250',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100027,
            'CountyFIPS',
            'County FIPS',
            'County FIPS code, from the IndianaMap Feature Service''s county_fips field — a verifiable county identifier, distinct from CountyNumber (the DLGF/GIO statewide numbering used elsewhere in this schema).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '550b787d-3f81-4f20-98b8-93bdbe245124' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'BoundaryGeoJSON')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '550b787d-3f81-4f20-98b8-93bdbe245124',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100028,
            'BoundaryGeoJSON',
            'Boundary Geo JSON',
            'Parcel boundary polygon as GeoJSON geometry (WGS84), from the IndianaMap Feature Service. NULL until fetched; not every parcel in our set necessarily resolves (a parcel here may not exist in that dataset, or vice versa).',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5e3c5706-ab01-472d-bbe1-1f13877c768c' OR (EntityID = 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB' AND Name = 'GeometryRetrievedAt')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5e3c5706-ab01-472d-bbe1-1f13877c768c',
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', -- Entity: Parcels
            100029,
            'GeometryRetrievedAt',
            'Geometry Retrieved At',
            'When the geometry/location fields on this row were last fetched from the source Feature Service.',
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

/* Index for Foreign Keys for Parcel */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcels
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------;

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
    @CharacteristicsSourceYear smallint = NULL,
    @Latitude_Clear bit = 0,
    @Latitude float(53) = NULL,
    @Longitude_Clear bit = 0,
    @Longitude float(53) = NULL,
    @CountyFIPS_Clear bit = 0,
    @CountyFIPS nvarchar(10) = NULL,
    @BoundaryGeoJSON_Clear bit = 0,
    @BoundaryGeoJSON nvarchar(MAX) = NULL,
    @GeometryRetrievedAt_Clear bit = 0,
    @GeometryRetrievedAt datetimeoffset = NULL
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
                [CharacteristicsSourceYear],
                [Latitude],
                [Longitude],
                [CountyFIPS],
                [BoundaryGeoJSON],
                [GeometryRetrievedAt]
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
                CASE WHEN @CharacteristicsSourceYear_Clear = 1 THEN NULL ELSE ISNULL(@CharacteristicsSourceYear, NULL) END,
                CASE WHEN @Latitude_Clear = 1 THEN NULL ELSE ISNULL(@Latitude, NULL) END,
                CASE WHEN @Longitude_Clear = 1 THEN NULL ELSE ISNULL(@Longitude, NULL) END,
                CASE WHEN @CountyFIPS_Clear = 1 THEN NULL ELSE ISNULL(@CountyFIPS, NULL) END,
                CASE WHEN @BoundaryGeoJSON_Clear = 1 THEN NULL ELSE ISNULL(@BoundaryGeoJSON, NULL) END,
                CASE WHEN @GeometryRetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@GeometryRetrievedAt, NULL) END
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
                [CharacteristicsSourceYear],
                [Latitude],
                [Longitude],
                [CountyFIPS],
                [BoundaryGeoJSON],
                [GeometryRetrievedAt]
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
                CASE WHEN @CharacteristicsSourceYear_Clear = 1 THEN NULL ELSE ISNULL(@CharacteristicsSourceYear, NULL) END,
                CASE WHEN @Latitude_Clear = 1 THEN NULL ELSE ISNULL(@Latitude, NULL) END,
                CASE WHEN @Longitude_Clear = 1 THEN NULL ELSE ISNULL(@Longitude, NULL) END,
                CASE WHEN @CountyFIPS_Clear = 1 THEN NULL ELSE ISNULL(@CountyFIPS, NULL) END,
                CASE WHEN @BoundaryGeoJSON_Clear = 1 THEN NULL ELSE ISNULL(@BoundaryGeoJSON, NULL) END,
                CASE WHEN @GeometryRetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@GeometryRetrievedAt, NULL) END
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
    @CharacteristicsSourceYear smallint = NULL,
    @Latitude_Clear bit = 0,
    @Latitude float(53) = NULL,
    @Longitude_Clear bit = 0,
    @Longitude float(53) = NULL,
    @CountyFIPS_Clear bit = 0,
    @CountyFIPS nvarchar(10) = NULL,
    @BoundaryGeoJSON_Clear bit = 0,
    @BoundaryGeoJSON nvarchar(MAX) = NULL,
    @GeometryRetrievedAt_Clear bit = 0,
    @GeometryRetrievedAt datetimeoffset = NULL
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
        [CharacteristicsSourceYear] = CASE WHEN @CharacteristicsSourceYear_Clear = 1 THEN NULL ELSE ISNULL(@CharacteristicsSourceYear, [CharacteristicsSourceYear]) END,
        [Latitude] = CASE WHEN @Latitude_Clear = 1 THEN NULL ELSE ISNULL(@Latitude, [Latitude]) END,
        [Longitude] = CASE WHEN @Longitude_Clear = 1 THEN NULL ELSE ISNULL(@Longitude, [Longitude]) END,
        [CountyFIPS] = CASE WHEN @CountyFIPS_Clear = 1 THEN NULL ELSE ISNULL(@CountyFIPS, [CountyFIPS]) END,
        [BoundaryGeoJSON] = CASE WHEN @BoundaryGeoJSON_Clear = 1 THEN NULL ELSE ISNULL(@BoundaryGeoJSON, [BoundaryGeoJSON]) END,
        [GeometryRetrievedAt] = CASE WHEN @GeometryRetrievedAt_Clear = 1 THEN NULL ELSE ISNULL(@GeometryRetrievedAt, [GeometryRetrievedAt]) END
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

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = 'EDE3A273-918B-4A31-BDB9-0214272B08FF'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'EDE3A273-918B-4A31-BDB9-0214272B08FF'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'CA21A8D5-0FFB-4DC9-BF24-71E487823490'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '0BE1721B-62F6-49BE-9D8D-24A57666CF7B'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '5308ADFF-4229-4C87-8BCA-4A1A33B39836'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '0039B5C3-66E9-4037-B3E2-42BB8FCB7C75'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'EDE3A273-918B-4A31-BDB9-0214272B08FF'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'F8AE5D68-34CB-4F3B-8735-1E6B094DE61D'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'CA21A8D5-0FFB-4DC9-BF24-71E487823490'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '0BE1721B-62F6-49BE-9D8D-24A57666CF7B'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'EDE3A273-918B-4A31-BDB9-0214272B08FF'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '0BE1721B-62F6-49BE-9D8D-24A57666CF7B'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'F8AE5D68-34CB-4F3B-8735-1E6B094DE61D'
               AND AutoUpdateUserSearchPredicate = 1;

