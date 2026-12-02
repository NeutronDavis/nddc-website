# Impactful Programmes — CMS Upload + Public Listing & Detail Pages

**Plan file:** `.agents/agent-plans/programmes-cms-website.md`
**Created:** 2026-12-02
**Primary working directory:** `C:\Users\user\Documents\Davis\NDDC-Website-2024`
**Secondary project:** `C:\Users\user\Documents\Davis\NddcWebsiteCMSApp`

---

## 1. Summary (TL;DR)

Build a dedicated **Programmes** content type end-to-end:

- **CMS (NddcWebsiteCMSApp):** new **Programmes** menu section with **All Programmes**, **Add Programme**, and **Edit Programme** pages. Each programme has a title, category, intro, objectives, key outcomes, beneficiaries, optional additional information, a cover image, and any number of gallery images. Uploads go to the existing S3 bucket through `IAzureStorage`.
- **Public website (NDDC-Website-2024):** rebuild `WhatWeDo/Programs` as a Tailwind listing page with category filtering, and rebuild `WhatWeDo/ProgramDetails/{id}` as the full programme view with bullet sections and an image gallery.
- **Database:** reuse the existing `dbo.Programs` table (currently unused by application code), add the required columns, and add a new `dbo.ProgramImages` table.
- **Seed:** add an idempotent SQL seed with all **36 programmes** from `doc/Programmes for Upgraded Website Review 2.odt`, grouped into the document's **six** directorate sections. Cover/gallery images are left empty for upload through the CMS to S3.

The existing `Updates`-based "programs" wiring on the public site is replaced; the public routes stay exactly the same.

---

## 2. Locked Decisions (verbatim user answers)

| Question | Decision |
|---|---|
| Category structure | **"Use all 6 document sections (Recommended)"** — Education, Health, Social Welfare, Youth/Sports/Culture/Women, Agriculture/Fisheries, Commercial/Industrial. |
| Listing thumbnail | **"Separate cover image (Recommended)"** — one dedicated cover plus any number of gallery images. |
| Objectives / Key Outcomes / Beneficiaries input | **"One item per line (Recommended)"** — textareas, each line becomes a bullet on the website. |
| Seed content | **"ill go with option 1 but, kow that the image will be uploaded to an S3 bucket"** — include the seed text, leave images to be uploaded through the CMS to S3. |
| Public routes | **"Replace existing routes + add nav link (Recommended)"** — keep `/WhatWeDo/Programs` and `/WhatWeDo/ProgramDetails/{id}`, rebuild them in the new Tailwind design, and add "Impactful Programmes" under "What We Do". |

Additional outcome of discovery:

- The document actually contains **six** directorate sections, not three. The three mentioned in the request (Education, Health, Social Services) are the first three; the remaining three are Youth/Sports/Culture/Women, Agriculture/Fisheries, and Commercial/Industrial. The user confirmed using all six.
- Actual programme counts by section: **3 Education, 6 Health, 8 Social Welfare, 5 Youth/Sports/Culture/Women, 7 Agriculture, 7 Commercial/Industrial = 36**.

---

## 3. Document Analysis & Field Mapping

Source: `doc/Programmes for Upgraded Website Review 2.odt`.

Each programme in the document follows this shape:

```
Heading: <number>. <Programme title> - <year/date range>
Paragraph: <intro>
"Objectives"        -> bullet paragraphs
"Key Outcomes"      -> bullet paragraphs
"Beneficiaries"     -> paragraph(s)
"Location:"         -> optional location line
<one or more images>
```

Some programmes add `Scope of Competition`, `Training Scope`, `Training Centres`, `Coverage`, or external "Download more pictures" links. These go into an optional **Additional Information** field.

### 3.1 Database field mapping

| Document element | `dbo.Programs` column | Notes |
|---|---|---|
| Title | `Subject` | Strip leading `1.`, `2. 3.`, etc. |
| Intro paragraph | `Summary` | Shown as card excerpt and detail lead. |
| Section heading | `Category` | Store a stable code, not the long heading. |
| Objectives bullets | `Objectives` | One item per line (`\n`). |
| Key Outcomes bullets | `KeyOutcomes` | One item per line (`\n`). |
| Beneficiaries | `Beneficiaries` | One item per line (`\n`). |
| `Location:` line | `Location` | Remove the label from the beneficiaries text. |
| Scope / Training Scope / Training Centres / links | `AdditionalInfo` | One item per line or one line per note. |
| Cover image | `ImageUrl` | S3 object key (relative), not a full URL. |
| Gallery images | `dbo.ProgramImages` | Separate table, ordered by `SortOrder`. |
| Order in document | `DisplayOrder` | 1..N within each category. |
| Publication | `Enabled`, `PublishDate`, `DateCreated`, `CreatedBy` | `Enabled = 1` for seeded rows. |

### 3.2 Category catalogue (fixed codes)

Use these codes in `Programs.Category` and in the website query string. Display names are shown in the CMS dropdown and on the website.

| Code | Display name | Intro paragraph source |
|---|---|---|
| `education` | Education Programmes | ODT "Education Programmes" intro. |
| `health` | Health Programmes | ODT "Health Programmes" intro. |
| `social-welfare` | Social Welfare, Inclusion & Community Support | ODT "Social Welfare, Inclusion and Community Support Programmes" intro. |
| `youth-sports-culture` | Youth Development, Sports, Culture & Women Affairs | ODT "Youth Development, Sports, Culture and Women Affairs Programmes" intro. |
| `agriculture` | Agricultural Development, Fisheries & Livelihood | ODT "Agricultural Development, Fisheries and Livelihood Empowerment Programmes" intro. |
| `commercial-industrial` | Commercial & Industrial Development | ODT "Commercial and Industrial Development Programmes" intro. |

The category intro paragraphs are static editorial content for this iteration. Put them in `MyProgramCategory` in both projects (see steps 6 and 14). They are not editable from the CMS yet.

---

## 4. Data Model

Reuse the existing `dbo.Programs` table. It already exists in:

- `C:\Users\user\Documents\Davis\NddcWebsiteCMSApp\NDDC-Website-DB\dbo\Tables\Programs.sql`
- `C:\Users\user\Documents\Davis\NDDC-Website-2024\Database\NDDC_CreateDatabase.sql` (around lines 579–606)

### 4.1 `dbo.Programs` — columns to add

| Column | Type | Nullable | Purpose |
|---|---|---|---|
| `Category` | `NVARCHAR(50)` | yes | Category code from §3.2. Legacy rows stay `NULL` and are hidden on the site. |
| `Location` | `NVARCHAR(450)` | yes | Programme location. |
| `Objectives` | `NVARCHAR(MAX)` | yes | One bullet per line. |
| `KeyOutcomes` | `NVARCHAR(MAX)` | yes | One bullet per line. |
| `Beneficiaries` | `NVARCHAR(MAX)` | yes | One bullet per line. |
| `AdditionalInfo` | `NVARCHAR(MAX)` | yes | Optional scope/training/links notes. |
| `DisplayOrder` | `INT` | yes | Order within category. Default `0`. |

Existing columns reused: `NID` (PK), `Subject`, `Summary`, `ImageUrl`, `Enabled`, `PublishDate`, `DateCreated`, `CreatedBy`, `Details` (left unused).

### 4.2 New table `dbo.ProgramImages`

```sql
CREATE TABLE [dbo].[ProgramImages] (
    [Id]        INT            IDENTITY (1, 1) NOT NULL,
    [ProgramId] INT            NOT NULL,
    [ImageUrl]  NVARCHAR (350) NOT NULL,
    [Caption]   NVARCHAR (250) NULL,
    [SortOrder] INT            NULL,
    [AddedBy]   NVARCHAR (100) NULL,
    [DateAdded] DATETIME       NULL,
    CONSTRAINT [PK_ProgramImages] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK_ProgramImages_Programs]
        FOREIGN KEY ([ProgramId]) REFERENCES [dbo].[Programs] ([NID])
        ON DELETE CASCADE
);
CREATE INDEX [IX_ProgramImages_ProgramId] ON [dbo].[ProgramImages] ([ProgramId]);
```

`ImageUrl` stores the S3 object key (for example `Programs/Gallery/abc123.jpg`), matching how `News.ImageUrl` is used with `AWSContainerUrl`.

### 4.3 Website query rule

Only show rows that belong to the new programme feature:

```sql
WHERE Category IS NOT NULL AND ISNULL(Enabled, 1) = 1
```

This hides legacy `Programs` rows that may already exist from earlier experimentation.

---

## 5. Implementation Plan

Dependencies are explicit. Steps marked "parallel" can be worked on independently.

### Phase 1 — Database schema

**Step 1 — Update the CMS SQL project** *(parallel with step 2)*
- Edit `NddcWebsiteCMSApp/NDDC-Website-DB/dbo/Tables/Programs.sql`: add `Category`, `Location`, `Objectives`, `KeyOutcomes`, `Beneficiaries`, `AdditionalInfo`, `DisplayOrder`.
- Create `NddcWebsiteCMSApp/NDDC-Website-DB/dbo/Tables/ProgramImages.sql` with the DDL from §4.2.
- Add `<Build Include="dbo\Tables\ProgramImages.sql" />` to `NddcWebsiteCMSApp/NDDC-Website-DB/NDDC-Website-DB.sqlproj`. The SQL project uses explicit includes; missing this means the table will not deploy.
- Verify `Programs.sql` still has `PK_Programs`.

**Step 2 — Update the website create script** *(parallel with step 1)*
- Edit `NDDC-Website-2024/Database/NDDC_CreateDatabase.sql`:
  - Add the new columns to the `Programs` `CREATE TABLE` block (around lines 579–606).
  - Add a guarded `ProgramImages` `CREATE TABLE` block after `Programs`.
- Keep both SQL definitions identical to step 1.

**Step 3 — Add an idempotent patch for existing databases** *(depends on steps 1 and 2)*
- Create `NDDC-Website-2024/Database/NDDC_Patch_003_Programs.sql`.
- Use `IF COL_LENGTH('dbo.Programs', 'Category') IS NULL ALTER TABLE ...` for each new column.
- Create `ProgramImages` only if it does not exist.
- Add the index and FK only if they do not exist.
- This is the script that will be run against any existing/live database; it must be safe to re-run.

**Step 4 — Sync the EF Core models in both projects** *(parallel with steps 1–3)*
- Website: `NDDC-Website-2024/EFCore-Lib/Models/Program.cs`, new `ProgramImage.cs`, and `NDDCWebsiteContext.cs`.
- CMS: `NddcWebsiteCMSApp/CMS-EFCore-Lib/Models/Program.cs`, new `ProgramImage.cs`, and `NDDCWebsiteContext.cs`.
- Add the new `Program` properties: `Category`, `Location`, `Objectives`, `KeyOutcomes`, `Beneficiaries`, `AdditionalInfo`, `DisplayOrder`.
- Add `DbSet<ProgramImage> ProgramImages` and the entity mapping:
  - `HasKey(e => e.Id)`
  - `ImageUrl` max length 350
  - `Caption` max length 250
  - `AddedBy` max length 100
  - `DateAdded` `datetime`
  - `HasOne<Program>().WithMany().HasForeignKey(e => e.ProgramId).OnDelete(DeleteBehavior.Cascade)`
- The content pages use Dapper, not EF, but keeping the models in sync prevents future schema drift.

**Step 5 — Add the seed SQL** *(depends on steps 1–4; content can be authored in parallel)*
- Create `NDDC-Website-2024/Database/NDDC_Seed_Programs.sql`.
- Insert all 36 programmes listed in Appendix A, using per-title idempotency:

```sql
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'<title>')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries,
         AdditionalInfo, DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'<title>', N'<intro>', N'<code>', N'<location>', N'<objectives>', N'<key outcomes>',
         N'<beneficiaries>', N'<additional info>', <order>, 1, GETDATE(), GETDATE(), N'Seed');
END
```

- Leave `ImageUrl` `NULL` and do not insert `ProgramImages`. Images are uploaded through the CMS to S3.
- Escape single quotes with `N'It''s ...'`.
- Keep the document order via `DisplayOrder` per category.

### Phase 2 — CMS library and data access

**Step 6 — Add CMS models and category catalogue** *(depends on step 4; parallel with step 7)*
Create under `NddcWebsiteCMSApp/WebsiteCMSLibrary/Model/Programs/`:

- `MyProgramModel.cs`
  ```csharp
  public int NID { get; set; }
  public string Subject { get; set; }
  public string Summary { get; set; }
  public string Category { get; set; }
  public string ImageUrl { get; set; }
  public string Location { get; set; }
  public string Objectives { get; set; }
  public string KeyOutcomes { get; set; }
  public string Beneficiaries { get; set; }
  public string AdditionalInfo { get; set; }
  public int DisplayOrder { get; set; }
  public bool Enabled { get; set; }
  public DateTime PublishDate { get; set; }
  public DateTime DateCreated { get; set; }
  public string CreatedBy { get; set; }
  public int ImageCount { get; set; }
  public List<MyProgramImageModel> Images { get; set; } = new();
  ```
- `MyProgramImageModel.cs`: `Id`, `ProgramId`, `ImageUrl`, `Caption`, `SortOrder`, `AddedBy`, `DateAdded`.
- `MyProgramCategory.cs`: static `IReadOnlyList<MyProgramCategory> All` with `Code` and `Name` for the six categories in §3.2. This drives the CMS dropdown.

Use `[Required]`/`[StringLength]` DataAnnotations on `Subject`, `Category`, and `Summary` only if the pages use `ModelState` validation; otherwise enforce with HTML `required` and manual checks.

**Step 7 — Extend the CMS data access for inserts that need the new identity** *(parallel with step 6)*
- Add to `WebsiteCMSLibrary/Databases/ISqlDataAccess.cs`:
  ```csharp
  int SaveDataReturnId<T>(string sqlStatement, T parameters, string connectionStringName, bool isStoredProcedure = false);
  ```
- Implement in `WebsiteCMSLibrary/Databases/SqlDataAccess.cs` using `connection.ExecuteScalar<int>(...)`.
- Do **not** modify the website's `NddcWebsiteLibrary` data access; the website only reads.

**Step 8 — Add the CMS programme data layer** *(depends on steps 6 and 7)*
Create under `WebsiteCMSLibrary/Data/Programs/`:

- `IProgramData.cs`
  ```csharp
  int AddProgram(MyProgramModel program);
  void UpdateProgram(MyProgramModel program);
  List<MyProgramModel> AllPrograms();
  MyProgramModel GetProgram(int id);
  List<MyProgramImageModel> GetProgramImages(int programId);
  MyProgramImageModel GetProgramImage(int id);
  void AddProgramImage(MyProgramImageModel image);
  void DeleteProgramImage(int id);
  void DeleteProgram(int id);
  ```
- `SqlProgramData.cs` with `connectionStringName = "SqlDb"`.
  - `AddProgram`: `INSERT ... OUTPUT INSERTED.NID VALUES (...)` through `SaveDataReturnId`.
  - `AllPrograms`:
    ```sql
    SELECT p.NID, p.Subject, p.Summary, p.Category, p.ImageUrl, p.Location,
           p.DisplayOrder, p.Enabled, p.DateCreated,
           (SELECT COUNT(*) FROM ProgramImages pi WHERE pi.ProgramId = p.NID) AS ImageCount
    FROM Programs p
    WHERE p.Category IS NOT NULL
    ORDER BY p.Category, p.DisplayOrder, p.NID
    ```
  - `GetProgram`: select all mapped text fields `WHERE NID = @NID AND Category IS NOT NULL`.
  - `GetProgramImages`: `ORDER BY SortOrder, Id`.
  - `DeleteProgram`: delete `ProgramImages` first, then `Programs` (safe even without the FK).
  - `UpdateProgram`: update the text/category/order/enabled/cover fields; do not touch `DateCreated`/`CreatedBy`.

**Step 9 — Register the CMS data service** *(depends on step 8)*
- In `NddcWebsiteCMSApp/NddcWebsiteCMS/Program.cs` add:
  ```csharp
  using WebsiteCMSLibrary.Data.Programs;
  builder.Services.AddTransient<IProgramData, SqlProgramData>();
  ```
- Keep the existing registrations untouched.

### Phase 3 — CMS pages and navigation

Use the existing News/Updates pages as the visual and structural template (Bootstrap admin theme, `page-title-box`, `card col-9`, `asp-for`, `enctype="multipart/form-data"`, `ViewData` active keys).

**Step 10 — All Programmes page** *(depends on step 9)*
- Create `NddcWebsiteCMS/Pages/Home/Programs/AllPrograms.cshtml` and `.cshtml.cs`.
- Namespace `NddcWebsiteCMS.Pages.Home.Programs`.
- Load `programDb.AllPrograms()` and `_containerUrl` from configuration.
- UI:
  - Page title "All Programmes" with an "Add Programme" button linking to `/Home/Programs/AddProgram`.
  - Card/table row per programme: cover thumbnail (or placeholder), title, category display name, `DisplayOrder`, image count, created date, Edit button.
  - Delete button as a POST form with `asp-page-handler="Delete"` and a JS confirm. Implement `OnPostDelete(int id)`.
  - Set `ViewData["Programs"] = "active"`.
- Use `MyProgramCategory.All` to render readable category names.

**Step 11 — Add Programme page** *(depends on step 9)*
- Create `NddcWebsiteCMS/Pages/Home/Programs/AddProgram.cshtml` and `.cshtml.cs`.
- Page model:
  ```csharp
  [BindProperty] public MyProgramModel Program { get; set; } = new();
  [BindProperty] public IFormFile? CoverUpload { get; set; }
  [BindProperty] public List<IFormFile>? GalleryUploads { get; set; }
  ```
  Inject `IProgramData`, `IAzureStorage`, `IHelperData`.
- `OnGet`: set `Program.Enabled = true`, `Program.DisplayOrder = 0`, `Program.PublishDate = DateTime.Now`.
- `OnPost`:
  1. Validate required title/category/summary and a cover file.
  2. Reject covers smaller than 800 × 450 using `helpDb.IsImageSizeValid(CoverUpload, 800, 450)`.
  3. Upload cover:
     ```csharp
     string key = "Programs/Covers/" + Path.ChangeExtension(Path.GetRandomFileName(), Path.GetExtension(CoverUpload.FileName));
     var response = await storage.UploadAsync(CoverUpload, key);
     Program.ImageUrl = response.Blob.Uri;
     ```
  4. Set `DateCreated = DateTime.Now`, `CreatedBy = "Admin"`, `PublishDate = DateTime.Now` if not supplied.
  5. `int id = programDb.AddProgram(Program);`
  6. For each non-empty gallery file, validate (minimum 400 × 300), upload to `Programs/Gallery/<random>`, and insert a `MyProgramImageModel` with `ProgramId = id`, `SortOrder` incrementing from 1, `DateAdded = DateTime.Now`, `AddedBy = "Admin"`.
  7. Redirect to `AllPrograms`.
- Form fields:
  - Title (`Subject`) — required, max 350.
  - Category — required `<select>` populated from `MyProgramCategory.All`.
  - Intro (`Summary`) — required textarea, max 650.
  - Objectives — textarea, rows 6, helper text "One item per line".
  - Key Outcomes — textarea, rows 6, helper text "One item per line".
  - Beneficiaries — textarea, rows 5, helper text "One item per line".
  - Additional Information — optional textarea, rows 4.
  - Location — text input.
  - Display Order — number input, default 0.
  - Published — checkbox bound to `Enabled`.
  - Cover Image — file input, required, `accept=".jpg,.jpeg,.png"`.
  - Gallery Images — `<input asp-for="GalleryUploads" type="file" multiple accept=".jpg,.jpeg,.png" />`.
- Add a small inline preview script for the selected cover (optional, matching the admin theme).

**Step 12 — Edit Programme page** *(depends on step 11)*
- Create `NddcWebsiteCMS/Pages/Home/Programs/EditProgram.cshtml` and `.cshtml.cs` with `@page "{id:int}"`.
- `OnGet(int id)`: load `Program` and `Program.Images`; redirect to `AllPrograms` if not found.
- `OnPost(int id)`:
  - Force `Program.NID = id`.
  - If `CoverUpload` is provided, upload a replacement and set `ImageUrl`; otherwise preserve the existing key (load the existing record before update, or keep the hidden field value).
  - Update the record.
  - Append any new gallery files (same upload/insert logic as Add).
  - Redirect to the same Edit page or `AllPrograms`.
- `OnPostDeleteImage(int id, int imageId)`:
  - Verify `image.ProgramId == id`.
  - Best-effort `await storage.DeleteAsync(image.ImageUrl)` (ignore S3 errors).
  - `programDb.DeleteProgramImage(imageId)`.
  - Redirect to Edit.
- `OnPostDelete(int id)`:
  - Load all gallery images, best-effort delete each from S3.
  - `programDb.DeleteProgram(id)`.
  - Redirect to `AllPrograms`.
- UI:
  - Same fields as Add, prefilled.
  - Current cover preview and a "Replace cover" file input (not required).
  - Existing gallery thumbnails with a "Remove" POST form per image.
  - "Add more images" file input (multiple) inside the main form.
  - Separate delete-program form with confirm.
  - `ViewData["Programs"] = "active"`.

**Step 13 — Add the CMS menu entry** *(depends on step 10)*
- In `NddcWebsiteCMS/Pages/Shared/_Layout.cshtml`, inside the `@if (User.IsInRole("CAD") || User.IsInRole("Admin"))` Home Page block, add after "Updates":
  ```html
  <li class="nav-item">
      <a class="nav-link text-white menu-link @ViewData["Programs"]" href="/Home/Programs/AllPrograms">
          <i data-feather="briefcase" class="icon-dual text-white"></i>
          <span data-key="t-dashboards" class="text-white">Programmes</span>
      </a>
  </li>
  ```
- Do not change role rules; CAD/Admin is consistent with the rest of the Home Page content.

### Phase 4 — Public website library

**Step 14 — Add website models and category catalogue** *(depends on step 4; parallel with step 15)*
Create under `NddcWebsiteLibrary/Model/Programs/`:

- `MyProgramModel.cs`: same properties as the CMS model, minus `ImageCount`, plus `List<MyProgramImageModel> Images = new()`. Include `Category`, `Location`, `Objectives`, `KeyOutcomes`, `Beneficiaries`, `AdditionalInfo`, `DisplayOrder`, `ImageUrl`, `Subject`, `Summary`, `PublishDate`, `DateCreated`.
- `MyProgramImageModel.cs`: `Id`, `ProgramId`, `ImageUrl`, `Caption`, `SortOrder`.
- `MyProgramCategory.cs`: static `IReadOnlyList<MyProgramCategory> All` with `Code`, `Name`, `Intro`, and `Order`. Copy the six intro paragraphs verbatim from the ODT. This is the single source of truth for category labels/intros on the public site.

**Step 15 — Add the website data layer** *(depends on step 14)*
Create under `NddcWebsiteLibrary/Data/Programs/`:

- `IProgramData.cs`
  ```csharp
  List<MyProgramModel> AllPrograms();
  List<MyProgramModel> GetProgramsByCategory(string category);
  MyProgramModel? GetProgram(int id);
  List<MyProgramImageModel> GetProgramImages(int programId);
  ```
- `SqlProgramData.cs` with `connectionStringName = "SqlDb"` and the standard `ISqlDataAccess` pattern.
  - Every public query filters `Category IS NOT NULL AND ISNULL(Enabled, 1) = 1`.
  - `AllPrograms`: order by `DisplayOrder, NID`.
  - `GetProgramsByCategory`: add `AND Category = @Category`.
  - `GetProgram`: select `Objectives`, `KeyOutcomes`, `Beneficiaries`, `AdditionalInfo` as well.
  - `GetProgramImages`: order by `SortOrder, Id`.

**Step 16 — Register the website data service** *(depends on step 15)*
- In `NDDC-Website-2024/Program.cs` add:
  ```csharp
  using NddcWebsiteLibrary.Data.Programs;
  builder.Services.AddTransient<IProgramData, SqlProgramData>();
  ```

### Phase 5 — Public website pages and navigation

Both pages use `Layout = "_Layout"` (the Tailwind shell) and the existing design tokens (`bg-primary`, `text-on-surface-variant`, `max-w-container-max`, `px-margin-mobile`, `section-gap-*`, `font-headline-*`, etc.). Follow `Pages/News/News.cshtml` and `Pages/News/NewsDetails.cshtml` for the visual language.

**Step 17 — Replace the listing page** *(depends on step 16)*
- Replace `NDDC-Website-2024/NDDC-Website-2024/Pages/WhatWeDo/Programs.cshtml` and `.cshtml.cs`.
- Page route stays `@page` → `/WhatWeDo/Programs`.
- Page model:
  ```csharp
  private readonly IProgramData programDb;
  public readonly string _containerUrl;
  [BindProperty(SupportsGet = true)] public string? Category { get; set; }
  public List<MyProgramModel> Programs { get; set; } = new();
  public IReadOnlyList<MyProgramCategory> Categories => MyProgramCategory.All;
  public MyProgramCategory? SelectedCategory { get; set; }

  public void OnGet()
  {
      SelectedCategory = MyProgramCategory.All.FirstOrDefault(c => c.Code == Category);
      Programs = SelectedCategory is null
          ? programDb.AllPrograms()
          : programDb.GetProgramsByCategory(SelectedCategory.Code);
  }
  ```
- UI:
  - Hero section: badge "WHAT WE DO", heading "Impactful Programmes", short intro.
  - Category filter pills: "All Programmes" plus the six categories, each linking to `asp-page="/WhatWeDo/Programs" asp-route-category="@c.Code"`. Highlight the active pill.
  - When a category is selected, show its `Intro` paragraph in a soft card.
  - Responsive grid of cards: cover image (or gradient placeholder with a material icon), category pill, title, 3-line summary, "View programme" link.
  - Empty state when no rows.
  - Do not add pagination yet; 36 programmes is manageable.
- Remove the old `ProgramImageSlide`/`ProgramUpdates` properties and the old Bootstrap carousel markup.

**Step 18 — Replace the detail page** *(depends on steps 16 and 17)*
- Replace `NDDC-Website-2024/NDDC-Website-2024/Pages/WhatWeDo/ProgramDetails.cshtml` and `.cshtml.cs`.
- Page directive: `@page "{id:int?}"` → `/WhatWeDo/ProgramDetails/{id}`.
- Page model:
  ```csharp
  public MyProgramModel Program { get; set; }
  public List<MyProgramImageModel> Gallery { get; set; } = new();
  public MyProgramCategory? CategoryInfo { get; set; }
  public readonly string _containerUrl;

  public IActionResult OnGet(int? id)
  {
      if (!id.HasValue || id.Value <= 0) return RedirectToPage("/WhatWeDo/Programs");
      Program = programDb.GetProgram(id.Value);
      if (Program is null) return RedirectToPage("/WhatWeDo/Programs");
      Gallery = programDb.GetProgramImages(id.Value);
      CategoryInfo = MyProgramCategory.All.FirstOrDefault(c => c.Code == Program.Category);
      return Page();
  }

  public static IEnumerable<string> ToLines(string? value) { ... } // split \r\n / \n, trim, strip leading -, •, *
  ```
- UI:
  - Breadcrumb: What We Do → Impactful Programmes → programme title.
  - Hero: cover image with gradient overlay, category badge, title, optional location.
  - Main content (8/12) + sidebar (4/12):
    - Lead intro (`Summary`).
    - "Objectives", "Key Outcomes", "Beneficiaries" sections. Render only non-empty sections; each line as a bullet with a check/arrow icon.
    - Optional "Additional Information" section from `AdditionalInfo`.
    - Gallery grid below the text, only if images exist. Each image opens a simple inline lightbox overlay. Use `data-lightbox` attributes and a small vanilla JS handler.
  - Sidebar:
    - Category, location, published date.
    - "Back to all programmes" link.
    - Optional "Related programmes": same category, top 3 excluding the current id. This requires a small extra query or in-memory filter; it is optional but recommended.
  - If `ImageUrl` is empty, show a styled placeholder; do not emit a broken image request.
- Use the same `_containerUrl` prefix as the rest of the site.

**Step 19 — Add the public navigation links** *(depends on step 17)*
- In `NDDC-Website-2024/NDDC-Website-2024/Pages/Shared/_Layout.cshtml`:
  - Desktop "What We Do" dropdown (around lines 528–538): add
    ```html
    <a href="/WhatWeDo/Programs" class="block px-4 py-2.5 text-sm ...">Impactful Programmes</a>
    ```
  - Mobile "What We Do" accordion (around lines 619–629): add the same link with the mobile classes.
- Keep the existing "Transformational Projects" and "Scholarships" links.

### Phase 6 — Seed and images

**Step 20 — Apply the schema patch to a dev database** *(depends on steps 1–4)*
- Run `Database/NDDC_Patch_003_Programs.sql` against the same `SqlDb` used by both apps.
- If the database is empty, `Database/NDDC_CreateDatabase.sql` can be used instead, but the patch is required for existing databases.

**Step 21 — Run the seed and verify counts** *(depends on step 5 and step 20)*
- Run `Database/NDDC_Seed_Programs.sql`.
- Re-run it once to confirm no duplicates.
- Verify:
  ```sql
  SELECT Category, COUNT(*) FROM dbo.Programs
  WHERE Category IS NOT NULL
  GROUP BY Category ORDER BY Category;
  ```
  Expected: 3, 6, 8, 5, 7, 7 (total 36).

**Step 22 — Prepare the ODT images for upload** *(optional, parallel with step 21)*
- Extract the images from the `.odt` (it is a ZIP; images live in `Pictures/`).
- Suggested one-off extraction:
  ```powershell
  $src = "doc\Programmes for Upgraded Website Review 2.odt"
  Copy-Item $src "$env:TEMP\programmes.zip"
  Expand-Archive "$env:TEMP\programmes.zip" -DestinationPath "$env:TEMP\programmes" -Force
  Get-ChildItem "$env:TEMP\programmes\Pictures" | Copy-Item -Destination "doc\programme-images" -Force
  ```
- The document's image order maps to programme order (see Appendix A). Name the copies by category/programme so the content team can upload them through the CMS. Do not commit large image files unless the repository is intended to store them.

**Step 23 — Upload covers and galleries through the CMS** *(depends on steps 11, 12, 20, 21)*
- For each seeded programme, open **Programmes → Edit**, upload a cover, and add its gallery images. The CMS uploads to S3 under `Programs/Covers/` and `Programs/Gallery/` and stores the keys in SQL.
- Set `DisplayOrder` if the document order needs adjusting.
- Verify the S3 objects are publicly readable via the bucket policy already used by the site (`AWSContainerUrl` + key).

### Phase 7 — Verification

**Step 24 — Build both solutions** *(depends on all code steps)*
```powershell
dotnet build "C:\Users\user\Documents\Davis\NDDC-Website-2024\NDDC-Website-2024\NDDC-Website-2024.csproj"
dotnet build "C:\Users\user\Documents\Davis\NddcWebsiteCMSApp\NddcWebsiteCMS\NddcWebsiteCMS.csproj"
```
- The SQL project (`NDDC-Website-DB.sqlproj`) needs SSDT/Visual Studio; build it there, or run the `.sql` files directly. `dotnet build` on the `.sqlproj` is not reliable.
- If the CMS build reports nullable warnings on the new `List<IFormFile>?`, initialize the properties in the page model.

**Step 25 — CMS manual QA** *(depends on step 24)*
1. Sign in as `Admin` or `CAD`.
2. Confirm the **Programmes** menu item appears under Home Page.
3. Add a programme with all fields and 3 gallery images; confirm redirect to All Programmes and that the S3 keys are stored.
4. Edit the programme: change text, replace the cover, add one image, remove one image.
5. Delete the programme; confirm it disappears from the list and the gallery rows are gone.
6. Confirm a non-CAD/Admin user does not see the menu item.

**Step 26 — Website manual QA** *(depends on step 24 and seed/upload steps)*
1. `/WhatWeDo/Programs` loads with the Tailwind layout.
2. Category pills filter correctly; the selected category intro appears.
3. All 36 seeded programmes render with category badges and cover placeholders until images are uploaded.
4. `/WhatWeDo/ProgramDetails/{id}` renders title, intro, objectives, key outcomes, beneficiaries, additional info, and gallery.
5. Gallery lightbox opens/closes; keyboard Escape also closes it.
6. A non-existent or unpublished id redirects to the listing.
7. The "Impactful Programmes" link is present in both desktop and mobile "What We Do" menus.
8. Existing News, Announcements, Scholarships, Projects, and Media pages still load (no route/layout regression).

**Step 27 — SQL verification** *(depends on steps 20–23)*
```sql
SELECT COUNT(*) AS TotalPrograms FROM dbo.Programs WHERE Category IS NOT NULL;
SELECT Category, COUNT(*) FROM dbo.Programs WHERE Category IS NOT NULL GROUP BY Category;
SELECT COUNT(*) AS TotalImages FROM dbo.ProgramImages;
SELECT TOP 5 NID, Subject, Category, DisplayOrder, ImageUrl FROM dbo.Programs WHERE Category IS NOT NULL ORDER BY Category, DisplayOrder;
```
- Total programmes = 36.
- Total images grows as the content team uploads.
- No duplicate titles after re-running the seed.

---

## 6. Relevant Files

### 6.1 Website project (`NDDC-Website-2024`)

| Path | Action | Key symbols / notes |
|---|---|---|
| `Database/NDDC_CreateDatabase.sql` | Edit | `Programs` table (~579–606), add `ProgramImages` block. |
| `Database/NDDC_Patch_003_Programs.sql` | New | Idempotent `ALTER TABLE` / `CREATE TABLE`. |
| `Database/NDDC_Seed_Programs.sql` | New | 36 programme inserts. |
| `EFCore-Lib/Models/Program.cs` | Edit | Add new columns. |
| `EFCore-Lib/Models/ProgramImage.cs` | New | `Id`, `ProgramId`, `ImageUrl`, `Caption`, `SortOrder`, `AddedBy`, `DateAdded`. |
| `EFCore-Lib/Models/NDDCWebsiteContext.cs` | Edit | `DbSet<ProgramImage>`, `Program`/`ProgramImage` mappings. |
| `NddcWebsiteLibrary/Model/Programs/MyProgramModel.cs` | New | Public programme model. |
| `NddcWebsiteLibrary/Model/Programs/MyProgramImageModel.cs` | New | Gallery model. |
| `NddcWebsiteLibrary/Model/Programs/MyProgramCategory.cs` | New | Six codes, labels, intros, order. |
| `NddcWebsiteLibrary/Data/Programs/IProgramData.cs` | New | Read methods. |
| `NddcWebsiteLibrary/Data/Programs/SqlProgramData.cs` | New | Dapper queries. |
| `NDDC-Website-2024/Program.cs` | Edit | `AddTransient<IProgramData, SqlProgramData>()`. |
| `NDDC-Website-2024/Pages/WhatWeDo/Programs.cshtml` | Replace | Tailwind listing + filters. |
| `NDDC-Website-2024/Pages/WhatWeDo/Programs.cshtml.cs` | Replace | `Category`, `Programs`, `SelectedCategory`. |
| `NDDC-Website-2024/Pages/WhatWeDo/ProgramDetails.cshtml` | Replace | Detail + gallery + lightbox. |
| `NDDC-Website-2024/Pages/WhatWeDo/ProgramDetails.cshtml.cs` | Replace | `OnGet(int? id)`, `ToLines` helper. |
| `NDDC-Website-2024/Pages/Shared/_Layout.cshtml` | Edit | Desktop + mobile "Impactful Programmes" links. |

### 6.2 CMS project (`NddcWebsiteCMSApp`)

| Path | Action | Key symbols / notes |
|---|---|---|
| `NDDC-Website-DB/dbo/Tables/Programs.sql` | Edit | Add new columns. |
| `NDDC-Website-DB/dbo/Tables/ProgramImages.sql` | New | Gallery table. |
| `NDDC-Website-DB/NDDC-Website-DB.sqlproj` | Edit | Add `<Build Include="dbo\Tables\ProgramImages.sql" />`. |
| `CMS-EFCore-Lib/Models/Program.cs` | Edit | Add new columns. |
| `CMS-EFCore-Lib/Models/ProgramImage.cs` | New | Gallery entity. |
| `CMS-EFCore-Lib/Models/NDDCWebsiteContext.cs` | Edit | `DbSet<ProgramImage>` + mappings. |
| `WebsiteCMSLibrary/Model/Programs/MyProgramModel.cs` | New | CMS programme model. |
| `WebsiteCMSLibrary/Model/Programs/MyProgramImageModel.cs` | New | Gallery model. |
| `WebsiteCMSLibrary/Model/Programs/MyProgramCategory.cs` | New | Six codes + labels. |
| `WebsiteCMSLibrary/Data/Programs/IProgramData.cs` | New | CRUD methods. |
| `WebsiteCMSLibrary/Data/Programs/SqlProgramData.cs` | New | Dapper CRUD. |
| `WebsiteCMSLibrary/Databases/ISqlDataAccess.cs` | Edit | `SaveDataReturnId<T>`. |
| `WebsiteCMSLibrary/Databases/SqlDataAccess.cs` | Edit | Implement `SaveDataReturnId<T>`. |
| `NddcWebsiteCMS/Program.cs` | Edit | `AddTransient<IProgramData, SqlProgramData>()`. |
| `NddcWebsiteCMS/Pages/Home/Programs/AllPrograms.cshtml` | New | List + delete. |
| `NddcWebsiteCMS/Pages/Home/Programs/AllPrograms.cshtml.cs` | New | `OnGet`, `OnPostDelete`. |
| `NddcWebsiteCMS/Pages/Home/Programs/AddProgram.cshtml` | New | Create form. |
| `NddcWebsiteCMS/Pages/Home/Programs/AddProgram.cshtml.cs` | New | Upload + insert. |
| `NddcWebsiteCMS/Pages/Home/Programs/EditProgram.cshtml` | New | Edit form + gallery management. |
| `NddcWebsiteCMS/Pages/Home/Programs/EditProgram.cshtml.cs` | New | Update + delete handlers. |
| `NddcWebsiteCMS/Pages/Shared/_Layout.cshtml` | Edit | Home Page → Programmes menu item. |

---

## 7. Configuration Prerequisites

Both apps must use the same SQL database and S3 bucket.

**CMS** (`NddcWebsiteCMS`), via user secrets or environment variables:
- `ConnectionStrings:SqlDb`
- `ConnectionStrings:AWSBucketName`
- `ConnectionStrings:AWSAccessKeyId`
- `ConnectionStrings:AWSSecreteAccessKey` (note the existing spelling)

**Website** (`NDDC-Website-2024`):
- `ConnectionStrings:SqlDb`
- `ConnectionStrings:AWSContainerUrl` (public base URL for S3 objects)

The CMS already injects `IAzureStorage` → `AWSStorage` in `Program.cs`; no new storage dependency is needed.

---

## 8. Out of Scope / Non-Goals

- No category-management CRUD; the six categories are fixed codes and their intros live in code.
- No changes to the existing `Updates`/`News` content types or their admin pages.
- No migration of the old `Updates`-based "Programs" records into the new `Programs` table.
- No public search, pagination, sitemap, or social-share additions for programmes in this iteration (the detail page can reuse the existing pattern later).
- No image optimization/CDN pipeline; images are uploaded as-is to S3. Large ODT images should be compressed before upload if page weight matters.
- No authentication/role changes; the CMS menu uses the existing CAD/Admin roles.
- No changes to the homepage's existing "Projects & Programs" statistics or Update sections.

---

## 9. Risks / Mitigations

| Risk | Mitigation |
|---|---|
| `Programs` table does not exist in the live database | `NDDC_Patch_003_Programs.sql` creates it if missing and adds columns if present. |
| Existing legacy rows appear on the site | All public queries filter `Category IS NOT NULL`. |
| Re-running the seed creates duplicates | Each insert is guarded by `IF NOT EXISTS (SELECT 1 ... WHERE Subject = ...)`. |
| `ProgramImages.sql` is added but not deployed | Explicitly add it to `NDDC-Website-DB.sqlproj`; the project does not wildcard-include files. |
| S3 keys vs full URLs | Store only the key returned by `AWSStorage` (`response.Blob.Uri`); prefix with `AWSContainerUrl` in Razor. |
| Orphaned S3 objects on delete | Delete S3 objects best-effort before deleting DB rows; do not block the DB delete on S3 failures. |
| Image resizing distorts photos | Use `UploadAsync` (no resize) for programme images; the site uses `object-cover` to crop visually. |
| Large ODT images slow uploads | Compress before upload; the 36 programmes can be uploaded incrementally. |
| Existing public routes break | Keep `/WhatWeDo/Programs` and `/WhatWeDo/ProgramDetails/{id}`; only the implementation changes. |
| CMS build nullable warnings | Initialize `List<IFormFile>` properties to `new()` and mark optional uploads nullable. |

---

## 10. Appendix A — Programme Inventory (36)

Use this list to author `NDDC_Seed_Programs.sql`. Order is the document order.

### Education (`education`, DisplayOrder 1–3)

1. Emergency Procurement of Educational Software, Services and Tablets - 2024
2. Advancement for Girls in Engineering, Mathematics and Science (GEMS) Competition - 2025
3. Supply and Distribution of Textbooks to Primary and Secondary Schools

### Health (`health`, DisplayOrder 1–6)

1. Free Medical Programme
2. Free Medical Outreach in Otuasega - April 2025
3. Donation of Medical Equipment to Health Facilities Across the Niger Delta - April 2025
4. Rehabilitation and Equipping of Cottage Hospital, Otuasega - April 2025
5. Emergency Equipping of Comprehensive Health Centre, Imiegba - November 2024 – January 2025
6. Special Medical Referral Programme - January – December 2024

### Social Welfare (`social-welfare`, DisplayOrder 1–8)

1. Provision of Palliative Relief Materials to Victims of Ocean Surge in Sangana Kingdom, Akassa - April 2024
2. Donation of Assistive Devices to Persons with Disabilities Across the Niger Delta Region - February – August 2025
3. Provision of Palliative Relief Materials to Okuama Community - November 2024
4. Support to NGOs for the 'Help the Niger Delta, Help the Girl Child' Programme - February – March 2025
5. Donation of School Care Packs to Otuasega Community Secondary School - May 2025
6. Support to Ednest Egerue Foundation for the Distribution of Palliative Relief Materials to Otuasega and Oruma Communities - July 2025
7. Flood Relief and Humanitarian Support Programme - 2026
8. Humanitarian Relief Support to Nigerian Correctional Service - 2026

### Youth, Sports, Culture & Women Affairs (`youth-sports-culture`, DisplayOrder 1–5)

1. International Women's Day Celebration – 2025, 2026
2. Niger Delta Games - 2025 and 2026
3. 2025 International Youth Day Celebration - 2025
4. Training and Establishment Programme for Persons with Disabilities in the Niger Delta region
5. Niger Delta Arts and Culture Expo – 2024 and 2025

### Agriculture, Fisheries & Livelihood (`agriculture`, DisplayOrder 1–7)

1. IFAD/FGN/NDDC/LIFE-ND Project - 2024 – Ongoing
2. Provision of Hand-held Tiller Machines and Training of Farmers in Cross River State
3. Training and Empowerment of Women and Youths in Livestock Farming and Agro-processing in Delta State - 2024
4. Capacity Building Programme on Commercial-Scale Rice Production and Processing at Michael Okpara University of Agriculture, Umudike - 2025
5. NDDC-Supported Cassava Outgrower Pilot Scheme - 2025
6. Establishment of Aquaculture Training Centre in Umuahia South LGA, Abia State - 2025
7. NDDC Rice and Cassava Farmers' Empowerment Programme - 2024

### Commercial & Industrial (`commercial-industrial`, DisplayOrder 1–7)

1. Compressed Natural Gas (CNG) Autogas Conversion Training Programme - 2025
2. Welding and Fabrication Training Programme - 2023
3. Women Entrepreneurs Business Development and Financial Literacy Training Programme - 2025
4. Technical Skills Training Programme - 2025
5. Skills Acquisition and Capacity Enhancement Programme - 2026
6. Advanced Fashion and Garment Design Training Programme - 2026
7. Women's Digital and ICT Skills Empowerment Programme - 2026

---

## 11. Appendix B — ODT Extraction Notes

The `.odt` is a ZIP archive. To re-extract the text for the seed:

```powershell
$src = "doc\Programmes for Upgraded Website Review 2.odt"
Copy-Item $src "$env:TEMP\programmes.zip"
Expand-Archive "$env:TEMP\programmes.zip" -DestinationPath "$env:TEMP\programmes" -Force
```

`content.xml` contains the document in order. Parse `text:h` (section headings and programme titles) and `text:p` (paragraphs/bullets). Images are referenced by `draw:image` with `xlink:href="Pictures/..."`.

When building the seed:

1. Treat `text:h` as category headings or programme titles; strip leading `1.`, `2.`, `3.` and duplicated numbering such as `2. 3.`.
2. The first `text:p` after a programme title is the intro (`Summary`).
3. Collect bullet paragraphs between `Objectives` / `Key Outcomes` / `Beneficiaries`.
4. Extract any `Location:` line into `Location`.
5. Put `Scope of Competition`, `Training Scope`, `Training Centres`, `Coverage`, and external picture links into `AdditionalInfo`.
6. Ignore the standalone quote block after the Agriculture section; it is not a programme.
7. Keep the document order with `DisplayOrder`; do not rely on the printed numbers because the document has gaps (Youth has 1, 2, 3, 5, 7; Health starts unnumbered).

---

## 12. Approval

- [ ] Plan reviewed and approved by the user.
- [ ] Execution mode chosen (this session or a fresh session).
- [ ] When executing, re-read this file first; it is the authoritative contract.
