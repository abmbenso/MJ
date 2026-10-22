/* SQL text to insert 5 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '377d324c-20cb-4a76-ab06-cb439830f01e' OR (EntityID = '57B1433E-F36B-1410-8D36-00F6C896F66E' AND Name = 'UnverifiedCompCount')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '377d324c-20cb-4a76-ab06-cb439830f01e',
            '57B1433E-F36B-1410-8D36-00F6C896F66E', -- Entity: Store Analysis
            100141,
            'UnverifiedCompCount',
            'Unverified Comp Count',
            'Recorded sales on this store''s parcels whose price per square foot falls inside the plausible band but whose instrument the county does not publish -- Hamilton prints neither a deed code nor a transfer type. Real evidence without deed confirmation: worth reading before citing, and deliberately not counted in UsableCompCount or LowestCompPSF.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5f59b3f5-656e-4a35-bbfc-077d931b4784' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'TransferType')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '5f59b3f5-656e-4a35-bbfc-077d931b4784',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100045,
            'TransferType',
            'Transfer Type',
            'How the county names the instrument when it does not print a deed code. Marion uses Sale / Straight / Split; Sale is the market conveyance. NULL where the county publishes a deed code instead, or publishes neither.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c8ce17fa-f479-4b7d-87dd-115c71586c0f' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'CountyValidFlag')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'c8ce17fa-f479-4b7d-87dd-115c71586c0f',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100046,
            'CountyValidFlag',
            'County Valid Flag',
            'Marion''s own Valid Y/N marker on the transfer. Recorded for completeness and DELIBERATELY NEVER USED TO SCREEN COMPARABLES: it is an administrative marker used for trending, not a judgment about whether a sale is a usable comparable. Use CompQuality for that.',
            'nchar',
            2,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '88c0a24b-c679-4edc-89f4-21996e9d9304' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'SourceTemplate')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '88c0a24b-c679-4edc-89f4-21996e9d9304',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100047,
            'SourceTemplate',
            'Source Template',
            'Which card layout the row was read from: standard (the ~73-county Standard PRC), hamilton, marion, or note (a price quoted in assessor free text rather than a transfer table). Explains why some columns are empty -- Hamilton carries no deed code or V/I, Marion no deed code or book/page.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f4a6814a-5e78-42de-8b40-179001dc6f35' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'StatutoryCapClass')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f4a6814a-5e78-42de-8b40-179001dc6f35',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100051,
            'StatutoryCapClass',
            'Statutory Cap Class',
            'Residential/commercial discriminator derived from the circuit-breaker cap buckets (AVSubjectTo1Pct/2Pct/3Pct), which are the statutory classification DLGF applies on the bill itself. ''Homestead'' = 1% cap (owner-occupied residential); ''OtherResidential'' = 2% cap (rental, apartment, farmland, mobile home land); ''NonResidential'' = 3% cap (commercial, industrial, personal property); ''Mixed'' = no single bucket holds 90% of classified AV, which is a real condition for mixed-use, not a data problem. NULL when the bill has no classified AV at all (exempt or fully abated). Filter residential as IN (''Homestead'',''OtherResidential''). Preferred over joining PropertyClassMap, which needs Parcel.PropertyClassCode and so cannot classify the ~95% of Marion bills with no Parcel row.',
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

/* SQL text to insert entity field value with ID c1ee4a6f-bfc7-4266-a975-f04675da7892 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('c1ee4a6f-bfc7-4266-a975-f04675da7892', 'F4A6814A-5E78-42DE-8B40-179001DC6F35', 1, 'Homestead', 'Homestead', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 734f8464-f403-4e9f-9514-981247f96f8e */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('734f8464-f403-4e9f-9514-981247f96f8e', 'F4A6814A-5E78-42DE-8B40-179001DC6F35', 2, 'Mixed', 'Mixed', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 9319769e-2210-4931-a639-0726985261ea */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('9319769e-2210-4931-a639-0726985261ea', 'F4A6814A-5E78-42DE-8B40-179001DC6F35', 3, 'NonResidential', 'NonResidential', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID a45ca1fc-5254-4b70-bdd2-541776d70ea1 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('a45ca1fc-5254-4b70-bdd2-541776d70ea1', 'F4A6814A-5E78-42DE-8B40-179001DC6F35', 4, 'OtherResidential', 'OtherResidential', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID F4A6814A-5E78-42DE-8B40-179001DC6F35 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='F4A6814A-5E78-42DE-8B40-179001DC6F35';

/* SQL text to insert entity field value with ID 2b740c2c-a246-4c9d-a508-751cd926d9b8 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('2b740c2c-a246-4c9d-a508-751cd926d9b8', '7F5234B9-5546-4165-B845-562F7915BBDA', 2, 'unverified', 'unverified', GETUTCDATE(), GETUTCDATE());

/* SQL text to update entity field value sequence */
UPDATE [${flyway:defaultSchema}].[EntityFieldValue] SET Sequence=3 WHERE ID='894996E4-588A-4D4B-A7F1-3C5AD3524B21';

/* SQL text to insert entity field value with ID 309f0d15-f7e1-4fc7-8213-57a364799c9e */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('309f0d15-f7e1-4fc7-8213-57a364799c9e', 'C8CE17FA-F479-4B7D-87DD-115C71586C0F', 1, 'N', 'N', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID d9de3cda-521d-46e3-ab0d-166676c953a2 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('d9de3cda-521d-46e3-ab0d-166676c953a2', 'C8CE17FA-F479-4B7D-87DD-115C71586C0F', 2, 'Y', 'Y', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID C8CE17FA-F479-4B7D-87DD-115C71586C0F */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='C8CE17FA-F479-4B7D-87DD-115C71586C0F';

/* SQL text to insert entity field value with ID d800ab5b-9de6-45f5-a6e5-0ea73cfe4eb4 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('d800ab5b-9de6-45f5-a6e5-0ea73cfe4eb4', '88C0A24B-C679-4EDC-89F4-21996E9D9304', 1, 'hamilton', 'hamilton', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID a6c70983-ecdd-45fb-bb9e-cdb23f224e7f */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('a6c70983-ecdd-45fb-bb9e-cdb23f224e7f', '88C0A24B-C679-4EDC-89F4-21996E9D9304', 2, 'marion', 'marion', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID c08ba95b-7686-43b6-b83e-8237d0e71fca */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('c08ba95b-7686-43b6-b83e-8237d0e71fca', '88C0A24B-C679-4EDC-89F4-21996E9D9304', 3, 'note', 'note', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID f6b239a6-9a47-4d81-9c84-c908df4050ef */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('f6b239a6-9a47-4d81-9c84-c908df4050ef', '88C0A24B-C679-4EDC-89F4-21996E9D9304', 4, 'standard', 'standard', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 88C0A24B-C679-4EDC-89F4-21996E9D9304 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='88C0A24B-C679-4EDC-89F4-21996E9D9304';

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

/* Index for Foreign Keys for ParcelTransfer */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Transfers
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key StoreID in table ParcelTransfer
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_ParcelTransfer_StoreID' 
    AND object_id = OBJECT_ID('[big_box_retail].[ParcelTransfer]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_ParcelTransfer_StoreID ON [big_box_retail].[ParcelTransfer] ([StoreID]);

/* Base View SQL for Parcel Transfers */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Transfers
-- Item: vwParcelTransfers
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Parcel Transfers
-----               SCHEMA:      big_box_retail
-----               BASE TABLE:  ParcelTransfer
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[vwParcelTransfers]', 'V') IS NOT NULL
    DROP VIEW [big_box_retail].[vwParcelTransfers];
GO

CREATE VIEW [big_box_retail].[vwParcelTransfers]
AS
SELECT
    p.*,
    bigboxretailStore_StoreID.[Brand] AS [Store]
FROM
    [big_box_retail].[ParcelTransfer] AS p
LEFT OUTER JOIN
    [big_box_retail].[Store] AS bigboxretailStore_StoreID
  ON
    [p].[StoreID] = bigboxretailStore_StoreID.[ID]
GO
GRANT SELECT ON [big_box_retail].[vwParcelTransfers] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Parcel Transfers */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Transfers
-- Item: Permissions for vwParcelTransfers
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [big_box_retail].[vwParcelTransfers] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Parcel Transfers */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Transfers
-- Item: spCreateParcelTransfer
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR ParcelTransfer
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spCreateParcelTransfer]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spCreateParcelTransfer];
GO

CREATE PROCEDURE [big_box_retail].[spCreateParcelTransfer]
    @ID uniqueidentifier = NULL,
    @StoreID_Clear bit = 0,
    @StoreID uniqueidentifier = NULL,
    @StateParcel nvarchar(30),
    @County nvarchar(50),
    @SaleDate_Clear bit = 0,
    @SaleDate date = NULL,
    @GranteeOrOwner_Clear bit = 0,
    @GranteeOrOwner nvarchar(200) = NULL,
    @DocID_Clear bit = 0,
    @DocID nvarchar(50) = NULL,
    @DeedCode_Clear bit = 0,
    @DeedCode nvarchar(10) = NULL,
    @BookPage_Clear bit = 0,
    @BookPage nvarchar(40) = NULL,
    @SalePrice_Clear bit = 0,
    @SalePrice money = NULL,
    @SalePSF_Clear bit = 0,
    @SalePSF decimal(10, 2) = NULL,
    @VacantOrImproved_Clear bit = 0,
    @VacantOrImproved nchar(1) = NULL,
    @CompQuality_Clear bit = 0,
    @CompQuality nvarchar(10) = NULL,
    @CompNote_Clear bit = 0,
    @CompNote nvarchar(300) = NULL,
    @PriceSource_Clear bit = 0,
    @PriceSource nvarchar(30) = NULL,
    @MultiParcel bit = NULL,
    @SourceFile nvarchar(300),
    @ImportedAt datetimeoffset,
    @TransferType_Clear bit = 0,
    @TransferType nvarchar(20) = NULL,
    @CountyValidFlag_Clear bit = 0,
    @CountyValidFlag nchar(1) = NULL,
    @SourceTemplate_Clear bit = 0,
    @SourceTemplate nvarchar(20) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [big_box_retail].[ParcelTransfer]
            (
                [ID],
                [StoreID],
                [StateParcel],
                [County],
                [SaleDate],
                [GranteeOrOwner],
                [DocID],
                [DeedCode],
                [BookPage],
                [SalePrice],
                [SalePSF],
                [VacantOrImproved],
                [CompQuality],
                [CompNote],
                [PriceSource],
                [MultiParcel],
                [SourceFile],
                [ImportedAt],
                [TransferType],
                [CountyValidFlag],
                [SourceTemplate]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                CASE WHEN @StoreID_Clear = 1 THEN NULL ELSE ISNULL(@StoreID, NULL) END,
                @StateParcel,
                @County,
                CASE WHEN @SaleDate_Clear = 1 THEN NULL ELSE ISNULL(@SaleDate, NULL) END,
                CASE WHEN @GranteeOrOwner_Clear = 1 THEN NULL ELSE ISNULL(@GranteeOrOwner, NULL) END,
                CASE WHEN @DocID_Clear = 1 THEN NULL ELSE ISNULL(@DocID, NULL) END,
                CASE WHEN @DeedCode_Clear = 1 THEN NULL ELSE ISNULL(@DeedCode, NULL) END,
                CASE WHEN @BookPage_Clear = 1 THEN NULL ELSE ISNULL(@BookPage, NULL) END,
                CASE WHEN @SalePrice_Clear = 1 THEN NULL ELSE ISNULL(@SalePrice, NULL) END,
                CASE WHEN @SalePSF_Clear = 1 THEN NULL ELSE ISNULL(@SalePSF, NULL) END,
                CASE WHEN @VacantOrImproved_Clear = 1 THEN NULL ELSE ISNULL(@VacantOrImproved, NULL) END,
                CASE WHEN @CompQuality_Clear = 1 THEN NULL ELSE ISNULL(@CompQuality, NULL) END,
                CASE WHEN @CompNote_Clear = 1 THEN NULL ELSE ISNULL(@CompNote, NULL) END,
                CASE WHEN @PriceSource_Clear = 1 THEN NULL ELSE ISNULL(@PriceSource, NULL) END,
                ISNULL(@MultiParcel, 0),
                @SourceFile,
                @ImportedAt,
                CASE WHEN @TransferType_Clear = 1 THEN NULL ELSE ISNULL(@TransferType, NULL) END,
                CASE WHEN @CountyValidFlag_Clear = 1 THEN NULL ELSE ISNULL(@CountyValidFlag, NULL) END,
                CASE WHEN @SourceTemplate_Clear = 1 THEN NULL ELSE ISNULL(@SourceTemplate, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [big_box_retail].[ParcelTransfer]
            (
                [StoreID],
                [StateParcel],
                [County],
                [SaleDate],
                [GranteeOrOwner],
                [DocID],
                [DeedCode],
                [BookPage],
                [SalePrice],
                [SalePSF],
                [VacantOrImproved],
                [CompQuality],
                [CompNote],
                [PriceSource],
                [MultiParcel],
                [SourceFile],
                [ImportedAt],
                [TransferType],
                [CountyValidFlag],
                [SourceTemplate]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                CASE WHEN @StoreID_Clear = 1 THEN NULL ELSE ISNULL(@StoreID, NULL) END,
                @StateParcel,
                @County,
                CASE WHEN @SaleDate_Clear = 1 THEN NULL ELSE ISNULL(@SaleDate, NULL) END,
                CASE WHEN @GranteeOrOwner_Clear = 1 THEN NULL ELSE ISNULL(@GranteeOrOwner, NULL) END,
                CASE WHEN @DocID_Clear = 1 THEN NULL ELSE ISNULL(@DocID, NULL) END,
                CASE WHEN @DeedCode_Clear = 1 THEN NULL ELSE ISNULL(@DeedCode, NULL) END,
                CASE WHEN @BookPage_Clear = 1 THEN NULL ELSE ISNULL(@BookPage, NULL) END,
                CASE WHEN @SalePrice_Clear = 1 THEN NULL ELSE ISNULL(@SalePrice, NULL) END,
                CASE WHEN @SalePSF_Clear = 1 THEN NULL ELSE ISNULL(@SalePSF, NULL) END,
                CASE WHEN @VacantOrImproved_Clear = 1 THEN NULL ELSE ISNULL(@VacantOrImproved, NULL) END,
                CASE WHEN @CompQuality_Clear = 1 THEN NULL ELSE ISNULL(@CompQuality, NULL) END,
                CASE WHEN @CompNote_Clear = 1 THEN NULL ELSE ISNULL(@CompNote, NULL) END,
                CASE WHEN @PriceSource_Clear = 1 THEN NULL ELSE ISNULL(@PriceSource, NULL) END,
                ISNULL(@MultiParcel, 0),
                @SourceFile,
                @ImportedAt,
                CASE WHEN @TransferType_Clear = 1 THEN NULL ELSE ISNULL(@TransferType, NULL) END,
                CASE WHEN @CountyValidFlag_Clear = 1 THEN NULL ELSE ISNULL(@CountyValidFlag, NULL) END,
                CASE WHEN @SourceTemplate_Clear = 1 THEN NULL ELSE ISNULL(@SourceTemplate, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [big_box_retail].[vwParcelTransfers] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [big_box_retail].[spCreateParcelTransfer] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Parcel Transfers */

GRANT EXECUTE ON [big_box_retail].[spCreateParcelTransfer] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Parcel Transfers */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Transfers
-- Item: spUpdateParcelTransfer
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR ParcelTransfer
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spUpdateParcelTransfer]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spUpdateParcelTransfer];
GO

CREATE PROCEDURE [big_box_retail].[spUpdateParcelTransfer]
    @ID uniqueidentifier,
    @StoreID_Clear bit = 0,
    @StoreID uniqueidentifier = NULL,
    @StateParcel nvarchar(30) = NULL,
    @County nvarchar(50) = NULL,
    @SaleDate_Clear bit = 0,
    @SaleDate date = NULL,
    @GranteeOrOwner_Clear bit = 0,
    @GranteeOrOwner nvarchar(200) = NULL,
    @DocID_Clear bit = 0,
    @DocID nvarchar(50) = NULL,
    @DeedCode_Clear bit = 0,
    @DeedCode nvarchar(10) = NULL,
    @BookPage_Clear bit = 0,
    @BookPage nvarchar(40) = NULL,
    @SalePrice_Clear bit = 0,
    @SalePrice money = NULL,
    @SalePSF_Clear bit = 0,
    @SalePSF decimal(10, 2) = NULL,
    @VacantOrImproved_Clear bit = 0,
    @VacantOrImproved nchar(1) = NULL,
    @CompQuality_Clear bit = 0,
    @CompQuality nvarchar(10) = NULL,
    @CompNote_Clear bit = 0,
    @CompNote nvarchar(300) = NULL,
    @PriceSource_Clear bit = 0,
    @PriceSource nvarchar(30) = NULL,
    @MultiParcel bit = NULL,
    @SourceFile nvarchar(300) = NULL,
    @ImportedAt datetimeoffset = NULL,
    @TransferType_Clear bit = 0,
    @TransferType nvarchar(20) = NULL,
    @CountyValidFlag_Clear bit = 0,
    @CountyValidFlag nchar(1) = NULL,
    @SourceTemplate_Clear bit = 0,
    @SourceTemplate nvarchar(20) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [big_box_retail].[ParcelTransfer]
    SET
        [StoreID] = CASE WHEN @StoreID_Clear = 1 THEN NULL ELSE ISNULL(@StoreID, [StoreID]) END,
        [StateParcel] = ISNULL(@StateParcel, [StateParcel]),
        [County] = ISNULL(@County, [County]),
        [SaleDate] = CASE WHEN @SaleDate_Clear = 1 THEN NULL ELSE ISNULL(@SaleDate, [SaleDate]) END,
        [GranteeOrOwner] = CASE WHEN @GranteeOrOwner_Clear = 1 THEN NULL ELSE ISNULL(@GranteeOrOwner, [GranteeOrOwner]) END,
        [DocID] = CASE WHEN @DocID_Clear = 1 THEN NULL ELSE ISNULL(@DocID, [DocID]) END,
        [DeedCode] = CASE WHEN @DeedCode_Clear = 1 THEN NULL ELSE ISNULL(@DeedCode, [DeedCode]) END,
        [BookPage] = CASE WHEN @BookPage_Clear = 1 THEN NULL ELSE ISNULL(@BookPage, [BookPage]) END,
        [SalePrice] = CASE WHEN @SalePrice_Clear = 1 THEN NULL ELSE ISNULL(@SalePrice, [SalePrice]) END,
        [SalePSF] = CASE WHEN @SalePSF_Clear = 1 THEN NULL ELSE ISNULL(@SalePSF, [SalePSF]) END,
        [VacantOrImproved] = CASE WHEN @VacantOrImproved_Clear = 1 THEN NULL ELSE ISNULL(@VacantOrImproved, [VacantOrImproved]) END,
        [CompQuality] = CASE WHEN @CompQuality_Clear = 1 THEN NULL ELSE ISNULL(@CompQuality, [CompQuality]) END,
        [CompNote] = CASE WHEN @CompNote_Clear = 1 THEN NULL ELSE ISNULL(@CompNote, [CompNote]) END,
        [PriceSource] = CASE WHEN @PriceSource_Clear = 1 THEN NULL ELSE ISNULL(@PriceSource, [PriceSource]) END,
        [MultiParcel] = ISNULL(@MultiParcel, [MultiParcel]),
        [SourceFile] = ISNULL(@SourceFile, [SourceFile]),
        [ImportedAt] = ISNULL(@ImportedAt, [ImportedAt]),
        [TransferType] = CASE WHEN @TransferType_Clear = 1 THEN NULL ELSE ISNULL(@TransferType, [TransferType]) END,
        [CountyValidFlag] = CASE WHEN @CountyValidFlag_Clear = 1 THEN NULL ELSE ISNULL(@CountyValidFlag, [CountyValidFlag]) END,
        [SourceTemplate] = CASE WHEN @SourceTemplate_Clear = 1 THEN NULL ELSE ISNULL(@SourceTemplate, [SourceTemplate]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [big_box_retail].[vwParcelTransfers] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [big_box_retail].[vwParcelTransfers]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [big_box_retail].[spUpdateParcelTransfer] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the ParcelTransfer table
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[trgUpdateParcelTransfer]', 'TR') IS NOT NULL
    DROP TRIGGER [big_box_retail].[trgUpdateParcelTransfer];
GO
CREATE TRIGGER [big_box_retail].trgUpdateParcelTransfer
ON [big_box_retail].[ParcelTransfer]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [big_box_retail].[ParcelTransfer]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [big_box_retail].[ParcelTransfer] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Parcel Transfers */

GRANT EXECUTE ON [big_box_retail].[spUpdateParcelTransfer] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Parcel Transfers */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Transfers
-- Item: spDeleteParcelTransfer
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR ParcelTransfer
------------------------------------------------------------
IF OBJECT_ID('[big_box_retail].[spDeleteParcelTransfer]', 'P') IS NOT NULL
    DROP PROCEDURE [big_box_retail].[spDeleteParcelTransfer];
GO

CREATE PROCEDURE [big_box_retail].[spDeleteParcelTransfer]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [big_box_retail].[ParcelTransfer]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [big_box_retail].[spDeleteParcelTransfer] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Parcel Transfers */

GRANT EXECUTE ON [big_box_retail].[spDeleteParcelTransfer] TO [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Store Analysis */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Store Analysis
-- Item: Permissions for vwStoreAnalysis
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [big_box_retail].[vwStoreAnalysis] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* SQL text to update entity field related entity name field map for entity field ID 4CBC0497-B995-4E96-AF26-04F4854F3755 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='4CBC0497-B995-4E96-AF26-04F4854F3755', @RelatedEntityNameFieldMap='TaxBill';

/* Index for Foreign Keys for TaxBill */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Tax Bills
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key ParcelID in table TaxBill
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_TaxBill_ParcelID' 
    AND object_id = OBJECT_ID('[indiana_tax].[TaxBill]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_TaxBill_ParcelID ON [indiana_tax].[TaxBill] ([ParcelID]);

-- Index for foreign key SourceDocumentID in table TaxBill
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_TaxBill_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[TaxBill]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_TaxBill_SourceDocumentID ON [indiana_tax].[TaxBill] ([SourceDocumentID]);

/* Base View SQL for Tax Bills */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Tax Bills
-- Item: vwTaxBills
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Tax Bills
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  TaxBill
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwTaxBills]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwTaxBills];
GO

CREATE VIEW [indiana_tax].[vwTaxBills]
AS
SELECT
    t.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel]
FROM
    [indiana_tax].[TaxBill] AS t
LEFT OUTER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [t].[ParcelID] = indianataxParcel_ParcelID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwTaxBills] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Tax Bills */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Tax Bills
-- Item: Permissions for vwTaxBills
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwTaxBills] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Tax Bills */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Tax Bills
-- Item: spCreateTaxBill
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR TaxBill
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateTaxBill]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateTaxBill];
GO

CREATE PROCEDURE [indiana_tax].[spCreateTaxBill]
    @ID uniqueidentifier = NULL,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @SourceDocumentID uniqueidentifier,
    @StateParcelNumber nvarchar(25),
    @AuditorTaxID_Clear bit = 0,
    @AuditorTaxID nvarchar(25) = NULL,
    @PropertyTypeCode_Clear bit = 0,
    @PropertyTypeCode nvarchar(1) = NULL,
    @CountyNumber int,
    @PayYear int,
    @TaxpayerName_Clear bit = 0,
    @TaxpayerName nvarchar(80) = NULL,
    @LocalTaxDistrictNumber_Clear bit = 0,
    @LocalTaxDistrictNumber nvarchar(3) = NULL,
    @GrossAssessedValue_Clear bit = 0,
    @GrossAssessedValue decimal(14, 2) = NULL,
    @NetAssessedValue_Clear bit = 0,
    @NetAssessedValue decimal(14, 2) = NULL,
    @LocalTaxRate_Clear bit = 0,
    @LocalTaxRate decimal(9, 6) = NULL,
    @GrossTaxDue_Clear bit = 0,
    @GrossTaxDue decimal(14, 2) = NULL,
    @LocalTaxRelief_Clear bit = 0,
    @LocalTaxRelief decimal(14, 2) = NULL,
    @PropertyTaxCapSavings_Clear bit = 0,
    @PropertyTaxCapSavings decimal(14, 2) = NULL,
    @TotalPropertyTaxDue_Clear bit = 0,
    @TotalPropertyTaxDue decimal(14, 2) = NULL,
    @TotalOtherCharges_Clear bit = 0,
    @TotalOtherCharges decimal(14, 2) = NULL,
    @AVSubjectTo1Pct_Clear bit = 0,
    @AVSubjectTo1Pct decimal(14, 2) = NULL,
    @AVSubjectTo2Pct_Clear bit = 0,
    @AVSubjectTo2Pct decimal(14, 2) = NULL,
    @AVSubjectTo3Pct_Clear bit = 0,
    @AVSubjectTo3Pct decimal(14, 2) = NULL,
    @AVTIF_Clear bit = 0,
    @AVTIF decimal(14, 2) = NULL,
    @StatutoryCapClass_Clear bit = 0,
    @StatutoryCapClass nvarchar(20) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[TaxBill]
            (
                [ID],
                [ParcelID],
                [SourceDocumentID],
                [StateParcelNumber],
                [AuditorTaxID],
                [PropertyTypeCode],
                [CountyNumber],
                [PayYear],
                [TaxpayerName],
                [LocalTaxDistrictNumber],
                [GrossAssessedValue],
                [NetAssessedValue],
                [LocalTaxRate],
                [GrossTaxDue],
                [LocalTaxRelief],
                [PropertyTaxCapSavings],
                [TotalPropertyTaxDue],
                [TotalOtherCharges],
                [AVSubjectTo1Pct],
                [AVSubjectTo2Pct],
                [AVSubjectTo3Pct],
                [AVTIF],
                [StatutoryCapClass]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                @SourceDocumentID,
                @StateParcelNumber,
                CASE WHEN @AuditorTaxID_Clear = 1 THEN NULL ELSE ISNULL(@AuditorTaxID, NULL) END,
                CASE WHEN @PropertyTypeCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeCode, NULL) END,
                @CountyNumber,
                @PayYear,
                CASE WHEN @TaxpayerName_Clear = 1 THEN NULL ELSE ISNULL(@TaxpayerName, NULL) END,
                CASE WHEN @LocalTaxDistrictNumber_Clear = 1 THEN NULL ELSE ISNULL(@LocalTaxDistrictNumber, NULL) END,
                CASE WHEN @GrossAssessedValue_Clear = 1 THEN NULL ELSE ISNULL(@GrossAssessedValue, NULL) END,
                CASE WHEN @NetAssessedValue_Clear = 1 THEN NULL ELSE ISNULL(@NetAssessedValue, NULL) END,
                CASE WHEN @LocalTaxRate_Clear = 1 THEN NULL ELSE ISNULL(@LocalTaxRate, NULL) END,
                CASE WHEN @GrossTaxDue_Clear = 1 THEN NULL ELSE ISNULL(@GrossTaxDue, NULL) END,
                CASE WHEN @LocalTaxRelief_Clear = 1 THEN NULL ELSE ISNULL(@LocalTaxRelief, NULL) END,
                CASE WHEN @PropertyTaxCapSavings_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTaxCapSavings, NULL) END,
                CASE WHEN @TotalPropertyTaxDue_Clear = 1 THEN NULL ELSE ISNULL(@TotalPropertyTaxDue, NULL) END,
                CASE WHEN @TotalOtherCharges_Clear = 1 THEN NULL ELSE ISNULL(@TotalOtherCharges, NULL) END,
                CASE WHEN @AVSubjectTo1Pct_Clear = 1 THEN NULL ELSE ISNULL(@AVSubjectTo1Pct, NULL) END,
                CASE WHEN @AVSubjectTo2Pct_Clear = 1 THEN NULL ELSE ISNULL(@AVSubjectTo2Pct, NULL) END,
                CASE WHEN @AVSubjectTo3Pct_Clear = 1 THEN NULL ELSE ISNULL(@AVSubjectTo3Pct, NULL) END,
                CASE WHEN @AVTIF_Clear = 1 THEN NULL ELSE ISNULL(@AVTIF, NULL) END,
                CASE WHEN @StatutoryCapClass_Clear = 1 THEN NULL ELSE ISNULL(@StatutoryCapClass, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[TaxBill]
            (
                [ParcelID],
                [SourceDocumentID],
                [StateParcelNumber],
                [AuditorTaxID],
                [PropertyTypeCode],
                [CountyNumber],
                [PayYear],
                [TaxpayerName],
                [LocalTaxDistrictNumber],
                [GrossAssessedValue],
                [NetAssessedValue],
                [LocalTaxRate],
                [GrossTaxDue],
                [LocalTaxRelief],
                [PropertyTaxCapSavings],
                [TotalPropertyTaxDue],
                [TotalOtherCharges],
                [AVSubjectTo1Pct],
                [AVSubjectTo2Pct],
                [AVSubjectTo3Pct],
                [AVTIF],
                [StatutoryCapClass]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, NULL) END,
                @SourceDocumentID,
                @StateParcelNumber,
                CASE WHEN @AuditorTaxID_Clear = 1 THEN NULL ELSE ISNULL(@AuditorTaxID, NULL) END,
                CASE WHEN @PropertyTypeCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeCode, NULL) END,
                @CountyNumber,
                @PayYear,
                CASE WHEN @TaxpayerName_Clear = 1 THEN NULL ELSE ISNULL(@TaxpayerName, NULL) END,
                CASE WHEN @LocalTaxDistrictNumber_Clear = 1 THEN NULL ELSE ISNULL(@LocalTaxDistrictNumber, NULL) END,
                CASE WHEN @GrossAssessedValue_Clear = 1 THEN NULL ELSE ISNULL(@GrossAssessedValue, NULL) END,
                CASE WHEN @NetAssessedValue_Clear = 1 THEN NULL ELSE ISNULL(@NetAssessedValue, NULL) END,
                CASE WHEN @LocalTaxRate_Clear = 1 THEN NULL ELSE ISNULL(@LocalTaxRate, NULL) END,
                CASE WHEN @GrossTaxDue_Clear = 1 THEN NULL ELSE ISNULL(@GrossTaxDue, NULL) END,
                CASE WHEN @LocalTaxRelief_Clear = 1 THEN NULL ELSE ISNULL(@LocalTaxRelief, NULL) END,
                CASE WHEN @PropertyTaxCapSavings_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTaxCapSavings, NULL) END,
                CASE WHEN @TotalPropertyTaxDue_Clear = 1 THEN NULL ELSE ISNULL(@TotalPropertyTaxDue, NULL) END,
                CASE WHEN @TotalOtherCharges_Clear = 1 THEN NULL ELSE ISNULL(@TotalOtherCharges, NULL) END,
                CASE WHEN @AVSubjectTo1Pct_Clear = 1 THEN NULL ELSE ISNULL(@AVSubjectTo1Pct, NULL) END,
                CASE WHEN @AVSubjectTo2Pct_Clear = 1 THEN NULL ELSE ISNULL(@AVSubjectTo2Pct, NULL) END,
                CASE WHEN @AVSubjectTo3Pct_Clear = 1 THEN NULL ELSE ISNULL(@AVSubjectTo3Pct, NULL) END,
                CASE WHEN @AVTIF_Clear = 1 THEN NULL ELSE ISNULL(@AVTIF, NULL) END,
                CASE WHEN @StatutoryCapClass_Clear = 1 THEN NULL ELSE ISNULL(@StatutoryCapClass, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwTaxBills] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateTaxBill] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Tax Bills */

GRANT EXECUTE ON [indiana_tax].[spCreateTaxBill] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Tax Bills */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Tax Bills
-- Item: spUpdateTaxBill
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR TaxBill
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateTaxBill]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateTaxBill];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateTaxBill]
    @ID uniqueidentifier,
    @ParcelID_Clear bit = 0,
    @ParcelID uniqueidentifier = NULL,
    @SourceDocumentID uniqueidentifier = NULL,
    @StateParcelNumber nvarchar(25) = NULL,
    @AuditorTaxID_Clear bit = 0,
    @AuditorTaxID nvarchar(25) = NULL,
    @PropertyTypeCode_Clear bit = 0,
    @PropertyTypeCode nvarchar(1) = NULL,
    @CountyNumber int = NULL,
    @PayYear int = NULL,
    @TaxpayerName_Clear bit = 0,
    @TaxpayerName nvarchar(80) = NULL,
    @LocalTaxDistrictNumber_Clear bit = 0,
    @LocalTaxDistrictNumber nvarchar(3) = NULL,
    @GrossAssessedValue_Clear bit = 0,
    @GrossAssessedValue decimal(14, 2) = NULL,
    @NetAssessedValue_Clear bit = 0,
    @NetAssessedValue decimal(14, 2) = NULL,
    @LocalTaxRate_Clear bit = 0,
    @LocalTaxRate decimal(9, 6) = NULL,
    @GrossTaxDue_Clear bit = 0,
    @GrossTaxDue decimal(14, 2) = NULL,
    @LocalTaxRelief_Clear bit = 0,
    @LocalTaxRelief decimal(14, 2) = NULL,
    @PropertyTaxCapSavings_Clear bit = 0,
    @PropertyTaxCapSavings decimal(14, 2) = NULL,
    @TotalPropertyTaxDue_Clear bit = 0,
    @TotalPropertyTaxDue decimal(14, 2) = NULL,
    @TotalOtherCharges_Clear bit = 0,
    @TotalOtherCharges decimal(14, 2) = NULL,
    @AVSubjectTo1Pct_Clear bit = 0,
    @AVSubjectTo1Pct decimal(14, 2) = NULL,
    @AVSubjectTo2Pct_Clear bit = 0,
    @AVSubjectTo2Pct decimal(14, 2) = NULL,
    @AVSubjectTo3Pct_Clear bit = 0,
    @AVSubjectTo3Pct decimal(14, 2) = NULL,
    @AVTIF_Clear bit = 0,
    @AVTIF decimal(14, 2) = NULL,
    @StatutoryCapClass_Clear bit = 0,
    @StatutoryCapClass nvarchar(20) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[TaxBill]
    SET
        [ParcelID] = CASE WHEN @ParcelID_Clear = 1 THEN NULL ELSE ISNULL(@ParcelID, [ParcelID]) END,
        [SourceDocumentID] = ISNULL(@SourceDocumentID, [SourceDocumentID]),
        [StateParcelNumber] = ISNULL(@StateParcelNumber, [StateParcelNumber]),
        [AuditorTaxID] = CASE WHEN @AuditorTaxID_Clear = 1 THEN NULL ELSE ISNULL(@AuditorTaxID, [AuditorTaxID]) END,
        [PropertyTypeCode] = CASE WHEN @PropertyTypeCode_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTypeCode, [PropertyTypeCode]) END,
        [CountyNumber] = ISNULL(@CountyNumber, [CountyNumber]),
        [PayYear] = ISNULL(@PayYear, [PayYear]),
        [TaxpayerName] = CASE WHEN @TaxpayerName_Clear = 1 THEN NULL ELSE ISNULL(@TaxpayerName, [TaxpayerName]) END,
        [LocalTaxDistrictNumber] = CASE WHEN @LocalTaxDistrictNumber_Clear = 1 THEN NULL ELSE ISNULL(@LocalTaxDistrictNumber, [LocalTaxDistrictNumber]) END,
        [GrossAssessedValue] = CASE WHEN @GrossAssessedValue_Clear = 1 THEN NULL ELSE ISNULL(@GrossAssessedValue, [GrossAssessedValue]) END,
        [NetAssessedValue] = CASE WHEN @NetAssessedValue_Clear = 1 THEN NULL ELSE ISNULL(@NetAssessedValue, [NetAssessedValue]) END,
        [LocalTaxRate] = CASE WHEN @LocalTaxRate_Clear = 1 THEN NULL ELSE ISNULL(@LocalTaxRate, [LocalTaxRate]) END,
        [GrossTaxDue] = CASE WHEN @GrossTaxDue_Clear = 1 THEN NULL ELSE ISNULL(@GrossTaxDue, [GrossTaxDue]) END,
        [LocalTaxRelief] = CASE WHEN @LocalTaxRelief_Clear = 1 THEN NULL ELSE ISNULL(@LocalTaxRelief, [LocalTaxRelief]) END,
        [PropertyTaxCapSavings] = CASE WHEN @PropertyTaxCapSavings_Clear = 1 THEN NULL ELSE ISNULL(@PropertyTaxCapSavings, [PropertyTaxCapSavings]) END,
        [TotalPropertyTaxDue] = CASE WHEN @TotalPropertyTaxDue_Clear = 1 THEN NULL ELSE ISNULL(@TotalPropertyTaxDue, [TotalPropertyTaxDue]) END,
        [TotalOtherCharges] = CASE WHEN @TotalOtherCharges_Clear = 1 THEN NULL ELSE ISNULL(@TotalOtherCharges, [TotalOtherCharges]) END,
        [AVSubjectTo1Pct] = CASE WHEN @AVSubjectTo1Pct_Clear = 1 THEN NULL ELSE ISNULL(@AVSubjectTo1Pct, [AVSubjectTo1Pct]) END,
        [AVSubjectTo2Pct] = CASE WHEN @AVSubjectTo2Pct_Clear = 1 THEN NULL ELSE ISNULL(@AVSubjectTo2Pct, [AVSubjectTo2Pct]) END,
        [AVSubjectTo3Pct] = CASE WHEN @AVSubjectTo3Pct_Clear = 1 THEN NULL ELSE ISNULL(@AVSubjectTo3Pct, [AVSubjectTo3Pct]) END,
        [AVTIF] = CASE WHEN @AVTIF_Clear = 1 THEN NULL ELSE ISNULL(@AVTIF, [AVTIF]) END,
        [StatutoryCapClass] = CASE WHEN @StatutoryCapClass_Clear = 1 THEN NULL ELSE ISNULL(@StatutoryCapClass, [StatutoryCapClass]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwTaxBills] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwTaxBills]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateTaxBill] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the TaxBill table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateTaxBill]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateTaxBill];
GO
CREATE TRIGGER [indiana_tax].trgUpdateTaxBill
ON [indiana_tax].[TaxBill]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[TaxBill]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[TaxBill] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Tax Bills */

GRANT EXECUTE ON [indiana_tax].[spUpdateTaxBill] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Tax Bills */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Tax Bills
-- Item: spDeleteTaxBill
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR TaxBill
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteTaxBill]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteTaxBill];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteTaxBill]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[TaxBill]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteTaxBill] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Tax Bills */

GRANT EXECUTE ON [indiana_tax].[spDeleteTaxBill] TO [cdp_Developer], [cdp_Integration];

/* Base View SQL for Tax Adjustments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Tax Adjustments
-- Item: vwTaxAdjustments
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Tax Adjustments
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  TaxAdjustment
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwTaxAdjustments]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwTaxAdjustments];
GO

CREATE VIEW [indiana_tax].[vwTaxAdjustments]
AS
SELECT
    t.*,
    indianataxTaxBill_TaxBillID.[StateParcelNumber] AS [TaxBill]
FROM
    [indiana_tax].[TaxAdjustment] AS t
INNER JOIN
    [indiana_tax].[TaxBill] AS indianataxTaxBill_TaxBillID
  ON
    [t].[TaxBillID] = indianataxTaxBill_TaxBillID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwTaxAdjustments] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Tax Adjustments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Tax Adjustments
-- Item: Permissions for vwTaxAdjustments
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwTaxAdjustments] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Tax Adjustments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Tax Adjustments
-- Item: spCreateTaxAdjustment
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR TaxAdjustment
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateTaxAdjustment]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateTaxAdjustment];
GO

CREATE PROCEDURE [indiana_tax].[spCreateTaxAdjustment]
    @ID uniqueidentifier = NULL,
    @TaxBillID uniqueidentifier,
    @SourceDocumentID uniqueidentifier,
    @AdjustmentInstanceNumber int,
    @AdjustmentType nvarchar(1),
    @AdjustmentCode nvarchar(2),
    @TotalAdjustmentAmount_Clear bit = 0,
    @TotalAdjustmentAmount decimal(14, 2) = NULL,
    @AmountSubjectTo1Pct_Clear bit = 0,
    @AmountSubjectTo1Pct decimal(14, 2) = NULL,
    @AmountSubjectTo2Pct_Clear bit = 0,
    @AmountSubjectTo2Pct decimal(14, 2) = NULL,
    @AmountSubjectTo3Pct_Clear bit = 0,
    @AmountSubjectTo3Pct decimal(14, 2) = NULL,
    @StartingYear_Clear bit = 0,
    @StartingYear int = NULL,
    @NumberOfYears_Clear bit = 0,
    @NumberOfYears int = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[TaxAdjustment]
            (
                [ID],
                [TaxBillID],
                [SourceDocumentID],
                [AdjustmentInstanceNumber],
                [AdjustmentType],
                [AdjustmentCode],
                [TotalAdjustmentAmount],
                [AmountSubjectTo1Pct],
                [AmountSubjectTo2Pct],
                [AmountSubjectTo3Pct],
                [StartingYear],
                [NumberOfYears]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @TaxBillID,
                @SourceDocumentID,
                @AdjustmentInstanceNumber,
                @AdjustmentType,
                @AdjustmentCode,
                CASE WHEN @TotalAdjustmentAmount_Clear = 1 THEN NULL ELSE ISNULL(@TotalAdjustmentAmount, NULL) END,
                CASE WHEN @AmountSubjectTo1Pct_Clear = 1 THEN NULL ELSE ISNULL(@AmountSubjectTo1Pct, NULL) END,
                CASE WHEN @AmountSubjectTo2Pct_Clear = 1 THEN NULL ELSE ISNULL(@AmountSubjectTo2Pct, NULL) END,
                CASE WHEN @AmountSubjectTo3Pct_Clear = 1 THEN NULL ELSE ISNULL(@AmountSubjectTo3Pct, NULL) END,
                CASE WHEN @StartingYear_Clear = 1 THEN NULL ELSE ISNULL(@StartingYear, NULL) END,
                CASE WHEN @NumberOfYears_Clear = 1 THEN NULL ELSE ISNULL(@NumberOfYears, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[TaxAdjustment]
            (
                [TaxBillID],
                [SourceDocumentID],
                [AdjustmentInstanceNumber],
                [AdjustmentType],
                [AdjustmentCode],
                [TotalAdjustmentAmount],
                [AmountSubjectTo1Pct],
                [AmountSubjectTo2Pct],
                [AmountSubjectTo3Pct],
                [StartingYear],
                [NumberOfYears]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @TaxBillID,
                @SourceDocumentID,
                @AdjustmentInstanceNumber,
                @AdjustmentType,
                @AdjustmentCode,
                CASE WHEN @TotalAdjustmentAmount_Clear = 1 THEN NULL ELSE ISNULL(@TotalAdjustmentAmount, NULL) END,
                CASE WHEN @AmountSubjectTo1Pct_Clear = 1 THEN NULL ELSE ISNULL(@AmountSubjectTo1Pct, NULL) END,
                CASE WHEN @AmountSubjectTo2Pct_Clear = 1 THEN NULL ELSE ISNULL(@AmountSubjectTo2Pct, NULL) END,
                CASE WHEN @AmountSubjectTo3Pct_Clear = 1 THEN NULL ELSE ISNULL(@AmountSubjectTo3Pct, NULL) END,
                CASE WHEN @StartingYear_Clear = 1 THEN NULL ELSE ISNULL(@StartingYear, NULL) END,
                CASE WHEN @NumberOfYears_Clear = 1 THEN NULL ELSE ISNULL(@NumberOfYears, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwTaxAdjustments] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateTaxAdjustment] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Tax Adjustments */

GRANT EXECUTE ON [indiana_tax].[spCreateTaxAdjustment] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Tax Adjustments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Tax Adjustments
-- Item: spUpdateTaxAdjustment
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR TaxAdjustment
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateTaxAdjustment]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateTaxAdjustment];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateTaxAdjustment]
    @ID uniqueidentifier,
    @TaxBillID uniqueidentifier = NULL,
    @SourceDocumentID uniqueidentifier = NULL,
    @AdjustmentInstanceNumber int = NULL,
    @AdjustmentType nvarchar(1) = NULL,
    @AdjustmentCode nvarchar(2) = NULL,
    @TotalAdjustmentAmount_Clear bit = 0,
    @TotalAdjustmentAmount decimal(14, 2) = NULL,
    @AmountSubjectTo1Pct_Clear bit = 0,
    @AmountSubjectTo1Pct decimal(14, 2) = NULL,
    @AmountSubjectTo2Pct_Clear bit = 0,
    @AmountSubjectTo2Pct decimal(14, 2) = NULL,
    @AmountSubjectTo3Pct_Clear bit = 0,
    @AmountSubjectTo3Pct decimal(14, 2) = NULL,
    @StartingYear_Clear bit = 0,
    @StartingYear int = NULL,
    @NumberOfYears_Clear bit = 0,
    @NumberOfYears int = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[TaxAdjustment]
    SET
        [TaxBillID] = ISNULL(@TaxBillID, [TaxBillID]),
        [SourceDocumentID] = ISNULL(@SourceDocumentID, [SourceDocumentID]),
        [AdjustmentInstanceNumber] = ISNULL(@AdjustmentInstanceNumber, [AdjustmentInstanceNumber]),
        [AdjustmentType] = ISNULL(@AdjustmentType, [AdjustmentType]),
        [AdjustmentCode] = ISNULL(@AdjustmentCode, [AdjustmentCode]),
        [TotalAdjustmentAmount] = CASE WHEN @TotalAdjustmentAmount_Clear = 1 THEN NULL ELSE ISNULL(@TotalAdjustmentAmount, [TotalAdjustmentAmount]) END,
        [AmountSubjectTo1Pct] = CASE WHEN @AmountSubjectTo1Pct_Clear = 1 THEN NULL ELSE ISNULL(@AmountSubjectTo1Pct, [AmountSubjectTo1Pct]) END,
        [AmountSubjectTo2Pct] = CASE WHEN @AmountSubjectTo2Pct_Clear = 1 THEN NULL ELSE ISNULL(@AmountSubjectTo2Pct, [AmountSubjectTo2Pct]) END,
        [AmountSubjectTo3Pct] = CASE WHEN @AmountSubjectTo3Pct_Clear = 1 THEN NULL ELSE ISNULL(@AmountSubjectTo3Pct, [AmountSubjectTo3Pct]) END,
        [StartingYear] = CASE WHEN @StartingYear_Clear = 1 THEN NULL ELSE ISNULL(@StartingYear, [StartingYear]) END,
        [NumberOfYears] = CASE WHEN @NumberOfYears_Clear = 1 THEN NULL ELSE ISNULL(@NumberOfYears, [NumberOfYears]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwTaxAdjustments] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwTaxAdjustments]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateTaxAdjustment] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the TaxAdjustment table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateTaxAdjustment]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateTaxAdjustment];
GO
CREATE TRIGGER [indiana_tax].trgUpdateTaxAdjustment
ON [indiana_tax].[TaxAdjustment]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[TaxAdjustment]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[TaxAdjustment] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Tax Adjustments */

GRANT EXECUTE ON [indiana_tax].[spUpdateTaxAdjustment] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Tax Adjustments */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Tax Adjustments
-- Item: spDeleteTaxAdjustment
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR TaxAdjustment
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteTaxAdjustment]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteTaxAdjustment];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteTaxAdjustment]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[TaxAdjustment]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteTaxAdjustment] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Tax Adjustments */

GRANT EXECUTE ON [indiana_tax].[spDeleteTaxAdjustment] TO [cdp_Developer], [cdp_Integration];

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '2F718067-705C-4665-9544-71F008B52A2F'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '2A3B6A4C-D850-4F4E-83E2-434132439C69'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '2F718067-705C-4665-9544-71F008B52A2F'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 24 fields */

-- UPDATE Entity Field Category Info Parcel Transfers.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'EF45907E-4A73-48B2-8186-E59DD1A65E1B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.StateParcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '20C666FB-D445-4EB6-9A35-3FDF0C31E57E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.County 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '97846F6D-2665-41C5-AB8C-DFCDE35042C4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.DocID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2A3B6A4C-D850-4F4E-83E2-434132439C69' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.BookPage 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B0A6EE85-5095-482B-B252-2E5AE50D032B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.StoreID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CB736ACC-08F7-4AB5-B840-BF659EC21E2A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.Store 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4FD3D4F6-E27D-4D2A-A44F-6B3C3D86BD23' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.SaleDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5E81EC4D-320D-4C6F-8DB4-EDA31D91BB4B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.GranteeOrOwner 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '72D3DC88-7DE9-4DE0-AEB8-A32FAD5CC444' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.DeedCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '2F718067-705C-4665-9544-71F008B52A2F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.TransferType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Transfer Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5F59B3F5-656E-4A35-BBFC-077D931B4784' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.VacantOrImproved 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4A1B8519-0174-4C7F-A010-FC83529CCA9C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.MultiParcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'DA08BCD8-EE52-4B2C-BDFB-3A8ACB01D7A2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.SalePrice 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7DE91429-7A39-403C-8D78-351630D2204E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.SalePSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Price Per Square Foot',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '96B0D04A-BD35-498B-87CC-BFC0EFD8A56D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.PriceSource 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '37FD9762-33B3-4411-BA0F-A951424AF3EA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.CompQuality 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '7F5234B9-5546-4165-B845-562F7915BBDA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.CompNote 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Comparable Note',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '48DCDBB1-7399-4DDA-915E-EA1862409D35' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.CountyValidFlag 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Comparability Assessment',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C8CE17FA-F479-4B7D-87DD-115C71586C0F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.SourceFile 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F9199643-1F69-4A1D-A90A-A573D5F8041B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.SourceTemplate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Source Documentation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '88C0A24B-C679-4EDC-89F4-21996E9D9304' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.ImportedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C3F261D1-8000-4B72-9202-9C0E1CE4382F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '91B94ACA-4F1C-4386-A710-D30214F5A380' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '40516B73-BA5A-4C36-94B4-DC9129A26D33' AND AutoUpdateCategory = 1;

/* Set categories for 26 fields */

-- UPDATE Entity Field Category Info Tax Bills.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '572B9C0C-9E48-4F52-B1ED-ECF1E51F3CEC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1B2C252B-1383-40D4-93F8-2E755B806FD6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '506D4EEF-B0B5-4632-AF2D-D6410ECA6DA2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BFBC89F3-6F7F-4BF3-A1AF-426D17DBB01A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '074F3D75-B659-43C7-B9DC-D63949209605' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.StateParcelNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '74322DD6-95AC-4FBE-B85A-D44D732FCA8A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.AuditorTaxID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = 'C9F0CCE1-DF14-4FD0-BD55-4C76619A4C08' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.PropertyTypeCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '0938E3AD-166A-4BF7-9C3A-CCBF317D4607' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Reference',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D3FDC9CC-F751-4B89-8B41-64EFC9E66237' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.CountyNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '90C149E2-6E30-467C-9B3C-CFFF16A554C7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.PayYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9D793160-D02F-4E46-B2AB-3A477E873139' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.TaxpayerName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C164AF9B-1D45-47D5-A5E6-D7D30A6427E1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.LocalTaxDistrictNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '3198D470-8FF6-4E4E-8AE7-3A48EBC854A0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.GrossAssessedValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6344CA3B-C9C3-4925-93B1-874897E8A95F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.NetAssessedValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F378C1DD-2988-48BD-978C-8E2ABBCF10F0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.AVSubjectTo1Pct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3192E807-336B-4CAC-809E-1CD3DE79BACD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.AVSubjectTo2Pct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B4C67139-6837-4403-A0A7-24AD21097A05' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.AVSubjectTo3Pct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E0330F7E-770A-4197-A48B-04E72A28EF55' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.AVTIF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5F088DE9-770C-484B-8A0B-E6B2F2FA319A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.LocalTaxRate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D430F001-3A73-4E4F-983D-2C26CD7DC173' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.GrossTaxDue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '42A18F85-BC47-444A-A155-BF8CA4F24562' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.LocalTaxRelief 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '80C81018-C546-4C84-A823-F51CE10F845A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.PropertyTaxCapSavings 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5634F232-84E2-4D17-941F-7E51F28C421D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.TotalPropertyTaxDue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2C90D25D-D730-425C-9E04-A3FD81C431A5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.TotalOtherCharges 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '44E49E29-8ED0-4AA5-B71B-5052C9EF446B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.StatutoryCapClass 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment and Valuation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F4A6814A-5E78-42DE-8B40-179001DC6F35' AND AutoUpdateCategory = 1;

