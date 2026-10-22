/* SQL text to insert 7 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'fad5dfed-4d7b-4729-bc4f-d744521760ee' OR (EntityID = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485' AND Name = 'BuildingSqFtExParking')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'fad5dfed-4d7b-4729-bc4f-d744521760ee',
            'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485', -- Entity: Sale Transactions
            100077,
            'BuildingSqFtExParking',
            'Building Sq Ft Ex Parking',
            'Building square footage with structured parking removed -- the comp-side parallel of ParcelPhysicalProfile.BuildingSqFtExParking, so comp $/SF is computed on the same basis as the subject. For a MarionPRC row on a parcel with a Parking / Pkg Garage / Com Garage improvement segment: BuildingSqFt minus that segment SqFt (NULL when the result is <= 0, i.e. a standalone garage). Otherwise equals BuildingSqFt (no parking; CoStar RBA is already rentable area). Use this, not BuildingSqFt, for $/SF comp math.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e6d8ea15-5796-45d1-a33a-b65826df5117' OR (EntityID = 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED' AND Name = 'Prospect')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e6d8ea15-5796-45d1-a33a-b65826df5117',
            'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED', -- Entity: Prospect Snapshots
            100029,
            'Prospect',
            'Prospect',
            NULL,
            'nvarchar',
            600,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6a1fbf35-7166-4db9-ace7-f972d2b92985' OR (EntityID = '28DA5B6F-80D5-4171-BE11-B68DDBE924F4' AND Name = 'Prospect')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6a1fbf35-7166-4db9-ace7-f972d2b92985',
            '28DA5B6F-80D5-4171-BE11-B68DDBE924F4', -- Entity: Prospect Tasks
            100023,
            'Prospect',
            'Prospect',
            NULL,
            'nvarchar',
            600,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '03b01caf-1648-4d0d-9455-85b268368f7c' OR (EntityID = '28DA5B6F-80D5-4171-BE11-B68DDBE924F4' AND Name = 'SourceActivity')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '03b01caf-1648-4d0d-9455-85b268368f7c',
            '28DA5B6F-80D5-4171-BE11-B68DDBE924F4', -- Entity: Prospect Tasks
            100024,
            'SourceActivity',
            'Source Activity',
            NULL,
            'nvarchar',
            80,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '22440975-fa78-4cbb-940e-13237fa92149' OR (EntityID = '76A256A4-35A2-4D45-B802-B94264C341C1' AND Name = 'Prospect')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '22440975-fa78-4cbb-940e-13237fa92149',
            '76A256A4-35A2-4D45-B802-B94264C341C1', -- Entity: Prospect Parcels
            100027,
            'Prospect',
            'Prospect',
            NULL,
            'nvarchar',
            600,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c7117a5f-46ee-4aeb-a036-1ca1c158587f' OR (EntityID = '9C122992-5E7D-41F5-B859-F1A51B964246' AND Name = 'Prospect')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c7117a5f-46ee-4aeb-a036-1ca1c158587f',
            '9C122992-5E7D-41F5-B859-F1A51B964246', -- Entity: Prospect Contacts
            100029,
            'Prospect',
            'Prospect',
            NULL,
            'nvarchar',
            600,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3f40cc11-ac3e-486d-8b41-c62d4675d212' OR (EntityID = 'A9935833-89A4-4732-8109-F5B4EC5CAF77' AND Name = 'Prospect')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3f40cc11-ac3e-486d-8b41-c62d4675d212',
            'A9935833-89A4-4732-8109-F5B4EC5CAF77', -- Entity: Prospect Activities
            100025,
            'Prospect',
            'Prospect',
            NULL,
            'nvarchar',
            600,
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
    indianataxProspect_ProspectID.[DisplayName] AS [Prospect],
    indianataxProspectContact_ContactID.[Name] AS [Contact]
FROM
    [indiana_tax].[ProspectActivity] AS p
INNER JOIN
    [indiana_tax].[Prospect] AS indianataxProspect_ProspectID
  ON
    [p].[ProspectID] = indianataxProspect_ProspectID.[ID]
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
    p.*,
    indianataxProspect_ProspectID.[DisplayName] AS [Prospect]
FROM
    [indiana_tax].[ProspectContact] AS p
INNER JOIN
    [indiana_tax].[Prospect] AS indianataxProspect_ProspectID
  ON
    [p].[ProspectID] = indianataxProspect_ProspectID.[ID]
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
    indianataxProspect_ProspectID.[DisplayName] AS [Prospect],
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel]
FROM
    [indiana_tax].[ProspectParcel] AS p
INNER JOIN
    [indiana_tax].[Prospect] AS indianataxProspect_ProspectID
  ON
    [p].[ProspectID] = indianataxProspect_ProspectID.[ID]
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
    p.*,
    indianataxProspect_ProspectID.[DisplayName] AS [Prospect]
FROM
    [indiana_tax].[ProspectSnapshot] AS p
INNER JOIN
    [indiana_tax].[Prospect] AS indianataxProspect_ProspectID
  ON
    [p].[ProspectID] = indianataxProspect_ProspectID.[ID]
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
    p.*,
    indianataxProspect_ProspectID.[DisplayName] AS [Prospect],
    indianataxProspectActivity_SourceActivityID.[ActivityType] AS [SourceActivity]
FROM
    [indiana_tax].[ProspectTask] AS p
INNER JOIN
    [indiana_tax].[Prospect] AS indianataxProspect_ProspectID
  ON
    [p].[ProspectID] = indianataxProspect_ProspectID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[ProspectActivity] AS indianataxProspectActivity_SourceActivityID
  ON
    [p].[SourceActivityID] = indianataxProspectActivity_SourceActivityID.[ID]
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

/* Index for Foreign Keys for SaleTransaction */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Sale Transactions
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key SourceDocumentID in table SaleTransaction
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_SaleTransaction_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[SaleTransaction]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_SaleTransaction_SourceDocumentID ON [indiana_tax].[SaleTransaction] ([SourceDocumentID]);

-- Index for foreign key ParcelID in table SaleTransaction
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_SaleTransaction_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[SaleTransaction]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_SaleTransaction_ParcelID ON [indiana_tax].[SaleTransaction] ([ParcelID]);

/* Base View SQL for Sale Transactions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Sale Transactions
-- Item: vwSaleTransactions
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Sale Transactions
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  SaleTransaction
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwSaleTransactions]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwSaleTransactions];
GO

CREATE VIEW [indiana_tax].[vwSaleTransactions]
AS
SELECT
    s.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    ${flyway:defaultSchema}_rgc.[Latitude] AS [${flyway:defaultSchema}_Latitude],
    ${flyway:defaultSchema}_rgc.[Longitude] AS [${flyway:defaultSchema}_Longitude]
FROM
    [indiana_tax].[SaleTransaction] AS s
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [s].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [${flyway:defaultSchema}].[vwRecordGeoCodes] AS ${flyway:defaultSchema}_rgc
  ON
    ${flyway:defaultSchema}_rgc.[EntityID] = 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485'
    AND ${flyway:defaultSchema}_rgc.[RecordID] = CAST([s].[ID] AS NVARCHAR(450))
    AND ${flyway:defaultSchema}_rgc.[LocationType] = 'Primary'
GO
GRANT SELECT ON [indiana_tax].[vwSaleTransactions] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Sale Transactions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Sale Transactions
-- Item: Permissions for vwSaleTransactions
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwSaleTransactions] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Sale Transactions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Sale Transactions
-- Item: spCreateSaleTransaction
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR SaleTransaction
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateSaleTransaction]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateSaleTransaction];
GO

CREATE PROCEDURE [indiana_tax].[spCreateSaleTransaction]
    @ID uniqueidentifier = NULL,
    @Source nvarchar(20),
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @CountyNumber_Clear bit = 0,
    @CountyNumber smallint = NULL,
    @SitusAddress_Clear bit = 0,
    @SitusAddress nvarchar(200) = NULL,
    @City_Clear bit = 0,
    @City nvarchar(80) = NULL,
    @Submarket_Clear bit = 0,
    @Submarket nvarchar(80) = NULL,
    @PropertyClassCode_Clear bit = 0,
    @PropertyClassCode nvarchar(10) = NULL,
    @PropertyTypeGroup_Clear bit = 0,
    @PropertyTypeGroup nvarchar(30) = NULL,
    @SaleDate date,
    @SalePrice decimal(14, 2),
    @Grantor_Clear bit = 0,
    @Grantor nvarchar(200) = NULL,
    @Grantee_Clear bit = 0,
    @Grantee nvarchar(200) = NULL,
    @DeedOrSaleType_Clear bit = 0,
    @DeedOrSaleType nvarchar(30) = NULL,
    @CountyValidForTrending_Clear bit = 0,
    @CountyValidForTrending bit = NULL,
    @CountyValidityNote_Clear bit = 0,
    @CountyValidityNote nvarchar(200) = NULL,
    @IsArmsLength_Clear bit = 0,
    @IsArmsLength bit = NULL,
    @VerificationNote_Clear bit = 0,
    @VerificationNote nvarchar(400) = NULL,
    @BuildingSqFt_Clear bit = 0,
    @BuildingSqFt int = NULL,
    @UnitCount_Clear bit = 0,
    @UnitCount int = NULL,
    @Acres_Clear bit = 0,
    @Acres decimal(10, 4) = NULL,
    @YearBuilt_Clear bit = 0,
    @YearBuilt smallint = NULL,
    @ConditionGrade_Clear bit = 0,
    @ConditionGrade nvarchar(20) = NULL,
    @PricePerSqFt_Clear bit = 0,
    @PricePerSqFt decimal(12, 2) = NULL,
    @PricePerUnit_Clear bit = 0,
    @PricePerUnit decimal(14, 2) = NULL,
    @PricePerAcre_Clear bit = 0,
    @PricePerAcre decimal(14, 2) = NULL,
    @Notes_Clear bit = 0,
    @Notes nvarchar(MAX) = NULL,
    @TransactionKind nvarchar(20) = NULL,
    @AssessedValueAtSale_Clear bit = 0,
    @AssessedValueAtSale decimal(14, 2) = NULL,
    @AssessedYearAtSale_Clear bit = 0,
    @AssessedYearAtSale smallint = NULL,
    @SaleToAssessedRatio_Clear bit = 0,
    @SaleToAssessedRatio decimal(9, 4) = NULL,
    @CapRateAtSale_Clear bit = 0,
    @CapRateAtSale decimal(6, 4) = NULL,
    @ImpliedNOIAtSale_Clear bit = 0,
    @ImpliedNOIAtSale decimal(14, 2) = NULL,
    @BuildingSqFtExParking_Clear bit = 0,
    @BuildingSqFtExParking decimal(14, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[SaleTransaction]
            (
                [ID],
                [Source],
                [SourceDocumentID],
                [ParcelID],
                [CountyNumber],
                [SitusAddress],
                [City],
                [Submarket],
                [PropertyClassCode],
                [PropertyTypeGroup],
                [SaleDate],
                [SalePrice],
                [Grantor],
                [Grantee],
                [DeedOrSaleType],
                [CountyValidForTrending],
                [CountyValidityNote],
                [IsArmsLength],
                [VerificationNote],
                [BuildingSqFt],
                [UnitCount],
                [Acres],
                [YearBuilt],
                [ConditionGrade],
                [PricePerSqFt],
                [PricePerUnit],
                [PricePerAcre],
                [Notes],
                [TransactionKind],
                [AssessedValueAtSale],
                [AssessedYearAtSale],
                [SaleToAssessedRatio],
                [CapRateAtSale],
                [ImpliedNOIAtSale],
                [BuildingSqFtExParking]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @Source,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @CountyNumber_Clear = 1 THEN NULL ELSE ISNULL(@CountyNumber, NULL) END,
                CASE WHEN @SitusAddress_Clear = 1 THEN NULL ELSE ISNULL(@SitusAddress, NULL) END,
                CASE WHEN @City_Clear = 1 THEN NULL ELSE ISNULL(@City, NULL) END,
                CASE WHEN @Submarket_Clear = 1 THEN NULL ELSE ISNULL(@Submarket, NULL) END,
                CASE WHEN @PropertyClassCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClassCode, NULL) END,
                CASE WHEN @PropertyTypeGroup_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeGroup, NULL) END,
                @SaleDate,
                @SalePrice,
                CASE WHEN @Grantor_Clear = 1 THEN NULL ELSE ISNULL(@Grantor, NULL) END,
                CASE WHEN @Grantee_Clear = 1 THEN NULL ELSE ISNULL(@Grantee, NULL) END,
                CASE WHEN @DeedOrSaleType_Clear = 1 THEN NULL ELSE ISNULL(@DeedOrSaleType, NULL) END,
                CASE WHEN @CountyValidForTrending_Clear = 1 THEN NULL ELSE ISNULL(@CountyValidForTrending, NULL) END,
                CASE WHEN @CountyValidityNote_Clear = 1 THEN NULL ELSE ISNULL(@CountyValidityNote, NULL) END,
                CASE WHEN @IsArmsLength_Clear = 1 THEN NULL ELSE ISNULL(@IsArmsLength, NULL) END,
                CASE WHEN @VerificationNote_Clear = 1 THEN NULL ELSE ISNULL(@VerificationNote, NULL) END,
                CASE WHEN @BuildingSqFt_Clear = 1 THEN NULL ELSE ISNULL(@BuildingSqFt, NULL) END,
                CASE WHEN @UnitCount_Clear = 1 THEN NULL ELSE ISNULL(@UnitCount, NULL) END,
                CASE WHEN @Acres_Clear = 1 THEN NULL ELSE ISNULL(@Acres, NULL) END,
                CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, NULL) END,
                CASE WHEN @ConditionGrade_Clear = 1 THEN NULL ELSE ISNULL(@ConditionGrade, NULL) END,
                CASE WHEN @PricePerSqFt_Clear = 1 THEN NULL ELSE ISNULL(@PricePerSqFt, NULL) END,
                CASE WHEN @PricePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@PricePerUnit, NULL) END,
                CASE WHEN @PricePerAcre_Clear = 1 THEN NULL ELSE ISNULL(@PricePerAcre, NULL) END,
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END,
                ISNULL(@TransactionKind, 'ClosedSale'),
                CASE WHEN @AssessedValueAtSale_Clear = 1 THEN NULL ELSE ISNULL(@AssessedValueAtSale, NULL) END,
                CASE WHEN @AssessedYearAtSale_Clear = 1 THEN NULL ELSE ISNULL(@AssessedYearAtSale, NULL) END,
                CASE WHEN @SaleToAssessedRatio_Clear = 1 THEN NULL ELSE ISNULL(@SaleToAssessedRatio, NULL) END,
                CASE WHEN @CapRateAtSale_Clear = 1 THEN NULL ELSE ISNULL(@CapRateAtSale, NULL) END,
                CASE WHEN @ImpliedNOIAtSale_Clear = 1 THEN NULL ELSE ISNULL(@ImpliedNOIAtSale, NULL) END,
                CASE WHEN @BuildingSqFtExParking_Clear = 1 THEN NULL ELSE ISNULL(@BuildingSqFtExParking, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[SaleTransaction]
            (
                [Source],
                [SourceDocumentID],
                [ParcelID],
                [CountyNumber],
                [SitusAddress],
                [City],
                [Submarket],
                [PropertyClassCode],
                [PropertyTypeGroup],
                [SaleDate],
                [SalePrice],
                [Grantor],
                [Grantee],
                [DeedOrSaleType],
                [CountyValidForTrending],
                [CountyValidityNote],
                [IsArmsLength],
                [VerificationNote],
                [BuildingSqFt],
                [UnitCount],
                [Acres],
                [YearBuilt],
                [ConditionGrade],
                [PricePerSqFt],
                [PricePerUnit],
                [PricePerAcre],
                [Notes],
                [TransactionKind],
                [AssessedValueAtSale],
                [AssessedYearAtSale],
                [SaleToAssessedRatio],
                [CapRateAtSale],
                [ImpliedNOIAtSale],
                [BuildingSqFtExParking]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @Source,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                CASE WHEN @CountyNumber_Clear = 1 THEN NULL ELSE ISNULL(@CountyNumber, NULL) END,
                CASE WHEN @SitusAddress_Clear = 1 THEN NULL ELSE ISNULL(@SitusAddress, NULL) END,
                CASE WHEN @City_Clear = 1 THEN NULL ELSE ISNULL(@City, NULL) END,
                CASE WHEN @Submarket_Clear = 1 THEN NULL ELSE ISNULL(@Submarket, NULL) END,
                CASE WHEN @PropertyClassCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClassCode, NULL) END,
                CASE WHEN @PropertyTypeGroup_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeGroup, NULL) END,
                @SaleDate,
                @SalePrice,
                CASE WHEN @Grantor_Clear = 1 THEN NULL ELSE ISNULL(@Grantor, NULL) END,
                CASE WHEN @Grantee_Clear = 1 THEN NULL ELSE ISNULL(@Grantee, NULL) END,
                CASE WHEN @DeedOrSaleType_Clear = 1 THEN NULL ELSE ISNULL(@DeedOrSaleType, NULL) END,
                CASE WHEN @CountyValidForTrending_Clear = 1 THEN NULL ELSE ISNULL(@CountyValidForTrending, NULL) END,
                CASE WHEN @CountyValidityNote_Clear = 1 THEN NULL ELSE ISNULL(@CountyValidityNote, NULL) END,
                CASE WHEN @IsArmsLength_Clear = 1 THEN NULL ELSE ISNULL(@IsArmsLength, NULL) END,
                CASE WHEN @VerificationNote_Clear = 1 THEN NULL ELSE ISNULL(@VerificationNote, NULL) END,
                CASE WHEN @BuildingSqFt_Clear = 1 THEN NULL ELSE ISNULL(@BuildingSqFt, NULL) END,
                CASE WHEN @UnitCount_Clear = 1 THEN NULL ELSE ISNULL(@UnitCount, NULL) END,
                CASE WHEN @Acres_Clear = 1 THEN NULL ELSE ISNULL(@Acres, NULL) END,
                CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, NULL) END,
                CASE WHEN @ConditionGrade_Clear = 1 THEN NULL ELSE ISNULL(@ConditionGrade, NULL) END,
                CASE WHEN @PricePerSqFt_Clear = 1 THEN NULL ELSE ISNULL(@PricePerSqFt, NULL) END,
                CASE WHEN @PricePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@PricePerUnit, NULL) END,
                CASE WHEN @PricePerAcre_Clear = 1 THEN NULL ELSE ISNULL(@PricePerAcre, NULL) END,
                CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, NULL) END,
                ISNULL(@TransactionKind, 'ClosedSale'),
                CASE WHEN @AssessedValueAtSale_Clear = 1 THEN NULL ELSE ISNULL(@AssessedValueAtSale, NULL) END,
                CASE WHEN @AssessedYearAtSale_Clear = 1 THEN NULL ELSE ISNULL(@AssessedYearAtSale, NULL) END,
                CASE WHEN @SaleToAssessedRatio_Clear = 1 THEN NULL ELSE ISNULL(@SaleToAssessedRatio, NULL) END,
                CASE WHEN @CapRateAtSale_Clear = 1 THEN NULL ELSE ISNULL(@CapRateAtSale, NULL) END,
                CASE WHEN @ImpliedNOIAtSale_Clear = 1 THEN NULL ELSE ISNULL(@ImpliedNOIAtSale, NULL) END,
                CASE WHEN @BuildingSqFtExParking_Clear = 1 THEN NULL ELSE ISNULL(@BuildingSqFtExParking, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwSaleTransactions] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateSaleTransaction] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Sale Transactions */

GRANT EXECUTE ON [indiana_tax].[spCreateSaleTransaction] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Sale Transactions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Sale Transactions
-- Item: spUpdateSaleTransaction
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR SaleTransaction
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateSaleTransaction]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateSaleTransaction];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateSaleTransaction]
    @ID uniqueidentifier,
    @Source nvarchar(20) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @CountyNumber_Clear bit = 0,
    @CountyNumber smallint = NULL,
    @SitusAddress_Clear bit = 0,
    @SitusAddress nvarchar(200) = NULL,
    @City_Clear bit = 0,
    @City nvarchar(80) = NULL,
    @Submarket_Clear bit = 0,
    @Submarket nvarchar(80) = NULL,
    @PropertyClassCode_Clear bit = 0,
    @PropertyClassCode nvarchar(10) = NULL,
    @PropertyTypeGroup_Clear bit = 0,
    @PropertyTypeGroup nvarchar(30) = NULL,
    @SaleDate date = NULL,
    @SalePrice decimal(14, 2) = NULL,
    @Grantor_Clear bit = 0,
    @Grantor nvarchar(200) = NULL,
    @Grantee_Clear bit = 0,
    @Grantee nvarchar(200) = NULL,
    @DeedOrSaleType_Clear bit = 0,
    @DeedOrSaleType nvarchar(30) = NULL,
    @CountyValidForTrending_Clear bit = 0,
    @CountyValidForTrending bit = NULL,
    @CountyValidityNote_Clear bit = 0,
    @CountyValidityNote nvarchar(200) = NULL,
    @IsArmsLength_Clear bit = 0,
    @IsArmsLength bit = NULL,
    @VerificationNote_Clear bit = 0,
    @VerificationNote nvarchar(400) = NULL,
    @BuildingSqFt_Clear bit = 0,
    @BuildingSqFt int = NULL,
    @UnitCount_Clear bit = 0,
    @UnitCount int = NULL,
    @Acres_Clear bit = 0,
    @Acres decimal(10, 4) = NULL,
    @YearBuilt_Clear bit = 0,
    @YearBuilt smallint = NULL,
    @ConditionGrade_Clear bit = 0,
    @ConditionGrade nvarchar(20) = NULL,
    @PricePerSqFt_Clear bit = 0,
    @PricePerSqFt decimal(12, 2) = NULL,
    @PricePerUnit_Clear bit = 0,
    @PricePerUnit decimal(14, 2) = NULL,
    @PricePerAcre_Clear bit = 0,
    @PricePerAcre decimal(14, 2) = NULL,
    @Notes_Clear bit = 0,
    @Notes nvarchar(MAX) = NULL,
    @TransactionKind nvarchar(20) = NULL,
    @AssessedValueAtSale_Clear bit = 0,
    @AssessedValueAtSale decimal(14, 2) = NULL,
    @AssessedYearAtSale_Clear bit = 0,
    @AssessedYearAtSale smallint = NULL,
    @SaleToAssessedRatio_Clear bit = 0,
    @SaleToAssessedRatio decimal(9, 4) = NULL,
    @CapRateAtSale_Clear bit = 0,
    @CapRateAtSale decimal(6, 4) = NULL,
    @ImpliedNOIAtSale_Clear bit = 0,
    @ImpliedNOIAtSale decimal(14, 2) = NULL,
    @BuildingSqFtExParking_Clear bit = 0,
    @BuildingSqFtExParking decimal(14, 2) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[SaleTransaction]
    SET
        [Source] = ISNULL(@Source, [Source]),
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END,
        [ParcelID] = CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, [ParcelID]) END,
        [CountyNumber] = CASE WHEN @CountyNumber_Clear = 1 THEN NULL ELSE ISNULL(@CountyNumber, [CountyNumber]) END,
        [SitusAddress] = CASE WHEN @SitusAddress_Clear = 1 THEN NULL ELSE ISNULL(@SitusAddress, [SitusAddress]) END,
        [City] = CASE WHEN @City_Clear = 1 THEN NULL ELSE ISNULL(@City, [City]) END,
        [Submarket] = CASE WHEN @Submarket_Clear = 1 THEN NULL ELSE ISNULL(@Submarket, [Submarket]) END,
        [PropertyClassCode] = CASE WHEN @PropertyClassCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyClassCode, [PropertyClassCode]) END,
        [PropertyTypeGroup] = CASE WHEN @PropertyTypeGroup_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeGroup, [PropertyTypeGroup]) END,
        [SaleDate] = ISNULL(@SaleDate, [SaleDate]),
        [SalePrice] = ISNULL(@SalePrice, [SalePrice]),
        [Grantor] = CASE WHEN @Grantor_Clear = 1 THEN NULL ELSE ISNULL(@Grantor, [Grantor]) END,
        [Grantee] = CASE WHEN @Grantee_Clear = 1 THEN NULL ELSE ISNULL(@Grantee, [Grantee]) END,
        [DeedOrSaleType] = CASE WHEN @DeedOrSaleType_Clear = 1 THEN NULL ELSE ISNULL(@DeedOrSaleType, [DeedOrSaleType]) END,
        [CountyValidForTrending] = CASE WHEN @CountyValidForTrending_Clear = 1 THEN NULL ELSE ISNULL(@CountyValidForTrending, [CountyValidForTrending]) END,
        [CountyValidityNote] = CASE WHEN @CountyValidityNote_Clear = 1 THEN NULL ELSE ISNULL(@CountyValidityNote, [CountyValidityNote]) END,
        [IsArmsLength] = CASE WHEN @IsArmsLength_Clear = 1 THEN NULL ELSE ISNULL(@IsArmsLength, [IsArmsLength]) END,
        [VerificationNote] = CASE WHEN @VerificationNote_Clear = 1 THEN NULL ELSE ISNULL(@VerificationNote, [VerificationNote]) END,
        [BuildingSqFt] = CASE WHEN @BuildingSqFt_Clear = 1 THEN NULL ELSE ISNULL(@BuildingSqFt, [BuildingSqFt]) END,
        [UnitCount] = CASE WHEN @UnitCount_Clear = 1 THEN NULL ELSE ISNULL(@UnitCount, [UnitCount]) END,
        [Acres] = CASE WHEN @Acres_Clear = 1 THEN NULL ELSE ISNULL(@Acres, [Acres]) END,
        [YearBuilt] = CASE WHEN @YearBuilt_Clear = 1 THEN NULL ELSE ISNULL(@YearBuilt, [YearBuilt]) END,
        [ConditionGrade] = CASE WHEN @ConditionGrade_Clear = 1 THEN NULL ELSE ISNULL(@ConditionGrade, [ConditionGrade]) END,
        [PricePerSqFt] = CASE WHEN @PricePerSqFt_Clear = 1 THEN NULL ELSE ISNULL(@PricePerSqFt, [PricePerSqFt]) END,
        [PricePerUnit] = CASE WHEN @PricePerUnit_Clear = 1 THEN NULL ELSE ISNULL(@PricePerUnit, [PricePerUnit]) END,
        [PricePerAcre] = CASE WHEN @PricePerAcre_Clear = 1 THEN NULL ELSE ISNULL(@PricePerAcre, [PricePerAcre]) END,
        [Notes] = CASE WHEN @Notes_Clear = 1 THEN NULL ELSE ISNULL(@Notes, [Notes]) END,
        [TransactionKind] = ISNULL(@TransactionKind, [TransactionKind]),
        [AssessedValueAtSale] = CASE WHEN @AssessedValueAtSale_Clear = 1 THEN NULL ELSE ISNULL(@AssessedValueAtSale, [AssessedValueAtSale]) END,
        [AssessedYearAtSale] = CASE WHEN @AssessedYearAtSale_Clear = 1 THEN NULL ELSE ISNULL(@AssessedYearAtSale, [AssessedYearAtSale]) END,
        [SaleToAssessedRatio] = CASE WHEN @SaleToAssessedRatio_Clear = 1 THEN NULL ELSE ISNULL(@SaleToAssessedRatio, [SaleToAssessedRatio]) END,
        [CapRateAtSale] = CASE WHEN @CapRateAtSale_Clear = 1 THEN NULL ELSE ISNULL(@CapRateAtSale, [CapRateAtSale]) END,
        [ImpliedNOIAtSale] = CASE WHEN @ImpliedNOIAtSale_Clear = 1 THEN NULL ELSE ISNULL(@ImpliedNOIAtSale, [ImpliedNOIAtSale]) END,
        [BuildingSqFtExParking] = CASE WHEN @BuildingSqFtExParking_Clear = 1 THEN NULL ELSE ISNULL(@BuildingSqFtExParking, [BuildingSqFtExParking]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwSaleTransactions] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwSaleTransactions]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateSaleTransaction] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the SaleTransaction table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateSaleTransaction]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateSaleTransaction];
GO
CREATE TRIGGER [indiana_tax].trgUpdateSaleTransaction
ON [indiana_tax].[SaleTransaction]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[SaleTransaction]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[SaleTransaction] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Sale Transactions */

GRANT EXECUTE ON [indiana_tax].[spUpdateSaleTransaction] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Sale Transactions */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Sale Transactions
-- Item: spDeleteSaleTransaction
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR SaleTransaction
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteSaleTransaction]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteSaleTransaction];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteSaleTransaction]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[SaleTransaction]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteSaleTransaction] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Sale Transactions */

GRANT EXECUTE ON [indiana_tax].[spDeleteSaleTransaction] TO [cdp_Developer], [cdp_Integration];

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '06FE665F-D9B3-4D91-8394-A6F773EE03DB'
               AND AutoUpdateDefaultInView = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '6A1FBF35-7166-4DB9-ACE7-F972D2B92985'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '6A1FBF35-7166-4DB9-ACE7-F972D2B92985'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '6A1FBF35-7166-4DB9-ACE7-F972D2B92985'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '3F40CC11-AC3E-486D-8B41-C62D4675D212'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'C40713FD-8E23-47A7-A637-8C16CBDE799B'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '3F40CC11-AC3E-486D-8B41-C62D4675D212'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '3F40CC11-AC3E-486D-8B41-C62D4675D212'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '22440975-FA78-4CBB-940E-13237FA92149'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '22440975-FA78-4CBB-940E-13237FA92149'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '22440975-FA78-4CBB-940E-13237FA92149'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '2BE67777-C6B1-47D6-9EC1-AD8EDCAE5B49'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'E6D8EA15-5796-45D1-A33A-B65826DF5117'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'E6D8EA15-5796-45D1-A33A-B65826DF5117'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'E6D8EA15-5796-45D1-A33A-B65826DF5117'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '2BE67777-C6B1-47D6-9EC1-AD8EDCAE5B49'
               AND AutoUpdateUserSearchPredicate = 1;

            UPDATE [${flyway:defaultSchema}].[Entity]
            SET AllowUserSearchAPI = 1
            WHERE ID = 'A6F9D46F-F3C9-4E4B-8DF0-A80A8A708CED'
            AND AutoUpdateAllowUserSearchAPI = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '9E530A3E-9D96-40CA-A606-BCB2082667FE'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '9E530A3E-9D96-40CA-A606-BCB2082667FE'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 12 fields */

-- UPDATE Entity Field Category Info Prospect Activities.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4DD5D03E-F24A-4ABD-9EA7-96F97668EBA8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.ProspectID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C36B5991-9861-4911-B90D-4A60CA83701B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.ContactID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '657FABD8-2BCE-49AB-867F-9AF5FF125548' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.ActivityDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E0FA99A5-2E4A-47E5-9DC0-3FFB006149A3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.ActivityType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5392D604-67EE-4054-B2E2-C0B687765DC3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.Direction 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DB210813-65F8-4B12-9CCA-1C6A83C01C4C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.Summary 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '36AC9976-0E0C-4BF3-A1CD-8CA173DE2F70' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.Outcome 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C40713FD-8E23-47A7-A637-8C16CBDE799B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.LoggedBy 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2204429C-CF97-47C4-9467-622F85B9CB3C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.Prospect 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Activity Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3F40CC11-AC3E-486D-8B41-C62D4675D212' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7A85395C-341F-425B-871C-FB274BD2F340' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Activities.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0D085AB1-DB58-41A5-91DC-00D58707E3D6' AND AutoUpdateCategory = 1;

/* Set categories for 13 fields */

-- UPDATE Entity Field Category Info Prospect Tasks.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'EFFDFD7B-2582-4DB3-B533-61AAF322D116' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.ProspectID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '048C8DBA-BB7C-493B-855D-D498815C77B6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.SourceActivityID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6BDDD0DC-DF87-4482-B6B4-65C894237C04' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.Title 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B090B681-5291-44B0-B5D7-EE8D3056FD0D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.Status 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '86EB8A87-FF17-44F0-9A4F-6F26D6CA5526' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.DueDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E48969C7-D32D-45BD-BE71-3162E7BA2E3D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.CompletedDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6FB7B3A9-9D27-4A82-B7A3-1AF84C80A017' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.Assignee 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E81B585F-4BAE-4C79-AF4A-58C3A7B1674D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.Notes 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5C85A292-E232-4C16-92AF-E69BD6122278' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7E9523C4-3AB9-4D0F-BB5A-9E5A1D977FCA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E535A5F8-914F-436B-B6B5-87B04DBB7BE2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.Prospect 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Task Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Prospect Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6A1FBF35-7166-4DB9-ACE7-F972D2B92985' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Tasks.SourceActivity 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Task Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Activity Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '03B01CAF-1648-4D0D-9455-85B268368F7C' AND AutoUpdateCategory = 1;

/* Set categories for 15 fields */

-- UPDATE Entity Field Category Info Prospect Contacts.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '832E1578-388D-4524-9DCE-5B97ED86A731' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.ProspectID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '37779F11-4382-41CE-911E-E3E877A9F741' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.Name 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '15322F03-CCB5-49BE-863C-F7C553638229' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.Title 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '46C19941-816C-4E00-903C-6F586CC9B2C4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.Role 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6DFBBA74-8EB8-44F3-BB3C-9E62804C997A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.Email 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'Email',
   CodeType = NULL
WHERE 
   ID = '57639E96-3CC8-454B-8EFF-7B649BC63C6D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.Phone 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'Tel',
   CodeType = NULL
WHERE 
   ID = 'DC49BAF4-74C6-4A13-8EDB-6AB527B25EE5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.LinkedInURL 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'URL',
   CodeType = NULL
WHERE 
   ID = '7018E72F-B983-4B06-85EB-7A8CBCCE1529' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.SourceNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8693781D-32C5-4002-8050-D1E87096ECA4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.KnownToFirm 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '06FE665F-D9B3-4D91-8394-A6F773EE03DB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.FirmContactNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7985D225-9EAC-4563-95C2-E66803C6DE8C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.IsPrimary 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '24DA6CF8-3A3A-4720-8272-DB3BC8B64852' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.Prospect 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Contact Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Prospect Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C7117A5F-46EE-4AEB-A036-1CA1C158587F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6C949181-CAA2-44FF-B27A-4D4F35A9398C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Contacts.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4D074C4E-4ED4-4C32-BE7B-0F1A20792531' AND AutoUpdateCategory = 1;

/* Set categories for 15 fields */

-- UPDATE Entity Field Category Info Prospect Snapshots.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A1093542-6533-4331-B296-581154CD2C94' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.ProspectID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4E7727FE-9A97-48E1-823D-FFA34414ABE4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.SnapshotDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B7C5B6C9-F5E6-43DB-B83A-F3B002E5A315' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.PortfolioRunTag 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2BE67777-C6B1-47D6-9EC1-AD8EDCAE5B49' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.ParcelCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '46F8E0E2-0427-40C4-90C9-6255AD1EFBAD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.RepdParcelCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Represented Parcel Count',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BDE25666-2DD1-4746-9B92-1E358429E18B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.FreshParcelCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '48EFF641-7194-4EDF-9C86-72D66510D1CE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.TotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1AC272A5-F20C-404B-AAFF-C5FBBDD5541D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.TotalTaxLiability 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '225827F0-DC6A-495F-93B5-4F9D3325DD9F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.AVYoYPct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4EA16E2B-169F-4B10-B558-797E3AA5327A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.OpportunityAtAsk 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4A4AC91D-1CA3-4EE5-B079-640638364D02' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.OpportunityAtFloor 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '39D40718-B402-46B4-92E0-D964E678F44C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1362AF96-54DA-47DB-8558-9BB6685F6E61' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E596FE71-7B5B-47E6-869F-5C250406A394' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Snapshots.Prospect 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Snapshot Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Prospect Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E6D8EA15-5796-45D1-A33A-B65826DF5117' AND AutoUpdateCategory = 1;

/* Set categories for 14 fields */

-- UPDATE Entity Field Category Info Prospect Parcels.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D84011F3-737E-4840-8713-73F10129818B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.ProspectID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BD482906-2DAD-46C3-9E89-2B5460651710' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5CB24337-CFF0-4330-899B-4CDB9C05AD79' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.Disposition 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '47ED7E41-C033-4104-B821-ABC7C44AC095' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.DispositionNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '688DE642-47EC-4C8F-B072-B39C77289F53' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.IsTrigger 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Is Trigger',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '66C97800-4A5F-4792-9871-005317B0C098' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.ExistingRep 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Existing Rep',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2BD3846B-8961-4F31-A771-3B0DBAF0B786' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.SnapshotAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Snapshot AV',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '184F9336-6EE6-4056-9188-42204EC85984' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.SnapshotOpportunityAtAsk 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Snapshot Opportunity At Ask',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A04BC114-5563-4E78-8E25-DDE184C23FDB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.SnapshotOpportunityAtFloor 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Snapshot Opportunity At Floor',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E90B9172-015E-46B3-8C9F-0D8478ECEC8E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9A749A1C-1EDF-4B10-B41F-21D59EE717E0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B0E21BB6-9203-4B44-8ECC-1861D5E5DD1B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.Prospect 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Prospect Association',
   GeneratedFormSection = 'Category',
   DisplayName = 'Prospect Name',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '22440975-FA78-4CBB-940E-13237FA92149' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Prospect Parcels.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Identifier',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '639C7297-971E-4192-8747-91FC437D2C1C' AND AutoUpdateCategory = 1;

/* Set categories for 40 fields */

-- UPDATE Entity Field Category Info Sale Transactions.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5214E384-99C0-4387-B896-3BBE2B36D4F5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '406CE4F1-1206-4D76-A9A9-6A88A239D4B5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4E96F195-4DB3-466E-AF78-A59B7036E9C5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C26BDD32-145E-4084-A8C9-C7DCD7DECDE2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.${flyway:defaultSchema}_Latitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoLatitude',
   CodeType = NULL
WHERE 
   ID = '87CEDF5E-5C21-45FA-B0AE-2A8782156EEC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.${flyway:defaultSchema}_Longitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoLongitude',
   CodeType = NULL
WHERE 
   ID = 'EF9027F9-471B-43EA-A13F-F0C23BA40F7E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Source 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9E530A3E-9D96-40CA-A606-BCB2082667FE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6EC18D31-4C48-4C0A-987D-1B115C18313F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '77C90347-F090-40F8-B074-F766A8DFBD8C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.SaleDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B6C19E00-19CF-47E6-BB13-B631DF3CFFDE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.SalePrice 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FAA95978-33D7-4A5B-9CFA-197D5D95EC08' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.TransactionKind 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '022D5736-0DB1-43E5-BF7A-6A47C3B70EC7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.DeedOrSaleType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2004C63A-1927-4294-86BF-CAB856FAFED2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.CountyNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '59789D1D-97C9-42E9-8BE2-70B936BC27E5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.SitusAddress 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoAddress',
   CodeType = NULL
WHERE 
   ID = '7DCCD10E-F51E-4086-B680-7A1712303817' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.City 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'GeoCity',
   CodeType = NULL
WHERE 
   ID = '25E64B45-6F9B-4FE9-AFFF-E5223277914D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Submarket 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1012CCB9-6F3A-416A-A0D1-CF957CA48BFD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.PropertyClassCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7895B1D9-DF3A-445C-931D-5C9699871A05' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.PropertyTypeGroup 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '906A4D33-759A-4C4E-A042-A72C5186F2CE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Grantor 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C780F843-1BF9-4EB8-BCCC-57595FA3BD34' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Grantee 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8620912C-2F00-41C1-BB5A-30EC5AD0323B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.BuildingSqFt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Building Sq Ft',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '8E57DCC6-DFB3-4879-95CD-732392B41D6B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.BuildingSqFtExParking 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Building Sq Ft (Ex Parking)',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FAD5DFED-4D7B-4729-BC4F-D744521760EE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.UnitCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6BB5005D-F3D6-4839-92D8-17DF6E8B8277' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Acres 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FFB307EC-AA53-4E55-9795-205A7E2124D7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.YearBuilt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E5D0CFC5-A822-43FD-84AA-C3608F921946' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.ConditionGrade 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A19B219C-D64F-42F6-A704-0BD19A8F83FB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.PricePerSqFt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Price Per Sq Ft',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '12EE98B6-FD2B-4782-A846-54AF3F2CD390' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.PricePerUnit 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3BCBE1CE-5D00-49A2-A170-1CEC52D9C72A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.PricePerAcre 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0E2FF6BB-673E-490E-BC79-03D4D4B9FFB1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.AssessedValueAtSale 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Assessed Value at Sale',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DAFF00B3-8A1E-4709-AC16-4919B1838780' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.AssessedYearAtSale 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Assessed Year at Sale',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '631189B8-F099-4A74-BADB-7C5504D006A9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.SaleToAssessedRatio 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Sale to Assessed Ratio',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B57C5BBC-73ED-46C3-815A-C2DCAF397542' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.CapRateAtSale 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation and Assessment',
   GeneratedFormSection = 'Category',
   DisplayName = 'Cap Rate at Sale',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0365A64D-56D0-41A0-B10B-B4993E11512E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.ImpliedNOIAtSale 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation and Assessment',
   GeneratedFormSection = 'Category',
   DisplayName = 'Implied NOI at Sale',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '69B9D37D-024C-4123-851F-BCA4943432FB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.CountyValidForTrending 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'County Valid for Trending',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '420CF861-C698-4D4D-A270-898ECBC3FDD5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.CountyValidityNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '54091325-8F36-4A63-A23F-4DA5C86D33A2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.IsArmsLength 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4E65CD84-E4B4-485D-9A2E-7ACEBE3AB03B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.VerificationNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C0B85706-7DC3-4C40-8F09-6426B3CA7341' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Transactions.Notes 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '01109D71-7B3A-47D9-9FDB-823156274F50' AND AutoUpdateCategory = 1;

/* Generated Validation Functions for Sale Transactions */
-- CHECK constraint for Sale Transactions @ Table Level was newly set or modified since the last generation of the validation function, the code was regenerated and updating the GeneratedCode table with the new generated validation function
INSERT INTO [${flyway:defaultSchema}].[GeneratedCode] ([CategoryID], [GeneratedByModelID], [GeneratedAt], [Language], [Status], [Source], [Code], [Description], [Name], [LinkedEntityID], [LinkedRecordPrimaryKey])
                      VALUES ((SELECT [ID] FROM [${flyway:defaultSchema}].[vwGeneratedCodeCategories] WHERE [Name]='CodeGen: Validators'), '4FD92457-0BA8-486F-978A-E5947154F4F4', GETUTCDATE(), 'TypeScript', 'Approved', '([BuildingSqFtExParking] IS NULL OR [BuildingSqFtExParking]>=(0) AND ([BuildingSqFt] IS NULL OR [BuildingSqFtExParking]<=([BuildingSqFt]+(1))))', 'public ValidateBuildingSqFtExParkingAgainstBuildingSqFt(result: ValidationResult) {
	if (this.BuildingSqFtExParking != null) {
		if (this.BuildingSqFtExParking < 0) {
			result.Errors.push(new ValidationErrorInfo(
				"BuildingSqFtExParking",
				"Building square footage excluding parking must be a non-negative value.",
				this.BuildingSqFtExParking,
				ValidationErrorType.Failure
			));
		}
		if (this.BuildingSqFt != null && this.BuildingSqFtExParking > (this.BuildingSqFt + 1)) {
			result.Errors.push(new ValidationErrorInfo(
				"BuildingSqFtExParking",
				"Building square footage excluding parking cannot exceed total building square footage by more than 1 square foot.",
				this.BuildingSqFtExParking,
				ValidationErrorType.Failure
			));
		}
	}
}', 'Building square footage excluding parking must be either empty or a non-negative value that does not exceed the total building square footage by more than 1 square foot. This ensures that the square footage excluding parking is a reasonable subset of the total building square footage.', 'ValidateBuildingSqFtExParkingAgainstBuildingSqFt', 'E0238F34-2837-EF11-86D4-6045BDEE16E6', 'A4BC54C2-AF4C-44B4-B7F2-39E480BA5485');

