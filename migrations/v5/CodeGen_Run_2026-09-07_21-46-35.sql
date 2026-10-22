/* SQL generated to add entity Store Analysis to application ID: '1CA63BF6-F3ED-4B23-AD96-83B6810CBE44' */
INSERT INTO [${flyway:defaultSchema}].[ApplicationEntity]
                                    ([ApplicationID], [EntityID], [Sequence], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                    ('1CA63BF6-F3ED-4B23-AD96-83B6810CBE44', '57B1433E-F36B-1410-8D36-00F6C896F66E', (SELECT COALESCE(MAX([Sequence]),0)+1 FROM [${flyway:defaultSchema}].[ApplicationEntity] WHERE [ApplicationID] = '1CA63BF6-F3ED-4B23-AD96-83B6810CBE44'), GETUTCDATE(), GETUTCDATE());

/* SQL generated to add permission for entity Store Analysis for role UI */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                 ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                 ('57B1433E-F36B-1410-8D36-00F6C896F66E', 'E0AFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 0, 0, 0, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add permission for entity Store Analysis for role Developer */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                 ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                 ('57B1433E-F36B-1410-8D36-00F6C896F66E', 'DEAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL generated to add permission for entity Store Analysis for role Integration */
INSERT INTO [${flyway:defaultSchema}].[EntityPermission]
                                 ([EntityID], [RoleID], [CanRead], [CanCreate], [CanUpdate], [CanDelete], [__mj_CreatedAt], [__mj_UpdatedAt]) VALUES
                                 ('57B1433E-F36B-1410-8D36-00F6C896F66E', 'DFAFCCEC-6A37-EF11-86D4-000D3A4E707E', 1, 1, 1, 1, GETUTCDATE(), GETUTCDATE());

/* SQL text to update virtual entity field ID for entity Store Analysis */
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
                                    ID = '5DB1433E-F36B-1410-8D36-00F6C896F66E';

/* SQL text to add virtual entity field Occupant for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '435fe28a-5846-4204-80c4-4fbae4c3e277', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'Occupant', 'nvarchar', 0,
                                       200, 0, 0,
                                       2, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AssessedOwner for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'd9dea3a3-718f-4862-95f4-0a2750407d05', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'AssessedOwner', 'nvarchar', 1,
                                       400, 0, 0,
                                       3, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxpayerOfRecord for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'd250899a-b483-4d3e-878d-a6e03d7c27df', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'TaxpayerOfRecord', 'nvarchar', 1,
                                       400, 0, 0,
                                       4, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field County for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '68d36ec5-1ace-4c4c-8355-d7c4d2fb81a5', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'County', 'nvarchar', 1,
                                       100, 0, 0,
                                       5, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field City for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'a4c1274f-c50b-4d2c-ad49-41df20eb19b4', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'City', 'nvarchar', 0,
                                       200, 0, 0,
                                       6, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Address for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '09e7dcf1-34b7-4428-b2a4-f838e7a79fe7', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'Address', 'nvarchar', 0,
                                       400, 0, 0,
                                       7, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Acres for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '3739dc59-c00c-4557-af50-e9e00e18cc70', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'Acres', 'decimal', 1,
                                       9, 10, 2,
                                       8, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Built for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '05d14edc-cf0d-4db2-8177-9a867f888604', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'Built', 'int', 1,
                                       4, 10, 0,
                                       9, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field SquareFeet for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'c318f128-cc76-4fe4-ad0b-e06f1636f360', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'SquareFeet', 'int', 1,
                                       4, 10, 0,
                                       10, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AttributionTier for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'c5b954b4-e016-4093-9055-fbad581b8c20', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'AttributionTier', 'nvarchar', 1,
                                       40, 0, 0,
                                       11, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field UniformityEligible for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '57481c2f-c5b2-4581-95db-68ae8aced2d6', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'UniformityEligible', 'bit', 1,
                                       1, 1, 0,
                                       12, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field EconomicUnitReview for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'adc028af-c91f-419a-a15a-c714e7cd8d72', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'EconomicUnitReview', 'bit', 1,
                                       1, 1, 0,
                                       13, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field OccupancySignal for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '5f77f810-7f7b-4808-ad2f-cac03eced6e6', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'OccupancySignal', 'nvarchar', 1,
                                       60, 0, 0,
                                       14, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AV2021 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'bc92f447-737d-4e9e-9803-427b446db244', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'AV2021', 'money', 1,
                                       8, 19, 4,
                                       15, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AV2022 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '797632a8-6cbe-497a-bf17-56b86f34eb93', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'AV2022', 'money', 1,
                                       8, 19, 4,
                                       16, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AV2023 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '4a2879a1-4fb8-4bb7-b07f-0c7548e3d14f', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'AV2023', 'money', 1,
                                       8, 19, 4,
                                       17, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AV2024 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '8c89b780-a5c0-4e66-a062-6e41509f0235', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'AV2024', 'money', 1,
                                       8, 19, 4,
                                       18, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AV2025 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '01a5a3a4-8c6f-4bc0-8565-368e4a32297b', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'AV2025', 'money', 1,
                                       8, 19, 4,
                                       19, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AV2026 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '2f784c2f-efb4-4df9-911f-f40fec581f13', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'AV2026', 'money', 1,
                                       8, 19, 4,
                                       20, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Tax2022 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '4912da21-25dc-4fe0-9d5f-2f7bc4625ba0', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'Tax2022', 'money', 1,
                                       8, 19, 4,
                                       21, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Tax2023 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '6e74f3c7-f508-437b-a7b3-f661b331d9c1', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'Tax2023', 'money', 1,
                                       8, 19, 4,
                                       22, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Tax2024 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '1cce6154-40a8-4b63-931a-594f054da714', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'Tax2024', 'money', 1,
                                       8, 19, 4,
                                       23, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Tax2025 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '19d253bc-5b16-46fb-8402-d796b658804c', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'Tax2025', 'money', 1,
                                       8, 19, 4,
                                       24, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field Tax2026 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'd5c2051a-17e7-469b-959c-438ca097da71', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'Tax2026', 'money', 1,
                                       8, 19, 4,
                                       25, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AVPerSF2021 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '7977545a-c71f-4243-9e44-4320cf8b58d8', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'AVPerSF2021', 'money', 1,
                                       8, 19, 4,
                                       26, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AVPerSF2022 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '43174fd0-141b-47b3-9abb-965af019e057', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'AVPerSF2022', 'money', 1,
                                       8, 19, 4,
                                       27, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AVPerSF2023 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '610dd38e-c0d2-4c19-a87e-30ea71f29627', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'AVPerSF2023', 'money', 1,
                                       8, 19, 4,
                                       28, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AVPerSF2024 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '95ab6fa8-be38-44c3-9552-2fb61e1d3aaa', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'AVPerSF2024', 'money', 1,
                                       8, 19, 4,
                                       29, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AVPerSF2025 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'addddc0b-b20e-40fd-ae8b-66016f048328', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'AVPerSF2025', 'money', 1,
                                       8, 19, 4,
                                       30, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AVPerSF2026 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '448e7cea-61e1-4ee7-a3af-c663745c3ffa', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'AVPerSF2026', 'money', 1,
                                       8, 19, 4,
                                       31, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxPerSF2022 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '9d94fc7a-23ce-44f1-be46-193ae8432b0f', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'TaxPerSF2022', 'money', 1,
                                       8, 19, 4,
                                       32, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxPerSF2023 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'f855f93c-cbce-4d29-b0ca-a583ba3bbc9d', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'TaxPerSF2023', 'money', 1,
                                       8, 19, 4,
                                       33, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxPerSF2024 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'ae0a21de-a500-46a7-a21e-47f2ca5489be', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'TaxPerSF2024', 'money', 1,
                                       8, 19, 4,
                                       34, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxPerSF2025 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'e9b0febd-6050-43c6-b81a-a162e5fdee88', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'TaxPerSF2025', 'money', 1,
                                       8, 19, 4,
                                       35, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxPerSF2026 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'd4d0c862-dac6-462a-9dc7-16912cde5844', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'TaxPerSF2026', 'money', 1,
                                       8, 19, 4,
                                       36, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AVSource2021 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '94634841-2644-4ebf-992a-338680b0c24f', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'AVSource2021', 'nvarchar', 1,
                                       200, 0, 0,
                                       37, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AVSource2022 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '3601d43e-9f07-4eb3-b77b-e9178ec9a84c', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'AVSource2022', 'nvarchar', 1,
                                       200, 0, 0,
                                       38, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AVSource2023 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '5bec7f74-b7cd-48b7-b5c3-fc6873fa7cc6', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'AVSource2023', 'nvarchar', 1,
                                       200, 0, 0,
                                       39, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AVSource2024 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '00f376e2-27af-4311-b674-55b02076ef1e', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'AVSource2024', 'nvarchar', 1,
                                       200, 0, 0,
                                       40, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AVSource2025 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'b21b896b-d798-4bdb-9243-89bd6cd56374', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'AVSource2025', 'nvarchar', 1,
                                       200, 0, 0,
                                       41, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field AVSource2026 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '74e2330c-cec5-4287-b2fd-9b387b444a04', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'AVSource2026', 'nvarchar', 1,
                                       200, 0, 0,
                                       42, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxSource2022 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '4b02e9c5-1527-4515-9774-b4818055f318', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'TaxSource2022', 'nvarchar', 1,
                                       200, 0, 0,
                                       43, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxSource2023 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'fa644ffd-7a06-4ea1-9df5-bb6b5933994f', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'TaxSource2023', 'nvarchar', 1,
                                       200, 0, 0,
                                       44, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxSource2024 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  'e65851da-93a4-4b91-919f-d035c495091d', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'TaxSource2024', 'nvarchar', 1,
                                       200, 0, 0,
                                       45, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxSource2025 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '2626aac8-bcd8-4554-8581-94aef5e3d7a4', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'TaxSource2025', 'nvarchar', 1,
                                       200, 0, 0,
                                       46, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to add virtual entity field TaxSource2026 for entity Store Analysis */
INSERT INTO [${flyway:defaultSchema}].[EntityField] (
                                      [ID], [EntityID], [Name], [Type], [AllowsNull],
                                      [Length], [Precision], [Scale],
                                      [Sequence], [IsPrimaryKey], [IsUnique],
                                      [__mj_CreatedAt], [__mj_UpdatedAt] )
                            VALUES (  '96e2f214-3580-4929-b005-e13ef9cefbb5', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'TaxSource2026', 'nvarchar', 1,
                                       200, 0, 0,
                                       47, 0, 0,
                                       GETUTCDATE(), GETUTCDATE()
                                    );

/* SQL text to update virtual entity updated date for Store Analysis */
UPDATE [${flyway:defaultSchema}].[Entity] SET [__mj_UpdatedAt]=GETUTCDATE() WHERE ID='57B1433E-F36B-1410-8D36-00F6C896F66E';

/* Set LLM-identified PKs for Store Analysis: ID */
UPDATE [${flyway:defaultSchema}].[EntityField]
                        SET IsPrimaryKey=0, IsUnique=0
                        WHERE EntityID='57B1433E-F36B-1410-8D36-00F6C896F66E' AND IsPrimaryKey=1 AND IsSoftPrimaryKey=0;
UPDATE [${flyway:defaultSchema}].[EntityField]
                         SET IsPrimaryKey=1, IsUnique=1, IsSoftPrimaryKey=1
                         WHERE EntityID='57B1433E-F36B-1410-8D36-00F6C896F66E' AND Name='ID';

/* Set LLM-generated descriptions for Store Analysis (1 fields) */
UPDATE [${flyway:defaultSchema}].[EntityField]
                         SET Description='Unique identifier for the store record, sourced from the Store entity'
                         WHERE EntityID='57B1433E-F36B-1410-8D36-00F6C896F66E' AND Name='ID';

/* Set categories for 47 fields */

-- UPDATE Entity Field Category Info Store Analysis.ID 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Store Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Store ID'
WHERE 
   ID = '5DB1433E-F36B-1410-8D36-00F6C896F66E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.Occupant 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Store Identification',
   GeneratedFormSection = 'Category',
   DisplayName = 'Brand / Occupant'
WHERE 
   ID = '435FE28A-5846-4204-80C4-4FBAE4C3E277' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.AssessedOwner 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Ownership Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Assessed Owner'
WHERE 
   ID = 'D9DEA3A3-718F-4862-95F4-0A2750407D05' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.TaxpayerOfRecord 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Ownership Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Taxpayer of Record'
WHERE 
   ID = 'D250899A-B483-4D3E-878D-A6E03D7C27DF' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.County 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Store Location',
   GeneratedFormSection = 'Category',
   DisplayName = 'County'
WHERE 
   ID = '68D36EC5-1ACE-4C4C-8355-D7C4D2FB81A5' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.City 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Store Location',
   GeneratedFormSection = 'Category',
   DisplayName = 'City'
WHERE 
   ID = 'A4C1274F-C50B-4D2C-AD49-41DF20EB19B4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.Address 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Store Location',
   GeneratedFormSection = 'Category',
   DisplayName = 'Address',
   ExtendedType = 'Geo'
WHERE 
   ID = '09E7DCF1-34B7-4428-B2A4-F838E7A79FE7' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.Acres 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Acres'
WHERE 
   ID = '3739DC59-C00C-4557-AF50-E9E00E18CC70' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.Built 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Year Built'
WHERE 
   ID = '05D14EDC-CF0D-4DB2-8177-9A867F888604' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.SquareFeet 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Property Details',
   GeneratedFormSection = 'Category',
   DisplayName = 'Square Feet'
WHERE 
   ID = 'C318F128-CC76-4FE4-AD0B-E06F1636F360' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.AttributionTier 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Ownership Information',
   GeneratedFormSection = 'Category',
   DisplayName = 'Attribution Tier'
WHERE 
   ID = 'C5B954B4-E016-4093-9055-FBAD581B8C20' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.UniformityEligible 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Uniformity Eligible'
WHERE 
   ID = '57481C2F-C5B2-4581-95DB-68AE8ACED2D6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.EconomicUnitReview 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Economic Unit Review'
WHERE 
   ID = 'ADC028AF-C91F-419A-A15A-C714E7CD8D72' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.OccupancySignal 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessment Analysis',
   GeneratedFormSection = 'Category',
   DisplayName = 'Occupancy Signal'
WHERE 
   ID = '5F77F810-7F7B-4808-AD2F-CAC03ECED6E6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.AV2021 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV 2021'
WHERE 
   ID = 'BC92F447-737D-4E9E-9803-427B446DB244' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.AV2022 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV 2022'
WHERE 
   ID = '797632A8-6CBE-497A-BF17-56B86F34EB93' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.AV2023 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV 2023'
WHERE 
   ID = '4A2879A1-4FB8-4BB7-B07F-0C7548E3D14F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.AV2024 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV 2024'
WHERE 
   ID = '8C89B780-A5C0-4E66-A062-6E41509F0235' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.AV2025 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV 2025'
WHERE 
   ID = '01A5A3A4-8C6F-4BC0-8565-368E4A32297B' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.AV2026 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Assessed Values by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV 2026'
WHERE 
   ID = '2F784C2F-EFB4-4DF9-911F-F40FEC581F13' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.Tax2022 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Amounts by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax 2022'
WHERE 
   ID = '4912DA21-25DC-4FE0-9D5F-2F7BC4625BA0' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.Tax2023 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Amounts by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax 2023'
WHERE 
   ID = '6E74F3C7-F508-437B-A7B3-F661B331D9C1' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.Tax2024 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Amounts by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax 2024'
WHERE 
   ID = '1CCE6154-40A8-4B63-931A-594F054DA714' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.Tax2025 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Amounts by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax 2025'
WHERE 
   ID = '19D253BC-5B16-46FB-8402-D796B658804C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.Tax2026 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Amounts by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax 2026'
WHERE 
   ID = 'D5C2051A-17E7-469B-959C-438CA097DA71' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.AVPerSF2021 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Ratios by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Per SF 2021'
WHERE 
   ID = '7977545A-C71F-4243-9E44-4320CF8B58D8' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.AVPerSF2022 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Ratios by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Per SF 2022'
WHERE 
   ID = '43174FD0-141B-47B3-9ABB-965AF019E057' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.AVPerSF2023 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Ratios by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Per SF 2023'
WHERE 
   ID = '610DD38E-C0D2-4C19-A87E-30EA71F29627' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.AVPerSF2024 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Ratios by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Per SF 2024'
WHERE 
   ID = '95AB6FA8-BE38-44C3-9552-2FB61E1D3AAA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.AVPerSF2025 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Ratios by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Per SF 2025'
WHERE 
   ID = 'ADDDDC0B-B20E-40FD-AE8B-66016F048328' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.AVPerSF2026 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Valuation Ratios by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Per SF 2026'
WHERE 
   ID = '448E7CEA-61E1-4EE7-A3AF-C663745C3FFA' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.TaxPerSF2022 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Ratios by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax Per SF 2022'
WHERE 
   ID = '9D94FC7A-23CE-44F1-BE46-193AE8432B0F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.TaxPerSF2023 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Ratios by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax Per SF 2023'
WHERE 
   ID = 'F855F93C-CBCE-4D29-B0CA-A583BA3BBC9D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.TaxPerSF2024 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Ratios by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax Per SF 2024'
WHERE 
   ID = 'AE0A21DE-A500-46A7-A21E-47F2CA5489BE' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.TaxPerSF2025 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Ratios by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax Per SF 2025'
WHERE 
   ID = 'E9B0FEBD-6050-43C6-B81A-A162E5FDEE88' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.TaxPerSF2026 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Tax Ratios by Year',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax Per SF 2026'
WHERE 
   ID = 'D4D0C862-DAC6-462A-9DC7-16912CDE5844' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.AVSource2021 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Provenance',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Source 2021'
WHERE 
   ID = '94634841-2644-4EBF-992A-338680B0C24F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.AVSource2022 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Provenance',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Source 2022'
WHERE 
   ID = '3601D43E-9F07-4EB3-B77B-E9178EC9A84C' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.AVSource2023 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Provenance',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Source 2023'
WHERE 
   ID = '5BEC7F74-B7CD-48B7-B5C3-FC6873FA7CC6' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.AVSource2024 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Provenance',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Source 2024'
WHERE 
   ID = '00F376E2-27AF-4311-B674-55B02076EF1E' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.AVSource2025 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Provenance',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Source 2025'
WHERE 
   ID = 'B21B896B-D798-4BDB-9243-89BD6CD56374' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.AVSource2026 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Provenance',
   GeneratedFormSection = 'Category',
   DisplayName = 'AV Source 2026'
WHERE 
   ID = '74E2330C-CEC5-4287-B2FD-9B387B444A04' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.TaxSource2022 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Provenance',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax Source 2022'
WHERE 
   ID = '4B02E9C5-1527-4515-9774-B4818055F318' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.TaxSource2023 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Provenance',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax Source 2023'
WHERE 
   ID = 'FA644FFD-7A06-4EA1-9DF5-BB6B5933994F' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.TaxSource2024 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Provenance',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax Source 2024'
WHERE 
   ID = 'E65851DA-93A4-4B91-919F-D035C495091D' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.TaxSource2025 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Provenance',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax Source 2025'
WHERE 
   ID = '2626AAC8-BCD8-4554-8581-94AEF5E3D7A4' AND AutoUpdateCategory = 1;

-- UPDATE Entity Field Category Info Store Analysis.TaxSource2026 
UPDATE [${flyway:defaultSchema}].[EntityField]
SET 
   Category = 'Data Provenance',
   GeneratedFormSection = 'Category',
   DisplayName = 'Tax Source 2026'
WHERE 
   ID = '96E2F214-3580-4929-B005-E13EF9CEFBB5' AND AutoUpdateCategory = 1;

/* Set entity icon to fa-solid fa-building */

               UPDATE [${flyway:defaultSchema}].[Entity]
               SET [Icon] = 'fa-solid fa-building', [__mj_UpdatedAt] = GETUTCDATE()
               WHERE [ID] = '57B1433E-F36B-1410-8D36-00F6C896F66E';

/* Insert FieldCategoryInfo setting for entity */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('a20d3d01-4e8f-4fad-87af-1c584f143049', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'FieldCategoryInfo', '{"Store Identification":{"icon":"fa-solid fa-tag","description":"Fields that uniquely identify and name the store and its primary occupant"},"Ownership Information":{"icon":"fa-solid fa-user-tie","description":"Fields describing the assessed owner, taxpayer, and ownership/attribution confidence"},"Store Location":{"icon":"fa-solid fa-map-pin","description":"Fields describing the geographic location and address of the store"},"Property Details":{"icon":"fa-solid fa-ruler-combined","description":"Fields describing physical property characteristics such as acreage, year built, and square footage"},"Assessment Analysis":{"icon":"fa-solid fa-magnifying-glass","description":"Flags and signals for assessment eligibility, review requirements, and occupancy status"},"Assessed Values by Year":{"icon":"fa-solid fa-dollar-sign","description":"Total assessed values (land + improvement) pivoted by assessment year 2021-2026"},"Tax Amounts by Year":{"icon":"fa-solid fa-receipt","description":"Total annual tax amounts billed pivoted by pay year 2022-2026"},"Valuation Ratios by Year":{"icon":"fa-solid fa-chart-line","description":"Assessed value per square foot ratios pivoted by year, calculated only when year is complete"},"Tax Ratios by Year":{"icon":"fa-solid fa-percent","description":"Tax per square foot ratios pivoted by year, calculated only when year is complete"},"Data Provenance":{"icon":"fa-solid fa-database","description":"Source indicators showing which upstream records (PRC, assessor API, TAXDATA) each value was parsed from"}}', GETUTCDATE(), GETUTCDATE());

/* Insert FieldCategoryIcons setting (legacy) */

               INSERT INTO [${flyway:defaultSchema}].[EntitySetting] ([ID], [EntityID], [Name], [Value], [__mj_CreatedAt], [__mj_UpdatedAt])
               VALUES ('a0522091-cd25-42e5-908f-aa694c0f3655', '57B1433E-F36B-1410-8D36-00F6C896F66E', 'FieldCategoryIcons', '{"Store Identification":"fa-solid fa-tag","Ownership Information":"fa-solid fa-user-tie","Store Location":"fa-solid fa-map-pin","Property Details":"fa-solid fa-ruler-combined","Assessment Analysis":"fa-solid fa-magnifying-glass","Assessed Values by Year":"fa-solid fa-dollar-sign","Tax Amounts by Year":"fa-solid fa-receipt","Valuation Ratios by Year":"fa-solid fa-chart-line","Tax Ratios by Year":"fa-solid fa-percent","Data Provenance":"fa-solid fa-database"}', GETUTCDATE(), GETUTCDATE());

/* Update entity timestamp for Store Analysis after LLM decoration */
UPDATE [${flyway:defaultSchema}].[Entity] SET [__mj_UpdatedAt]=GETUTCDATE() WHERE ID='57B1433E-F36B-1410-8D36-00F6C896F66E';

