/* SQL text to insert 4 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '46f78ace-10c3-4280-8e49-64af4c2c04fd' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'MemberOwners')) BEGIN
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
            '46f78ace-10c3-4280-8e49-64af4c2c04fd',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100090,
            'MemberOwners',
            'Member Owners',
            'Each member''s owner of record, in the order of AllParcelNumbers, separated by '' | ''; an em dash where a member has none.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2c5ac89d-341e-4a6f-bf05-41fdb88e95c4' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'MemberEntities')) BEGIN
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
            '2c5ac89d-341e-4a6f-bf05-41fdb88e95c4',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100091,
            'MemberEntities',
            'Member Entities',
            'Each member''s parent owner (latest Marion owner-portfolio run), in the order of AllParcelNumbers, separated by '' | ''; an em dash where a member is in no portfolio.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '98204e0c-708a-476b-86e4-178bddb17b40' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'NoteMemberParcels')) BEGIN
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
            '98204e0c-708a-476b-86e4-178bddb17b40',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100104,
            'NoteMemberParcels',
            'Note Member Parcels',
            'AppealRecommendationNote.MemberParcelIDs: the member parcel numbers the note was written for; differs from AllParcelNumbers when the group has changed since.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '50eed08d-3233-4de4-b290-1e0b15abcd48' OR (EntityID = 'BBF5B03E-F36B-1410-8D3F-00F6C896F66E' AND Name = 'NoteUpdatedAt')) BEGIN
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
            '50eed08d-3233-4de4-b290-1e0b15abcd48',
            'BBF5B03E-F36B-1410-8D3F-00F6C896F66E', -- Entity: Appeal Recommendation List
            100105,
            'NoteUpdatedAt',
            'Note Updated At',
            NULL,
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

/* SQL text to update virtual entity field MemberOwners for entity Appeal Recommendation List */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=39,
                                    Type='nvarchar',
                                    AllowsNull=1,
                                    
                                    Length=-1,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = '46F78ACE-10C3-4280-8E49-64AF4C2C04FD';

/* Base View Permissions SQL for Appeal Recommendation List */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Recommendation List
-- Item: Permissions for vwAppealRecommendationList
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwAppealRecommendationList] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

