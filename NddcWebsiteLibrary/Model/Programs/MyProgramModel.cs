using System;
using System.Collections.Generic;

namespace NddcWebsiteLibrary.Model.Programs
{
    public class MyProgramModel
    {
        public int NID { get; set; }
        public string Subject { get; set; } = string.Empty;
        public string Summary { get; set; } = string.Empty;
        public string Category { get; set; } = string.Empty;
        public string ImageUrl { get; set; } = string.Empty;
        public string Location { get; set; } = string.Empty;
        public string Objectives { get; set; } = string.Empty;
        public string KeyOutcomes { get; set; } = string.Empty;
        public string Beneficiaries { get; set; } = string.Empty;
        public string AdditionalInfo { get; set; } = string.Empty;
        public int DisplayOrder { get; set; }
        public DateTime PublishDate { get; set; }
        public DateTime DateCreated { get; set; }
        public List<MyProgramImageModel> Images { get; set; } = new List<MyProgramImageModel>();
    }
}
