-- ============================================================================
-- NDDC Patch 003 - Programmes (CMS upload + public listing/detail)
-- Safe to run repeatedly against an existing NDDC database.
-- ============================================================================

SET NOCOUNT ON;
GO

-- ----------------------------------------------------------------------------
-- 1. Extend dbo.Programs with the fields used by the new programme feature.
-- ----------------------------------------------------------------------------
IF OBJECT_ID(N'[dbo].[Programs]', N'U') IS NULL
BEGIN
    RAISERROR('dbo.Programs does not exist. Run NDDC_CreateDatabase.sql first.', 16, 1);
    RETURN;
END
GO

IF COL_LENGTH('dbo.Programs', 'Category') IS NULL
    ALTER TABLE [dbo].[Programs] ADD [Category] NVARCHAR(50) NULL;
GO

IF COL_LENGTH('dbo.Programs', 'Location') IS NULL
    ALTER TABLE [dbo].[Programs] ADD [Location] NVARCHAR(450) NULL;
GO

IF COL_LENGTH('dbo.Programs', 'Objectives') IS NULL
    ALTER TABLE [dbo].[Programs] ADD [Objectives] NVARCHAR(MAX) NULL;
GO

IF COL_LENGTH('dbo.Programs', 'KeyOutcomes') IS NULL
    ALTER TABLE [dbo].[Programs] ADD [KeyOutcomes] NVARCHAR(MAX) NULL;
GO

IF COL_LENGTH('dbo.Programs', 'Beneficiaries') IS NULL
    ALTER TABLE [dbo].[Programs] ADD [Beneficiaries] NVARCHAR(MAX) NULL;
GO

IF COL_LENGTH('dbo.Programs', 'AdditionalInfo') IS NULL
    ALTER TABLE [dbo].[Programs] ADD [AdditionalInfo] NVARCHAR(MAX) NULL;
GO

IF COL_LENGTH('dbo.Programs', 'DisplayOrder') IS NULL
    ALTER TABLE [dbo].[Programs] ADD [DisplayOrder] INT NULL;
GO

-- ----------------------------------------------------------------------------
-- 2. Gallery table for programme images.
-- ----------------------------------------------------------------------------
IF OBJECT_ID(N'[dbo].[ProgramImages]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[ProgramImages] (
        [Id]        INT            NOT NULL IDENTITY(1,1) CONSTRAINT [PK_ProgramImages] PRIMARY KEY,
        [ProgramId] INT            NOT NULL,
        [ImageUrl]  NVARCHAR(350)  NOT NULL,
        [Caption]   NVARCHAR(250)  NULL,
        [SortOrder] INT            NULL,
        [AddedBy]   NVARCHAR(100)  NULL,
        [DateAdded] DATETIME       NULL,
        CONSTRAINT [FK_ProgramImages_Programs] FOREIGN KEY ([ProgramId])
            REFERENCES [dbo].[Programs] ([NID]) ON DELETE CASCADE
    );
    PRINT 'Table ProgramImages created.';
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = N'IX_ProgramImages_ProgramId'
      AND object_id = OBJECT_ID(N'[dbo].[ProgramImages]')
)
    CREATE NONCLUSTERED INDEX [IX_ProgramImages_ProgramId]
        ON [dbo].[ProgramImages] ([ProgramId]);
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys
    WHERE name = N'FK_ProgramImages_Programs'
      AND parent_object_id = OBJECT_ID(N'[dbo].[ProgramImages]')
)
    ALTER TABLE [dbo].[ProgramImages]
        ADD CONSTRAINT [FK_ProgramImages_Programs]
        FOREIGN KEY ([ProgramId]) REFERENCES [dbo].[Programs] ([NID])
        ON DELETE CASCADE;
GO

PRINT 'NDDC Patch 003 (Programmes) completed.';
GO
