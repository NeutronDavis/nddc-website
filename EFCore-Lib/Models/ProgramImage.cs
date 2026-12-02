using System;

namespace EFCore_Lib.Models
{
    public partial class ProgramImage
    {
        public int Id { get; set; }
        public int ProgramId { get; set; }
        public string ImageUrl { get; set; } = null!;
        public string? Caption { get; set; }
        public int? SortOrder { get; set; }
        public string? AddedBy { get; set; }
        public DateTime? DateAdded { get; set; }
    }
}
