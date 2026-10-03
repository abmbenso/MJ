/* SQL text to insert 5 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '275f34d6-86d4-4a81-a3e2-7d582e351789' OR (EntityID = '79D4E13E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'AsNoticedValue')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '275f34d6-86d4-4a81-a3e2-7d582e351789',
            '79D4E13E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Parcel Appeal Statuses
            100035,
            'AsNoticedValue',
            'As Noticed Value',
            NULL,
            'decimal',
            9,
            18,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f5f17e5a-38a5-400d-9efa-095fe54c012d' OR (EntityID = '79D4E13E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'FinalValue')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            'f5f17e5a-38a5-400d-9efa-095fe54c012d',
            '79D4E13E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Parcel Appeal Statuses
            100036,
            'FinalValue',
            'Final Value',
            NULL,
            'decimal',
            9,
            18,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '880a597e-4584-47c5-b996-93c146da8249' OR (EntityID = '79D4E13E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'CountyNumber')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '880a597e-4584-47c5-b996-93c146da8249',
            '79D4E13E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Parcel Appeal Statuses
            100037,
            'CountyNumber',
            'County Number',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1c740f2a-6094-4b99-a755-0ad5ec5d0cc5' OR (EntityID = '79D4E13E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'BoardSourceURL')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '1c740f2a-6094-4b99-a755-0ad5ec5d0cc5',
            '79D4E13E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Parcel Appeal Statuses
            100038,
            'BoardSourceURL',
            'Board Source URL',
            NULL,
            'nvarchar',
            2000,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '97c91b12-1c44-4776-849e-b0592522030d' OR (EntityID = '79D4E13E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'ListSourceTitle')) BEGIN
         INSERT INTO [${flyway:defaultSchema}].[EntityField]
         (
            [ID],
            [EntityID],
            [Sequence],
            [Name],
            [DisplayName],
            [Description],
            [Type],
            [Length],
            [Precision],
            [Scale],
            [AllowsNull],
            [DefaultValue],
            [AutoIncrement],
            [AllowUpdateAPI],
            [IsVirtual],
            [IsComputed],
            [RelatedEntityID],
            [RelatedEntityFieldName],
            [IsNameField],
            [IncludeInUserSearchAPI],
            [IncludeRelatedEntityNameFieldInBaseView],
            [DefaultInView],
            [IsPrimaryKey],
            [IsUnique],
            [RelatedEntityDisplayType],
            [__mj_CreatedAt],
            [__mj_UpdatedAt]
         )
         VALUES
         (
            '97c91b12-1c44-4776-849e-b0592522030d',
            '79D4E13E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Parcel Appeal Statuses
            100039,
            'ListSourceTitle',
            'List Source Title',
            NULL,
            'nvarchar',
            1000,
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

/* SQL text to update virtual entity field AsNoticedValue for entity Parcel Appeal Statuses */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=18,
                                    Type='decimal',
                                    AllowsNull=1,
                                    
                                    Length=9,
                                    Precision=18,
                                    Scale=2
                                  WHERE
                                    ID = '275F34D6-86D4-4A81-A3E2-7D582E351789';

/* SQL text to update virtual entity field FinalValue for entity Parcel Appeal Statuses */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=19,
                                    Type='decimal',
                                    AllowsNull=1,
                                    
                                    Length=9,
                                    Precision=18,
                                    Scale=2
                                  WHERE
                                    ID = 'F5F17E5A-38A5-400D-9EFA-095FE54C012D';

/* SQL text to update virtual entity field CountyNumber for entity Parcel Appeal Statuses */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=20,
                                    Type='smallint',
                                    AllowsNull=0,
                                    
                                    Length=2,
                                    Precision=5,
                                    Scale=0
                                  WHERE
                                    ID = '880A597E-4584-47C5-B996-93C146DA8249';

/* SQL text to update virtual entity field BoardSourceURL for entity Parcel Appeal Statuses */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=21,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=2000,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = '1C740F2A-6094-4B99-A755-0AD5EC5D0CC5';

/* SQL text to update virtual entity field ListSourceTitle for entity Parcel Appeal Statuses */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=22,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=1000,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = '97C91B12-1C44-4776-849E-B0592522030D';

/* SQL text to update virtual entity updated date for Parcel Appeal Statuses */
UPDATE [${flyway:defaultSchema}].[Entity] SET [__mj_UpdatedAt]=GETUTCDATE() WHERE ID='79D4E13E-F36B-1410-8D3F-00F6C896F66E';

/* Base View Permissions SQL for Parcel Appeal Statuses */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Parcel Appeal Statuses
-- Item: Permissions for vwParcelAppealStatus
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwParcelAppealStatus] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

