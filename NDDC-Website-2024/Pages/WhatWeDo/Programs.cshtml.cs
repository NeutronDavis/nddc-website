using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;
using NddcWebsiteLibrary.Data.Programs;
using NddcWebsiteLibrary.Model.Programs;

namespace NDDC_Website_2024.Pages.WhatWeDo
{
    public class ProgramsModel : PageModel
    {
        private readonly IProgramData programDb;
        public readonly string _containerUrl;

        [BindProperty(SupportsGet = true)]
        public string? Category { get; set; }

        public List<MyProgramModel> Programs { get; set; } = new List<MyProgramModel>();
        public IReadOnlyList<MyProgramCategory> Categories => MyProgramCategory.All;
        public MyProgramCategory? SelectedCategory { get; set; }

        public ProgramsModel(IProgramData programDb, IConfiguration config)
        {
            this.programDb = programDb;
            _containerUrl = config.GetConnectionString("AWSContainerUrl") ?? string.Empty;
        }

        public void OnGet()
        {
            SelectedCategory = MyProgramCategory.GetByCode(Category);
            Programs = SelectedCategory is null
                ? programDb.AllPrograms()
                : programDb.GetProgramsByCategory(SelectedCategory.Code);

            Programs = Programs
                .OrderBy(programme => MyProgramCategory.GetByCode(programme.Category)?.Order ?? int.MaxValue)
                .ThenBy(programme => programme.DisplayOrder)
                .ThenBy(programme => programme.NID)
                .ToList();
        }
    }
}
