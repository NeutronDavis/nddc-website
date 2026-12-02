using System;

namespace NddcWebsiteLibrary.Model.Programs
{
    public class MyProgramImageModel
    {
        public int Id { get; set; }
        public int ProgramId { get; set; }
        public string ImageUrl { get; set; } = string.Empty;
        public string Caption { get; set; } = string.Empty;
        public int SortOrder { get; set; }
        public DateTime DateAdded { get; set; }
    }
}
