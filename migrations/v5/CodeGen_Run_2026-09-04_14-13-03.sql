/* SQL generated to create new entity Sale Reassessment Scenario Probabilities */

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
         '2f00577c-e9d9-4c61-85dc-4a9ebbbc9a33',
         'Sale Reassessment Scenario Probabilities',
         NULL,
         'Empirical post-sale reassessment scenario probabilities (OPP-2 Component A), one row per (county, property type, gap-to-price band, methodology version): what fraction of comparable arm''s-length sales landing this far above their pre-sale AV got fully chased to price within 3 years (Worst Case) vs. partially reacted to (Most Likely) vs. saw no reaction (Best Case). Feeds OPP-1 Component B''s probability-weighted tax-budget projection. Recomputed periodically by scripts/model-post-sale-reassessment.js -- not a live view.',
         NULL,
         'SaleReassessmentScenarioProbability',
         'vwSaleReassessmentScenarioProbabilities',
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

/* SQL generated to add new entity Sale Reassessment Scenario Probabilities to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '2f00577c-e9d9-4c61-85dc-4a9ebbbc9a33', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Sale Reassessment Scenario Probabilities for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('2f00577c-e9d9-4c61-85dc-4a9ebbbc9a33', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Sale Reassessment Scenario Probabilities for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('2f00577c-e9d9-4c61-85dc-4a9ebbbc9a33', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Sale Reassessment Scenario Probabilities for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('2f00577c-e9d9-4c61-85dc-4a9ebbbc9a33', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.SaleReassessmentScenarioProbability */
ALTER TABLE [indiana_tax].[SaleReassessmentScenarioProbability] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.SaleReassessmentScenarioProbability */
UPDATE [indiana_tax].[SaleReassessmentScenarioProbability] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.SaleReassessmentScenarioProbability */
ALTER TABLE [indiana_tax].[SaleReassessmentScenarioProbability] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.SaleReassessmentScenarioProbability */
ALTER TABLE [indiana_tax].[SaleReassessmentScenarioProbability] ADD CONSTRAINT [DF_indiana_tax_SaleReassessmentScenarioProbability___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.SaleReassessmentScenarioProbability */
ALTER TABLE [indiana_tax].[SaleReassessmentScenarioProbability] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.SaleReassessmentScenarioProbability */
UPDATE [indiana_tax].[SaleReassessmentScenarioProbability] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.SaleReassessmentScenarioProbability */
ALTER TABLE [indiana_tax].[SaleReassessmentScenarioProbability] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.SaleReassessmentScenarioProbability */
ALTER TABLE [indiana_tax].[SaleReassessmentScenarioProbability] ADD CONSTRAINT [DF_indiana_tax_SaleReassessmentScenarioProbability___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 16 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cd51f228-47f3-413c-8fce-23fed91483a0' OR (EntityID = '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33' AND Name = 'ID')) BEGIN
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
            'cd51f228-47f3-413c-8fce-23fed91483a0',
            '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33', -- Entity: Sale Reassessment Scenario Probabilities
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '88f8445e-fb7e-4674-9287-3f2086304574' OR (EntityID = '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33' AND Name = 'CountyNumber')) BEGIN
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
            '88f8445e-fb7e-4674-9287-3f2086304574',
            '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33', -- Entity: Sale Reassessment Scenario Probabilities
            100002,
            'CountyNumber',
            'County Number',
            'DLGF county number the sample was drawn from (49 = Marion).',
            'int',
            4,
            10,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '62ab6ae4-900c-450e-b15c-11313958f30d' OR (EntityID = '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33' AND Name = 'PropertyTypeGroup')) BEGIN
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
            '62ab6ae4-900c-450e-b15c-11313958f30d',
            '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33', -- Entity: Sale Reassessment Scenario Probabilities
            100003,
            'PropertyTypeGroup',
            'Property Type Group',
            'The property type this row applies to, or ''All'' for the county-wide (all types combined) fallback row used when a specific type''s sample in this gap band is too thin.',
            'nvarchar',
            60,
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
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'cb02195f-534d-4017-9a4b-cc2bbc2d46c4' OR (EntityID = '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33' AND Name = 'GapBand')) BEGIN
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
            'cb02195f-534d-4017-9a4b-cc2bbc2d46c4',
            '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33', -- Entity: Sale Reassessment Scenario Probabilities
            100004,
            'GapBand',
            'Gap Band',
            'How far the sale price landed above the parcel''s pre-sale assessed value (e.g. ''25-50%'' = sale price was 25-50% above pre-sale AV). Banding by gap size (rather than a flat >10% threshold) removes a confound: ordinary trend alone closes a small gap over 3 years with no real assessor reaction involved, so a flat population overstates the full-chase probability for small gaps.',
            'nvarchar',
            20,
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
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e098d605-b512-4f64-87c7-e8948aa2d711' OR (EntityID = '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33' AND Name = 'SampleSize')) BEGIN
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
            'e098d605-b512-4f64-87c7-e8948aa2d711',
            '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33', -- Entity: Sale Reassessment Scenario Probabilities
            100005,
            'SampleSize',
            'Sample Size',
            'Number of qualifying sale x post-sale-assessment-year observations behind this row (with a meaningful gap to classify). Rows below the model''s sample-size floor are flagged via LowSample, not excluded.',
            'int',
            4,
            10,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '72e4b8ce-8053-416f-a2b8-2c866dd77cc7' OR (EntityID = '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33' AND Name = 'PWorstCaseFullChase')) BEGIN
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
            '72e4b8ce-8053-416f-a2b8-2c866dd77cc7',
            '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33', -- Entity: Sale Reassessment Scenario Probabilities
            100006,
            'PWorstCaseFullChase',
            'P Worst Case Full Chase',
            'Fraction (0.0-1.0) of the sample where the Assessor closed >=85% of the price-vs-AV gap within 3 years -- treated as a "full chase to price" Worst Case outcome.',
            'decimal',
            5,
            6,
            4,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '86523e70-a840-4ea4-a140-0acf16fbd331' OR (EntityID = '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33' AND Name = 'WorstCaseMedianChaseFraction')) BEGIN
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
            '86523e70-a840-4ea4-a140-0acf16fbd331',
            '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33', -- Entity: Sale Reassessment Scenario Probabilities
            100007,
            'WorstCaseMedianChaseFraction',
            'Worst Case Median Chase Fraction',
            'Median ChaseFraction among the Worst Case (>=85% closed) subset -- the representative magnitude to use for that bucket, not just the >=85% threshold itself.',
            'decimal',
            5,
            8,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3f0c34c0-97b2-4f0d-bd8b-f5affd280b8f' OR (EntityID = '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33' AND Name = 'PMostLikelyPartial')) BEGIN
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
            '3f0c34c0-97b2-4f0d-bd8b-f5affd280b8f',
            '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33', -- Entity: Sale Reassessment Scenario Probabilities
            100008,
            'PMostLikelyPartial',
            'P Most Likely Partial',
            'Fraction (0.0-1.0) of the sample landing between the Worst Case and Best Case thresholds (a real but partial reaction) -- the Most Likely outcome.',
            'decimal',
            5,
            6,
            4,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '585e2c9a-f5e8-4902-addf-9329853baf0e' OR (EntityID = '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33' AND Name = 'MostLikelyMedianChaseFraction')) BEGIN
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
            '585e2c9a-f5e8-4902-addf-9329853baf0e',
            '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33', -- Entity: Sale Reassessment Scenario Probabilities
            100009,
            'MostLikelyMedianChaseFraction',
            'Most Likely Median Chase Fraction',
            'Median ChaseFraction among the Most Likely (partial-reaction) subset.',
            'decimal',
            5,
            8,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '516808fc-a5ee-44be-8d6d-bc438bff36b1' OR (EntityID = '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33' AND Name = 'PBestCaseNoReaction')) BEGIN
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
            '516808fc-a5ee-44be-8d6d-bc438bff36b1',
            '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33', -- Entity: Sale Reassessment Scenario Probabilities
            100010,
            'PBestCaseNoReaction',
            'P Best Case No Reaction',
            'Fraction (0.0-1.0) of the sample where the Assessor closed <=10% of the gap -- essentially no reaction to the sale. Best Case outcome.',
            'decimal',
            5,
            6,
            4,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b25a8e5c-85a0-40c9-9584-5f0d11388cad' OR (EntityID = '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33' AND Name = 'BestCaseMedianChaseFraction')) BEGIN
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
            'b25a8e5c-85a0-40c9-9584-5f0d11388cad',
            '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33', -- Entity: Sale Reassessment Scenario Probabilities
            100011,
            'BestCaseMedianChaseFraction',
            'Best Case Median Chase Fraction',
            'Median ChaseFraction among the Best Case (no-reaction) subset.',
            'decimal',
            5,
            8,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b278d9bb-e3a7-4e37-b3c9-3a3d5757963a' OR (EntityID = '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33' AND Name = 'LowSample')) BEGIN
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
            'b278d9bb-e3a7-4e37-b3c9-3a3d5757963a',
            '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33', -- Entity: Sale Reassessment Scenario Probabilities
            100012,
            'LowSample',
            'Low Sample',
            'True when SampleSize is below the model''s minimum sample-size floor -- shown for transparency, not filtered out; a consumer should prefer the ''All'' PropertyTypeGroup row for this gap band when this is set.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '47f8b0e2-1ff1-4421-aac8-dcee828efe57' OR (EntityID = '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33' AND Name = 'MethodologyVersion')) BEGIN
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
            '47f8b0e2-1ff1-4421-aac8-dcee828efe57',
            '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33', -- Entity: Sale Reassessment Scenario Probabilities
            100013,
            'MethodologyVersion',
            'Methodology Version',
            'Version tag for the methodology that produced this row (e.g. "scenario-prob-v1-2026-09-04") -- lets the threshold/bucketing logic change over time without silently reinterpreting old rows.',
            'nvarchar',
            80,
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
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '38617c41-393b-491b-ac7a-e22ea600a50f' OR (EntityID = '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33' AND Name = 'ComputedAt')) BEGIN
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
            '38617c41-393b-491b-ac7a-e22ea600a50f',
            '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33', -- Entity: Sale Reassessment Scenario Probabilities
            100014,
            'ComputedAt',
            'Computed At',
            'When this row was last (re)computed. Not a live-updating view -- refreshed by re-running scripts/model-post-sale-reassessment.js.',
            'datetimeoffset',
            10,
            34,
            7,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'acd12ee7-e21a-41f4-910b-be5a65e3d681' OR (EntityID = '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33' AND Name = '__mj_CreatedAt')) BEGIN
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
            'acd12ee7-e21a-41f4-910b-be5a65e3d681',
            '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33', -- Entity: Sale Reassessment Scenario Probabilities
            100015,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5ff39f66-5ff5-4641-8425-3f9beaaabb09' OR (EntityID = '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33' AND Name = '__mj_UpdatedAt')) BEGIN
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
            '5ff39f66-5ff5-4641-8425-3f9beaaabb09',
            '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33', -- Entity: Sale Reassessment Scenario Probabilities
            100016,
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

/* SQL text to insert entity field value with ID 633a46c7-9a2a-4cb8-8a60-32b589d2de03 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('633a46c7-9a2a-4cb8-8a60-32b589d2de03', '62AB6AE4-900C-450E-B15C-11313958F30D', 1, 'All', 'All', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 66d072bf-4225-4e6c-a1a8-02729d3a2178 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('66d072bf-4225-4e6c-a1a8-02729d3a2178', '62AB6AE4-900C-450E-B15C-11313958F30D', 2, 'Hospitality', 'Hospitality', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 1b70d0fa-5b91-45b9-a0f4-bad1556c2967 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('1b70d0fa-5b91-45b9-a0f4-bad1556c2967', '62AB6AE4-900C-450E-B15C-11313958F30D', 3, 'Industrial', 'Industrial', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 893a54ef-decf-497b-b8ea-c4b94e7dc352 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('893a54ef-decf-497b-b8ea-c4b94e7dc352', '62AB6AE4-900C-450E-B15C-11313958F30D', 4, 'Land', 'Land', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 2d821e8d-5634-437d-8d15-3fe18a9cdc31 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('2d821e8d-5634-437d-8d15-3fe18a9cdc31', '62AB6AE4-900C-450E-B15C-11313958F30D', 5, 'Multifamily', 'Multifamily', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 30992e57-72b6-4a30-a9be-d15e0c61fd4d */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('30992e57-72b6-4a30-a9be-d15e0c61fd4d', '62AB6AE4-900C-450E-B15C-11313958F30D', 6, 'Office', 'Office', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID f9894ba2-e153-4e47-858a-504729c47294 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('f9894ba2-e153-4e47-858a-504729c47294', '62AB6AE4-900C-450E-B15C-11313958F30D', 7, 'Other', 'Other', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID bcc23f3a-4b26-45f2-9be9-cef3ec0bc73e */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('bcc23f3a-4b26-45f2-9be9-cef3ec0bc73e', '62AB6AE4-900C-450E-B15C-11313958F30D', 8, 'Parking', 'Parking', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID b9686830-e0da-4ce4-99c5-3eab94db9ade */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('b9686830-e0da-4ce4-99c5-3eab94db9ade', '62AB6AE4-900C-450E-B15C-11313958F30D', 9, 'Retail', 'Retail', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 3a32588b-c28f-41eb-b92f-a6d3cd600200 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('3a32588b-c28f-41eb-b92f-a6d3cd600200', '62AB6AE4-900C-450E-B15C-11313958F30D', 10, 'Special', 'Special', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 62AB6AE4-900C-450E-B15C-11313958F30D */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='62AB6AE4-900C-450E-B15C-11313958F30D';

/* SQL text to insert entity field value with ID 78e5a7a0-e4e2-4788-9561-008deaaa4af0 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('78e5a7a0-e4e2-4788-9561-008deaaa4af0', 'CB02195F-534D-4017-9A4B-CC2BBC2D46C4', 1, '10-25%', '10-25%', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID e849b135-5127-4fbd-bce0-123b6785c3d8 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('e849b135-5127-4fbd-bce0-123b6785c3d8', 'CB02195F-534D-4017-9A4B-CC2BBC2D46C4', 2, '100%+', '100%+', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID ecf9b4c2-3e14-4979-8ea3-4446c5f47d43 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('ecf9b4c2-3e14-4979-8ea3-4446c5f47d43', 'CB02195F-534D-4017-9A4B-CC2BBC2D46C4', 3, '25-50%', '25-50%', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID b30ddbaf-bf09-4ee1-b6ee-45cb28f60fd3 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('b30ddbaf-bf09-4ee1-b6ee-45cb28f60fd3', 'CB02195F-534D-4017-9A4B-CC2BBC2D46C4', 4, '50-100%', '50-100%', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID CB02195F-534D-4017-9A4B-CC2BBC2D46C4 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='CB02195F-534D-4017-9A4B-CC2BBC2D46C4';

/* Index for Foreign Keys for SaleReassessmentScenarioProbability */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Sale Reassessment Scenario Probabilities
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------;

/* Base View SQL for Sale Reassessment Scenario Probabilities */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Sale Reassessment Scenario Probabilities
-- Item: vwSaleReassessmentScenarioProbabilities
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Sale Reassessment Scenario Probabilities
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  SaleReassessmentScenarioProbability
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwSaleReassessmentScenarioProbabilities]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwSaleReassessmentScenarioProbabilities];
GO

CREATE VIEW [indiana_tax].[vwSaleReassessmentScenarioProbabilities]
AS
SELECT
    s.*
FROM
    [indiana_tax].[SaleReassessmentScenarioProbability] AS s
GO
GRANT SELECT ON [indiana_tax].[vwSaleReassessmentScenarioProbabilities] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Sale Reassessment Scenario Probabilities */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Sale Reassessment Scenario Probabilities
-- Item: Permissions for vwSaleReassessmentScenarioProbabilities
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwSaleReassessmentScenarioProbabilities] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Sale Reassessment Scenario Probabilities */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Sale Reassessment Scenario Probabilities
-- Item: spCreateSaleReassessmentScenarioProbability
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR SaleReassessmentScenarioProbability
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateSaleReassessmentScenarioProbability]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateSaleReassessmentScenarioProbability];
GO

CREATE PROCEDURE [indiana_tax].[spCreateSaleReassessmentScenarioProbability]
    @ID uniqueidentifier = NULL,
    @CountyNumber int,
    @PropertyTypeGroup nvarchar(30),
    @GapBand nvarchar(10),
    @SampleSize int,
    @PWorstCaseFullChase decimal(6, 4),
    @WorstCaseMedianChaseFraction_Clear bit = 0,
    @WorstCaseMedianChaseFraction decimal(8, 4) = NULL,
    @PMostLikelyPartial decimal(6, 4),
    @MostLikelyMedianChaseFraction_Clear bit = 0,
    @MostLikelyMedianChaseFraction decimal(8, 4) = NULL,
    @PBestCaseNoReaction decimal(6, 4),
    @BestCaseMedianChaseFraction_Clear bit = 0,
    @BestCaseMedianChaseFraction decimal(8, 4) = NULL,
    @LowSample bit = NULL,
    @MethodologyVersion nvarchar(40),
    @ComputedAt datetimeoffset
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[SaleReassessmentScenarioProbability]
            (
                [ID],
                [CountyNumber],
                [PropertyTypeGroup],
                [GapBand],
                [SampleSize],
                [PWorstCaseFullChase],
                [WorstCaseMedianChaseFraction],
                [PMostLikelyPartial],
                [MostLikelyMedianChaseFraction],
                [PBestCaseNoReaction],
                [BestCaseMedianChaseFraction],
                [LowSample],
                [MethodologyVersion],
                [ComputedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @CountyNumber,
                @PropertyTypeGroup,
                @GapBand,
                @SampleSize,
                @PWorstCaseFullChase,
                CASE WHEN @WorstCaseMedianChaseFraction_Clear = 1 THEN NULL ELSE ISNULL(@WorstCaseMedianChaseFraction, NULL) END,
                @PMostLikelyPartial,
                CASE WHEN @MostLikelyMedianChaseFraction_Clear = 1 THEN NULL ELSE ISNULL(@MostLikelyMedianChaseFraction, NULL) END,
                @PBestCaseNoReaction,
                CASE WHEN @BestCaseMedianChaseFraction_Clear = 1 THEN NULL ELSE ISNULL(@BestCaseMedianChaseFraction, NULL) END,
                ISNULL(@LowSample, 0),
                @MethodologyVersion,
                @ComputedAt
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[SaleReassessmentScenarioProbability]
            (
                [CountyNumber],
                [PropertyTypeGroup],
                [GapBand],
                [SampleSize],
                [PWorstCaseFullChase],
                [WorstCaseMedianChaseFraction],
                [PMostLikelyPartial],
                [MostLikelyMedianChaseFraction],
                [PBestCaseNoReaction],
                [BestCaseMedianChaseFraction],
                [LowSample],
                [MethodologyVersion],
                [ComputedAt]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @CountyNumber,
                @PropertyTypeGroup,
                @GapBand,
                @SampleSize,
                @PWorstCaseFullChase,
                CASE WHEN @WorstCaseMedianChaseFraction_Clear = 1 THEN NULL ELSE ISNULL(@WorstCaseMedianChaseFraction, NULL) END,
                @PMostLikelyPartial,
                CASE WHEN @MostLikelyMedianChaseFraction_Clear = 1 THEN NULL ELSE ISNULL(@MostLikelyMedianChaseFraction, NULL) END,
                @PBestCaseNoReaction,
                CASE WHEN @BestCaseMedianChaseFraction_Clear = 1 THEN NULL ELSE ISNULL(@BestCaseMedianChaseFraction, NULL) END,
                ISNULL(@LowSample, 0),
                @MethodologyVersion,
                @ComputedAt
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwSaleReassessmentScenarioProbabilities] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateSaleReassessmentScenarioProbability] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Sale Reassessment Scenario Probabilities */

GRANT EXECUTE ON [indiana_tax].[spCreateSaleReassessmentScenarioProbability] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Sale Reassessment Scenario Probabilities */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Sale Reassessment Scenario Probabilities
-- Item: spUpdateSaleReassessmentScenarioProbability
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR SaleReassessmentScenarioProbability
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateSaleReassessmentScenarioProbability]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateSaleReassessmentScenarioProbability];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateSaleReassessmentScenarioProbability]
    @ID uniqueidentifier,
    @CountyNumber int = NULL,
    @PropertyTypeGroup nvarchar(30) = NULL,
    @GapBand nvarchar(10) = NULL,
    @SampleSize int = NULL,
    @PWorstCaseFullChase decimal(6, 4) = NULL,
    @WorstCaseMedianChaseFraction_Clear bit = 0,
    @WorstCaseMedianChaseFraction decimal(8, 4) = NULL,
    @PMostLikelyPartial decimal(6, 4) = NULL,
    @MostLikelyMedianChaseFraction_Clear bit = 0,
    @MostLikelyMedianChaseFraction decimal(8, 4) = NULL,
    @PBestCaseNoReaction decimal(6, 4) = NULL,
    @BestCaseMedianChaseFraction_Clear bit = 0,
    @BestCaseMedianChaseFraction decimal(8, 4) = NULL,
    @LowSample bit = NULL,
    @MethodologyVersion nvarchar(40) = NULL,
    @ComputedAt datetimeoffset = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[SaleReassessmentScenarioProbability]
    SET
        [CountyNumber] = ISNULL(@CountyNumber, [CountyNumber]),
        [PropertyTypeGroup] = ISNULL(@PropertyTypeGroup, [PropertyTypeGroup]),
        [GapBand] = ISNULL(@GapBand, [GapBand]),
        [SampleSize] = ISNULL(@SampleSize, [SampleSize]),
        [PWorstCaseFullChase] = ISNULL(@PWorstCaseFullChase, [PWorstCaseFullChase]),
        [WorstCaseMedianChaseFraction] = CASE WHEN @WorstCaseMedianChaseFraction_Clear = 1 THEN NULL ELSE ISNULL(@WorstCaseMedianChaseFraction, [WorstCaseMedianChaseFraction]) END,
        [PMostLikelyPartial] = ISNULL(@PMostLikelyPartial, [PMostLikelyPartial]),
        [MostLikelyMedianChaseFraction] = CASE WHEN @MostLikelyMedianChaseFraction_Clear = 1 THEN NULL ELSE ISNULL(@MostLikelyMedianChaseFraction, [MostLikelyMedianChaseFraction]) END,
        [PBestCaseNoReaction] = ISNULL(@PBestCaseNoReaction, [PBestCaseNoReaction]),
        [BestCaseMedianChaseFraction] = CASE WHEN @BestCaseMedianChaseFraction_Clear = 1 THEN NULL ELSE ISNULL(@BestCaseMedianChaseFraction, [BestCaseMedianChaseFraction]) END,
        [LowSample] = ISNULL(@LowSample, [LowSample]),
        [MethodologyVersion] = ISNULL(@MethodologyVersion, [MethodologyVersion]),
        [ComputedAt] = ISNULL(@ComputedAt, [ComputedAt])
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwSaleReassessmentScenarioProbabilities] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwSaleReassessmentScenarioProbabilities]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateSaleReassessmentScenarioProbability] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the SaleReassessmentScenarioProbability table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateSaleReassessmentScenarioProbability]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateSaleReassessmentScenarioProbability];
GO
CREATE TRIGGER [indiana_tax].trgUpdateSaleReassessmentScenarioProbability
ON [indiana_tax].[SaleReassessmentScenarioProbability]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[SaleReassessmentScenarioProbability]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[SaleReassessmentScenarioProbability] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Sale Reassessment Scenario Probabilities */

GRANT EXECUTE ON [indiana_tax].[spUpdateSaleReassessmentScenarioProbability] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Sale Reassessment Scenario Probabilities */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Sale Reassessment Scenario Probabilities
-- Item: spDeleteSaleReassessmentScenarioProbability
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR SaleReassessmentScenarioProbability
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteSaleReassessmentScenarioProbability]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteSaleReassessmentScenarioProbability];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteSaleReassessmentScenarioProbability]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[SaleReassessmentScenarioProbability]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteSaleReassessmentScenarioProbability] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Sale Reassessment Scenario Probabilities */

GRANT EXECUTE ON [indiana_tax].[spDeleteSaleReassessmentScenarioProbability] TO [cdp_Developer], [cdp_Integration];

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = '62AB6AE4-900C-450E-B15C-11313958F30D'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '88F8445E-FB7E-4674-9287-3F2086304574'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '62AB6AE4-900C-450E-B15C-11313958F30D'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'CB02195F-534D-4017-9A4B-CC2BBC2D46C4'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'E098D605-B512-4F64-87C7-E8948AA2D711'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '72E4B8CE-8053-416F-A2B8-2C866DD77CC7'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '3F0C34C0-97B2-4F0D-BD8B-F5AFFD280B8F'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '516808FC-A5EE-44BE-8D6D-BC438BFF36B1'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '47F8B0E2-1FF1-4421-AAC8-DCEE828EFE57'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '38617C41-393B-491B-AC7A-E22EA600A50F'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '62AB6AE4-900C-450E-B15C-11313958F30D'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'CB02195F-534D-4017-9A4B-CC2BBC2D46C4'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '47F8B0E2-1FF1-4421-AAC8-DCEE828EFE57'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '88F8445E-FB7E-4674-9287-3F2086304574'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '62AB6AE4-900C-450E-B15C-11313958F30D'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = 'CB02195F-534D-4017-9A4B-CC2BBC2D46C4'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '47F8B0E2-1FF1-4421-AAC8-DCEE828EFE57'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 16 fields */

-- UPDATE Entity Field Category Info Sale Reassessment Scenario Probabilities.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CD51F228-47F3-413C-8FCE-23FED91483A0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Reassessment Scenario Probabilities.CountyNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Scenario Parameters',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '88F8445E-FB7E-4674-9287-3F2086304574' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Reassessment Scenario Probabilities.PropertyTypeGroup 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Scenario Parameters',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '62AB6AE4-900C-450E-B15C-11313958F30D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Reassessment Scenario Probabilities.GapBand 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Scenario Parameters',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'CB02195F-534D-4017-9A4B-CC2BBC2D46C4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Reassessment Scenario Probabilities.SampleSize 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Sample Statistics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E098D605-B512-4F64-87C7-E8948AA2D711' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Reassessment Scenario Probabilities.LowSample 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Sample Statistics',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B278D9BB-E3A7-4E37-B3C9-3A3D5757963A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Reassessment Scenario Probabilities.PWorstCaseFullChase 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Worst Case Scenario Probabilities',
   GeneratedFormSection = 'Category',
   DisplayName = 'Worst Case Full Chase Probability',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '72E4B8CE-8053-416F-A2B8-2C866DD77CC7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Reassessment Scenario Probabilities.WorstCaseMedianChaseFraction 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Worst Case Scenario Probabilities',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '86523E70-A840-4EA4-A140-0ACF16FBD331' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Reassessment Scenario Probabilities.PMostLikelyPartial 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Most Likely Scenario Probabilities',
   GeneratedFormSection = 'Category',
   DisplayName = 'Most Likely Partial Probability',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3F0C34C0-97B2-4F0D-BD8B-F5AFFD280B8F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Reassessment Scenario Probabilities.MostLikelyMedianChaseFraction 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Most Likely Scenario Probabilities',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '585E2C9A-F5E8-4902-ADDF-9329853BAF0E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Reassessment Scenario Probabilities.PBestCaseNoReaction 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Best Case Scenario Probabilities',
   GeneratedFormSection = 'Category',
   DisplayName = 'Best Case No Reaction Probability',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '516808FC-A5EE-44BE-8D6D-BC438BFF36B1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Reassessment Scenario Probabilities.BestCaseMedianChaseFraction 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Best Case Scenario Probabilities',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B25A8E5C-85A0-40C9-9584-5F0D11388CAD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Reassessment Scenario Probabilities.MethodologyVersion 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Model Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '47F8B0E2-1FF1-4421-AAC8-DCEE828EFE57' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Reassessment Scenario Probabilities.ComputedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Model Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '38617C41-393B-491B-AC7A-E22EA600A50F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Reassessment Scenario Probabilities.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'ACD12EE7-E21A-41F4-910B-BE5A65E3D681' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Sale Reassessment Scenario Probabilities.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5FF39F66-5FF5-4641-8425-3F9BEAAABB09' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-chart-line */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-chart-line', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('18c253fc-c33c-452b-a839-8e52a96c6500', '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33', 'FieldCategoryInfo', '{"Assessment Scenario Parameters":{"icon":"fa fa-filter","description":"Segmentation parameters defining the reassessment scenario (county, property type, price-to-AV gap band)"},"Sample Statistics":{"icon":"fa fa-database","description":"Statistical indicators for data quality and sample size sufficiency"},"Worst Case Scenario Probabilities":{"icon":"fa fa-arrow-up","description":"Probability and magnitude metrics for aggressive assessor chase outcomes (≥85% gap closed)"},"Most Likely Scenario Probabilities":{"icon":"fa fa-balance-scale","description":"Probability and magnitude metrics for partial assessor reaction outcomes"},"Best Case Scenario Probabilities":{"icon":"fa fa-arrow-down","description":"Probability and magnitude metrics for minimal assessor reaction outcomes (≤10% gap closed)"},"Model Metadata":{"icon":"fa fa-clock","description":"Model versioning and computation timestamp for tracking analysis lineage"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('5b0bf87e-3ec3-44d9-8e9d-b5e4c6ea474a', '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33', 'FieldCategoryIcons', '{"Assessment Scenario Parameters":"fa fa-filter","Sample Statistics":"fa fa-database","Worst Case Scenario Probabilities":"fa fa-arrow-up","Most Likely Scenario Probabilities":"fa fa-balance-scale","Best Case Scenario Probabilities":"fa fa-arrow-down","Model Metadata":"fa fa-clock","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=false for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 0, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '2F00577C-E9D9-4C61-85DC-4A9EBBBC9A33';

