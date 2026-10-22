/* SQL text to insert 2 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9e56f9fc-2c71-4acb-b9f4-af7231fc0bd4' OR (EntityID = '57B1433E-F36B-1410-8D36-00F6C896F66E' AND Name = 'YearBuilt')) BEGIN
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
            '9e56f9fc-2c71-4acb-b9f4-af7231fc0bd4',
            '57B1433E-F36B-1410-8D36-00F6C896F66E', -- Entity: Store Analysis
            200150,
            'YearBuilt',
            'Year Built',
            'Year the primary structure was originally constructed. Named with "Year" deliberately: MJ Explorer decides how a number renders from its SQL type plus its field name, and only a name matching /year/i is rendered as a plain year rather than a comma-grouped integer. See Indiana_Tax_Expert/docs/NUMBER_FORMATTING.md.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '002c4d30-b378-4379-a1a7-80a2df2fbaca' OR (EntityID = '08F2AC3F-F36B-1410-8D36-00F6C896F66E' AND Name = 'YearBuilt')) BEGIN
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
            '002c4d30-b378-4379-a1a7-80a2df2fbaca',
            '08F2AC3F-F36B-1410-8D36-00F6C896F66E', -- Entity: Store Year
            100047,
            'YearBuilt',
            'Year Built',
            'Year the primary structure was originally constructed. Named with "Year" deliberately — see the note on vwStoreAnalysis.YearBuilt and Indiana_Tax_Expert/docs/NUMBER_FORMATTING.md.',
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


/* Create Entity Relationship: Stores -> Store Year (One To Many via StoreID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '2328d821-e266-4eaf-b04a-8d535d9ef9c4'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('2328d821-e266-4eaf-b04a-8d535d9ef9c4', '264D8245-EDFE-4635-8E69-2FA450171711', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'StoreID', 'One To Many', 1, 1, 6, GETUTCDATE(), GETUTCDATE())
   END;

/* SQL text to remove fields from entity Store Analysis */
DELETE FROM [${flyway:defaultSchema}].[EntityField] WHERE ID IN ('05D14EDC-CF0D-4DB2-8177-9A867F888604');

/* SQL text to update virtual entity field YearBuilt for entity Store Analysis */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=9,
                                    Type='int',
                                    AllowsNull=1,
                                    
                                    Length=4,
                                    Precision=10,
                                    Scale=0
                                  WHERE
                                    ID = '9E56F9FC-2C71-4ACB-B9F4-AF7231FC0BD4';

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

/* SQL text to remove fields from entity Store Year */
DELETE FROM [${flyway:defaultSchema}].[EntityField] WHERE ID IN ('92C2F806-62F1-4C03-A5EA-93BD46417CFA');

/* SQL text to update virtual entity field YearBuilt for entity Store Year */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=10,
                                    Type='int',
                                    AllowsNull=1,
                                    
                                    Length=4,
                                    Precision=10,
                                    Scale=0
                                  WHERE
                                    ID = '002C4D30-B378-4379-A1A7-80A2DF2FBACA';

/* SQL text to update virtual entity updated date for Store Year */
UPDATE [${flyway:defaultSchema}].[Entity] SET [__mj_UpdatedAt]=GETUTCDATE() WHERE ID='08F2AC3F-F36B-1410-8D36-00F6C896F66E';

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

