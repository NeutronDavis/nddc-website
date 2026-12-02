using System.Collections.Generic;
using System.Linq;
using NddcWebsiteLibrary.Databases;
using NddcWebsiteLibrary.Model.Programs;

namespace NddcWebsiteLibrary.Data.Programs
{
    public class SqlProgramData : IProgramData
    {
        private const string connectionStringName = "SqlDb";
        private readonly ISqlDataAccess db;

        public SqlProgramData(ISqlDataAccess db)
        {
            this.db = db;
        }

        public List<MyProgramModel> AllPrograms()
        {
            const string sql = @"
Select NID, Subject, Summary, Category, ImageUrl, Location, DisplayOrder, PublishDate, DateCreated
From Programs
Where Category Is Not Null And IsNull(Enabled, 1) = 1
Order By DisplayOrder, NID";

            return db.LoadData<MyProgramModel, dynamic>(sql, new { }, connectionStringName, false).ToList();
        }

        public List<MyProgramModel> GetProgramsByCategory(string category)
        {
            const string sql = @"
Select NID, Subject, Summary, Category, ImageUrl, Location, DisplayOrder, PublishDate, DateCreated
From Programs
Where Category = @Category And IsNull(Enabled, 1) = 1
Order By DisplayOrder, NID";

            return db.LoadData<MyProgramModel, dynamic>(sql, new { Category = category }, connectionStringName, false).ToList();
        }

        public MyProgramModel? GetProgram(int id)
        {
            const string sql = @"
Select NID, Subject, Summary, Category, ImageUrl, Location, Objectives, KeyOutcomes,
       Beneficiaries, AdditionalInfo, DisplayOrder, PublishDate, DateCreated
From Programs
Where NID = @NID And Category Is Not Null And IsNull(Enabled, 1) = 1";

            return db.LoadData<MyProgramModel, dynamic>(sql, new { NID = id }, connectionStringName, false).FirstOrDefault();
        }

        public List<MyProgramImageModel> GetProgramImages(int programId)
        {
            const string sql = @"
Select Id, ProgramId, ImageUrl, Caption, SortOrder, DateAdded
From ProgramImages
Where ProgramId = @ProgramId
Order By SortOrder, Id";

            return db.LoadData<MyProgramImageModel, dynamic>(sql, new { ProgramId = programId }, connectionStringName, false).ToList();
        }
    }
}
