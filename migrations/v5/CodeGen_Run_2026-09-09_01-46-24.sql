/* SQL generated to add entity Store Year to application ID: '1CA63BF6-F3ED-4B23-AD96-83B6810CBE44' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                    ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                    ('1CA63BF6-F3ED-4B23-AD96-83B6810CBE44', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '1CA63BF6-F3ED-4B23-AD96-83B6810CBE44'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add permission for entity Store Year for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                 ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                 ('08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add permission for entity Store Year for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                 ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                 ('08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add permission for entity Store Year for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                 ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                 ('08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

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

/* SQL text to update virtual entity field StoreID for entity Store Year */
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
                                    ID = '0BF2AC3F-F36B-1410-8D36-00F6C896F66E';

/* SQL text to add virtual entity field AssessmentYear for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '6d4006cb-9220-405c-888c-2d56e8fbbb2f', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'AssessmentYear', 'int', 0,
                                       4, 10, 0,
                                       2, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Occupant for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '7a5f6c5a-bc79-4d90-9e90-6e63ba176fed', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'Occupant', 'nvarchar', 0,
                                       200, 0, 0,
                                       3, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field County for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'c3e1fdeb-d9e4-49db-a37c-b437253de6d8', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'County', 'nvarchar', 1,
                                       100, 0, 0,
                                       4, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field City for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '33d70a71-190f-4b62-b62c-e4bbf9357373', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'City', 'nvarchar', 0,
                                       200, 0, 0,
                                       5, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Address for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'a13081ce-169c-47f3-8528-162339edd320', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'Address', 'nvarchar', 0,
                                       400, 0, 0,
                                       6, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AssessedOwner for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '72e542ce-2145-4073-a9ad-557890faf8da', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'AssessedOwner', 'nvarchar', 1,
                                       400, 0, 0,
                                       7, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxpayerOfRecord for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '757c7290-74a0-4f85-9fea-0a51d4e3e93a', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'TaxpayerOfRecord', 'nvarchar', 1,
                                       400, 0, 0,
                                       8, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field SquareFeet for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '48858a66-4c35-44c7-a448-515b36ac4b89', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'SquareFeet', 'int', 1,
                                       4, 10, 0,
                                       9, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Built for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '92c2f806-62f1-4c03-a5ea-93bd46417cfa', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'Built', 'int', 1,
                                       4, 10, 0,
                                       10, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Acres for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '033851e1-9341-4a7b-90ad-959f8bd3c644', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'Acres', 'decimal', 1,
                                       9, 10, 2,
                                       11, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AttributionTier for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'abdbcea4-1113-4a98-aef7-16fdd9eb8bc6', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'AttributionTier', 'nvarchar', 1,
                                       40, 0, 0,
                                       12, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field UniformityEligible for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '66f58b7a-7027-4fcd-8621-0931e5d59eef', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'UniformityEligible', 'bit', 1,
                                       1, 1, 0,
                                       13, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field OwnershipStructure for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '331f1826-185b-4d38-9fda-ba6b6131d228', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'OwnershipStructure', 'nvarchar', 1,
                                       60, 0, 0,
                                       14, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field LandAV for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'ab519ec7-efbc-475e-8a40-4aa9fd0543ff', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'LandAV', 'money', 1,
                                       8, 19, 4,
                                       15, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field ImprovementAV for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '339e3bc7-cd6e-461a-a553-a90e3809eb39', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'ImprovementAV', 'money', 1,
                                       8, 19, 4,
                                       16, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TotalAV for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '27d96d5d-30e1-4bac-82d9-ecf27d5d6523', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'TotalAV', 'money', 1,
                                       8, 19, 4,
                                       17, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AVSource for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '841fb55b-e0e4-41a3-ba79-b9de00522044', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'AVSource', 'nvarchar', 1,
                                       200, 0, 0,
                                       18, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AVComplete for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'de4b3b21-36dc-4f50-ae02-4ff27f5d55be', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'AVComplete', 'int', 1,
                                       4, 10, 0,
                                       19, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AVPerSF for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'c3c2b6b8-ce47-41b1-b050-91063cf93f40', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'AVPerSF', 'money', 1,
                                       8, 19, 4,
                                       20, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxPayYear for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'd235b98a-873e-41f3-ba44-100584c7f5c8', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'TaxPayYear', 'int', 1,
                                       4, 10, 0,
                                       21, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AnnualTax for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'f5e19583-76a0-46c7-af33-b06048f085a8', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'AnnualTax', 'money', 1,
                                       8, 19, 4,
                                       22, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxSource for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'fe45ba23-e6e3-4807-9ec1-c1206a2623c1', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'TaxSource', 'nvarchar', 1,
                                       200, 0, 0,
                                       23, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxComplete for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '1867db20-81cc-4d13-88c7-27f470fe6042', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'TaxComplete', 'int', 1,
                                       4, 10, 0,
                                       24, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxPerSF for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '1e9acf4d-6da1-495f-9a68-7245b70c33a5', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'TaxPerSF', 'money', 1,
                                       8, 19, 4,
                                       25, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field BurdenShiftParcels for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'e3d3697d-6870-4dad-b1bd-aa2cc61dc0df', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'BurdenShiftParcels', 'int', 1,
                                       4, 10, 0,
                                       26, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field BurdenShiftAVIncrease for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '5e5ce043-48e6-405d-875e-10eb74f8ddfc', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'BurdenShiftAVIncrease', 'money', 1,
                                       8, 19, 4,
                                       27, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field BurdenShiftPctIncrease for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '22be4732-5018-4e0f-9dd6-acff882da08c', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'BurdenShiftPctIncrease', 'decimal', 1,
                                       5, 8, 2,
                                       28, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field BurdenShiftPriorAVPSF for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '3e605aa7-4d59-45ca-b0de-645416e68b8e', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'BurdenShiftPriorAVPSF', 'decimal', 1,
                                       9, 10, 2,
                                       29, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field BurdenShiftPosture for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '198deb3d-6483-4523-ad21-ce34a7339b22', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'BurdenShiftPosture', 'nvarchar', 1,
                                       34, 0, 0,
                                       30, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field SalesInYear for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '0e3b94db-19a4-460c-b853-2aaa66db42e7', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'SalesInYear', 'int', 1,
                                       4, 10, 0,
                                       31, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field HighestSalePrice for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '596ca5ab-3d49-4b45-b8ad-a8d514ab37f1', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'HighestSalePrice', 'money', 1,
                                       8, 19, 4,
                                       32, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field LowestSalePSF for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '198e7e11-a0be-47b3-898d-544e4b660377', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'LowestSalePSF', 'decimal', 1,
                                       9, 10, 2,
                                       33, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field LatestSaleDate for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '018b40c4-53a5-4b9e-a618-5a964ffd78c2', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'LatestSaleDate', 'date', 1,
                                       3, 10, 0,
                                       34, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field SettlementCount for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '111a9227-4a34-49d3-8c07-03467c31ed41', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'SettlementCount', 'int', 1,
                                       4, 10, 0,
                                       35, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field HighestSettlementAV for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '6b87f992-6ff8-4196-926a-40b2a14bac15', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'HighestSettlementAV', 'money', 1,
                                       8, 19, 4,
                                       36, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field LowestAgreedPSF for entity Store Year */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'b7a72f4b-4fc0-47a5-8689-72900b339aa6', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'LowestAgreedPSF', 'decimal', 1,
                                       9, 10, 2,
                                       37, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to update virtual entity updated date for Store Year */
UPDATE [${flyway:defaultSchema}].[Entity] SET [__mj_UpdatedAt]=GETUTCDATE() WHERE ID='08F2AC3F-F36B-1410-8D36-00F6C896F66E';

/* Set LLM-identified PKs for Store Year: StoreID */
UPDATE [${flyway:defaultSchema}].[EntityField]
                        SET IsPrimaryKey=0, IsUnique=0
                        WHERE EntityID='08F2AC3F-F36B-1410-8D36-00F6C896F66E' AND IsPrimaryKey=1 AND IsSoftPrimaryKey=0;
UPDATE [${flyway:defaultSchema}].[EntityField]
                         SET IsPrimaryKey=1, IsUnique=1, IsSoftPrimaryKey=1
                         WHERE EntityID='08F2AC3F-F36B-1410-8D36-00F6C896F66E' AND Name='StoreID';

/* Set LLM-identified FKs for Store Year */
UPDATE [${flyway:defaultSchema}].[EntityField]
                         SET RelatedEntityID='264D8245-EDFE-4635-8E69-2FA450171711',
                             RelatedEntityFieldName='ID',
                             IsSoftForeignKey=1
                         WHERE EntityID='08F2AC3F-F36B-1410-8D36-00F6C896F66E' AND Name='StoreID';

/* Set LLM-generated descriptions for Store Year (1 fields) */
UPDATE [${flyway:defaultSchema}].[EntityField]
                         SET Description='Unique identifier for the store, linking to the Store entity'
                         WHERE EntityID='08F2AC3F-F36B-1410-8D36-00F6C896F66E' AND Name='StoreID';

/* Set categories for 37 fields */

-- UPDATE Entity Field Category Info Store Year.StoreID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Store Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Store ID'
WHERE 
   ID = '0BF2AC3F-F36B-1410-8D36-00F6C896F66E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.AssessmentYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Period',
   GeneratedFormSection = 'Category',
   DisplayName = 'Assessment Year'
WHERE 
   ID = '6D4006CB-9220-405C-888C-2D56E8FBBB2F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.Occupant 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Store Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Occupant'
WHERE 
   ID = '7A5F6C5A-BC79-4D90-9E90-6E63BA176FED' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.County 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Store Location',
   GeneratedFormSection = 'Category',
   DisplayName = 'County'
WHERE 
   ID = 'C3E1FDEB-D9E4-49DB-A37C-B437253DE6D8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.City 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Store Location',
   GeneratedFormSection = 'Category',
   DisplayName = 'City'
WHERE 
   ID = '33D70A71-190F-4B62-B62C-E4BBF9357373' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.Address 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Store Location',
   GeneratedFormSection = 'Category',
   DisplayName = 'Address',
   ExtendedType = 'Geo'
WHERE 
   ID = 'A13081CE-169C-47F3-8528-162339EDD320' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.AssessedOwner 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Ownership Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Assessed Owner'
WHERE 
   ID = '72E542CE-2145-4073-A9AD-557890FAF8DA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.TaxpayerOfRecord 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Ownership Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Taxpayer of Record'
WHERE 
   ID = '757C7290-74A0-4F85-9FEA-0A51D4E3E93A' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.SquareFeet 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Square Feet'
WHERE 
   ID = '48858A66-4C35-44C7-A448-515B36AC4B89' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.Built 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Characteristics',
   GeneratedFormSection = 'Category',
   DisplayName = 'Year Built'
WHERE 
   ID = '92C2F806-62F1-4C03-A5EA-93BD46417CFA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.Acres 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Acres'
WHERE 
   ID = '033851E1-9341-4A7B-90AD-959F8BD3C644' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.AttributionTier 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Quality',
   GeneratedFormSection = 'Category',
   DisplayName = 'Attribution Tier'
WHERE 
   ID = 'ABDBCEA4-1113-4A98-AEF7-16FDD9EB8BC6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.UniformityEligible 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Uniformity Eligible'
WHERE 
   ID = '66F58B7A-7027-4FCD-8621-0931E5D59EEF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.OwnershipStructure 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Ownership Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Ownership Structure'
WHERE 
   ID = '331F1826-185B-4D38-9FDA-BA6B6131D228' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.LandAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Land AV'
WHERE 
   ID = 'AB519EC7-EFBC-475E-8A40-4AA9FD0543FF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.ImprovementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Improvement AV'
WHERE 
   ID = '339E3BC7-CD6E-461A-A553-A90E3809EB39' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.TotalAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values',
   GeneratedFormSection = 'Category',
   DisplayName = 'Total AV'
WHERE 
   ID = '27D96D5D-30E1-4BAC-82D9-ECF27D5D6523' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.AVSource 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Source',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Source'
WHERE 
   ID = '841FB55B-E0E4-41A3-BA79-B9DE00522044' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.AVComplete 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Quality',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Complete'
WHERE 
   ID = 'DE4B3B21-36DC-4F50-AE02-4FF27F5D55BE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.AVPerSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Financial Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV per SF'
WHERE 
   ID = 'C3C2B6B8-CE47-41B1-B050-91063CF93F40' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.TaxPayYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Period',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax Pay Year'
WHERE 
   ID = 'D235B98A-873E-41F3-BA44-100584C7F5C8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.AnnualTax 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Financial Data',
   GeneratedFormSection = 'Category',
   DisplayName = 'Annual Tax'
WHERE 
   ID = 'F5E19583-76A0-46C7-AF33-B06048F085A8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.TaxSource 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Source',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax Source'
WHERE 
   ID = 'FE45BA23-E6E3-4807-9EC1-C1206A2623C1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.TaxComplete 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Quality',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax Complete'
WHERE 
   ID = '1867DB20-81CC-4D13-88C7-27F470FE6042' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.TaxPerSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Financial Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax per SF'
WHERE 
   ID = '1E9ACF4D-6DA1-495F-9A68-7245B70C33A5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.BurdenShiftParcels 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Burden Shift Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Burden Shift Parcels'
WHERE 
   ID = 'E3D3697D-6870-4DAD-B1BD-AA2CC61DC0DF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.BurdenShiftAVIncrease 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Burden Shift Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Burden Shift AV Increase'
WHERE 
   ID = '5E5CE043-48E6-405D-875E-10EB74F8DDFC' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.BurdenShiftPctIncrease 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Burden Shift Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Burden Shift Pct Increase'
WHERE 
   ID = '22BE4732-5018-4E0F-9DD6-ACFF882DA08C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.BurdenShiftPriorAVPSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Burden Shift Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Burden Shift Prior AV/SF'
WHERE 
   ID = '3E605AA7-4D59-45CA-B0DE-645416E68B8E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.BurdenShiftPosture 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Burden Shift Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Burden Shift Posture'
WHERE 
   ID = '198DEB3D-6483-4523-AD21-CE34A7339B22' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.SalesInYear 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Sales Data',
   GeneratedFormSection = 'Category',
   DisplayName = 'Sales in Year'
WHERE 
   ID = '0E3B94DB-19A4-460C-B853-2AAA66DB42E7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.HighestSalePrice 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Sales Data',
   GeneratedFormSection = 'Category',
   DisplayName = 'Highest Sale Price'
WHERE 
   ID = '596CA5AB-3D49-4B45-B8AD-A8D514AB37F1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.LowestSalePSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Sales Data',
   GeneratedFormSection = 'Category',
   DisplayName = 'Lowest Sale P/SF'
WHERE 
   ID = '198E7E11-A0BE-47B3-898D-544E4B660377' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.LatestSaleDate 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Sales Data',
   GeneratedFormSection = 'Category',
   DisplayName = 'Latest Sale Date'
WHERE 
   ID = '018B40C4-53A5-4B9E-A618-5A964FFD78C2' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.SettlementCount 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Settlement Data',
   GeneratedFormSection = 'Category',
   DisplayName = 'Settlement Count'
WHERE 
   ID = '111A9227-4A34-49D3-8C07-03467C31ED41' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.HighestSettlementAV 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Settlement Data',
   GeneratedFormSection = 'Category',
   DisplayName = 'Highest Settlement AV'
WHERE 
   ID = '6B87F992-6FF8-4196-926A-40B2A14BAC15' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Year.LowestAgreedPSF 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Settlement Data',
   GeneratedFormSection = 'Category',
   DisplayName = 'Lowest Agreed P/SF'
WHERE 
   ID = 'B7A72F4B-4FC0-47A5-8689-72900B339AA6' AND AutoUpdateCategory = 1;

/* Set entity icon to fa-solid fa-building */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa-solid fa-building', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '08F2AC3F-F36B-1410-8D36-00F6C896F66E';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('14cb0272-7908-4ca1-b52c-e8904cd27177', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'FieldCategoryInfo', '{"Store Identification":{"icon":"fa-solid fa-tag","description":"Fields identifying and naming the store and brand"},"Assessment Period":{"icon":"fa-solid fa-calendar","description":"Fields related to assessment and tax years"},"Store Location":{"icon":"fa-solid fa-map-location-dot","description":"Geographic and address information for the store"},"Ownership Information":{"icon":"fa-solid fa-handshake","description":"Owner, taxpayer, and ownership structure details"},"Property Details":{"icon":"fa-solid fa-ruler-combined","description":"Physical property measurements and boundaries"},"Property Characteristics":{"icon":"fa-solid fa-house","description":"Structural and construction details of the property"},"Data Quality":{"icon":"fa-solid fa-check-circle","description":"Data completeness and attribution confidence indicators"},"Assessment Analysis":{"icon":"fa-solid fa-chart-bar","description":"Analysis flags and eligibility determinations"},"Assessed Values":{"icon":"fa-solid fa-dollar-sign","description":"Land, improvement, and total assessed values"},"Data Source":{"icon":"fa-solid fa-database","description":"Origin and source type of data records"},"Financial Analysis":{"icon":"fa-solid fa-chart-line","description":"Per-square-foot financial metrics and ratios"},"Financial Data":{"icon":"fa-solid fa-receipt","description":"Tax and financial obligation amounts"},"Burden Shift Analysis":{"icon":"fa-solid fa-arrow-trend-up","description":"Assessed value increases and burden shift metrics"},"Sales Data":{"icon":"fa-solid fa-handshake-dollar","description":"Comparable sales and transaction information"},"Settlement Data":{"icon":"fa-solid fa-file-contract","description":"PTABOA settlement and agreement information"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('bb1a6e1e-05cc-4e91-8393-72467231437a', '08F2AC3F-F36B-1410-8D36-00F6C896F66E', 'FieldCategoryIcons', '{"Store Identification":"fa-solid fa-tag","Assessment Period":"fa-solid fa-calendar","Store Location":"fa-solid fa-map-location-dot","Ownership Information":"fa-solid fa-handshake","Property Details":"fa-solid fa-ruler-combined","Property Characteristics":"fa-solid fa-house","Data Quality":"fa-solid fa-check-circle","Assessment Analysis":"fa-solid fa-chart-bar","Assessed Values":"fa-solid fa-dollar-sign","Data Source":"fa-solid fa-database","Financial Analysis":"fa-solid fa-chart-line","Financial Data":"fa-solid fa-receipt","Burden Shift Analysis":"fa-solid fa-arrow-trend-up","Sales Data":"fa-solid fa-handshake-dollar","Settlement Data":"fa-solid fa-file-contract"}', GETUTCDATE(), GETUTCDATE());

/* Update entity timestamp for Store Year after LLM decoration */
UPDATE [${flyway:defaultSchema}].[Entity] SET [__mj_UpdatedAt]=GETUTCDATE() WHERE ID='08F2AC3F-F36B-1410-8D36-00F6C896F66E';

