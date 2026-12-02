using System.Collections.Generic;

namespace NddcWebsiteLibrary.Model.Programs
{
    public class MyProgramCategory
    {
        public string Code { get; set; } = string.Empty;
        public string Name { get; set; } = string.Empty;
        public string Intro { get; set; } = string.Empty;
        public int Order { get; set; }

        public static IReadOnlyList<MyProgramCategory> All { get; } = new List<MyProgramCategory>
        {
            new MyProgramCategory
            {
                Code = "education",
                Name = "Education Programmes",
                Order = 1,
                Intro = "The Niger Delta Development Commission (NDDC), through its Education Unit, implements targeted educational interventions to improve access to quality education, promote digital literacy, strengthen learning outcomes, and encourage academic excellence among students across the Niger Delta region."
            },
            new MyProgramCategory
            {
                Code = "health",
                Name = "Health Programmes",
                Order = 2,
                Intro = "The Niger Delta Development Commission (NDDC), through its Health Unit, implements healthcare interventions to improve access to quality, affordable healthcare; strengthen medical facilities; support patients with specialised medical needs; and promote healthier communities across the Niger Delta region."
            },
            new MyProgramCategory
            {
                Code = "social-welfare",
                Name = "Social Welfare, Inclusion & Community Support",
                Order = 3,
                Intro = "The Niger Delta Development Commission (NDDC), through its Social Services Unit, implements programmes and interventions to improve the welfare of vulnerable populations, promote social inclusion, support educational development, and provide humanitarian assistance to communities across the Niger Delta region."
            },
            new MyProgramCategory
            {
                Code = "youth-sports-culture",
                Name = "Youth Development, Sports, Culture & Women Affairs",
                Order = 4,
                Intro = "The Niger Delta Development Commission (NDDC), through its Directorate of Youth, Sports, Culture and Women Affairs, implements programmes designed to promote youth development, empower women, encourage sporting excellence, strengthen the economic independence of persons with disabilities and preserve the rich cultural heritage of the Niger Delta region."
            },
            new MyProgramCategory
            {
                Code = "agriculture",
                Name = "Agricultural Development, Fisheries & Livelihood",
                Order = 5,
                Intro = "The Niger Delta Development Commission (NDDC), through its Agriculture and Fisheries Directorate, implements programmes aimed at strengthening agricultural productivity, promoting agribusiness, improving food security and creating sustainable employment opportunities across the Niger Delta region."
            },
            new MyProgramCategory
            {
                Code = "commercial-industrial",
                Name = "Commercial & Industrial Development",
                Order = 6,
                Intro = "The Niger Delta Development Commission (NDDC), through its Commercial and Industrial Development Directorate, implements initiatives aimed at strengthening technical capacity, promoting industrial skills development and preparing residents of the Niger Delta to take advantage of employment and business opportunities within the oil and gas and allied industries."
            }
        };

        public static MyProgramCategory? GetByCode(string? code)
        {
            foreach (var category in All)
            {
                if (category.Code == code)
                {
                    return category;
                }
            }

            return null;
        }

        public static string GetName(string? code)
        {
            return GetByCode(code)?.Name ?? code ?? string.Empty;
        }
    }
}
