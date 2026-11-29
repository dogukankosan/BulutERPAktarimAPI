CREATE TABLE Users (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Username TEXT NOT NULL UNIQUE,
    Password TEXT NOT NULL,
    Theme TEXT DEFAULT 'Office 2019 Colorful'
);
CREATE TABLE AppConfig (
                    Key   TEXT PRIMARY KEY,
                    Value TEXT NOT NULL
                );
CREATE TABLE BulutERPSettings (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Username TEXT NOT NULL,      -- ŞİFRELİ
    Password TEXT NOT NULL,      -- ŞİFRELİ
    ClientId TEXT NOT NULL,      -- ŞİFRELİ
    ClientSecret TEXT NOT NULL,  -- ŞİFRELİ
    ServerUrl TEXT NOT NULL,     -- ŞİFRELİ (değiştirdim)
	MachineID TEXT NOT NULL,     -- ŞİFRELİ (değiştirdim)
    FirmNr TEXT NOT NULL,        -- ŞİFRELİ (değiştirdim)
    AccessToken TEXT,            -- ŞİFRELİ (Token burada tutulacak)
    RefreshToken TEXT,           -- ŞİFRELİ
    TokenExpireDate TEXT         -- Token bitiş tarihi
);
CREATE TABLE ErrorLogs (
            Id INTEGER PRIMARY KEY AUTOINCREMENT,
            Details TEXT NOT NULL,
            Date_ TEXT NOT NULL);
