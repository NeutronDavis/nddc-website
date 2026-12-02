# CMS Programme Gallery — Dynamic Single-Image Fields

**Plan file:** `.agents/agent-plans/cms-programme-gallery-dynamic-fields.md`
**Created:** 2026-12-02
**Primary repo:** `C:\Users\user\Documents\Davis\NDDC-Website-2024`
**Target app:** `C:\Users\user\Documents\Davis\NddcWebsiteCMSApp`
**Parent feature plan:** `.agents/agent-plans/programmes-cms-website.md`

---

## 1. Summary (TL;DR)

The CMS programme Add/Edit pages currently use **one multi-select file input** for gallery images. Replace it with a **dynamic list of single-image fields**:

- One file input is shown initially.
- An **Add another image** button appends another single-image field.
- Each field has a **Remove** button; removal is disabled when only one field remains.
- Each field accepts exactly **one** image (`.jpg`, `.jpeg`, `.png`).
- Gallery images remain **optional** when creating a programme.
- The page model keeps `List<IFormFile> GalleryUploads`; the existing validation and S3 upload logic are reused.
- Existing gallery images on the Edit page remain displayed separately; the dynamic fields only add new images.

No database, S3 service, or public website changes are required.

---

## 2. Locked Decisions (verbatim user answers)

| Question | Decision |
|---|---|
| Gallery upload behaviour after clarification | **"One image per field (Recommended)"** |
| Should gallery images be required when creating a programme? | **"Optional (Recommended)"** |
| Earlier clarification | The user asked whether the second field could save multiple images; after clarification they chose **one image per field**, so each added field accepts exactly one image. |

---

## 3. Current Implementation

### 3.1 Add page

`NddcWebsiteCMSApp/NddcWebsiteCMS/Pages/Home/Programs/AddProgram.cshtml` (around lines 127–134):

```html
<div class="col-12">
    <div class="mb-3">
        <label class="form-label">Gallery Images <small class="text-muted">(select one or more, at least 400 x 300 px each)</small></label>
        <input type="file" class="form-control bg-light border-0" accept=".jpg,.jpeg,.png"
               multiple asp-for="GalleryUploads">
        <span asp-validation-for="GalleryUploads" class="text-danger"></span>
    </div>
</div>
```

### 3.2 Edit page

`NddcWebsiteCMSApp/NddcWebsiteCMS/Pages/Home/Programs/EditProgram.cshtml` (around lines 128–135) has the same input with the label **"Add More Gallery Images"**.

### 3.3 Page models

Both `AddProgram.cshtml.cs` and `EditProgram.cshtml.cs` already have:

```csharp
[BindProperty]
public List<IFormFile> GalleryUploads { get; set; } = new List<IFormFile>();
```

Both `OnPost` methods already:

- Collect non-empty files with `.Where(file => file != null && file.Length > 0)`.
- Validate minimum dimensions with `helpDb.IsImageSizeValid(file, 400, 300)`.
- Upload each file with `storage.UploadAsync(file, "Programs/Gallery/<random>")`.
- Insert a `MyProgramImageModel` row with an incrementing `SortOrder`.

**Therefore the page model, data layer, and database do not need to change.**

---

## 4. Target Markup and Behaviour

### 4.1 Gallery section markup

Use the following structure on both pages, replacing the current single multi-select input:

```html
<div class="col-12">
    <div class="mb-3">
        <label class="form-label">
            Gallery Images
            <small class="text-muted">(one image per field, at least 400 x 300 px each — optional)</small>
        </label>

        <div id="galleryFields">
            <div class="input-group mb-2 gallery-field">
                <input type="file"
                       name="GalleryUploads"
                       class="form-control bg-light border-0 gallery-input"
                       accept=".jpg,.jpeg,.png" />
                <button type="button" class="btn btn-outline-danger remove-gallery-field">Remove</button>
            </div>
        </div>

        <button type="button" id="addGalleryField" class="btn btn-outline-primary btn-sm">
            <i class="ri-add-line align-middle me-1"></i> Add another image
        </button>

        <span asp-validation-for="GalleryUploads" class="text-danger d-block"></span>
    </div>
</div>

<template id="galleryFieldTemplate">
    <div class="input-group mb-2 gallery-field">
        <input type="file"
               name="GalleryUploads"
               class="form-control bg-light border-0 gallery-input"
               accept=".jpg,.jpeg,.png" />
        <button type="button" class="btn btn-outline-danger remove-gallery-field">Remove</button>
    </div>
</template>
```

Notes:

- Every dynamic input uses the **same `name="GalleryUploads"`**. ASP.NET Core model binding collects all files with that name into `List<IFormFile>`.
- Do **not** put `multiple` on these inputs; one image per field is the chosen behaviour.
- Do **not** use `asp-for="GalleryUploads"` on the dynamic inputs, because it would generate duplicate `id` attributes. The property name in `name="GalleryUploads"` is enough for binding.
- The `asp-validation-for="GalleryUploads"` span remains, so model-level validation messages are displayed.
- The initial field is rendered in HTML. The `<template>` is only used for fields added by JavaScript.

### 4.2 JavaScript behaviour

Create a shared partial:

`NddcWebsiteCMSApp/NddcWebsiteCMS/Pages/Home/Programs/_GalleryUploadScripts.cshtml`

```html
<script>
    (function () {
        const container = document.getElementById('galleryFields');
        const addButton = document.getElementById('addGalleryField');
        const template = document.getElementById('galleryFieldTemplate');

        if (!container || !addButton || !template) return;

        function updateRemoveButtons() {
            const fields = container.querySelectorAll('.gallery-field');
            fields.forEach(function (field) {
                const removeButton = field.querySelector('.remove-gallery-field');
                if (removeButton) {
                    removeButton.disabled = fields.length === 1;
                }
            });
        }

        addButton.addEventListener('click', function () {
            const clone = template.content.cloneNode(true);
            container.appendChild(clone);
            updateRemoveButtons();
        });

        container.addEventListener('click', function (event) {
            const removeButton = event.target.closest('.remove-gallery-field');
            if (!removeButton) return;

            const fields = container.querySelectorAll('.gallery-field');
            if (fields.length <= 1) return;

            removeButton.closest('.gallery-field').remove();
            updateRemoveButtons();
        });

        updateRemoveButtons();
    })();
</script>
```

Behaviour:

- Clicking **Add another image** appends one empty single-image field.
- Clicking **Remove** removes that field.
- When only one field remains, its Remove button is disabled, so the form always submits at least one gallery input (which may be empty).
- Empty fields are ignored by the existing `OnPost` logic (`file.Length > 0`).

### 4.3 Include the script in both pages

In `AddProgram.cshtml`, the existing `@section Scripts` block already contains the cover-preview script. Add the partial just before the closing brace:

```cshtml
@section Scripts {
    <script>
        /* existing cover preview script */
    </script>

    <partial name="_GalleryUploadScripts" />
}
```

In `EditProgram.cshtml`, add a new `@section Scripts` after the main markup (or at the end of the file):

```cshtml
@section Scripts {
    <partial name="_GalleryUploadScripts" />
}
```

### 4.4 Optional preview thumbnails

If desired, add a hidden preview image to each field:

```html
<img class="gallery-preview d-none mt-1 rounded" style="max-height: 90px;" alt="Gallery preview" />
```

and a delegated `change` listener:

```js
container.addEventListener('change', function (event) {
    const input = event.target.closest('.gallery-input');
    if (!input || !input.files || !input.files[0]) return;

    const preview = input.closest('.gallery-field').querySelector('.gallery-preview');
    if (!preview) return;

    const reader = new FileReader();
    reader.onload = function (e) {
        preview.src = e.target.result;
        preview.classList.remove('d-none');
    };
    reader.readAsDataURL(input.files[0]);
});
```

This is optional and can be added without changing the page model.

---

## 5. Implementation Steps

**Step 1 — Update the Add page gallery section**
- File: `NddcWebsiteCMSApp/NddcWebsiteCMS/Pages/Home/Programs/AddProgram.cshtml`.
- Replace the single `multiple asp-for="GalleryUploads"` input with the markup in §4.1.
- Add the `<template>` after the gallery section.
- Update the label text to "one image per field".
- Depends on: nothing.

**Step 2 — Update the Edit page gallery section**
- File: `NddcWebsiteCMSApp/NddcWebsiteCMS/Pages/Home/Programs/EditProgram.cshtml`.
- Apply the same replacement and template.
- Change the label from "Add More Gallery Images" to "Gallery Images" (or keep "Add More Gallery Images" but update the helper text).
- Depends on: nothing; parallel with step 1.

**Step 3 — Add the shared JavaScript partial**
- New file: `NddcWebsiteCMSApp/NddcWebsiteCMS/Pages/Home/Programs/_GalleryUploadScripts.cshtml`.
- Add the JavaScript from §4.2.
- Depends on: steps 1 and 2 (element IDs must exist).

**Step 4 — Include the partial in both pages**
- Add `<partial name="_GalleryUploadScripts" />` to the `@section Scripts` of `AddProgram.cshtml`.
- Add a new `@section Scripts` with the partial to `EditProgram.cshtml`.
- Depends on: step 3.

**Step 5 — Verify same-name model binding**
- Build and run the CMS.
- In Add Programme, click **Add another image** twice, choose one image in each of the three fields, and submit.
- Confirm three new `ProgramImages` rows and three S3 objects under `Programs/Gallery/`.
- If only one file binds, switch the inputs to indexed names (`GalleryUploads[0]`, `GalleryUploads[1]`, …) and reindex them in the Add/Remove JavaScript. The page model stays `List<IFormFile>`.
- Depends on: step 4.

**Step 6 — Optional preview thumbnails**
- Add the preview image and `change` listener from §4.4.
- Depends on: step 4.

**Step 7 — Build and regression-check**
- Build the CMS project.
- Verify the Edit page still displays existing gallery images and its per-image Remove forms.
- Verify the cover upload and all other programme fields are unaffected.
- Depends on: steps 5 and 6.

---

## 6. Relevant Files

| Path | Action | Notes |
|---|---|---|
| `NddcWebsiteCMSApp/NddcWebsiteCMS/Pages/Home/Programs/AddProgram.cshtml` | Edit | Replace gallery input, add template, include script partial. |
| `NddcWebsiteCMSApp/NddcWebsiteCMS/Pages/Home/Programs/AddProgram.cshtml.cs` | No change | `List<IFormFile> GalleryUploads` and upload loop already support multiple files. |
| `NddcWebsiteCMSApp/NddcWebsiteCMS/Pages/Home/Programs/EditProgram.cshtml` | Edit | Same replacement, include script partial. |
| `NddcWebsiteCMSApp/NddcWebsiteCMS/Pages/Home/Programs/EditProgram.cshtml.cs` | No change | `AddGalleryFilesAsync` already appends every uploaded file. |
| `NddcWebsiteCMSApp/NddcWebsiteCMS/Pages/Home/Programs/_GalleryUploadScripts.cshtml` | New | Add/remove field behaviour. |
| `NddcWebsiteCMSApp/NDDC-Website-DB/dbo/Tables/ProgramImages.sql` | No change | Table already supports multiple images per programme. |
| `NddcWebsiteCMSApp/WebsiteCMSLibrary/Data/Programs/SqlProgramData.cs` | No change | `AddProgramImage` already inserts one row per image. |

---

## 7. Verification

### Build

```powershell
dotnet build "C:\Users\user\Documents\Davis\NddcWebsiteCMSApp\NddcWebsiteCMS\NddcWebsiteCMS.csproj" --nologo
```

Because the CMS may be running and locking `bin`, build to a temporary output if needed:

```powershell
dotnet build "C:\Users\user\Documents\Davis\NddcWebsiteCMSApp\NddcWebsiteCMS\NddcWebsiteCMS.csproj" `
  --nologo -p:BaseOutputPath="C:\Users\user\AppData\Local\Temp\opencode\build-cms-gallery\"
```

### Manual QA — Add Programme

1. Open `/Home/Programs/AddProgram`.
2. Confirm one gallery field is visible and its **Remove** button is disabled.
3. Click **Add another image** twice; confirm three single-file fields and enabled Remove buttons.
4. Remove the middle field; confirm two fields remain.
5. Select one image in each field and save the programme.
6. Confirm the programme detail/edit page shows both images, two `ProgramImages` rows exist, and two S3 keys were created under `Programs/Gallery/`.
7. Create another programme with no gallery images; confirm it saves successfully (gallery is optional).
8. In the browser developer tools, confirm each gallery input posts as `GalleryUploads` and the request contains all selected files.

### Manual QA — Edit Programme

1. Open `/Home/Programs/EditProgram/{id}` for a programme with existing images.
2. Confirm the existing gallery thumbnails and their Remove forms still work.
3. Click **Add another image**, choose one image, save; confirm the new image is appended after the existing ones.
4. Click **Add another image** and then remove the new empty field before saving; confirm the form still submits and no extra row is created.
5. Confirm the existing cover image and "Replace cover" behaviour are unchanged.

### SQL check

```sql
SELECT ProgramId, COUNT(*) AS ImageCount
FROM dbo.ProgramImages
GROUP BY ProgramId
ORDER BY ProgramId;
```

The count should increase by exactly the number of selected gallery fields per submission.

---

## 8. Risks / Mitigations

| Risk | Mitigation |
|---|---|
| Same-name file inputs do not all bind to `List<IFormFile>` | Verify with step 5. If needed, switch to indexed names (`GalleryUploads[0]`, `GalleryUploads[1]`) and reindex on add/remove. |
| Duplicate `id` attributes from `asp-for` | Use plain `name="GalleryUploads"` inputs for dynamic fields; do not use `asp-for` on them. |
| Remove button removes the only field | Disable Remove when only one `.gallery-field` remains; JS also guards against removing the last field. |
| File selections lost on validation error | This is existing HTML file-input behaviour; the page returns with validation messages and the editor reselects. No change proposed. |
| Add button submits the form | Use `type="button"` on both Add and Remove buttons. |
| Too many fields / accidental uploads | Each empty field is ignored by the existing `file.Length > 0` filter. |

---

## 9. Non-Goals

- No change to the cover image upload.
- No change to the `ProgramImages` schema or `SqlProgramData`.
- No drag-and-drop, cropping, or client-side compression.
- No reordering of existing gallery images (new images continue to append by `SortOrder`).
- No changes to the public website programme pages.
- No change to the S3 bucket or folder structure.

---

## 10. Approval

- [ ] Plan reviewed and approved.
- [ ] Execute now in this session or hand off to a fresh session.
- [ ] If executing, re-read this file first; it is the authoritative contract.
