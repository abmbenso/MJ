/* SQL generated to add entity Statewide Commercial Roll to application ID: '49E87630-494F-460F-8CF4-724B96F0F8B3' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                    ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                    ('49E87630-494F-460F-8CF4-724B96F0F8B3', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '49E87630-494F-460F-8CF4-724B96F0F8B3'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add permission for entity Statewide Commercial Roll for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                 ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                 ('F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add permission for entity Statewide Commercial Roll for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                 ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                 ('F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add permission for entity Statewide Commercial Roll for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                 ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                 ('F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to update virtual entity field ID for entity Statewide Commercial Roll */
UPDATE
                                    [${flyway:defaultSchema}].[EntityField]
                                  SET
                                    Sequence=1,
                                    Type='uniqueidentifier',
                                    AllowsNull=0,
                                    
                                    Length=16,
                                    Precision=0,
                                    Scale=0
                                  WHERE
                                    ID = 'FC368D3E-F36B-1410-86A0-00AF44FCF2C9';

/* SQL text to add virtual entity field ParcelID for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '834f5e85-0621-4baf-add5-d8f1d59a281b', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'ParcelID', 'uniqueidentifier', 1,
                                       16, 0, 0,
                                       2, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field CountyNumber for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '66e10111-3f5f-496d-ab10-b936fd7c3ecb', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'CountyNumber', 'int', 0,
                                       4, 10, 0,
                                       3, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field CountyName for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '88505d81-541f-43ba-8338-141a86021712', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'CountyName', 'nvarchar', 0,
                                       100, 0, 0,
                                       4, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field StateParcelNumber for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'd7f4d12b-6509-4afb-8736-c2909c98dc86', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'StateParcelNumber', 'nvarchar', 0,
                                       36, 0, 0,
                                       5, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field StateParcelNumberFormatted for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'c3fee193-bd91-4a61-a3fa-5ab87b1d06fe', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'StateParcelNumberFormatted', 'nvarchar', 0,
                                       48, 0, 0,
                                       6, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field SitusAddress for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'bae0ee05-b77e-44ed-b442-97f35f5e80f3', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'SitusAddress', 'nvarchar', 1,
                                       240, 0, 0,
                                       7, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field SitusCity for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '05c1bb85-d898-48a4-b8ee-e0c178d71b23', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'SitusCity', 'nvarchar', 1,
                                       120, 0, 0,
                                       8, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxpayerName for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '9bd526cb-f054-41a3-a9e8-11f6b8841ef2', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'TaxpayerName', 'nvarchar', 1,
                                       400, 0, 0,
                                       9, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxpayerNamePayYear for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'd4c11c8d-6368-4cf0-8265-f5bef39b4ac9', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'TaxpayerNamePayYear', 'int', 1,
                                       4, 10, 0,
                                       10, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field PropertyClassCode for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'aa60dc53-11e4-4a1d-a1cd-0844235fc57e', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'PropertyClassCode', 'nvarchar', 1,
                                       6, 0, 0,
                                       11, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field PropertyClassLabel for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '1eb58a0c-a8cb-4438-b265-1d9ba2a24c6b', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'PropertyClassLabel', 'nvarchar', 1,
                                       240, 0, 0,
                                       12, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field ClassAssessmentYear for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'b7ec3042-0afc-4f08-a20b-57e5a899ea54', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'ClassAssessmentYear', 'int', 1,
                                       4, 10, 0,
                                       13, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field ClassSource for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'b425b8ef-1fa3-4c55-9710-3da0717d0410', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'ClassSource', 'nvarchar', 0,
                                       40, 0, 0,
                                       14, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field StatutoryGroup for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'cbcf83eb-0d99-4656-9d18-82e5cca156d9', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'StatutoryGroup', 'nvarchar', 1,
                                       40, 0, 0,
                                       15, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AssessmentYear for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '25212ba0-59d3-4a90-ac93-606d7ffef2ba', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'AssessmentYear', 'int', 1,
                                       4, 10, 0,
                                       16, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field BuildingCount for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '9f1f2586-891f-41d0-a3bd-f4f79884480b', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'BuildingCount', 'int', 1,
                                       4, 10, 0,
                                       17, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field PricedSF for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '4632573e-c7da-4101-a177-22a2f144b495', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'PricedSF', 'decimal', 1,
                                       17, 38, 2,
                                       18, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field SizeYear for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '5b477a88-4f65-4344-a244-59761bf965b4', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'SizeYear', 'int', 1,
                                       4, 10, 0,
                                       19, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field SizeSource for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '5c82f0d4-e7af-4f26-a2c3-e46e3d320f1d', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'SizeSource', 'nvarchar', 1,
                                       18, 0, 0,
                                       20, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field PredominantUseCode for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '2c047fa6-ef3f-49c6-b4c9-19d4f95d8493', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'PredominantUseCode', 'nvarchar', 1,
                                       40, 0, 0,
                                       21, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field DlgfLandAV for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'f8fd15cb-67c6-40c2-8685-00b7f2afff16', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'DlgfLandAV', 'decimal', 1,
                                       9, 14, 2,
                                       22, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field DlgfImprovementAV for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '05c8840e-495b-4052-86e9-8b4085106205', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'DlgfImprovementAV', 'decimal', 1,
                                       9, 14, 2,
                                       23, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field DlgfTotalAV for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'e564c31a-96c1-49f6-91b5-41e5a8bc4791', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'DlgfTotalAV', 'decimal', 1,
                                       9, 14, 2,
                                       24, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field DlgfSourceName for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '31a26b28-ac57-4740-b74a-38497eae533a', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'DlgfSourceName', 'nvarchar', 1,
                                       26, 0, 0,
                                       25, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field DlgfDocumentDate for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'f2452725-12e7-4afa-b67f-8c893285dcfb', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'DlgfDocumentDate', 'date', 1,
                                       3, 10, 0,
                                       26, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field DlgfAllocatedToLand for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '9045ae4f-f7ac-40a6-b5fa-2eec1b9a9e42', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'DlgfAllocatedToLand', 'bit', 1,
                                       1, 1, 0,
                                       27, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field BestLandAV for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'e433a1bd-3254-420a-a704-7926963e2495', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'BestLandAV', 'decimal', 1,
                                       9, 18, 2,
                                       28, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field BestImprovementAV for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '0ae259be-18d8-4118-ad3d-dfdafaaa2524', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'BestImprovementAV', 'decimal', 1,
                                       9, 18, 2,
                                       29, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field BestTotalAV for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'e692aeb1-cd44-451b-a7b9-22db002b87d7', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'BestTotalAV', 'decimal', 1,
                                       9, 18, 2,
                                       30, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field BestSourceName for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'f3e33193-1864-4067-8cd7-039283826ce7', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'BestSourceName', 'nvarchar', 1,
                                       200, 0, 0,
                                       31, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field BestDocumentDate for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'c5b299b6-6c75-40c6-8376-de0c7f24ce89', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'BestDocumentDate', 'date', 1,
                                       3, 10, 0,
                                       32, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field BestIsCountyRecord for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'b5793d0a-044f-495d-a010-b39a31f86b3f', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'BestIsCountyRecord', 'bit', 1,
                                       1, 1, 0,
                                       33, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field BestAllocatedToLand for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '5a623d57-d074-46a6-a872-517646d9d716', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'BestAllocatedToLand', 'bit', 1,
                                       1, 1, 0,
                                       34, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Tax for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '73441893-a895-4e02-932e-8a7bd787e895', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'Tax', 'decimal', 1,
                                       9, 18, 2,
                                       35, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxPayYear for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '1f76b18c-f8e9-4ef6-bae1-e0d64e8a242b', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'TaxPayYear', 'int', 1,
                                       4, 10, 0,
                                       36, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxSourceName for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '381fc03a-dd49-44b1-958e-90a842772efd', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'TaxSourceName', 'nvarchar', 1,
                                       200, 0, 0,
                                       37, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field OwnerPortfolioID for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'efb40b9a-4ca9-4dad-bc1d-8104dd8f40c6', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'OwnerPortfolioID', 'uniqueidentifier', 1,
                                       16, 0, 0,
                                       38, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field OwnerLabel for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '19b9138f-ef38-4d97-a72e-5b9a991dd02a', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'OwnerLabel', 'nvarchar', 1,
                                       600, 0, 0,
                                       39, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field OwnerGroupKeyType for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '0151520e-9724-49ef-9f1a-5614faa5654f', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'OwnerGroupKeyType', 'nvarchar', 1,
                                       24, 0, 0,
                                       40, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field OwnerParcelCount for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'bda2ad76-42d3-40de-8f6c-02de8a6952ff', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'OwnerParcelCount', 'int', 1,
                                       4, 10, 0,
                                       41, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field OwnerCountyCount for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '461862e3-a4fe-4224-8da8-3ceaf6867276', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'OwnerCountyCount', 'int', 1,
                                       4, 10, 0,
                                       42, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field OwnerRunDate for entity Statewide Commercial Roll */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '3d3d8bbc-a620-4ef7-bad2-b02009714bff', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'OwnerRunDate', 'datetimeoffset', 1,
                                       10, 34, 7,
                                       43, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to update virtual entity updated date for Statewide Commercial Roll */
UPDATE [${flyway:defaultSchema}].[Entity] SET [__mj_UpdatedAt]=GETUTCDATE() WHERE ID='F5368D3E-F36B-1410-86A0-00AF44FCF2C9';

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

/* Set LLM-identified PKs for Statewide Commercial Roll: ID */
UPDATE [${flyway:defaultSchema}].[EntityField]
                        SET IsPrimaryKey=0, IsUnique=0
                        WHERE EntityID='F5368D3E-F36B-1410-86A0-00AF44FCF2C9' AND IsPrimaryKey=1 AND IsSoftPrimaryKey=0;
UPDATE [${flyway:defaultSchema}].[EntityField]
                         SET IsPrimaryKey=1, IsUnique=1, IsSoftPrimaryKey=1
                         WHERE EntityID='F5368D3E-F36B-1410-86A0-00AF44FCF2C9' AND Name='ID';

/* Set LLM-generated descriptions for Statewide Commercial Roll (1 fields) */
UPDATE [${flyway:defaultSchema}].[EntityField]
                         SET Description='Unique identifier for this statewide commercial roll record'
                         WHERE EntityID='F5368D3E-F36B-1410-86A0-00AF44FCF2C9' AND Name='ID';

/* Set categories for 43 fields */

-- UPDATE Entity Field Category Info Statewide Commercial Roll.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'System Metadata',
   GeneratedFormSection = 'Category',
   DisplayName = 'Record ID'
WHERE 
   ID = 'FC368D3E-F36B-1410-86A0-00AF44FCF2C9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.ParcelID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Parcel'
WHERE 
   ID = '834F5E85-0621-4BAF-ADD5-D8F1D59A281B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.CountyNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'County Number'
WHERE 
   ID = '66E10111-3F5F-496D-AB10-B936FD7C3ECB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.CountyName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'County Name'
WHERE 
   ID = '88505D81-541F-43BA-8338-141A86021712' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.StateParcelNumber 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'State Parcel Number'
WHERE 
   ID = 'D7F4D12B-6509-4AFB-8736-C2909C98DC86' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.StateParcelNumberFormatted 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Parcel Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'State Parcel Number (Formatted)'
WHERE 
   ID = 'C3FEE193-BD91-4A61-A3FA-5AB87B1D06FE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.SitusAddress 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Location',
   GeneratedFormSection = 'Category',
   DisplayName = 'Street Address'
WHERE 
   ID = 'BAE0EE05-B77E-44ED-B442-97F35F5E80F3' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.SitusCity 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Location',
   GeneratedFormSection = 'Category',
   DisplayName = 'City'
WHERE 
   ID = '05C1BB85-D898-48A4-B8EE-E0C178D71B23' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.TaxpayerName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Taxpayer Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Taxpayer Name'
WHERE 
   ID = '9BD526CB-F054-41A3-A9E8-11F6B8841EF2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.TaxpayerNamePayYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Taxpayer Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Taxpayer Name Year'
WHERE 
   ID = 'D4C11C8D-6368-4CF0-8265-F5BEF39B4AC9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.PropertyClassCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Classification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Property Class Code'
WHERE 
   ID = 'AA60DC53-11E4-4A1D-A1CD-0844235FC57E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.PropertyClassLabel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Classification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Property Class'
WHERE 
   ID = '1EB58A0C-A8CB-4438-B265-1D9BA2A24C6B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.ClassAssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Classification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Class Assessment Year'
WHERE 
   ID = 'B7EC3042-0AFC-4F08-A20B-57E5A899EA54' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.ClassSource 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Classification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Class Source'
WHERE 
   ID = 'B425B8EF-1FA3-4C55-9710-3DA0717D0410' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.StatutoryGroup 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Classification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Statutory Group'
WHERE 
   ID = 'CBCF83EB-0D99-4656-9D18-82E5CCA156D9' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Assessment Year'
WHERE 
   ID = '25212BA0-59D3-4A90-AC93-606D7FFEF2BA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.BuildingCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Number of Buildings'
WHERE 
   ID = '9F1F2586-891F-41D0-A3BD-F4F79884480B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.PricedSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Priced Square Footage'
WHERE 
   ID = '4632573E-C7DA-4101-A177-22A2F144B495' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.SizeYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Size Data Year'
WHERE 
   ID = '5B477A88-4F65-4344-A244-59761BF965B4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.SizeSource 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Size Data Source'
WHERE 
   ID = '5C82F0D4-E7AF-4F26-A2C3-E46E3D320F1D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.PredominantUseCode 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Predominant Use Code'
WHERE 
   ID = '2C047FA6-EF3F-49C6-B4C9-19D4F95D8493' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.DlgfLandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'DLGF Assessment Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'DLGF Land AV'
WHERE 
   ID = 'F8FD15CB-67C6-40C2-8685-00B7F2AFFF16' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.DlgfImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'DLGF Assessment Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'DLGF Improvement AV'
WHERE 
   ID = '05C8840E-495B-4052-86E9-8B4085106205' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.DlgfTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'DLGF Assessment Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'DLGF Total AV'
WHERE 
   ID = 'E564C31A-96C1-49F6-91B5-41E5A8BC4791' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.DlgfSourceName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'DLGF Assessment Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'DLGF Source'
WHERE 
   ID = '31A26B28-AC57-4740-B74A-38497EAE533A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.DlgfDocumentDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'DLGF Assessment Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'DLGF Document Date'
WHERE 
   ID = 'F2452725-12E7-4AFA-B67F-8C893285DCFB' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.DlgfAllocatedToLand 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'DLGF Assessment Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'DLGF Allocated to Land'
WHERE 
   ID = '9045AE4F-F7AC-40A6-B5FA-2EEC1B9A9E42' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.BestLandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Headline Assessment Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Best Land AV'
WHERE 
   ID = 'E433A1BD-3254-420A-A704-7926963E2495' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.BestImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Headline Assessment Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Best Improvement AV'
WHERE 
   ID = '0AE259BE-18D8-4118-AD3D-DFDAFAAA2524' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.BestTotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Headline Assessment Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Best Total AV'
WHERE 
   ID = 'E692AEB1-CD44-451B-A7B9-22DB002B87D7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.BestSourceName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Headline Assessment Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Best Source'
WHERE 
   ID = 'F3E33193-1864-4067-8CD7-039283826CE7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.BestDocumentDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Headline Assessment Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Best Document Date'
WHERE 
   ID = 'C5B299B6-6C75-40C6-8376-DE0C7F24CE89' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.BestIsCountyRecord 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Headline Assessment Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Best Is County Record'
WHERE 
   ID = 'B5793D0A-044F-495D-A010-B39A31F86B3F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.BestAllocatedToLand 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Headline Assessment Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Best Allocated to Land'
WHERE 
   ID = '5A623D57-D074-46A6-A872-517646D9D716' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.Tax 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax Amount'
WHERE 
   ID = '73441893-A895-4E02-932E-8A7BD787E895' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.TaxPayYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax Pay Year'
WHERE 
   ID = '1F76B18C-F8E9-4EF6-BAE1-E0D64E8A242B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.TaxSourceName 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax Source'
WHERE 
   ID = '381FC03A-DD49-44B1-958E-90A842772EFD' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.OwnerPortfolioID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Owner Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Owner Portfolio'
WHERE 
   ID = 'EFB40B9A-4CA9-4DAD-BC1D-8104DD8F40C6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.OwnerLabel 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Owner Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Owner Name'
WHERE 
   ID = '19B9138F-EF38-4D97-A72E-5B9A991DD02A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.OwnerGroupKeyType 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Owner Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Owner Grouping Type'
WHERE 
   ID = '0151520E-9724-49EF-9F1A-5614FAA5654F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.OwnerParcelCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Owner Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Owner Parcel Count'
WHERE 
   ID = 'BDA2AD76-42D3-40DE-8F6C-02DE8A6952FF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.OwnerCountyCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Owner Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Owner County Count'
WHERE 
   ID = '461862E3-A4FE-4224-8DA8-3CEAF6867276' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Statewide Commercial Roll.OwnerRunDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Owner Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Owner Portfolio Run Date'
WHERE 
   ID = '3D3D8BBC-A620-4EF7-BAD2-B02009714BFF' AND AutoUpdateCategory = 1;

/* Set entity icon to fa-solid fa-building */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa-solid fa-building', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('cf22b400-7426-4e6f-a0ed-45a6abe33e40', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'FieldCategoryInfo', '{"System Metadata":{"icon":"fa-solid fa-database","description":"System-level identification and audit fields"},"Parcel Identification":{"icon":"fa-solid fa-map-pin","description":"Fields that uniquely identify and locate the parcel"},"Property Location":{"icon":"fa-solid fa-location-dot","description":"Address and geographic information"},"Taxpayer Information":{"icon":"fa-solid fa-user","description":"Information about the taxpayer on record"},"Property Classification":{"icon":"fa-solid fa-tag","description":"Property class codes and statutory groupings"},"Assessment Values":{"icon":"fa-solid fa-dollar-sign","description":"Assessed values and valuation years"},"Property Characteristics":{"icon":"fa-solid fa-ruler","description":"Physical characteristics such as building count and square footage"},"DLGF Assessment Values":{"icon":"fa-solid fa-chart-column","description":"Assessment values from DLGF statewide file as submitted"},"Headline Assessment Values":{"icon":"fa-solid fa-star","description":"Official assessed values from latest county documents (headline values)"},"Tax Information":{"icon":"fa-solid fa-receipt","description":"Property tax amounts and billing information"},"Owner Information":{"icon":"fa-solid fa-briefcase","description":"Owner portfolio and company grouping information"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('8fb83a5e-2b22-437b-a178-7ff6997ed714', 'F5368D3E-F36B-1410-86A0-00AF44FCF2C9', 'FieldCategoryIcons', '{"System Metadata":"fa-solid fa-database","Parcel Identification":"fa-solid fa-map-pin","Property Location":"fa-solid fa-location-dot","Taxpayer Information":"fa-solid fa-user","Property Classification":"fa-solid fa-tag","Assessment Values":"fa-solid fa-dollar-sign","Property Characteristics":"fa-solid fa-ruler","DLGF Assessment Values":"fa-solid fa-chart-column","Headline Assessment Values":"fa-solid fa-star","Tax Information":"fa-solid fa-receipt","Owner Information":"fa-solid fa-briefcase"}', GETUTCDATE(), GETUTCDATE());

/* Update entity timestamp for Statewide Commercial Roll after LLM decoration */
UPDATE [${flyway:defaultSchema}].[Entity] SET [__mj_UpdatedAt]=GETUTCDATE() WHERE ID='F5368D3E-F36B-1410-86A0-00AF44FCF2C9';

/* SQL text to update entity field related entity name field map for entity field ID 11298BC0-8FEE-4B37-8FFC-CBFBD561E171 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='11298BC0-8FEE-4B37-8FFC-CBFBD561E171', @RelatedEntityNameFieldMap='PTABOAForm115';

/* Base View SQL for Appeal Outcomes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Outcomes
-- Item: vwAppealOutcomes
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      Appeal Outcomes
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  AppealOutcome
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwAppealOutcomes]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwAppealOutcomes];
GO

CREATE VIEW [indiana_tax].[vwAppealOutcomes]
AS
SELECT
    a.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    indianataxSourceDocument_SourceDocumentID.[Title] AS [SourceDocument],
    indianataxPTABOAAppeal_PTABOAAppealID.[CaseNumber] AS [PTABOAAppeal],
    indianataxIBTRAppeal_IBTRAppealID.[PetitionNumber] AS [IBTRAppeal],
    indianataxPTABOAForm115_PTABOAForm115ID.[PetitionNumber] AS [PTABOAForm115]
FROM
    [indiana_tax].[AppealOutcome] AS a
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [a].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[SourceDocument] AS indianataxSourceDocument_SourceDocumentID
  ON
    [a].[SourceDocumentID] = indianataxSourceDocument_SourceDocumentID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[PTABOAAppeal] AS indianataxPTABOAAppeal_PTABOAAppealID
  ON
    [a].[PTABOAAppealID] = indianataxPTABOAAppeal_PTABOAAppealID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[IBTRAppeal] AS indianataxIBTRAppeal_IBTRAppealID
  ON
    [a].[IBTRAppealID] = indianataxIBTRAppeal_IBTRAppealID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[PTABOAForm115] AS indianataxPTABOAForm115_PTABOAForm115ID
  ON
    [a].[PTABOAForm115ID] = indianataxPTABOAForm115_PTABOAForm115ID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwAppealOutcomes] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for Appeal Outcomes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Outcomes
-- Item: Permissions for vwAppealOutcomes
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwAppealOutcomes] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for Appeal Outcomes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Outcomes
-- Item: spCreateAppealOutcome
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR AppealOutcome
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreateAppealOutcome]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreateAppealOutcome];
GO

CREATE PROCEDURE [indiana_tax].[spCreateAppealOutcome]
    @ID uniqueidentifier = NULL,
    @ParcelID uniqueidentifier,
    @AssessmentYear int,
    @Level nvarchar(20),
    @Kind nvarchar(20),
    @Certainty nvarchar(20),
    @OriginalTotalAV_Clear bit = 0,
    @OriginalTotalAV decimal(18, 2) = NULL,
    @DeterminedLandAV_Clear bit = 0,
    @DeterminedLandAV decimal(18, 2) = NULL,
    @DeterminedImprovementAV_Clear bit = 0,
    @DeterminedImprovementAV decimal(18, 2) = NULL,
    @DeterminedTotalAV_Clear bit = 0,
    @DeterminedTotalAV decimal(18, 2) = NULL,
    @DecidedAt_Clear bit = 0,
    @DecidedAt date = NULL,
    @CaseNumber_Clear bit = 0,
    @CaseNumber nvarchar(60) = NULL,
    @DispositionText_Clear bit = 0,
    @DispositionText nvarchar(200) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @PTABOAAppealID_Clear bit = 0,
    @PTABOAAppealID uniqueidentifier = NULL,
    @IBTRAppealID_Clear bit = 0,
    @IBTRAppealID uniqueidentifier = NULL,
    @CardValuationColumnID_Clear bit = 0,
    @CardValuationColumnID uniqueidentifier = NULL,
    @IsCurrent bit = NULL,
    @Agenda115Differs bit = NULL,
    @RebuiltAt datetime2,
    @PTABOAForm115ID_Clear bit = 0,
    @PTABOAForm115ID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[AppealOutcome]
            (
                [ID],
                [ParcelID],
                [AssessmentYear],
                [Level],
                [Kind],
                [Certainty],
                [OriginalTotalAV],
                [DeterminedLandAV],
                [DeterminedImprovementAV],
                [DeterminedTotalAV],
                [DecidedAt],
                [CaseNumber],
                [DispositionText],
                [SourceDocumentID],
                [PTABOAAppealID],
                [IBTRAppealID],
                [CardValuationColumnID],
                [IsCurrent],
                [Agenda115Differs],
                [RebuiltAt],
                [PTABOAForm115ID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ParcelID,
                @AssessmentYear,
                @Level,
                @Kind,
                @Certainty,
                CASE WHEN @OriginalTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalTotalAV, NULL) END,
                CASE WHEN @DeterminedLandAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedLandAV, NULL) END,
                CASE WHEN @DeterminedImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedImprovementAV, NULL) END,
                CASE WHEN @DeterminedTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedTotalAV, NULL) END,
                CASE WHEN @DecidedAt_Clear = 1 THEN NULL ELSE ISNULL(@DecidedAt, NULL) END,
                CASE WHEN @CaseNumber_Clear = 1 THEN NULL ELSE ISNULL(@CaseNumber, NULL) END,
                CASE WHEN @DispositionText_Clear = 1 THEN NULL ELSE ISNULL(@DispositionText, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @PTABOAAppealID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAAppealID, NULL) END,
                CASE WHEN @IBTRAppealID_Clear = 1 THEN NULL ELSE ISNULL(@IBTRAppealID, NULL) END,
                CASE WHEN @CardValuationColumnID_Clear = 1 THEN NULL ELSE ISNULL(@CardValuationColumnID, NULL) END,
                ISNULL(@IsCurrent, 0),
                ISNULL(@Agenda115Differs, 0),
                @RebuiltAt,
                CASE WHEN @PTABOAForm115ID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAForm115ID, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[AppealOutcome]
            (
                [ParcelID],
                [AssessmentYear],
                [Level],
                [Kind],
                [Certainty],
                [OriginalTotalAV],
                [DeterminedLandAV],
                [DeterminedImprovementAV],
                [DeterminedTotalAV],
                [DecidedAt],
                [CaseNumber],
                [DispositionText],
                [SourceDocumentID],
                [PTABOAAppealID],
                [IBTRAppealID],
                [CardValuationColumnID],
                [IsCurrent],
                [Agenda115Differs],
                [RebuiltAt],
                [PTABOAForm115ID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                @AssessmentYear,
                @Level,
                @Kind,
                @Certainty,
                CASE WHEN @OriginalTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalTotalAV, NULL) END,
                CASE WHEN @DeterminedLandAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedLandAV, NULL) END,
                CASE WHEN @DeterminedImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedImprovementAV, NULL) END,
                CASE WHEN @DeterminedTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedTotalAV, NULL) END,
                CASE WHEN @DecidedAt_Clear = 1 THEN NULL ELSE ISNULL(@DecidedAt, NULL) END,
                CASE WHEN @CaseNumber_Clear = 1 THEN NULL ELSE ISNULL(@CaseNumber, NULL) END,
                CASE WHEN @DispositionText_Clear = 1 THEN NULL ELSE ISNULL(@DispositionText, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @PTABOAAppealID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAAppealID, NULL) END,
                CASE WHEN @IBTRAppealID_Clear = 1 THEN NULL ELSE ISNULL(@IBTRAppealID, NULL) END,
                CASE WHEN @CardValuationColumnID_Clear = 1 THEN NULL ELSE ISNULL(@CardValuationColumnID, NULL) END,
                ISNULL(@IsCurrent, 0),
                ISNULL(@Agenda115Differs, 0),
                @RebuiltAt,
                CASE WHEN @PTABOAForm115ID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAForm115ID, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwAppealOutcomes] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreateAppealOutcome] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for Appeal Outcomes */

GRANT EXECUTE ON [indiana_tax].[spCreateAppealOutcome] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for Appeal Outcomes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Outcomes
-- Item: spUpdateAppealOutcome
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR AppealOutcome
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdateAppealOutcome]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdateAppealOutcome];
GO

CREATE PROCEDURE [indiana_tax].[spUpdateAppealOutcome]
    @ID uniqueidentifier,
    @ParcelID uniqueidentifier = NULL,
    @AssessmentYear int = NULL,
    @Level nvarchar(20) = NULL,
    @Kind nvarchar(20) = NULL,
    @Certainty nvarchar(20) = NULL,
    @OriginalTotalAV_Clear bit = 0,
    @OriginalTotalAV decimal(18, 2) = NULL,
    @DeterminedLandAV_Clear bit = 0,
    @DeterminedLandAV decimal(18, 2) = NULL,
    @DeterminedImprovementAV_Clear bit = 0,
    @DeterminedImprovementAV decimal(18, 2) = NULL,
    @DeterminedTotalAV_Clear bit = 0,
    @DeterminedTotalAV decimal(18, 2) = NULL,
    @DecidedAt_Clear bit = 0,
    @DecidedAt date = NULL,
    @CaseNumber_Clear bit = 0,
    @CaseNumber nvarchar(60) = NULL,
    @DispositionText_Clear bit = 0,
    @DispositionText nvarchar(200) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @PTABOAAppealID_Clear bit = 0,
    @PTABOAAppealID uniqueidentifier = NULL,
    @IBTRAppealID_Clear bit = 0,
    @IBTRAppealID uniqueidentifier = NULL,
    @CardValuationColumnID_Clear bit = 0,
    @CardValuationColumnID uniqueidentifier = NULL,
    @IsCurrent bit = NULL,
    @Agenda115Differs bit = NULL,
    @RebuiltAt datetime2 = NULL,
    @PTABOAForm115ID_Clear bit = 0,
    @PTABOAForm115ID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealOutcome]
    SET
        [ParcelID] = ISNULL(@ParcelID, [ParcelID]),
        [AssessmentYear] = ISNULL(@AssessmentYear, [AssessmentYear]),
        [Level] = ISNULL(@Level, [Level]),
        [Kind] = ISNULL(@Kind, [Kind]),
        [Certainty] = ISNULL(@Certainty, [Certainty]),
        [OriginalTotalAV] = CASE WHEN @OriginalTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@OriginalTotalAV, [OriginalTotalAV]) END,
        [DeterminedLandAV] = CASE WHEN @DeterminedLandAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedLandAV, [DeterminedLandAV]) END,
        [DeterminedImprovementAV] = CASE WHEN @DeterminedImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedImprovementAV, [DeterminedImprovementAV]) END,
        [DeterminedTotalAV] = CASE WHEN @DeterminedTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@DeterminedTotalAV, [DeterminedTotalAV]) END,
        [DecidedAt] = CASE WHEN @DecidedAt_Clear = 1 THEN NULL ELSE ISNULL(@DecidedAt, [DecidedAt]) END,
        [CaseNumber] = CASE WHEN @CaseNumber_Clear = 1 THEN NULL ELSE ISNULL(@CaseNumber, [CaseNumber]) END,
        [DispositionText] = CASE WHEN @DispositionText_Clear = 1 THEN NULL ELSE ISNULL(@DispositionText, [DispositionText]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END,
        [PTABOAAppealID] = CASE WHEN @PTABOAAppealID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAAppealID, [PTABOAAppealID]) END,
        [IBTRAppealID] = CASE WHEN @IBTRAppealID_Clear = 1 THEN NULL ELSE ISNULL(@IBTRAppealID, [IBTRAppealID]) END,
        [CardValuationColumnID] = CASE WHEN @CardValuationColumnID_Clear = 1 THEN NULL ELSE ISNULL(@CardValuationColumnID, [CardValuationColumnID]) END,
        [IsCurrent] = ISNULL(@IsCurrent, [IsCurrent]),
        [Agenda115Differs] = ISNULL(@Agenda115Differs, [Agenda115Differs]),
        [RebuiltAt] = ISNULL(@RebuiltAt, [RebuiltAt]),
        [PTABOAForm115ID] = CASE WHEN @PTABOAForm115ID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAForm115ID, [PTABOAForm115ID]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwAppealOutcomes] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwAppealOutcomes]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealOutcome] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the AppealOutcome table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdateAppealOutcome]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdateAppealOutcome];
GO
CREATE TRIGGER [indiana_tax].trgUpdateAppealOutcome
ON [indiana_tax].[AppealOutcome]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[AppealOutcome]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[AppealOutcome] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for Appeal Outcomes */

GRANT EXECUTE ON [indiana_tax].[spUpdateAppealOutcome] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for Appeal Outcomes */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: Appeal Outcomes
-- Item: spDeleteAppealOutcome
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR AppealOutcome
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeleteAppealOutcome]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeleteAppealOutcome];
GO

CREATE PROCEDURE [indiana_tax].[spDeleteAppealOutcome]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[AppealOutcome]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeleteAppealOutcome] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for Appeal Outcomes */

GRANT EXECUTE ON [indiana_tax].[spDeleteAppealOutcome] TO [cdp_Developer], [cdp_Integration];

/* SQL text to update entity field related entity name field map for entity field ID 14B1EED0-EAD9-46F2-91A1-21FF43477AA9 */
EXEC [${flyway:defaultSchema}].[spUpdateEntityFieldRelatedEntityNameFieldMap] @EntityFieldID='14B1EED0-EAD9-46F2-91A1-21FF43477AA9', @RelatedEntityNameFieldMap='PTABOAForm115';

/* Base View SQL for PTABOA Appeals */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeals
-- Item: vwPTABOAAppeals
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- BASE VIEW FOR ENTITY:      PTABOA Appeals
-----               SCHEMA:      indiana_tax
-----               BASE TABLE:  PTABOAAppeal
-----               PRIMARY KEY: ID
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[vwPTABOAAppeals]', 'V') IS NOT NULL
    DROP VIEW [indiana_tax].[vwPTABOAAppeals];
GO

CREATE VIEW [indiana_tax].[vwPTABOAAppeals]
AS
SELECT
    p.*,
    indianataxParcel_ParcelID.[ParcelNumber] AS [Parcel],
    indianataxSourceDocument_SourceDocumentID.[Title] AS [SourceDocument],
    indianataxSourceDocument_FinalDeterminationSourceDocumentID.[Title] AS [FinalDeterminationSourceDocument],
    indianataxPTABOAForm115_PTABOAForm115ID.[PetitionNumber] AS [PTABOAForm115]
FROM
    [indiana_tax].[PTABOAAppeal] AS p
INNER JOIN
    [indiana_tax].[Parcel] AS indianataxParcel_ParcelID
  ON
    [p].[ParcelID] = indianataxParcel_ParcelID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[SourceDocument] AS indianataxSourceDocument_SourceDocumentID
  ON
    [p].[SourceDocumentID] = indianataxSourceDocument_SourceDocumentID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[SourceDocument] AS indianataxSourceDocument_FinalDeterminationSourceDocumentID
  ON
    [p].[FinalDeterminationSourceDocumentID] = indianataxSourceDocument_FinalDeterminationSourceDocumentID.[ID]
LEFT OUTER JOIN
    [indiana_tax].[PTABOAForm115] AS indianataxPTABOAForm115_PTABOAForm115ID
  ON
    [p].[PTABOAForm115ID] = indianataxPTABOAForm115_PTABOAForm115ID.[ID]
GO
GRANT SELECT ON [indiana_tax].[vwPTABOAAppeals] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* Base View Permissions SQL for PTABOA Appeals */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeals
-- Item: Permissions for vwPTABOAAppeals
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

GRANT SELECT ON [indiana_tax].[vwPTABOAAppeals] TO [cdp_UI], [cdp_Developer], [cdp_Integration];

/* spCreate SQL for PTABOA Appeals */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeals
-- Item: spCreatePTABOAAppeal
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- CREATE PROCEDURE FOR PTABOAAppeal
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spCreatePTABOAAppeal]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spCreatePTABOAAppeal];
GO

CREATE PROCEDURE [indiana_tax].[spCreatePTABOAAppeal]
    @ID uniqueidentifier = NULL,
    @ParcelID uniqueidentifier,
    @AssessmentYear_Clear bit = 0,
    @AssessmentYear smallint = NULL,
    @HearingDate_Clear bit = 0,
    @HearingDate date = NULL,
    @DecisionStatus_Clear bit = 0,
    @DecisionStatus nvarchar(50) = NULL,
    @Circumstances_Clear bit = 0,
    @Circumstances nvarchar(MAX) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @CaseNumber_Clear bit = 0,
    @CaseNumber nvarchar(50) = NULL,
    @TaxRepresentative_Clear bit = 0,
    @TaxRepresentative nvarchar(200) = NULL,
    @BeforeLandAV_Clear bit = 0,
    @BeforeLandAV decimal(14, 2) = NULL,
    @BeforeImprovementAV_Clear bit = 0,
    @BeforeImprovementAV decimal(14, 2) = NULL,
    @BeforeTotalAV_Clear bit = 0,
    @BeforeTotalAV decimal(14, 2) = NULL,
    @AfterLandAV_Clear bit = 0,
    @AfterLandAV decimal(14, 2) = NULL,
    @AfterImprovementAV_Clear bit = 0,
    @AfterImprovementAV decimal(14, 2) = NULL,
    @AfterTotalAV_Clear bit = 0,
    @AfterTotalAV decimal(14, 2) = NULL,
    @RecordKind_Clear bit = 0,
    @RecordKind nvarchar(20) = NULL,
    @AppealType_Clear bit = 0,
    @AppealType nvarchar(20) = NULL,
    @FinalDeterminationSourceDocumentID_Clear bit = 0,
    @FinalDeterminationSourceDocumentID uniqueidentifier = NULL,
    @FinalDeterminationLandAV_Clear bit = 0,
    @FinalDeterminationLandAV decimal(14, 2) = NULL,
    @FinalDeterminationImprovementAV_Clear bit = 0,
    @FinalDeterminationImprovementAV decimal(14, 2) = NULL,
    @FinalDeterminationTotalAV_Clear bit = 0,
    @FinalDeterminationTotalAV decimal(14, 2) = NULL,
    @SourcePage_Clear bit = 0,
    @SourcePage int = NULL,
    @PetitionerName_Clear bit = 0,
    @PetitionerName nvarchar(200) = NULL,
    @PTABOAForm115ID_Clear bit = 0,
    @PTABOAForm115ID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @InsertedRow TABLE ([ID] UNIQUEIDENTIFIER)

    IF @ID IS NOT NULL
    BEGIN
        -- User provided a value, use it
        INSERT INTO [indiana_tax].[PTABOAAppeal]
            (
                [ID],
                [ParcelID],
                [AssessmentYear],
                [HearingDate],
                [DecisionStatus],
                [Circumstances],
                [SourceDocumentID],
                [CaseNumber],
                [TaxRepresentative],
                [BeforeLandAV],
                [BeforeImprovementAV],
                [BeforeTotalAV],
                [AfterLandAV],
                [AfterImprovementAV],
                [AfterTotalAV],
                [RecordKind],
                [AppealType],
                [FinalDeterminationSourceDocumentID],
                [FinalDeterminationLandAV],
                [FinalDeterminationImprovementAV],
                [FinalDeterminationTotalAV],
                [SourcePage],
                [PetitionerName],
                [PTABOAForm115ID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ID,
                @ParcelID,
                CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, NULL) END,
                CASE WHEN @HearingDate_Clear = 1 THEN NULL ELSE ISNULL(@HearingDate, NULL) END,
                CASE WHEN @DecisionStatus_Clear = 1 THEN NULL ELSE ISNULL(@DecisionStatus, NULL) END,
                CASE WHEN @Circumstances_Clear = 1 THEN NULL ELSE ISNULL(@Circumstances, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @CaseNumber_Clear = 1 THEN NULL ELSE ISNULL(@CaseNumber, NULL) END,
                CASE WHEN @TaxRepresentative_Clear = 1 THEN NULL ELSE ISNULL(@TaxRepresentative, NULL) END,
                CASE WHEN @BeforeLandAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeLandAV, NULL) END,
                CASE WHEN @BeforeImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeImprovementAV, NULL) END,
                CASE WHEN @BeforeTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeTotalAV, NULL) END,
                CASE WHEN @AfterLandAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterLandAV, NULL) END,
                CASE WHEN @AfterImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterImprovementAV, NULL) END,
                CASE WHEN @AfterTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterTotalAV, NULL) END,
                CASE WHEN @RecordKind_Clear = 1 THEN NULL ELSE ISNULL(@RecordKind, NULL) END,
                CASE WHEN @AppealType_Clear = 1 THEN NULL ELSE ISNULL(@AppealType, NULL) END,
                CASE WHEN @FinalDeterminationSourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationSourceDocumentID, NULL) END,
                CASE WHEN @FinalDeterminationLandAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationLandAV, NULL) END,
                CASE WHEN @FinalDeterminationImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationImprovementAV, NULL) END,
                CASE WHEN @FinalDeterminationTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationTotalAV, NULL) END,
                CASE WHEN @SourcePage_Clear = 1 THEN NULL ELSE ISNULL(@SourcePage, NULL) END,
                CASE WHEN @PetitionerName_Clear = 1 THEN NULL ELSE ISNULL(@PetitionerName, NULL) END,
                CASE WHEN @PTABOAForm115ID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAForm115ID, NULL) END
            )
    END
    ELSE
    BEGIN
        -- No value provided, let database use its default (e.g., NEWSEQUENTIALID())
        INSERT INTO [indiana_tax].[PTABOAAppeal]
            (
                [ParcelID],
                [AssessmentYear],
                [HearingDate],
                [DecisionStatus],
                [Circumstances],
                [SourceDocumentID],
                [CaseNumber],
                [TaxRepresentative],
                [BeforeLandAV],
                [BeforeImprovementAV],
                [BeforeTotalAV],
                [AfterLandAV],
                [AfterImprovementAV],
                [AfterTotalAV],
                [RecordKind],
                [AppealType],
                [FinalDeterminationSourceDocumentID],
                [FinalDeterminationLandAV],
                [FinalDeterminationImprovementAV],
                [FinalDeterminationTotalAV],
                [SourcePage],
                [PetitionerName],
                [PTABOAForm115ID]
            )
        OUTPUT INSERTED.[ID] INTO @InsertedRow
        VALUES
            (
                @ParcelID,
                CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, NULL) END,
                CASE WHEN @HearingDate_Clear = 1 THEN NULL ELSE ISNULL(@HearingDate, NULL) END,
                CASE WHEN @DecisionStatus_Clear = 1 THEN NULL ELSE ISNULL(@DecisionStatus, NULL) END,
                CASE WHEN @Circumstances_Clear = 1 THEN NULL ELSE ISNULL(@Circumstances, NULL) END,
                CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, NULL) END,
                CASE WHEN @CaseNumber_Clear = 1 THEN NULL ELSE ISNULL(@CaseNumber, NULL) END,
                CASE WHEN @TaxRepresentative_Clear = 1 THEN NULL ELSE ISNULL(@TaxRepresentative, NULL) END,
                CASE WHEN @BeforeLandAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeLandAV, NULL) END,
                CASE WHEN @BeforeImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeImprovementAV, NULL) END,
                CASE WHEN @BeforeTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeTotalAV, NULL) END,
                CASE WHEN @AfterLandAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterLandAV, NULL) END,
                CASE WHEN @AfterImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterImprovementAV, NULL) END,
                CASE WHEN @AfterTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterTotalAV, NULL) END,
                CASE WHEN @RecordKind_Clear = 1 THEN NULL ELSE ISNULL(@RecordKind, NULL) END,
                CASE WHEN @AppealType_Clear = 1 THEN NULL ELSE ISNULL(@AppealType, NULL) END,
                CASE WHEN @FinalDeterminationSourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationSourceDocumentID, NULL) END,
                CASE WHEN @FinalDeterminationLandAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationLandAV, NULL) END,
                CASE WHEN @FinalDeterminationImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationImprovementAV, NULL) END,
                CASE WHEN @FinalDeterminationTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationTotalAV, NULL) END,
                CASE WHEN @SourcePage_Clear = 1 THEN NULL ELSE ISNULL(@SourcePage, NULL) END,
                CASE WHEN @PetitionerName_Clear = 1 THEN NULL ELSE ISNULL(@PetitionerName, NULL) END,
                CASE WHEN @PTABOAForm115ID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAForm115ID, NULL) END
            )
    END
    -- return the new record from the base view, which might have some calculated fields
    SELECT * FROM [indiana_tax].[vwPTABOAAppeals] WHERE [ID] = (SELECT [ID] FROM @InsertedRow)
END
GO
GRANT EXECUTE ON [indiana_tax].[spCreatePTABOAAppeal] TO [cdp_Developer], [cdp_Integration];

/* spCreate Permissions for PTABOA Appeals */

GRANT EXECUTE ON [indiana_tax].[spCreatePTABOAAppeal] TO [cdp_Developer], [cdp_Integration];

/* spUpdate SQL for PTABOA Appeals */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeals
-- Item: spUpdatePTABOAAppeal
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- UPDATE PROCEDURE FOR PTABOAAppeal
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spUpdatePTABOAAppeal]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spUpdatePTABOAAppeal];
GO

CREATE PROCEDURE [indiana_tax].[spUpdatePTABOAAppeal]
    @ID uniqueidentifier,
    @ParcelID uniqueidentifier = NULL,
    @AssessmentYear_Clear bit = 0,
    @AssessmentYear smallint = NULL,
    @HearingDate_Clear bit = 0,
    @HearingDate date = NULL,
    @DecisionStatus_Clear bit = 0,
    @DecisionStatus nvarchar(50) = NULL,
    @Circumstances_Clear bit = 0,
    @Circumstances nvarchar(MAX) = NULL,
    @SourceDocumentID_Clear bit = 0,
    @SourceDocumentID uniqueidentifier = NULL,
    @CaseNumber_Clear bit = 0,
    @CaseNumber nvarchar(50) = NULL,
    @TaxRepresentative_Clear bit = 0,
    @TaxRepresentative nvarchar(200) = NULL,
    @BeforeLandAV_Clear bit = 0,
    @BeforeLandAV decimal(14, 2) = NULL,
    @BeforeImprovementAV_Clear bit = 0,
    @BeforeImprovementAV decimal(14, 2) = NULL,
    @BeforeTotalAV_Clear bit = 0,
    @BeforeTotalAV decimal(14, 2) = NULL,
    @AfterLandAV_Clear bit = 0,
    @AfterLandAV decimal(14, 2) = NULL,
    @AfterImprovementAV_Clear bit = 0,
    @AfterImprovementAV decimal(14, 2) = NULL,
    @AfterTotalAV_Clear bit = 0,
    @AfterTotalAV decimal(14, 2) = NULL,
    @RecordKind_Clear bit = 0,
    @RecordKind nvarchar(20) = NULL,
    @AppealType_Clear bit = 0,
    @AppealType nvarchar(20) = NULL,
    @FinalDeterminationSourceDocumentID_Clear bit = 0,
    @FinalDeterminationSourceDocumentID uniqueidentifier = NULL,
    @FinalDeterminationLandAV_Clear bit = 0,
    @FinalDeterminationLandAV decimal(14, 2) = NULL,
    @FinalDeterminationImprovementAV_Clear bit = 0,
    @FinalDeterminationImprovementAV decimal(14, 2) = NULL,
    @FinalDeterminationTotalAV_Clear bit = 0,
    @FinalDeterminationTotalAV decimal(14, 2) = NULL,
    @SourcePage_Clear bit = 0,
    @SourcePage int = NULL,
    @PetitionerName_Clear bit = 0,
    @PetitionerName nvarchar(200) = NULL,
    @PTABOAForm115ID_Clear bit = 0,
    @PTABOAForm115ID uniqueidentifier = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[PTABOAAppeal]
    SET
        [ParcelID] = ISNULL(@ParcelID, [ParcelID]),
        [AssessmentYear] = CASE WHEN @AssessmentYear_Clear = 1 THEN NULL ELSE ISNULL(@AssessmentYear, [AssessmentYear]) END,
        [HearingDate] = CASE WHEN @HearingDate_Clear = 1 THEN NULL ELSE ISNULL(@HearingDate, [HearingDate]) END,
        [DecisionStatus] = CASE WHEN @DecisionStatus_Clear = 1 THEN NULL ELSE ISNULL(@DecisionStatus, [DecisionStatus]) END,
        [Circumstances] = CASE WHEN @Circumstances_Clear = 1 THEN NULL ELSE ISNULL(@Circumstances, [Circumstances]) END,
        [SourceDocumentID] = CASE WHEN @SourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@SourceDocumentID, [SourceDocumentID]) END,
        [CaseNumber] = CASE WHEN @CaseNumber_Clear = 1 THEN NULL ELSE ISNULL(@CaseNumber, [CaseNumber]) END,
        [TaxRepresentative] = CASE WHEN @TaxRepresentative_Clear = 1 THEN NULL ELSE ISNULL(@TaxRepresentative, [TaxRepresentative]) END,
        [BeforeLandAV] = CASE WHEN @BeforeLandAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeLandAV, [BeforeLandAV]) END,
        [BeforeImprovementAV] = CASE WHEN @BeforeImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeImprovementAV, [BeforeImprovementAV]) END,
        [BeforeTotalAV] = CASE WHEN @BeforeTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@BeforeTotalAV, [BeforeTotalAV]) END,
        [AfterLandAV] = CASE WHEN @AfterLandAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterLandAV, [AfterLandAV]) END,
        [AfterImprovementAV] = CASE WHEN @AfterImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterImprovementAV, [AfterImprovementAV]) END,
        [AfterTotalAV] = CASE WHEN @AfterTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@AfterTotalAV, [AfterTotalAV]) END,
        [RecordKind] = CASE WHEN @RecordKind_Clear = 1 THEN NULL ELSE ISNULL(@RecordKind, [RecordKind]) END,
        [AppealType] = CASE WHEN @AppealType_Clear = 1 THEN NULL ELSE ISNULL(@AppealType, [AppealType]) END,
        [FinalDeterminationSourceDocumentID] = CASE WHEN @FinalDeterminationSourceDocumentID_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationSourceDocumentID, [FinalDeterminationSourceDocumentID]) END,
        [FinalDeterminationLandAV] = CASE WHEN @FinalDeterminationLandAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationLandAV, [FinalDeterminationLandAV]) END,
        [FinalDeterminationImprovementAV] = CASE WHEN @FinalDeterminationImprovementAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationImprovementAV, [FinalDeterminationImprovementAV]) END,
        [FinalDeterminationTotalAV] = CASE WHEN @FinalDeterminationTotalAV_Clear = 1 THEN NULL ELSE ISNULL(@FinalDeterminationTotalAV, [FinalDeterminationTotalAV]) END,
        [SourcePage] = CASE WHEN @SourcePage_Clear = 1 THEN NULL ELSE ISNULL(@SourcePage, [SourcePage]) END,
        [PetitionerName] = CASE WHEN @PetitionerName_Clear = 1 THEN NULL ELSE ISNULL(@PetitionerName, [PetitionerName]) END,
        [PTABOAForm115ID] = CASE WHEN @PTABOAForm115ID_Clear = 1 THEN NULL ELSE ISNULL(@PTABOAForm115ID, [PTABOAForm115ID]) END
    WHERE
        [ID] = @ID

    -- Check if the update was successful
    IF @@ROWCOUNT = 0
        -- Nothing was updated, return no rows, but column structure from base view intact, semantically correct this way.
        SELECT TOP 0 * FROM [indiana_tax].[vwPTABOAAppeals] WHERE 1=0
    ELSE
        -- Return the updated record so the caller can see the updated values and any calculated fields
        SELECT
                                        *
                                    FROM
                                        [indiana_tax].[vwPTABOAAppeals]
                                    WHERE
                                        [ID] = @ID
                                    
END
GO

GRANT EXECUTE ON [indiana_tax].[spUpdatePTABOAAppeal] TO [cdp_Developer], [cdp_Integration]
GO

------------------------------------------------------------
----- TRIGGER FOR __mj_UpdatedAt field for the PTABOAAppeal table
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[trgUpdatePTABOAAppeal]', 'TR') IS NOT NULL
    DROP TRIGGER [indiana_tax].[trgUpdatePTABOAAppeal];
GO
CREATE TRIGGER [indiana_tax].trgUpdatePTABOAAppeal
ON [indiana_tax].[PTABOAAppeal]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE
        [indiana_tax].[PTABOAAppeal]
    SET
        __mj_UpdatedAt = GETUTCDATE()
    FROM
        [indiana_tax].[PTABOAAppeal] AS _organicTable
    INNER JOIN
        INSERTED AS I ON
        _organicTable.[ID] = I.[ID];
END;
GO

/* spUpdate Permissions for PTABOA Appeals */

GRANT EXECUTE ON [indiana_tax].[spUpdatePTABOAAppeal] TO [cdp_Developer], [cdp_Integration];

/* spDelete SQL for PTABOA Appeals */
-----------------------------------------------------------------
-- SQL Code Generation
-- Entity: PTABOA Appeals
-- Item: spDeletePTABOAAppeal
--
-- This was generated by the MemberJunction CodeGen tool.
-- This file should NOT be edited by hand.
-----------------------------------------------------------------

------------------------------------------------------------
----- DELETE PROCEDURE FOR PTABOAAppeal
------------------------------------------------------------
IF OBJECT_ID('[indiana_tax].[spDeletePTABOAAppeal]', 'P') IS NOT NULL
    DROP PROCEDURE [indiana_tax].[spDeletePTABOAAppeal];
GO

CREATE PROCEDURE [indiana_tax].[spDeletePTABOAAppeal]
    @ID uniqueidentifier
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [indiana_tax].[PTABOAAppeal]
    WHERE
        [ID] = @ID


    -- Check if the delete was successful
    IF @@ROWCOUNT = 0
        SELECT NULL AS [ID] -- Return NULL for all primary key fields to indicate no record was deleted
    ELSE
        SELECT @ID AS [ID] -- Return the primary key values to indicate we successfully deleted the record
END
GO
GRANT EXECUTE ON [indiana_tax].[spDeletePTABOAAppeal] TO [cdp_Developer], [cdp_Integration];

/* spDelete Permissions for PTABOA Appeals */

GRANT EXECUTE ON [indiana_tax].[spDeletePTABOAAppeal] TO [cdp_Developer], [cdp_Integration];

