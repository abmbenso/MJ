/* SQL text to insert 7 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'a8f6b14b-82cb-465a-b743-d274e8b90467' OR (EntityID = '08F2AC3F-F36B-1410-8D36-00F6C896F66E' AND Name = 'PriorConferenceSettlements')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'a8f6b14b-82cb-465a-b743-d274e8b90467',
            '08F2AC3F-F36B-1410-8D36-00F6C896F66E', -- Entity: Store Year
            100075,
            'PriorConferenceSettlements',
            'Prior Conference Settlements',
            'How many of this store''s prior settlements were reached at a PRELIMINARY INFORMAL CONFERENCE (Form 134) - before any hearing. Read this first: it is the stage that actually produces reductions, and a store with a history here has a county that has settled with it before rather than litigated. Store-level, repeated on every year row.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '466986b1-8c43-487c-9f5b-a42c3f5306b9' OR (EntityID = '08F2AC3F-F36B-1410-8D36-00F6C896F66E' AND Name = 'PriorBoardDeterminations')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '466986b1-8c43-487c-9f5b-a42c3f5306b9',
            '08F2AC3F-F36B-1410-8D36-00F6C896F66E', -- Entity: Store Year
            100076,
            'PriorBoardDeterminations',
            'Prior Board Determinations',
            'How many of this store''s prior appeals went to a PTABOA determination (Form 115) - the board ruled rather than the parties settling. Store-level, repeated on every year row.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e8bc885a-4b6d-4d74-a47e-3dc17653074b' OR (EntityID = '08F2AC3F-F36B-1410-8D36-00F6C896F66E' AND Name = 'SettledAVThisYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'e8bc885a-4b6d-4d74-a47e-3dc17653074b',
            '08F2AC3F-F36B-1410-8D36-00F6C896F66E', -- Entity: Store Year
            100077,
            'SettledAVThisYear',
            'Settled AV This Year',
            'Total assessed value a settlement fixed for THIS assessment year, where the note stated the year unambiguously. Sparse by design - only 4 of 123 settlements survive the strictness required to date one safely, since a wrong year files a concession against an assessment it never touched. Where this is NULL the store may still have settlements: see SettlementCount, which is store-level.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '131466e4-7265-4c21-8ffa-bd995d1f5d6f' OR (EntityID = '08F2AC3F-F36B-1410-8D36-00F6C896F66E' AND Name = 'DispositionThisYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '131466e4-7265-4c21-8ffa-bd995d1f5d6f',
            '08F2AC3F-F36B-1410-8D36-00F6C896F66E', -- Entity: Store Year
            100078,
            'DispositionThisYear',
            'Disposition This Year',
            'How the settlement covering this specific assessment year was disposed of, in words. Same sparsity caveat as SettledAVThisYear.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5723ae9f-117a-41ee-ae95-682c6cf52296' OR (EntityID = '222B6445-D3DC-437A-8360-116558BE9718' AND Name = 'AssessmentYear')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5723ae9f-117a-41ee-ae95-682c6cf52296',
            '222B6445-D3DC-437A-8360-116558BE9718', -- Entity: Parcel Settlements
            100031,
            'AssessmentYear',
            'Assessment Year',
            'The assessment year this settlement resolved, where the note states it unambiguously. NULL on most rows by design: a first extraction pass reached 27% coverage and an audit found it wrong often enough to be dangerous (dash-written dates read as year pairs, building-permit references read as settlements). A wrong year files a concession against an assessment it never touched, so the extractor now requires the year to sit within 60 characters of the amount and be joined to it by an actual statement of value.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3d4fbf72-60fc-442b-8178-dbfa3201ee7d' OR (EntityID = '222B6445-D3DC-437A-8360-116558BE9718' AND Name = 'DispositionForm')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '3d4fbf72-60fc-442b-8178-dbfa3201ee7d',
            '222B6445-D3DC-437A-8360-116558BE9718', -- Entity: Parcel Settlements
            100032,
            'DispositionForm',
            'Disposition Form',
            'Indiana form number naming how the appeal was disposed of: 134 preliminary informal conference, 115 PTABOA determination, 133 correction of error, 130 petition to the county board, 131 appeal to the IBTR, 136 exemption. NULL where the note does not name one (88 of 123).',
            'nvarchar',
            8,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2227e04a-7b1e-4201-874c-8f7b720c27c5' OR (EntityID = '222B6445-D3DC-437A-8360-116558BE9718' AND Name = 'Disposition')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '2227e04a-7b1e-4201-874c-8f7b720c27c5',
            '222B6445-D3DC-437A-8360-116558BE9718', -- Entity: Parcel Settlements
            100033,
            'Disposition',
            'Disposition',
            'The form number in words. Read Form 134 first: a preliminary informal conference is a settlement reached BEFORE any hearing, and it is the stage that actually produces reductions - 24 of the 35 settlements naming a form are Form 134 against 4 Form 115. Form 133 is a correction of error and is NOT a valuation dispute, so it must not be counted as a concession on value.',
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

/* SQL text to insert entity field value with ID 3d982025-0601-4ba0-af8f-9fbee899e51f */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('3d982025-0601-4ba0-af8f-9fbee899e51f', '3D4FBF72-60FC-442B-8178-DBFA3201EE7D', 1, '115', '115', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID ed16dc71-f040-4781-afb0-54541f6860b6 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('ed16dc71-f040-4781-afb0-54541f6860b6', '3D4FBF72-60FC-442B-8178-DBFA3201EE7D', 2, '130', '130', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 08ff07a7-29fa-4080-b6b5-d9cacc204487 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('08ff07a7-29fa-4080-b6b5-d9cacc204487', '3D4FBF72-60FC-442B-8178-DBFA3201EE7D', 3, '131', '131', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 5b8a095a-cf0a-4864-831d-a20d15ffcc20 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('5b8a095a-cf0a-4864-831d-a20d15ffcc20', '3D4FBF72-60FC-442B-8178-DBFA3201EE7D', 4, '133', '133', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID c102e80c-6479-4540-a022-1b2a1ae10291 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('c102e80c-6479-4540-a022-1b2a1ae10291', '3D4FBF72-60FC-442B-8178-DBFA3201EE7D', 5, '134', '134', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 183e381b-8089-49dd-865d-93ce884f65ee */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('183e381b-8089-49dd-865d-93ce884f65ee', '3D4FBF72-60FC-442B-8178-DBFA3201EE7D', 6, '136', '136', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 3D4FBF72-60FC-442B-8178-DBFA3201EE7D */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='3D4FBF72-60FC-442B-8178-DBFA3201EE7D';

/* SQL text to update virtual entity field UnverifiedCompCount for entity Store Analysis */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=70,
                                    Type='int',
                                    AllowsNull=1,
                                    
                                    Length=4,
                                    Precision=10,
                                    Scale=0
                                  WHERE
                                    ID = '377D324C-20CB-4A76-AB06-CB439830F01E';

/* SQL text to update virtual entity field PriorConferenceSettlements for entity Store Year */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=38,
                                    Type='int',
                                    AllowsNull=1,
                                    
                                    Length=4,
                                    Precision=10,
                                    Scale=0
                                  WHERE
                                    ID = 'A8F6B14B-82CB-465A-B743-D274E8B90467';

/* SQL text to update virtual entity field PriorBoardDeterminations for entity Store Year */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=39,
                                    Type='int',
                                    AllowsNull=1,
                                    
                                    Length=4,
                                    Precision=10,
                                    Scale=0
                                  WHERE
                                    ID = '466986B1-8C43-487C-9F5B-A42C3F5306B9';

/* SQL text to update virtual entity field SettledAVThisYear for entity Store Year */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=40,
                                    Type='money',
                                    AllowsNull=1,
                                    
                                    Length=8,
                                    Precision=19,
                                    Scale=4
                                  WHERE
                                    ID = 'E8BC885A-4B6D-4D74-A47E-3DC17653074B';

/* SQL text to update virtual entity field DispositionThisYear for entity Store Year */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=41,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=120,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = '131466E4-7265-4C21-8FFA-BD995D1F5D6F';

/* SQL text to update virtual entity updated date for Store Year */
UPDATE [${flyway:defaultSchema}].[Entity] SET [__mj_UpdatedAt]=GETUTCDATE() WHERE ID='08F2AC3F-F36B-1410-8D36-00F6C896F66E';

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
    @ImportedAt datetimeoffset,
    @AssessmentYear_Clear bit = 0,
    @AssessmentYear int = NULL,
    @DispositionForm_Clear bit = 0,
    @DispositionForm nvarchar(4) = NULL,
    @Disposition_Clear bit = 0,
    @Disposition nvarchar(60) = NULL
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
                [ImportedAt],
                [AssessmentYear],
                [DispositionForm],
                [Disposition]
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
                @ImportedAt,
                CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, NULL) END,
                CASE WHEN @DispositionForm_Clear = 1 THEN NULL ELSE ISNULL(@DispositionForm, NULL) END,
                CASE WHEN @Disposition_Clear = 1 THEN NULL ELSE ISNULL(@Disposition, NULL) END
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
                [ImportedAt],
                [AssessmentYear],
                [DispositionForm],
                [Disposition]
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
                @ImportedAt,
                CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, NULL) END,
                CASE WHEN @DispositionForm_Clear = 1 THEN NULL ELSE ISNULL(@DispositionForm, NULL) END,
                CASE WHEN @Disposition_Clear = 1 THEN NULL ELSE ISNULL(@Disposition, NULL) END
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
    @ImportedAt datetimeoffset = NULL,
    @AssessmentYear_Clear bit = 0,
    @AssessmentYear int = NULL,
    @DispositionForm_Clear bit = 0,
    @DispositionForm nvarchar(4) = NULL,
    @Disposition_Clear bit = 0,
    @Disposition nvarchar(60) = NULL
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
        [ImportedAt] = ISNULL(@ImportedAt, [ImportedAt]),
        [AssessmentYear] = CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, [AssessmentYear]) END,
        [DispositionForm] = CASE WHEN @DispositionForm_Clear = 1 THEN NULL ELSE ISNULL(@DispositionForm, [DispositionForm]) END,
        [Disposition] = CASE WHEN @Disposition_Clear = 1 THEN NULL ELSE ISNULL(@Disposition, [Disposition]) END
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

/* Base View Permissions SQL for Store Year */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Store Year
-- Item: Permissions for vwStoreYear
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [big_box_retail].[vwStoreYear] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '5723AE9F-117A-41EE-AE95-682C6CF52296'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '2227E04A-7B1E-4201-874C-8F7B720C27C5'
               AND AutoUpdateDefaultInView = 1;

/* Set categories for 18 fields */

-- UPDATE Entity Field Category Info Parcel Settlements.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0CDA322A-A864-455C-8BED-93503F22A496' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.StoreID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Store ID',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C47AC958-05B3-41CE-94DA-B79BBC5BCDD7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.StateParcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'State Parcel Number',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '6F1C4096-E110-4E07-93C8-891F5C449F4F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.County 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '29FDEE3E-E7D1-477A-B7EA-720E4318D60E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.Store 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Store',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9B6BFBFA-D2B5-44B5-AD30-53E67D337F6A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.SettlementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0DB980B6-B5A7-4F53-B999-8732BF12DBEA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.AgreedPSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '49036B38-04BE-4832-9ADC-FCD4CC645EA5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.SettlementStatement 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5B7251C3-5032-4E53-912F-739D54267A43' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.Note 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C97A4A6F-D90B-48E2-BBE1-8E38533BE772' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.SourceFile 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '89BF8149-6806-4BA5-8C14-7866DB6BB78D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Settlement Context',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5723AE9F-117A-41EE-AE95-682C6CF52296' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.DispositionForm 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Settlement Context',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '3D4FBF72-60FC-442B-8178-DBFA3201EE7D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.Disposition 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Settlement Context',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2227E04A-7B1E-4201-874C-8F7B720C27C5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.${flyway:defaultSchema}_Latitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   DisplayName = 'Latitude',
   ExtendedType = 'GeoLatitude',
   CodeType = NULL
WHERE 
   ID = 'BDC8A09C-965A-47EE-819D-9671A524CE73' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.${flyway:defaultSchema}_Longitude 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   DisplayName = 'Longitude',
   ExtendedType = 'GeoLongitude',
   CodeType = NULL
WHERE 
   ID = '208E6899-9235-4D7D-8940-AA09052099B7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.ImportedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'A4FC4A90-5FC3-41EA-97EF-E9C07E01849B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DF2DDEC2-4216-4F1E-9B31-606C74EA54BA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Settlements.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9E70B9C4-D227-47DB-A7B0-623FD7D535C3' AND AutoUpdateCategory = 1;

/* Update FieldCategoryInfo setting for entity */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Settlement Context":{"icon":"fa fa-list-check","description":"Assessment year and appeal disposition form details"},"Settlement Location":{"icon":"fa fa-map-marker-alt","description":"Geographic coordinates for the property location"}}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = '222B6445-D3DC-437A-8360-116558BE9718' AND [Name] = 'FieldCategoryInfo';

/* Update FieldCategoryIcons setting (legacy) */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Settlement Context":"fa fa-list-check","Settlement Location":"fa fa-map-marker-alt"}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = '222B6445-D3DC-437A-8360-116558BE9718' AND [Name] = 'FieldCategoryIcons';

