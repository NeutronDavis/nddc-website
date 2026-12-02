using System.Collections.Generic;
using System.Linq;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;
using NddcWebsiteLibrary.Data.Programs;
using NddcWebsiteLibrary.Model.Programs;

namespace NDDC_Website_2024.Pages.WhatWeDo
{
    public class ProgramDetailsModel : PageModel
    {
        private readonly IProgramData programDb;
        public readonly string _containerUrl;

        public MyProgramModel? Program { get; set; }
        public List<MyProgramImageModel> Gallery { get; set; } = new List<MyProgramImageModel>();
        public MyProgramCategory? CategoryInfo { get; set; }
        public List<MyProgramModel> RelatedPrograms { get; set; } = new List<MyProgramModel>();

        public ProgramDetailsModel(IProgramData programDb, IConfiguration config)
        {
            this.programDb = programDb;
            _containerUrl = config.GetConnectionString("AWSContainerUrl") ?? string.Empty;
        }

        public IActionResult OnGet(int? id)
        {
            if (!id.HasValue || id.Value <= 0)
            {
                return RedirectToPage("/WhatWeDo/Programs");
            }

            Program = programDb.GetProgram(id.Value);
            if (Program is null)
            {
                return RedirectToPage("/WhatWeDo/Programs");
            }

            Gallery = programDb.GetProgramImages(id.Value);
            CategoryInfo = MyProgramCategory.GetByCode(Program.Category);
            RelatedPrograms = programDb.GetProgramsByCategory(Program.Category)
                .Where(programme => programme.NID != Program.NID)
                .Take(3)
                .ToList();

            return Page();
        }

        public static IEnumerable<string> ToLines(string? value)
        {
            if (string.IsNullOrWhiteSpace(value))
            {
                yield break;
            }

            var normalised = value.Replace("\r\n", "\n").Replace('\r', '\n');
            foreach (var rawLine in normalised.Split('\n'))
            {
                var line = rawLine.Trim().TrimStart('-', '•', '*').Trim();
                if (!string.IsNullOrWhiteSpace(line))
                {
                    yield return line;
                }
            }
        }

        public static string LinkifyLine(string line)
        {
            var encoded = System.Net.WebUtility.HtmlEncode(line);
            return System.Text.RegularExpressions.Regex.Replace(
                encoded,
                @"(https?://[^\s]+)",
                "<a href=\"$1\" target=\"_blank\" rel=\"noopener\" class=\"text-secondary underline break-all\">$1</a>");
        }
    }
}
