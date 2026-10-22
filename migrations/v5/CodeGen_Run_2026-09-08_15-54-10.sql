/* SQL generated to create new entity Adjustment Codes */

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
         '915e0c42-fbff-4ac6-abaf-ecc69bf312f9',
         'Adjustment Codes',
         NULL,
         'DLGF Code List 37. Codes 61/62/63 are the circuit-breaker credits (homestead residential / non-homestead residential / other real and personal) and are how a CAPPED parcel is identified. A capped parcel still saves on an AV reduction -- referendum debt levies sit outside the cap (IC 6-1.1-20.6), so the cap is a rate MODIFIER, not a gate. SunsetPayYear matters: without it, year-over-year net-AV movement across vintages looks like assessment change when it is statutory change.',
         NULL,
         'AdjustmentCode',
         'vwAdjustmentCodes',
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

/* SQL generated to add new entity Adjustment Codes to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '915e0c42-fbff-4ac6-abaf-ecc69bf312f9', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Adjustment Codes for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('915e0c42-fbff-4ac6-abaf-ecc69bf312f9', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Adjustment Codes for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('915e0c42-fbff-4ac6-abaf-ecc69bf312f9', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Adjustment Codes for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('915e0c42-fbff-4ac6-abaf-ecc69bf312f9', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity Tax Bills */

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
         '0458238b-efe5-4086-8722-6449efcdad11',
         'Tax Bills',
         NULL,
         'What a taxpayer was actually BILLED for a pay year, from the DLGF Gateway TAXDATA/TAXBILL export (50 IAC 26). Distinct from TaxHistoryYear, which is PRC-sourced assessment detail: this table is the billing authority. Marion County only at present. One row per parcel per pay year per property type (a taxpayer may have both a real-property and a personal-property bill).',
         NULL,
         'TaxBill',
         'vwTaxBills',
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

/* SQL generated to add new entity Tax Bills to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '0458238b-efe5-4086-8722-6449efcdad11', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Tax Bills for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('0458238b-efe5-4086-8722-6449efcdad11', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Tax Bills for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('0458238b-efe5-4086-8722-6449efcdad11', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Tax Bills for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('0458238b-efe5-4086-8722-6449efcdad11', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to create new entity Tax Adjustments */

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
         '36a4ea20-73d7-4752-9253-565a8a194186',
         'Tax Adjustments',
         NULL,
         'One row per adjustment per tax bill, from the DLGF ADJMENTS export. Type ''D''/''E'' (deductions/exemptions) reduce ASSESSED VALUE and are already reflected in TaxBill.NetAssessedValue. Type ''C'' (credits) reduce TAX and are what bridges GrossTaxDue to TotalPropertyTaxDue. Linked to the tax bill, not directly to the parcel -- DLGF''s own wording is "by tax bill".',
         NULL,
         'TaxAdjustment',
         'vwTaxAdjustments',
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

/* SQL generated to add new entity Tax Adjustments to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                       ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                       ('49E87630-494F-460F-8CF4-724B96F0F8B3', '36a4ea20-73d7-4752-9253-565a8a194186', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Tax Adjustments for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('36a4ea20-73d7-4752-9253-565a8a194186', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Tax Adjustments for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('36a4ea20-73d7-4752-9253-565a8a194186', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add new permission for entity Tax Adjustments for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                                   ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                                   ('36a4ea20-73d7-4752-9253-565a8a194186', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.TaxAdjustment */
ALTER TABLE [indiana_tax].[TaxAdjustment] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.TaxAdjustment */
UPDATE [indiana_tax].[TaxAdjustment] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.TaxAdjustment */
ALTER TABLE [indiana_tax].[TaxAdjustment] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.TaxAdjustment */
ALTER TABLE [indiana_tax].[TaxAdjustment] ADD CONSTRAINT [DF_indiana_tax_TaxAdjustment___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.TaxAdjustment */
ALTER TABLE [indiana_tax].[TaxAdjustment] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.TaxAdjustment */
UPDATE [indiana_tax].[TaxAdjustment] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.TaxAdjustment */
ALTER TABLE [indiana_tax].[TaxAdjustment] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.TaxAdjustment */
ALTER TABLE [indiana_tax].[TaxAdjustment] ADD CONSTRAINT [DF_indiana_tax_TaxAdjustment___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.TaxBill */
ALTER TABLE [indiana_tax].[TaxBill] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.TaxBill */
UPDATE [indiana_tax].[TaxBill] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.TaxBill */
ALTER TABLE [indiana_tax].[TaxBill] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.TaxBill */
ALTER TABLE [indiana_tax].[TaxBill] ADD CONSTRAINT [DF_indiana_tax_TaxBill___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.TaxBill */
ALTER TABLE [indiana_tax].[TaxBill] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.TaxBill */
UPDATE [indiana_tax].[TaxBill] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.TaxBill */
ALTER TABLE [indiana_tax].[TaxBill] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.TaxBill */
ALTER TABLE [indiana_tax].[TaxBill] ADD CONSTRAINT [DF_indiana_tax_TaxBill___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AdjustmentCode */
ALTER TABLE [indiana_tax].[AdjustmentCode] ADD [__mj_CreatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AdjustmentCode */
UPDATE [indiana_tax].[AdjustmentCode] SET [__mj_CreatedAt] = GETUTCDATE() WHERE [__mj_CreatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AdjustmentCode */
ALTER TABLE [indiana_tax].[AdjustmentCode] ALTER COLUMN [__mj_CreatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_CreatedAt to entity indiana_tax.AdjustmentCode */
ALTER TABLE [indiana_tax].[AdjustmentCode] ADD CONSTRAINT [DF_indiana_tax_AdjustmentCode___mj_CreatedAt] DEFAULT GETUTCDATE() FOR [__mj_CreatedAt];
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AdjustmentCode */
ALTER TABLE [indiana_tax].[AdjustmentCode] ADD [__mj_UpdatedAt] DATETIMEOFFSET NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AdjustmentCode */
UPDATE [indiana_tax].[AdjustmentCode] SET [__mj_UpdatedAt] = GETUTCDATE() WHERE [__mj_UpdatedAt] IS NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AdjustmentCode */
ALTER TABLE [indiana_tax].[AdjustmentCode] ALTER COLUMN [__mj_UpdatedAt] DATETIMEOFFSET NOT NULL;
GO

/* SQL text to add special date field __mj_UpdatedAt to entity indiana_tax.AdjustmentCode */
ALTER TABLE [indiana_tax].[AdjustmentCode] ADD CONSTRAINT [DF_indiana_tax_AdjustmentCode___mj_UpdatedAt] DEFAULT GETUTCDATE() FOR [__mj_UpdatedAt];
GO

/* SQL text to insert 47 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3aa6ffb2-9c2e-4a31-bf71-6ad7fe02e609' OR (EntityID = '36A4EA20-73D7-4752-9253-565A8A194186' AND Name = 'ID')) BEGIN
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
            '3aa6ffb2-9c2e-4a31-bf71-6ad7fe02e609',
            '36A4EA20-73D7-4752-9253-565A8A194186', -- Entity: Tax Adjustments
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4cbc0497-b995-4e96-af26-04f4854f3755' OR (EntityID = '36A4EA20-73D7-4752-9253-565A8A194186' AND Name = 'TaxBillID')) BEGIN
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
            '4cbc0497-b995-4e96-af26-04f4854f3755',
            '36A4EA20-73D7-4752-9253-565A8A194186', -- Entity: Tax Adjustments
            100002,
            'TaxBillID',
            'Tax Bill ID',
            NULL,
            'uniqueidentifier',
            16,
            0,
            0,
            0,
            NULL,
            0,
            1,
            0,
            0,
            '0458238B-EFE5-4086-8722-6449EFCDAD11',
            'ID',
            0,
            0,
            1,
            0,
            0,
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3614b438-170f-4ba2-8eb4-d61940b0b742' OR (EntityID = '36A4EA20-73D7-4752-9253-565A8A194186' AND Name = 'SourceDocumentID')) BEGIN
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
            '3614b438-170f-4ba2-8eb4-d61940b0b742',
            '36A4EA20-73D7-4752-9253-565A8A194186', -- Entity: Tax Adjustments
            100003,
            'SourceDocumentID',
            'Source Document ID',
            NULL,
            'uniqueidentifier',
            16,
            0,
            0,
            0,
            NULL,
            0,
            1,
            0,
            0,
            '30AF9254-9D7A-442A-A064-0B4448E21AB1',
            'ID',
            0,
            0,
            1,
            0,
            0,
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'aca6c6b9-8af1-4278-b635-02d88f384439' OR (EntityID = '36A4EA20-73D7-4752-9253-565A8A194186' AND Name = 'AdjustmentInstanceNumber')) BEGIN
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
            'aca6c6b9-8af1-4278-b635-02d88f384439',
            '36A4EA20-73D7-4752-9253-565A8A194186', -- Entity: Tax Adjustments
            100004,
            'AdjustmentInstanceNumber',
            'Adjustment Instance Number',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '61764790-3118-4cff-a29e-5a8ba52dafb0' OR (EntityID = '36A4EA20-73D7-4752-9253-565A8A194186' AND Name = 'AdjustmentType')) BEGIN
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
            '61764790-3118-4cff-a29e-5a8ba52dafb0',
            '36A4EA20-73D7-4752-9253-565A8A194186', -- Entity: Tax Adjustments
            100005,
            'AdjustmentType',
            'Adjustment Type',
            NULL,
            'nvarchar',
            2,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f75c55db-0a1e-471a-854b-8e6844bed517' OR (EntityID = '36A4EA20-73D7-4752-9253-565A8A194186' AND Name = 'AdjustmentCode')) BEGIN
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
            'f75c55db-0a1e-471a-854b-8e6844bed517',
            '36A4EA20-73D7-4752-9253-565A8A194186', -- Entity: Tax Adjustments
            100006,
            'AdjustmentCode',
            'Adjustment Code',
            NULL,
            'nvarchar',
            4,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '92884f21-37ba-4008-9140-434a57a346b0' OR (EntityID = '36A4EA20-73D7-4752-9253-565A8A194186' AND Name = 'TotalAdjustmentAmount')) BEGIN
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
            '92884f21-37ba-4008-9140-434a57a346b0',
            '36A4EA20-73D7-4752-9253-565A8A194186', -- Entity: Tax Adjustments
            100007,
            'TotalAdjustmentAmount',
            'Total Adjustment Amount',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '4632647b-07ba-4621-a102-f4e6e9428145' OR (EntityID = '36A4EA20-73D7-4752-9253-565A8A194186' AND Name = 'AmountSubjectTo1Pct')) BEGIN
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
            '4632647b-07ba-4621-a102-f4e6e9428145',
            '36A4EA20-73D7-4752-9253-565A8A194186', -- Entity: Tax Adjustments
            100008,
            'AmountSubjectTo1Pct',
            'Amount Subject To 1 Pct',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0469e524-e943-4a86-8220-91887db63f90' OR (EntityID = '36A4EA20-73D7-4752-9253-565A8A194186' AND Name = 'AmountSubjectTo2Pct')) BEGIN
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
            '0469e524-e943-4a86-8220-91887db63f90',
            '36A4EA20-73D7-4752-9253-565A8A194186', -- Entity: Tax Adjustments
            100009,
            'AmountSubjectTo2Pct',
            'Amount Subject To 2 Pct',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'eff24244-6523-4da4-b4cb-e7745f818eda' OR (EntityID = '36A4EA20-73D7-4752-9253-565A8A194186' AND Name = 'AmountSubjectTo3Pct')) BEGIN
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
            'eff24244-6523-4da4-b4cb-e7745f818eda',
            '36A4EA20-73D7-4752-9253-565A8A194186', -- Entity: Tax Adjustments
            100010,
            'AmountSubjectTo3Pct',
            'Amount Subject To 3 Pct',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'fa9b0fe1-21eb-4aaa-b573-227a761185a2' OR (EntityID = '36A4EA20-73D7-4752-9253-565A8A194186' AND Name = 'StartingYear')) BEGIN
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
            'fa9b0fe1-21eb-4aaa-b573-227a761185a2',
            '36A4EA20-73D7-4752-9253-565A8A194186', -- Entity: Tax Adjustments
            100011,
            'StartingYear',
            'Starting Year',
            'Starting pay year of the adjustment. Load-bearing with NumberOfYears for abatements (code 16) and TIF (code 17): a known start and term is what makes burn-off PROJECTABLE rather than assumed permanent, which is the single highest-value behaviour the bill-shaped projection unlocks.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '84bbc8a9-68c9-46b0-996e-c89204cc65fe' OR (EntityID = '36A4EA20-73D7-4752-9253-565A8A194186' AND Name = 'NumberOfYears')) BEGIN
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
            '84bbc8a9-68c9-46b0-996e-c89204cc65fe',
            '36A4EA20-73D7-4752-9253-565A8A194186', -- Entity: Tax Adjustments
            100012,
            'NumberOfYears',
            'Number Of Years',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6a383c84-0099-4bcd-adeb-a011bca36fce' OR (EntityID = '36A4EA20-73D7-4752-9253-565A8A194186' AND Name = '__mj_CreatedAt')) BEGIN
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
            '6a383c84-0099-4bcd-adeb-a011bca36fce',
            '36A4EA20-73D7-4752-9253-565A8A194186', -- Entity: Tax Adjustments
            100013,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c82845d8-a7f3-4ed5-9e06-8d5996c2eb1c' OR (EntityID = '36A4EA20-73D7-4752-9253-565A8A194186' AND Name = '__mj_UpdatedAt')) BEGIN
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
            'c82845d8-a7f3-4ed5-9e06-8d5996c2eb1c',
            '36A4EA20-73D7-4752-9253-565A8A194186', -- Entity: Tax Adjustments
            100014,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '572b9c0c-9e48-4f52-b1ed-ecf1e51f3cec' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'ID')) BEGIN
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
            '572b9c0c-9e48-4f52-b1ed-ecf1e51f3cec',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '074f3d75-b659-43c7-b9dc-d63949209605' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'ParcelID')) BEGIN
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
            '074f3d75-b659-43c7-b9dc-d63949209605',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100002,
            'ParcelID',
            'Parcel ID',
            'Nullable by design. A TAXDATA row may describe PERSONAL property, which has no row in Parcel. The loader records the unmatched count rather than failing -- an unmatched bill is expected, not an error.',
            'uniqueidentifier',
            16,
            0,
            0,
            1,
            NULL,
            0,
            1,
            0,
            0,
            'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB',
            'ID',
            0,
            0,
            1,
            0,
            0,
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '1b2c252b-1383-40d4-93f8-2e755b806fd6' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'SourceDocumentID')) BEGIN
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
            '1b2c252b-1383-40d4-93f8-2e755b806fd6',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100003,
            'SourceDocumentID',
            'Source Document ID',
            NULL,
            'uniqueidentifier',
            16,
            0,
            0,
            0,
            NULL,
            0,
            1,
            0,
            0,
            '30AF9254-9D7A-442A-A064-0B4448E21AB1',
            'ID',
            0,
            0,
            1,
            0,
            0,
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '74322dd6-95ac-4fbe-b85a-d44d732fca8a' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'StateParcelNumber')) BEGIN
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
            '74322dd6-95ac-4fbe-b85a-d44d732fca8a',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100004,
            'StateParcelNumber',
            'State Parcel Number',
            NULL,
            'nvarchar',
            50,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c9f0cce1-df14-4fd0-bd55-4c76619a4c08' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'AuditorTaxID')) BEGIN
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
            'c9f0cce1-df14-4fd0-bd55-4c76619a4c08',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100005,
            'AuditorTaxID',
            'Auditor Tax ID',
            NULL,
            'nvarchar',
            50,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '0938e3ad-166a-4bf7-9c3a-ccbf317d4607' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'PropertyTypeCode')) BEGIN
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
            '0938e3ad-166a-4bf7-9c3a-ccbf317d4607',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100006,
            'PropertyTypeCode',
            'Property Type Code',
            NULL,
            'nvarchar',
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
            1,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '90c149e2-6e30-467c-9b3c-cfff16a554c7' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'CountyNumber')) BEGIN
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
            '90c149e2-6e30-467c-9b3c-cfff16a554c7',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100007,
            'CountyNumber',
            'County Number',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '9d793160-d02f-4e46-b2ab-3a477e873139' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'PayYear')) BEGIN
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
            '9d793160-d02f-4e46-b2ab-3a477e873139',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100008,
            'PayYear',
            'Pay Year',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'c164af9b-1d45-47d5-a5e6-d7d30a6427e1' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'TaxpayerName')) BEGIN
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
            'c164af9b-1d45-47d5-a5e6-d7d30a6427e1',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100009,
            'TaxpayerName',
            'Taxpayer Name',
            NULL,
            'nvarchar',
            160,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3198d470-8ff6-4e4e-8ae7-3a48ebc854a0' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'LocalTaxDistrictNumber')) BEGIN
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
            '3198d470-8ff6-4e4e-8ae7-3a48ebc854a0',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100010,
            'LocalTaxDistrictNumber',
            'Local Tax District Number',
            NULL,
            'nvarchar',
            6,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6344ca3b-c9c3-4925-93b1-874897e8a95f' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'GrossAssessedValue')) BEGIN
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
            '6344ca3b-c9c3-4925-93b1-874897e8a95f',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100011,
            'GrossAssessedValue',
            'Gross Assessed Value',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f378c1dd-2988-48bd-978c-8e2abbcf10f0' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'NetAssessedValue')) BEGIN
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
            'f378c1dd-2988-48bd-978c-8e2abbcf10f0',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100012,
            'NetAssessedValue',
            'Net Assessed Value',
            'Net assessed value AFTER deductions and exemptions. GrossTaxDue is computed on THIS, not on GrossAssessedValue -- NetAssessedValue x LocalTaxRate / 100 = GrossTaxDue, exact on 172,720/172,720 records. Using gross here is one of the two ways the pre-2026-09 projection engine overstated tax.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd430f001-3a73-4e4f-983d-2c26cd7dc173' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'LocalTaxRate')) BEGIN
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
            'd430f001-3a73-4e4f-983d-2c26cd7dc173',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100013,
            'LocalTaxRate',
            'Local Tax Rate',
            NULL,
            'decimal',
            5,
            9,
            6,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '42a18f85-bc47-444a-a155-bf8ca4f24562' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'GrossTaxDue')) BEGIN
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
            '42a18f85-bc47-444a-a155-bf8ca4f24562',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100014,
            'GrossTaxDue',
            'Gross Tax Due',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '80c81018-c546-4c84-a823-f51ce10f845a' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'LocalTaxRelief')) BEGIN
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
            '80c81018-c546-4c84-a823-f51ce10f845a',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100015,
            'LocalTaxRelief',
            'Local Tax Relief',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5634f232-84e2-4d17-941f-7e51f28c421d' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'PropertyTaxCapSavings')) BEGIN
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
            '5634f232-84e2-4d17-941f-7e51f28c421d',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100016,
            'PropertyTaxCapSavings',
            'Property Tax Cap Savings',
            'The circuit-breaker cap SAVINGS reported on TS-1 line 4b -- NOT the cap ceiling, and NOT an independently subtractable term. Do NOT compute TotalPropertyTaxDue as GrossTaxDue - LocalTaxRelief - PropertyTaxCapSavings: that holds on only 57.8% of records and goes negative on real ones. The bridge is GrossTaxDue - SUM(TaxAdjustment where AdjustmentType = ''C''). The cap CEILING is derived from AVSubjectTo1Pct/2Pct/3Pct at the statutory 1/2/3 percent.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2c90d25d-d730-425c-9e04-a3fd81c431a5' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'TotalPropertyTaxDue')) BEGIN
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
            '2c90d25d-d730-425c-9e04-a3fd81c431a5',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100017,
            'TotalPropertyTaxDue',
            'Total Property Tax Due',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '44e49e29-8ed0-4aa5-b71b-5052c9ef446b' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'TotalOtherCharges')) BEGIN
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
            '44e49e29-8ed0-4aa5-b71b-5052c9ef446b',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100018,
            'TotalOtherCharges',
            'Total Other Charges',
            'Total of the bill''s Table 4 (Other Charges/Adjustments -- storm water, special assessments). DLGF carries the TOTAL only; the itemisation is not in the export and requires the county bill.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3192e807-336b-4cac-809e-1cd3de79bacd' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'AVSubjectTo1Pct')) BEGIN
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
            '3192e807-336b-4cac-809e-1cd3de79bacd',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100019,
            'AVSubjectTo1Pct',
            'AV Subject To 1 Pct',
            'Gross AV rolled into the three statutory circuit-breaker classes, summed from the eleven cap-bucket fields at positions 485-652 (TS-1 lines 1a / 1b / 1c). These are what the cap CEILING is computed from. NULL, never 0, when every contributing source field is blank.',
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'b4c67139-6837-4403-a0a7-24ad21097a05' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'AVSubjectTo2Pct')) BEGIN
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
            'b4c67139-6837-4403-a0a7-24ad21097a05',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100020,
            'AVSubjectTo2Pct',
            'AV Subject To 2 Pct',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e0330f7e-770a-4197-a48b-04e72a28ef55' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'AVSubjectTo3Pct')) BEGIN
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
            'e0330f7e-770a-4197-a48b-04e72a28ef55',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100021,
            'AVSubjectTo3Pct',
            'AV Subject To 3 Pct',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '5f088de9-770c-484b-8a0b-e6b2f2fa319a' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'AVTIF')) BEGIN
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
            '5f088de9-770c-484b-8a0b-e6b2f2fa319a',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100022,
            'AVTIF',
            'Avtif',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '506d4eef-b0b5-4632-af2d-d6410eca6da2' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = '__mj_CreatedAt')) BEGIN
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
            '506d4eef-b0b5-4632-af2d-d6410eca6da2',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100023,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'bfbc89f3-6f7f-4bf3-a1af-426d17dbb01a' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = '__mj_UpdatedAt')) BEGIN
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
            'bfbc89f3-6f7f-4bf3-a1af-426d17dbb01a',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100024,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '2cbb7387-e7e8-4c55-a699-53aaff266246' OR (EntityID = '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9' AND Name = 'ID')) BEGIN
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
            '2cbb7387-e7e8-4c55-a699-53aaff266246',
            '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9', -- Entity: Adjustment Codes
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'f55da6b6-4e31-4b48-9cd7-5771c60c6716' OR (EntityID = '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9' AND Name = 'Code')) BEGIN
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
            'f55da6b6-4e31-4b48-9cd7-5771c60c6716',
            '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9', -- Entity: Adjustment Codes
            100002,
            'Code',
            'Code',
            NULL,
            'nvarchar',
            4,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '3dd9e865-113c-417f-8f17-19bc3e681b6c' OR (EntityID = '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9' AND Name = 'AdjustmentType')) BEGIN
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
            '3dd9e865-113c-417f-8f17-19bc3e681b6c',
            '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9', -- Entity: Adjustment Codes
            100003,
            'AdjustmentType',
            'Adjustment Type',
            NULL,
            'nvarchar',
            2,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'e33393a7-ec7a-4aa1-8ef7-2c6f470918e3' OR (EntityID = '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9' AND Name = 'Name')) BEGIN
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
            'e33393a7-ec7a-4aa1-8ef7-2c6f470918e3',
            '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9', -- Entity: Adjustment Codes
            100004,
            'Name',
            'Name',
            NULL,
            'nvarchar',
            400,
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
            1,
            1,
            0,
            1,
            0,
            0,
            'Search',
            GETUTCDATE(),
            GETUTCDATE()
         )
      END;

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'edfdc89f-2547-424c-9328-2b9105442b08' OR (EntityID = '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9' AND Name = 'StatuteCite')) BEGIN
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
            'edfdc89f-2547-424c-9328-2b9105442b08',
            '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9', -- Entity: Adjustment Codes
            100005,
            'StatuteCite',
            'Statute Cite',
            NULL,
            'nvarchar',
            200,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '91ea0760-0faf-456b-a48f-475a4e316640' OR (EntityID = '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9' AND Name = 'SunsetPayYear')) BEGIN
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
            '91ea0760-0faf-456b-a48f-475a4e316640',
            '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9', -- Entity: Adjustment Codes
            100006,
            'SunsetPayYear',
            'Sunset Pay Year',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '643eb848-f552-4fbe-af8d-1f95b3a7e0e1' OR (EntityID = '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9' AND Name = 'IsCircuitBreaker')) BEGIN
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
            '643eb848-f552-4fbe-af8d-1f95b3a7e0e1',
            '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9', -- Entity: Adjustment Codes
            100007,
            'IsCircuitBreaker',
            'Is Circuit Breaker',
            NULL,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '383bc9ce-92c4-4f6f-b514-b3beed108de0' OR (EntityID = '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9' AND Name = '__mj_CreatedAt')) BEGIN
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
            '383bc9ce-92c4-4f6f-b514-b3beed108de0',
            '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9', -- Entity: Adjustment Codes
            100008,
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

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = '6b426068-1778-4739-bdcb-7fba4a680b9d' OR (EntityID = '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9' AND Name = '__mj_UpdatedAt')) BEGIN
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
            '6b426068-1778-4739-bdcb-7fba4a680b9d',
            '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9', -- Entity: Adjustment Codes
            100009,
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

/* SQL text to insert entity field value with ID 564b82a8-24ec-49b6-a850-270528161e58 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('564b82a8-24ec-49b6-a850-270528161e58', '3DD9E865-113C-417F-8F17-19BC3E681B6C', 1, 'C', 'C', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 0edc4ec0-e6eb-45f0-984b-db084b3b35b4 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('0edc4ec0-e6eb-45f0-984b-db084b3b35b4', '3DD9E865-113C-417F-8F17-19BC3E681B6C', 2, 'D', 'D', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID e257eaa9-71e1-44b7-a803-abe5b50903c3 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('e257eaa9-71e1-44b7-a803-abe5b50903c3', '3DD9E865-113C-417F-8F17-19BC3E681B6C', 3, 'E', 'E', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 3DD9E865-113C-417F-8F17-19BC3E681B6C */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='3DD9E865-113C-417F-8F17-19BC3E681B6C';

/* SQL text to insert entity field value with ID cddef7af-2890-404d-b525-efa74742c61c */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('cddef7af-2890-404d-b525-efa74742c61c', '61764790-3118-4CFF-A29E-5A8BA52DAFB0', 1, 'C', 'C', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID 827e6de7-8178-4c82-9603-c25a6793f956 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('827e6de7-8178-4c82-9603-c25a6793f956', '61764790-3118-4CFF-A29E-5A8BA52DAFB0', 2, 'D', 'D', GETUTCDATE(), GETUTCDATE());

/* SQL text to insert entity field value with ID b5b5ca31-f148-4096-bdc9-a1c810829d39 */
INSERT INTO [${flyway:defaultSchema}].[EntityFieldValue]
                                       ([ID], [EntityFieldID], [Sequence], [Value], [Code], [__mj_CreatedAt], [__mj_UpdatedAt])
                                    VALUES
                                       ('b5b5ca31-f148-4096-bdc9-a1c810829d39', '61764790-3118-4CFF-A29E-5A8BA52DAFB0', 3, 'E', 'E', GETUTCDATE(), GETUTCDATE());

/* SQL text to update ValueListType for entity field ID 61764790-3118-4CFF-A29E-5A8BA52DAFB0 */
UPDATE [${flyway:defaultSchema}].[EntityField] SET ValueListType='List' WHERE ID='61764790-3118-4CFF-A29E-5A8BA52DAFB0';


/* Create Entity Relationship: Source Documents -> Tax Adjustments (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = '175d0b04-dcb8-4033-93a3-29d2cf0cd19d'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('175d0b04-dcb8-4033-93a3-29d2cf0cd19d', '30AF9254-9D7A-442A-A064-0B4448E21AB1', '36A4EA20-73D7-4752-9253-565A8A194186', 'SourceDocumentID', 'One To Many', 1, 1, 24, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Source Documents -> Tax Bills (One To Many via SourceDocumentID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'b824d387-e7ae-4012-b06e-79628757c466'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('b824d387-e7ae-4012-b06e-79628757c466', '30AF9254-9D7A-442A-A064-0B4448E21AB1', '0458238B-EFE5-4086-8722-6449EFCDAD11', 'SourceDocumentID', 'One To Many', 1, 1, 25, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Tax Bills -> Tax Adjustments (One To Many via TaxBillID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'b7f95a43-a572-4205-9f1f-a45315e73c1a'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('b7f95a43-a572-4205-9f1f-a45315e73c1a', '0458238B-EFE5-4086-8722-6449EFCDAD11', '36A4EA20-73D7-4752-9253-565A8A194186', 'TaxBillID', 'One To Many', 1, 1, 1, GETUTCDATE(), GETUTCDATE())
   END;


/* Create Entity Relationship: Parcels -> Tax Bills (One To Many via ParcelID) */
   IF NOT EXISTS (
      SELECT 1 FROM [${flyway:defaultSchema}].[EntityRelationship] WHERE [ID] = 'ec107678-7de7-4614-a4dc-600a5f9cdc81'
   )
   BEGIN
      INSERT INTO [${flyway:defaultSchema}].[EntityRelationship] ([ID], [EntityID], [RelatedEntityID], [RelatedEntityJoinField], [Type], [BundleInAPI], [DisplayInForm], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt])
                    VALUES ('ec107678-7de7-4614-a4dc-600a5f9cdc81', 'D0F9D3D3-2E68-4ABA-8891-8DEC85F300FB', '0458238B-EFE5-4086-8722-6449EFCDAD11', 'ParcelID', 'One To Many', 1, 1, 21, GETUTCDATE(), GETUTCDATE())
   END;

/* Index for Foreign Keys for AdjustmentCode */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Adjustment Codes
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------;

/* Base View SQL for Adjustment Codes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Adjustment Codes
-- Item: vwAdjustmentCodes
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Adjustment Codes
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  AdjustmentCode
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwAdjustmentCodes]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwAdjustmentCodes];
GO

CREATE VIEW [indiana_tax].[vwAdjustmentCodes]
AS
SELECT
    a.*
FROM
    [indiana_tax].[AdjustmentCode] AS a
GO
GRANT SELECT ON [indiana_tax].[vwAdjustmentCodes] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Adjustment Codes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Adjustment Codes
-- Item: Permissions for vwAdjustmentCodes
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwAdjustmentCodes] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Adjustment Codes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Adjustment Codes
-- Item: spCreateAdjustmentCode
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR AdjustmentCode
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateAdjustmentCode]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateAdjustmentCode];
GO

CREATE PROCEDURE [indiana_tax].[spCreateAdjustmentCode]
    @ID uniqueidentifier = NULL,
    @Code nvarchar(2),
    @AdjustmentType nvarchar(1),
    @Name nvarchar(200),
    @StatuteCite_Clear bit = 0,
    @StatuteCite nvarchar(100) = NULL,
    @SunsetPayYear_Clear bit = 0,
    @SunsetPayYear int = NULL,
    @IsCircuitBreaker bit = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[AdjustmentCode]
            (
                [ID],
                [Code],
                [AdjustmentType],
                [Name],
                [StatuteCite],
                [SunsetPayYear],
                [IsCircuitBreaker]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @Code,
                @AdjustmentType,
                @Name,
                CASE WHEN @StatuteCite_Clear = 1 THEN NULL ELSE ISNULL(@StatuteCite, NULL) END,
                CASE WHEN @SunsetPayYear_Clear = 1 THEN NULL ELSE ISNULL(@SunsetPayYear, NULL) END,
                ISNULL(@IsCircuitBreaker, 0)
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[AdjustmentCode]
            (
                [Code],
                [AdjustmentType],
                [Name],
                [StatuteCite],
                [SunsetPayYear],
                [IsCircuitBreaker]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @Code,
                @AdjustmentType,
                @Name,
                CASE WHEN @StatuteCite_Clear = 1 THEN NULL ELSE ISNULL(@StatuteCite, NULL) END,
                CASE WHEN @SunsetPayYear_Clear = 1 THEN NULL ELSE ISNULL(@SunsetPayYear, NULL) END,
                ISNULL(@IsCircuitBreaker, 0)
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwAdjustmentCodes] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateAdjustmentCode] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Adjustment Codes */

GRANT EXECUTE ON [indiana_tax].[spCreateAdjustmentCode] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Adjustment Codes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Adjustment Codes
-- Item: spUpdateAdjustmentCode
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR AdjustmentCode
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateAdjustmentCode]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateAdjustmentCode];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateAdjustmentCode]
    @ID uniqueidentifier,
    @Code nvarchar(2) = NULL,
    @AdjustmentType nvarchar(1) = NULL,
    @Name nvarchar(200) = NULL,
    @StatuteCite_Clear bit = 0,
    @StatuteCite nvarchar(100) = NULL,
    @SunsetPayYear_Clear bit = 0,
    @SunsetPayYear int = NULL,
    @IsCircuitBreaker bit = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AdjustmentCode]
    SET
        [Code] = ISNULL(@Code, [Code]),
        [AdjustmentType] = ISNULL(@AdjustmentType, [AdjustmentType]),
        [Name] = ISNULL(@Name, [Name]),
        [StatuteCite] = CASE WHEN @StatuteCite_Clear = 1 THEN NULL ELSE ISNULL(@StatuteCite, [StatuteCite]) END,
        [SunsetPayYear] = CASE WHEN @SunsetPayYear_Clear = 1 THEN NULL ELSE ISNULL(@SunsetPayYear, [SunsetPayYear]) END,
        [IsCircuitBreaker] = ISNULL(@IsCircuitBreaker, [IsCircuitBreaker])
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwAdjustmentCodes] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwAdjustmentCodes]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateAdjustmentCode] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the AdjustmentCode table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateAdjustmentCode]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateAdjustmentCode];
GO
CREATE TRIGGER [indiana_tax].trgUpdateAdjustmentCode
ON [indiana_tax].[AdjustmentCode]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AdjustmentCode]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[AdjustmentCode] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Adjustment Codes */

GRANT EXECUTE ON [indiana_tax].[spUpdateAdjustmentCode] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Adjustment Codes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Adjustment Codes
-- Item: spDeleteAdjustmentCode
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR AdjustmentCode
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteAdjustmentCode]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteAdjustmentCode];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteAdjustmentCode]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[AdjustmentCode]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteAdjustmentCode] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Adjustment Codes */

GRANT EXECUTE ON [indiana_tax].[spDeleteAdjustmentCode] TO [cdp_Developer], [cdp_Integration];

/* Index for Foreign Keys for TaxAdjustment */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Tax Adjustments
-- Item: Index for Foreign Keys
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------
-- Index for foreign key TaxBillID in table TaxAdjustment
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_TaxAdjustment_TaxBillID' 
    AND object_id = OBJECT_ID('[indiana_tax].[TaxAdjustment]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_TaxAdjustment_TaxBillID ON [indiana_tax].[TaxAdjustment] ([TaxBillID]);

-- Index for foreign key SourceDocumentID in table TaxAdjustment
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IDX_AUTO_MJ_FKEY_TaxAdjustment_SourceDocumentID' 
    AND object_id = OBJECT_ID('[indiana_tax].[TaxAdjustment]')
)
CREATE INDEX IDX_AUTO_MJ_FKEY_TaxAdjustment_SourceDocumentID ON [indiana_tax].[TaxAdjustment] ([SourceDocumentID]);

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

/* SQL text to update entity field related entity name field map for entity field ID 074F3D75-B659-43C7-B9DC-D63949209605 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='074F3D75-B659-43C7-B9DC-D63949209605', @RelatedEntityNameFieldMap='Parcel';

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
    t.*
FROM
    [indiana_tax].[TaxAdjustment] AS t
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
    @AVTIF decimal(14, 2) = NULL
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
                [AVTIF]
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
                CASE WHEN @AVTIF_Clear = 1 THEN NULL ELSE ISNULL(@AVTIF, NULL) END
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
                [AVTIF]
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
                CASE WHEN @AVTIF_Clear = 1 THEN NULL ELSE ISNULL(@AVTIF, NULL) END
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
    @AVTIF decimal(14, 2) = NULL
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
        [AVTIF] = CASE WHEN @AVTIF_Clear = 1 THEN NULL ELSE ISNULL(@AVTIF, [AVTIF]) END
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

/* SQL text to insert 1 new entity field(s) */

      IF NOT EXISTS (SELECT 1 FROM [${flyway:defaultSchema}].[EntityField] WHERE ID = 'd3fdc9cc-f751-4b89-8b41-64efc9e66237' OR (EntityID = '0458238B-EFE5-4086-8722-6449EFCDAD11' AND Name = 'Parcel')) BEGIN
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
            'd3fdc9cc-f751-4b89-8b41-64efc9e66237',
            '0458238B-EFE5-4086-8722-6449EFCDAD11', -- Entity: Tax Bills
            100049,
            'Parcel',
            'Parcel',
            NULL,
            'nvarchar',
            60,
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

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = 'F75C55DB-0A1E-471A-854B-8E6844BED517'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '61764790-3118-4CFF-A29E-5A8BA52DAFB0'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'F75C55DB-0A1E-471A-854B-8E6844BED517'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '92884F21-37BA-4008-9140-434A57A346B0'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'FA9B0FE1-21EB-4AAA-B573-227A761185A2'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '84BBC8A9-68C9-46B0-996E-C89204CC65FE'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '61764790-3118-4CFF-A29E-5A8BA52DAFB0'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'F75C55DB-0A1E-471A-854B-8E6844BED517'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = 'F75C55DB-0A1E-471A-854B-8E6844BED517'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = '61764790-3118-4CFF-A29E-5A8BA52DAFB0'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'F55DA6B6-4E31-4B48-9CD7-5771C60C6716'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '3DD9E865-113C-417F-8F17-19BC3E681B6C'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '91EA0760-0FAF-456B-A48F-475A4E316640'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '643EB848-F552-4FBE-AF8D-1F95B3A7E0E1'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'F55DA6B6-4E31-4B48-9CD7-5771C60C6716'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'Exact'
               WHERE ID = 'F55DA6B6-4E31-4B48-9CD7-5771C60C6716'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'E33393A7-EC7A-4AA1-8EF7-2C6F470918E3'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set field properties for entity */

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IsNameField = 1
               WHERE ID = '74322DD6-95AC-4FBE-B85A-D44D732FCA8A'
               AND AutoUpdateIsNameField = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '74322DD6-95AC-4FBE-B85A-D44D732FCA8A'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '0938E3AD-166A-4BF7-9C3A-CCBF317D4607'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '9D793160-D02F-4E46-B2AB-3A477E873139'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = 'C164AF9B-1D45-47D5-A5E6-D7D30A6427E1'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '42A18F85-BC47-444A-A155-BF8CA4F24562'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET DefaultInView = 1
               WHERE ID = '2C90D25D-D730-425C-9E04-A3FD81C431A5'
               AND AutoUpdateDefaultInView = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = '74322DD6-95AC-4FBE-B85A-D44D732FCA8A'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'C9F0CCE1-DF14-4FD0-BD55-4C76619A4C08'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET IncludeInUserSearchAPI = 1
               WHERE ID = 'C164AF9B-1D45-47D5-A5E6-D7D30A6427E1'
               AND AutoUpdateIncludeInUserSearchAPI = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = '74322DD6-95AC-4FBE-B85A-D44D732FCA8A'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'C164AF9B-1D45-47D5-A5E6-D7D30A6427E1'
               AND AutoUpdateUserSearchPredicate = 1;

               UPDATE [${flyway:defaultSchema}].[EntityField]
               SET UserSearchPredicateAPI = 'BeginsWith'
               WHERE ID = 'C9F0CCE1-DF14-4FD0-BD55-4C76619A4C08'
               AND AutoUpdateUserSearchPredicate = 1;

/* Set categories for 9 fields */

-- UPDATE Entity Field Category Info Adjustment Codes.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2CBB7387-E7E8-4C55-A699-53AAFF266246' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Adjustment Codes.Code 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Adjustment Code Details',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = 'F55DA6B6-4E31-4B48-9CD7-5771C60C6716' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Adjustment Codes.AdjustmentType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Adjustment Code Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3DD9E865-113C-417F-8F17-19BC3E681B6C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Adjustment Codes.Name 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Adjustment Code Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E33393A7-EC7A-4AA1-8EF7-2C6F470918E3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Adjustment Codes.StatuteCite 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Statutory Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Statute Citation',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'EDFDC89F-2547-424C-9328-2B9105442B08' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Adjustment Codes.SunsetPayYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Statutory Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '91EA0760-0FAF-456B-A48F-475A4E316640' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Adjustment Codes.IsCircuitBreaker 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Circuit Breaker Classification',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '643EB848-F552-4FBE-AF8D-1F95B3A7E0E1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Adjustment Codes.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '383BC9CE-92C4-4F6F-B514-B3BEED108DE0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Adjustment Codes.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6B426068-1778-4739-BDCB-7FBA4A680B9D' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-sliders-h */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-sliders-h', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('479b01ca-4e2c-410a-8621-57757931ce83', '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9', 'FieldCategoryInfo', '{"Adjustment Code Details":{"icon":"fa fa-tag","description":"Core adjustment code identifier, type classification, and display name"},"Statutory Information":{"icon":"fa fa-gavel","description":"Legal statute citation and sunset year tracking for assessment change calculations"},"Circuit Breaker Classification":{"icon":"fa fa-check-circle","description":"Flag identifying whether this code represents a circuit-breaker (capped parcel) classification"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('4d12f8ab-caba-483b-ae9d-e068f743b4bf', '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9', 'FieldCategoryIcons', '{"Adjustment Code Details":"fa fa-tag","Statutory Information":"fa fa-gavel","Circuit Breaker Classification":"fa fa-check-circle","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=false for NEW entity (category: reference, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 0, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '915E0C42-FBFF-4AC6-ABAF-ECC69BF312F9';

/* Set categories for 14 fields */

-- UPDATE Entity Field Category Info Tax Adjustments.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3AA6FFB2-9C2E-4A31-BF71-6AD7FE02E609' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Adjustments.TaxBillID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Adjustment Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax Bill',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4CBC0497-B995-4E96-AF26-04F4854F3755' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Adjustments.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Adjustment Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Source Document',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3614B438-170F-4BA2-8EB4-D61940B0B742' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Adjustments.AdjustmentInstanceNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Adjustment Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'ACA6C6B9-8AF1-4278-B635-02D88F384439' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Adjustments.AdjustmentType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Adjustment Details',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '61764790-3118-4CFF-A29E-5A8BA52DAFB0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Adjustments.AdjustmentCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Adjustment Details',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = 'Other'
WHERE 
   ID = 'F75C55DB-0A1E-471A-854B-8E6844BED517' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Adjustments.TotalAdjustmentAmount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Adjustment Amount',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '92884F21-37BA-4008-9140-434A57A346B0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Adjustments.AmountSubjectTo1Pct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Adjustment Amount',
   GeneratedFormSection = 'Category',
   DisplayName = 'Amount Subject To 1%',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '4632647B-07BA-4621-A102-F4E6E9428145' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Adjustments.AmountSubjectTo2Pct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Adjustment Amount',
   GeneratedFormSection = 'Category',
   DisplayName = 'Amount Subject To 2%',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '0469E524-E943-4A86-8220-91887DB63F90' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Adjustments.AmountSubjectTo3Pct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Adjustment Amount',
   GeneratedFormSection = 'Category',
   DisplayName = 'Amount Subject To 3%',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'EFF24244-6523-4DA4-B4CB-E7745F818EDA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Adjustments.StartingYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Adjustment Term',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'FA9B0FE1-21EB-4AAA-B573-227A761185A2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Adjustments.NumberOfYears 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Adjustment Term',
   GeneratedFormSection = 'Category',
   DisplayName = 'Number of Years',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '84BBC8A9-68C9-46B0-996E-C89204CC65FE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Adjustments.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6A383C84-0099-4BCD-ADEB-A011BCA36FCE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Adjustments.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C82845D8-A7F3-4ED5-9E06-8D5996C2EB1C' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-receipt */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-receipt', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '36A4EA20-73D7-4752-9253-565A8A194186';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('37c99905-69ad-441f-9a74-c8ae18b01f9e', '36A4EA20-73D7-4752-9253-565A8A194186', 'FieldCategoryInfo', '{"Adjustment Details":{"icon":"fa fa-edit","description":"Core adjustment information including type, code, and links to tax bill and source document"},"Adjustment Amount":{"icon":"fa fa-dollar-sign","description":"Monetary amounts of the adjustment broken down by applicable tax rate tiers"},"Adjustment Term":{"icon":"fa fa-calendar","description":"Starting year and duration for time-limited adjustments (abatements and TIF)"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed audit and tracking fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('d2f71a70-bd2a-4479-b3ce-6c6a45e36dc3', '36A4EA20-73D7-4752-9253-565A8A194186', 'FieldCategoryIcons', '{"Adjustment Details":"fa fa-edit","Adjustment Amount":"fa fa-dollar-sign","Adjustment Term":"fa fa-calendar","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: supporting, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '36A4EA20-73D7-4752-9253-565A8A194186';

/* Set categories for 25 fields */

-- UPDATE Entity Field Category Info Tax Bills.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '572B9C0C-9E48-4F52-B1ED-ECF1E51F3CEC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.SourceDocumentID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '1B2C252B-1383-40D4-93F8-2E755B806FD6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.__mj_CreatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '506D4EEF-B0B5-4632-AF2D-D6410ECA6DA2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.__mj_UpdatedAt 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'BFBC89F3-6F7F-4BF3-A1AF-426D17DBB01A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '074F3D75-B659-43C7-B9DC-D63949209605' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.StateParcelNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '74322DD6-95AC-4FBE-B85A-D44D732FCA8A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.AuditorTaxID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Identification',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = 'C9F0CCE1-DF14-4FD0-BD55-4C76619A4C08' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.PropertyTypeCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Property Type',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '0938E3AD-166A-4BF7-9C3A-CCBF317D4607' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.Parcel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel Number',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D3FDC9CC-F751-4B89-8B41-64EFC9E66237' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.CountyNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Jurisdiction Information',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '90C149E2-6E30-467C-9B3C-CFFF16A554C7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.PayYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Jurisdiction Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '9D793160-D02F-4E46-B2AB-3A477E873139' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.TaxpayerName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Jurisdiction Information',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'C164AF9B-1D45-47D5-A5E6-D7D30A6427E1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.LocalTaxDistrictNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Jurisdiction Information',
   GeneratedFormSection = 'Category',
   ExtendedType = 'Code',
   CodeType = NULL
WHERE 
   ID = '3198D470-8FF6-4E4E-8AE7-3A48EBC854A0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.GrossAssessedValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment and Valuation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '6344CA3B-C9C3-4925-93B1-874897E8A95F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.NetAssessedValue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment and Valuation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'F378C1DD-2988-48BD-978C-8E2ABBCF10F0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.AVSubjectTo1Pct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment and Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Subject to 1%',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '3192E807-336B-4CAC-809E-1CD3DE79BACD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.AVSubjectTo2Pct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment and Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Subject to 2%',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'B4C67139-6837-4403-A0A7-24AD21097A05' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.AVSubjectTo3Pct 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment and Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Subject to 3%',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'E0330F7E-770A-4197-A48B-04E72A28EF55' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.AVTIF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment and Valuation',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV TIF',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5F088DE9-770C-484B-8A0B-E6B2F2FA319A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.LocalTaxRate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Calculation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = 'D430F001-3A73-4E4F-983D-2C26CD7DC173' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.GrossTaxDue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Calculation',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '42A18F85-BC47-444A-A155-BF8CA4F24562' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.LocalTaxRelief 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Adjustments',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '80C81018-C546-4C84-A823-F51CE10F845A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.PropertyTaxCapSavings 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Adjustments',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '5634F232-84E2-4D17-941F-7E51F28C421D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.TotalPropertyTaxDue 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Bill Total',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '2C90D25D-D730-425C-9E04-A3FD81C431A5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Tax Bills.TotalOtherCharges 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Bill Total',
   GeneratedFormSection = 'Category',
   ExtendedType = NULL,
   CodeType = NULL
WHERE 
   ID = '44E49E29-8ED0-4AA5-B71B-5052C9EF446B' AND AutoUpdateCategory = 1;

/* Set entity icon to fa fa-file-invoice-dollar */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa fa-file-invoice-dollar', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '0458238B-EFE5-4086-8722-6449EFCDAD11';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('8c07aef8-db07-415b-96eb-90f1c3446cce', '0458238B-EFE5-4086-8722-6449EFCDAD11', 'FieldCategoryInfo', '{"Property Identification":{"icon":"fa fa-map-marker-alt","description":"Property identifiers including parcel numbers, auditor tax ID, and property type"},"Jurisdiction Information":{"icon":"fa fa-building","description":"Tax jurisdiction details including county, tax district, pay year, and taxpayer information"},"Assessment and Valuation":{"icon":"fa fa-calculator","description":"Property assessment values and circuit-breaker AV subject to various tax rates"},"Tax Calculation":{"icon":"fa fa-percent","description":"Tax rate and gross tax computation from assessed value"},"Tax Adjustments":{"icon":"fa fa-minus-circle","description":"Tax relief and property tax cap adjustments applied to reduce tax liability"},"Bill Total":{"icon":"fa fa-money-bill-wave","description":"Final amounts due including property tax and other charges on the bill"},"System Metadata":{"icon":"fa fa-cog","description":"System-managed identifiers, audit timestamps, and data provenance fields"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('7caad781-3a35-4ec2-ae11-e8f26e584859', '0458238B-EFE5-4086-8722-6449EFCDAD11', 'FieldCategoryIcons', '{"Property Identification":"fa fa-map-marker-alt","Jurisdiction Information":"fa fa-building","Assessment and Valuation":"fa fa-calculator","Tax Calculation":"fa fa-percent","Tax Adjustments":"fa fa-minus-circle","Bill Total":"fa fa-money-bill-wave","System Metadata":"fa fa-cog"}', GETUTCDATE(), GETUTCDATE());

/* Set DefaultForNewUser=true for NEW entity (category: primary, confidence: high) */

         UPDATE [${flyway:defaultSchema}].[ApplicationEntity]
         SET [DefaultForNewUser] = 1, [__mj_UpdatedAt] = GETUTCDATE()
         WHERE [EntityID] = '0458238B-EFE5-4086-8722-6449EFCDAD11';

