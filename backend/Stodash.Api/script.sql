IF OBJECT_ID(N'[__EFMigrationsHistory]') IS NULL
BEGIN
    CREATE TABLE [__EFMigrationsHistory] (
        [MigrationId] nvarchar(150) NOT NULL,
        [ProductVersion] nvarchar(32) NOT NULL,
        CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY ([MigrationId])
    );
END;
GO

BEGIN TRANSACTION;
CREATE TABLE [CacheEntries] (
    [Key] nvarchar(200) NOT NULL,
    [Json] nvarchar(max) NOT NULL,
    [ExpiresAt] datetimeoffset NOT NULL,
    CONSTRAINT [PK_CacheEntries] PRIMARY KEY ([Key])
);

CREATE TABLE [Watchlists] (
    [Id] int NOT NULL IDENTITY,
    [UserId] nvarchar(128) NOT NULL,
    [Name] nvarchar(40) NOT NULL,
    [SortOrder] int NOT NULL,
    [CreatedAt] datetimeoffset NOT NULL,
    CONSTRAINT [PK_Watchlists] PRIMARY KEY ([Id])
);

CREATE TABLE [WatchlistItems] (
    [Id] int NOT NULL IDENTITY,
    [WatchlistId] int NOT NULL,
    [Symbol] nvarchar(20) NOT NULL,
    [SortOrder] int NOT NULL,
    [AddedAt] datetimeoffset NOT NULL,
    CONSTRAINT [PK_WatchlistItems] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_WatchlistItems_Watchlists_WatchlistId] FOREIGN KEY ([WatchlistId]) REFERENCES [Watchlists] ([Id]) ON DELETE CASCADE
);

CREATE INDEX [IX_CacheEntries_ExpiresAt] ON [CacheEntries] ([ExpiresAt]);

CREATE UNIQUE INDEX [IX_WatchlistItems_WatchlistId_Symbol] ON [WatchlistItems] ([WatchlistId], [Symbol]);

CREATE UNIQUE INDEX [IX_Watchlists_UserId_Name] ON [Watchlists] ([UserId], [Name]);

INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
VALUES (N'20261126050257_Initial', N'10.0.15');

COMMIT;
GO

BEGIN TRANSACTION;
CREATE TABLE [SavedLayouts] (
    [Id] int NOT NULL IDENTITY,
    [UserId] nvarchar(128) NOT NULL,
    [Name] nvarchar(40) NOT NULL,
    [WorkspaceJson] nvarchar(max) NOT NULL,
    [CreatedAt] datetimeoffset NOT NULL,
    [UpdatedAt] datetimeoffset NOT NULL,
    CONSTRAINT [PK_SavedLayouts] PRIMARY KEY ([Id])
);

CREATE UNIQUE INDEX [IX_SavedLayouts_UserId_Name] ON [SavedLayouts] ([UserId], [Name]);

INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
VALUES (N'20261126194022_SavedLayouts', N'10.0.15');

COMMIT;
GO

