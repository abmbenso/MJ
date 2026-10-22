/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6880d750-7bd2-42c8-8a3b-00ab23244f8f' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'BuildingsOnParcel')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '6880d750-7bd2-42c8-8a3b-00ab23244f8f',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100050,
            'BuildingsOnParcel',
            'Buildings On Parcel',
            'How many separate buildings stand on this parcel, from the latest card year only. Counting across years double-counts: one Best Buy parcel shows four "building" rows that are the same 50,000 sf store re-stated on four successive cards. More than one building means the sale price covers more than one, so the $/SF is a blend.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9e112d27-3ea3-4a39-bfb3-aef6b52e3772' OR (EntityID = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND Name = 'PossibleLeasedFee')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '9e112d27-3ea3-4a39-bfb3-aef6b52e3772',
            '9535EB45-1CCB-4543-859C-3F13CA270E52', -- Entity: Parcel Transfers
            100051,
            'PossibleLeasedFee',
            'Possible Leased Fee',
            'Set where a sale on a clean single-building parcel priced above $100/SF - usually a net-leased credit tenant trading on its income stream rather than the real estate, which is the transaction type the dark-store argument exists to answer. DELIBERATELY A FLAG, NOT AN EXCLUSION: these rows still count toward the comparable set, because leased-fee is an argument to make with evidence rather than something to infer from a price. Setting the 10 flagged sales aside moves the usable median from $38.86 to $35.33/SF - which is why the decision belongs to the reader, not the parser.',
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
    @SourceTemplate nvarchar(20) = NULL,
    @BuildingsOnParcel_Clear bit = 0,
    @BuildingsOnParcel int = NULL,
    @PossibleLeasedFee bit = NULL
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
                [SourceTemplate],
                [BuildingsOnParcel],
                [PossibleLeasedFee]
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
                CASE WHEN @SourceTemplate_Clear = 1 THEN NULL ELSE ISNULL(@SourceTemplate, NULL) END,
                CASE WHEN @BuildingsOnParcel_Clear = 1 THEN NULL ELSE ISNULL(@BuildingsOnParcel, NULL) END,
                ISNULL(@PossibleLeasedFee, 0)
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
                [SourceTemplate],
                [BuildingsOnParcel],
                [PossibleLeasedFee]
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
                CASE WHEN @SourceTemplate_Clear = 1 THEN NULL ELSE ISNULL(@SourceTemplate, NULL) END,
                CASE WHEN @BuildingsOnParcel_Clear = 1 THEN NULL ELSE ISNULL(@BuildingsOnParcel, NULL) END,
                ISNULL(@PossibleLeasedFee, 0)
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
    @SourceTemplate nvarchar(20) = NULL,
    @BuildingsOnParcel_Clear bit = 0,
    @BuildingsOnParcel int = NULL,
    @PossibleLeasedFee bit = NULL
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
        [SourceTemplate] = CASE WHEN @SourceTemplate_Clear = 1 THEN NULL ELSE ISNULL(@SourceTemplate, [SourceTemplate]) END,
        [BuildingsOnParcel] = CASE WHEN @BuildingsOnParcel_Clear = 1 THEN NULL ELSE ISNULL(@BuildingsOnParcel, [BuildingsOnParcel]) END,
        [PossibleLeasedFee] = ISNULL(@PossibleLeasedFee, [PossibleLeasedFee])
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

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '7F5234B9-5546-4165-B845-562F7915BBDA'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'B0A6EE85-5095-482B-B252-2E5AE50D032B'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '2A3B6A4C-D850-4F4E-83E2-434132439C69'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 26 fields */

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
   DisplayName = 'Store ID',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CB736ACC-08F7-4AB5-B840-BF659EC21E2A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.Store 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Store',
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
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2F718067-705C-4665-9544-71F008B52A2F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.TransferType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5F59B3F5-656E-4A35-BBFC-077D931B4784' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.VacantOrImproved 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   DisplayName = 'Property Condition',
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
   DisplayName = 'Sale Price per Square Foot',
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
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '48DCDBB1-7399-4DDA-915E-EA1862409D35' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.CountyValidFlag 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C8CE17FA-F479-4B7D-87DD-115C71586C0F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.PossibleLeasedFee 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Comparability Assessment',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9E112D27-3EA3-4A39-BFB3-AEF6B52E3772' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Parcel Transfers.BuildingsOnParcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Buildings on Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6880D750-7BD2-42C8-8A3B-00AB23244F8F' AND AutoUpdateCategory = 1;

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

/* Update FieldCategoryInfo setting for entity */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Property Characteristics":{"icon":"fa fa-building","description":"Physical characteristics of the property at time of transfer"}}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND [Name] = 'FieldCategoryInfo';

/* Update FieldCategoryIcons setting (legacy) */

               UPDATE [${flyway:defaultSchema}].[EntitySetting]
               SET [Value] = '{"Property Characteristics":"fa fa-building"}', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [EntityID] = '9535EB45-1CCB-4543-859C-3F13CA270E52' AND [Name] = 'FieldCategoryIcons';

