using System.Collections.Generic;
using NddcWebsiteLibrary.Model.Programs;

namespace NddcWebsiteLibrary.Data.Programs
{
    public interface IProgramData
    {
        List<MyProgramModel> AllPrograms();
        List<MyProgramModel> GetProgramsByCategory(string category);
        MyProgramModel? GetProgram(int id);
        List<MyProgramImageModel> GetProgramImages(int programId);
    }
}
