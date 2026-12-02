-- ============================================================================
-- NDDC Seed 003 - Impactful Programmes
-- Generated from: doc/Programmes for Upgraded Website Review 2.odt
-- Safe to run repeatedly: each row is guarded by its title.
-- Images are intentionally left NULL; upload covers/galleries via the CMS to S3.
-- ============================================================================

SET NOCOUNT ON;
GO

-- education | order 1 | Emergency Procurement of Educational Software, Services and Tablets - 2024
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Emergency Procurement of Educational Software, Services and Tablets - 2024')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Emergency Procurement of Educational Software, Services and Tablets - 2024', 
         N'This intervention was designed to enhance teaching and learning by integrating digital educational tools and interactive learning resources in schools across the Niger Delta region.', 
         N'education', 
         NULL, 
         N'Increase students'' engagement through interactive and technology-driven learning content.
Improve digital literacy and equip students with relevant skills for future career opportunities.
Promote the adoption of digital learning solutions in schools.', 
         N'45,000 educational tablets procured and distributed in schools.', 
         N'Selected pupils and students in primary, junior secondary and senior secondary schools across the nine Niger Delta states.', 
         NULL, 
         1, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- education | order 2 | Advancement for Girls in Engineering, Mathematics and Science (GEMS) Competition - 2025
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Advancement for Girls in Engineering, Mathematics and Science (GEMS) Competition - 2025')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Advancement for Girls in Engineering, Mathematics and Science (GEMS) Competition - 2025', 
         N'The competition was organised to encourage female students to develop an interest in Science, Technology, Engineering and Mathematics (STEM) disciplines and pursue academic and career opportunities in these fields.', 
         N'education', 
         NULL, 
         N'Encourage girls to pursue studies and careers in Engineering, Mathematics and Science.
Promote academic excellence through healthy competition and reward-based incentives.
Strengthen female participation in STEM education.', 
         N'500 beneficiaries reached through the programme.', 
         N'Female students from primary and secondary schools across the Niger Delta region.', 
         NULL, 
         2, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- education | order 3 | Supply and Distribution of Textbooks to Primary and Secondary Schools
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Supply and Distribution of Textbooks to Primary and Secondary Schools')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Supply and Distribution of Textbooks to Primary and Secondary Schools', 
         N'The Commission procured and distributed textbooks to support effective teaching and learning in primary and secondary schools across the Niger Delta region.', 
         N'education', 
         NULL, 
         N'Provide learners and teachers with structured, progressive and curriculum-aligned learning materials.
Promote consistency in the quality of educational delivery.
Encourage independent learning and improve students'' academic performance.', 
         N'1,000 textbook sets procured for distribution.
Textbooks cover key subjects, including Mathematics, English Language, Physics and Chemistry.
Improved access to essential learning resources for students and teachers.', 
         N'Students and teachers in primary and secondary schools across the Niger Delta region.', 
         NULL, 
         3, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- health | order 1 | Free Medical Programme
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Free Medical Programme')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Free Medical Programme', 
         N'The popular and very beneficial NDDC Free Healthcare Programme was relaunched at Ukana Cottage Hospital in Essien Udim Local Government Area of Akwa Ibom State in May 2024. By the end of June, the first phase of the 2024 Medical Mission had gone round the nine states of the Niger Delta region.', 
         N'health', 
         NULL, 
         NULL, 
         NULL, 
         NULL, 
         NULL, 
         1, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- health | order 2 | Free Medical Outreach in Otuasega - April 2025
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Free Medical Outreach in Otuasega - April 2025')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Free Medical Outreach in Otuasega - April 2025', 
         N'The Commission organised a free medical outreach at Otuasega Cottage Hospital, Bayelsa State, to bring essential healthcare services closer to residents and provide medical attention to individuals who might otherwise struggle to access them.', 
         N'health', 
         N'Otuasega, Ogbia LGA, Bayelsa State.', 
         N'Provide free and quality healthcare services to residents.
Promote preventive healthcare and early detection of diseases.
Improve community awareness of health and wellness.
Reduce the burden of preventable illnesses.', 
         N'4,316 patients attended to.
9,004 medical interventions delivered.
Improved access to healthcare and early detection of medical conditions.
Increased health awareness among beneficiaries.', 
         N'Residents of Otuasega and surrounding communities in Ogbia Local Government Area, Bayelsa State.', 
         NULL, 
         2, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- health | order 3 | Donation of Medical Equipment to Health Facilities Across the Niger Delta- April 2025
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Donation of Medical Equipment to Health Facilities Across the Niger Delta- April 2025')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Donation of Medical Equipment to Health Facilities Across the Niger Delta- April 2025', 
         N'As part of its commitment to strengthening healthcare infrastructure, the Commission facilitated the donation of medical equipment to selected health facilities across the nine Niger Delta states to improve their capacity to provide essential medical services.', 
         N'health', 
         NULL, 
         N'Improve the availability of essential medical equipment in health facilities.
Strengthen healthcare delivery and operational capacity.
Support healthcare professionals with appropriate tools for effective service delivery.', 
         N'Improved equipment capacity across beneficiary health facilities.
Enhanced readiness of healthcare institutions to provide medical services.
Strengthened healthcare infrastructure across the region.', 
         N'Selected hospitals and health facilities across Abia, Akwa Ibom, Bayelsa, Cross River, Delta, Edo, Imo, Ondo and Rivers States.', 
         NULL, 
         3, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- health | order 4 | Rehabilitation and Equipping of Cottage Hospital, Otuasega - April 2025
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Rehabilitation and Equipping of Cottage Hospital, Otuasega - April 2025')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Rehabilitation and Equipping of Cottage Hospital, Otuasega - April 2025', 
         N'The Commission rehabilitated and equipped the Cottage Hospital in Otuasega, Bayelsa State, to improve the facility''s infrastructure, strengthen its service delivery capacity, and expand access to quality healthcare within the community.', 
         N'health', 
         N'Otuasega, Ogbia LGA, Bayelsa State.', 
         N'Improve the physical condition and operational capacity of the hospital.
Provide essential medical equipment to support effective healthcare delivery.
Strengthen the availability and quality of healthcare services at the facility.', 
         N'Improved healthcare infrastructure and service delivery capacity.
Enhanced access to essential medical services.
Strengthened community-level healthcare delivery.', 
         N'Residents of Otuasega and surrounding communities in Ogbia Local Government Area, Bayelsa State.', 
         NULL, 
         4, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- health | order 5 | Emergency Equipping of Comprehensive Health Centre, Imiegba - November 2024 - January 2025
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Emergency Equipping of Comprehensive Health Centre, Imiegba - November 2024 - January 2025')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Emergency Equipping of Comprehensive Health Centre, Imiegba - November 2024 - January 2025', 
         N'This intervention focused on emergency equipping of the Comprehensive Health Centre in Imiegba, Edo State, to improve its operational capacity and strengthen healthcare service delivery to residents of the community and neighbouring areas.', 
         N'health', 
         N'Imiegba, Etsako LGA, Edo State.', 
         N'Improve the operational capacity of the health facility.
Establish sustainable systems for effective healthcare delivery.
Strengthen the availability of essential medical services within the community.', 
         N'Improved capacity of the health centre to deliver essential healthcare services.
Enhanced access to quality healthcare for residents.
Strengthened local healthcare infrastructure and service resilience.', 
         N'Residents of Imiegba and surrounding communities in Etsako Local Government Area, Edo State.', 
         NULL, 
         5, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- health | order 6 | Special Medical Referral Programme - January - December 2024
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Special Medical Referral Programme - January - December 2024')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Special Medical Referral Programme - January - December 2024', 
         N'The Special Medical Referral Programme was designed to help patients with documented clinical referrals access necessary diagnostic and treatment services, particularly where such services may be difficult to obtain.', 
         N'health', 
         NULL, 
         N'Support eligible patients with clinical referrals to access diagnostic and treatment services.
Improve adherence to prescribed medical care.', 
         NULL, 
         N'Patients across the Niger Delta region with documented clinical referrals who meet the programme''s eligibility requirements.', 
         N'Niger Delta Region (Batches 5-11).', 
         6, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- social-welfare | order 1 | Provision of Palliative Relief Materials to Victims of Ocean Surge in Sangana Kingdom, Akassa - April 2024
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Provision of Palliative Relief Materials to Victims of Ocean Surge in Sangana Kingdom, Akassa - April 2024')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Provision of Palliative Relief Materials to Victims of Ocean Surge in Sangana Kingdom, Akassa - April 2024', 
         N'The Commission provided palliative relief materials to residents of Sangana Kingdom in Akassa, Bayelsa State, who were affected by the ocean surge. The intervention aimed to provide immediate humanitarian assistance and cushion the disaster''s impact on affected households.', 
         N'social-welfare', 
         N'Brass LGA, Bayelsa State.', 
         N'Provide relief support to residents affected by the ocean surge.
Alleviate the immediate hardship experienced by affected households.
Support vulnerable community members in addressing the effects of the disaster.', 
         N'Provision of palliative relief materials to affected residents.
Support in cushioning the humanitarian and socio-economic effects of the ocean surge.', 
         N'Residents of affected communities within Akassa Kingdom, Brass Local Government Area, Bayelsa State.', 
         NULL, 
         1, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- social-welfare | order 2 | Donation of Assistive Devices to Persons with Disabilities Across the Niger Delta Region - February - August 2025
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Donation of Assistive Devices to Persons with Disabilities Across the Niger Delta Region - February - August 2025')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Donation of Assistive Devices to Persons with Disabilities Across the Niger Delta Region - February - August 2025', 
         N'As part of its commitment to social inclusion and improved quality of life, the Commission facilitated the donation of mobility aids and assistive devices to persons with disabilities across the nine Niger Delta states. The intervention also incorporated mental health support to promote the overall well-being of beneficiaries.', 
         N'social-welfare', 
         NULL, 
         N'Improve mobility, independence and accessibility for persons with disabilities.
Promote social inclusion and equal participation in community activities.
Support the physical and mental well-being of beneficiaries.
Strengthen partnerships with relevant organisations working with persons with disabilities.', 
         N'Distribution of mobility aids and assistive devices.
Increased support for the needs of persons with disabilities.
Improved attention to mental health and psychosocial well-being.
Strengthened partnerships in disability inclusion and support.', 
         N'Persons with disabilities across Abia, Akwa Ibom, Bayelsa, Cross River, Delta, Edo, Imo, Ondo and Rivers States.', 
         NULL, 
         2, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- social-welfare | order 3 | Provision of Palliative Relief Materials to Okuama Community - November 2024
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Provision of Palliative Relief Materials to Okuama Community - November 2024')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Provision of Palliative Relief Materials to Okuama Community - November 2024', 
         N'The Commission provided humanitarian support to Okuama Community in Ughelli South Local Government Area of Delta State through the donation of food items and other essential relief materials. The intervention was undertaken in coordination with community stakeholders to address the immediate welfare needs of residents.', 
         N'social-welfare', 
         N'Okuama Community, Delta State.', 
         N'Provide humanitarian assistance to affected residents.
Address immediate food and essential material needs.
Support community welfare and recovery through stakeholder collaboration.', 
         N'Distribution of food items and other essential relief materials.
Immediate welfare support to members of the Okuama Community.
Strengthened engagement with community stakeholders.', 
         N'Residents of Okuama Community, Ughelli South LGA, Delta State.', 
         NULL, 
         3, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- social-welfare | order 4 | Support to NGOs for the 'Help the Niger Delta, Help the Girl Child' Programme - February - March 2025
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Support to NGOs for the ''Help the Niger Delta, Help the Girl Child'' Programme - February - March 2025')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Support to NGOs for the ''Help the Niger Delta, Help the Girl Child'' Programme - February - March 2025', 
         N'The Commission supported five non-governmental organisations in implementing the Help the Niger Delta, Help the Girl Child programme across the nine Niger Delta states. The initiative focused on advancing girl-child development through education, skills acquisition, empowerment and awareness campaigns.', 
         N'social-welfare', 
         NULL, 
         N'Promote access to educational opportunities for the girl child.
Encourage skills acquisition and economic empowerment.
Build confidence and leadership capacity among young girls.
Promote community awareness and engagement on girl-child development.', 
         N'Support for girl-child education and skills development initiatives.
Increased awareness of issues affecting the girl child.
Promotion of empowerment opportunities and community participation.
Strengthened collaboration with civil society organisations.', 
         N'Girls and young women across Abia, Akwa Ibom, Bayelsa, Cross River, Delta, Edo, Imo, Ondo and Rivers States.', 
         NULL, 
         4, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- social-welfare | order 5 | Donation of School Care Packs to Otuasega Community Secondary School - May 2025
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Donation of School Care Packs to Otuasega Community Secondary School - May 2025')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Donation of School Care Packs to Otuasega Community Secondary School - May 2025', 
         N'As part of activities marking the First Lady''s visit to Otuasega for the flag-off of the 2025 Free Medical Outreach in the Niger Delta, the Commission supported the donation of school care packs to students of Otuasega Community Secondary School in Bayelsa State. The intervention was designed to encourage academic commitment, motivate students and provide educational support to learners.', 
         N'social-welfare', 
         NULL, 
         N'Encourage academic excellence and hard work among students.
Improve access to essential educational materials.
Support parents and guardians by reducing some of the costs associated with students'' educational needs.
Promote motivation and enthusiasm for learning.', 
         N'Distribution of school care packs to students.
Improved access to essential learning materials.
Support for students'' academic motivation and educational development.', 
         N'Students of Otuasega Community Secondary School, Ogbia LGA, Bayelsa State.', 
         NULL, 
         5, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- social-welfare | order 6 | Support to Ednest Egerue Foundation for the Distribution of Palliative Relief Materials to Otuasega and Oruma Communities - July 2025
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Support to Ednest Egerue Foundation for the Distribution of Palliative Relief Materials to Otuasega and Oruma Communities - July 2025')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Support to Ednest Egerue Foundation for the Distribution of Palliative Relief Materials to Otuasega and Oruma Communities - July 2025', 
         N'The Commission supported the Ednest Egerue Foundation in the distribution of palliative relief materials to residents of Otuasega and Oruma communities in Bayelsa State. The intervention formed part of activities associated with the First Lady''s visit to Otuasega and reflected the Commission''s collaborative approach to community welfare and humanitarian support.', 
         N'social-welfare', 
         NULL, 
         N'Provide relief assistance to residents of the beneficiary communities.
Support vulnerable households through the provision of essential relief materials.
Promote partnerships with non-governmental organisations in delivering community-based interventions.
Advance inclusive community welfare initiatives.', 
         N'Distribution of palliative relief materials to residents of Otuasega and Oruma.
Humanitarian support to beneficiary households.
Strengthened collaboration between the Commission and civil society organisations.', 
         N'Residents of Otuasega and Oruma communities in Ogbia Local Government Area, Bayelsa State.', 
         NULL, 
         6, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- social-welfare | order 7 | Flood Relief and Humanitarian Support Programme - 2026
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Flood Relief and Humanitarian Support Programme - 2026')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Flood Relief and Humanitarian Support Programme - 2026', 
         N'The NDDC distributed relief materials to residents of Ogu-Bolo Kingdom in Rivers State to cushion the impact of flooding and support vulnerable households; also to residents of Oruma Community in Ogbia Local Government Area of Bayelsa State, and to residents of Omuma-Uzor community in Ukwa West LGA, Abia State, to support vulnerable households and cushion the effects of rising living costs.', 
         N'social-welfare', 
         NULL, 
         N'Provide relief to flood-affected households.
Address immediate food and household needs.
Support vulnerable communities affected by natural disasters.
Strengthen community resilience and welfare.
Provide relief to vulnerable households.
Improve access to essential necessities.', 
         N'Relief materials distributed to affected residents.
Essential food and household items provided.
Support extended through collaboration with the Derek and Davia Foundation.', 
         N'Residents of Ogu-Bolo Kingdom, Rivers State, Oruma Community in Ogbia Local Government Area of Bayelsa State, and Omuma-Uzor community in Ukwa West LGA, Abia State .', 
         NULL, 
         7, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- social-welfare | order 8 | Humanitarian Relief Support to Nigerian Correctional Service - 2026
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Humanitarian Relief Support to Nigerian Correctional Service - 2026')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Humanitarian Relief Support to Nigerian Correctional Service - 2026', 
         N'The NDDC donated relief materials to the Nigerian Correctional Service, Rivers State Command, to support inmate welfare and cushion the effects of economic hardship across custodial centres.', 
         N'social-welfare', 
         NULL, 
         N'Support vulnerable persons in custodial centres.
Improve inmate welfare and living conditions.
Promote humanitarian support and social inclusion.
Strengthen institutional partnerships across the Niger Delta.', 
         N'Relief materials donated to the Rivers State Command.
Support extended to inmates across custodial centres.
Strengthened collaboration between the NDDC and Nigerian Correctional Service.', 
         NULL, 
         NULL, 
         8, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- youth-sports-culture | order 1 | International Women's Day Celebration - 2025, 2026
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'International Women''s Day Celebration - 2025, 2026')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'International Women''s Day Celebration - 2025, 2026', 
         N'In commemoration of International Women''s Day 2025, the Commission organised empowerment and sensitisation activities aimed at advancing women''s development, promoting skills acquisition and strengthening the participation of women in socio-economic activities across the Niger Delta region.', 
         N'youth-sports-culture', 
         NULL, 
         N'Promote women''s empowerment through skills acquisition and capacity development.
Increase awareness of issues affecting women and their socio-economic advancement.
Encourage greater participation of women in community and economic development.', 
         N'1,800 beneficiaries reached across the nine Niger Delta states.
Increased awareness of women''s empowerment and development opportunities.
Promotion of skills acquisition and capacity building among women.', 
         N'Women across the nine Niger Delta states.', 
         NULL, 
         1, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- youth-sports-culture | order 2 | Niger Delta Games - 2025 and 2026
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Niger Delta Games - 2025 and 2026')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Niger Delta Games - 2025 and 2026', 
         N'The Niger Delta Games is an initiative of the Commission designed to promote sporting excellence, regional unity, youth engagement and talent discovery. The festival provides a competitive platform for young athletes to showcase their abilities, develop their sporting careers and explore opportunities for advancement in national and international sports.', 
         N'youth-sports-culture', 
         NULL, 
         N'Promote sports development and excellence across the Niger Delta.
Discover and nurture emerging sporting talents.
Encourage unity, healthy competition and interaction among young people.
Create opportunities for athletes to advance their sporting careers.', 
         N'Approximately 3,000 athletes participated per year.
17 sporting disciplines featured in the competition.
Increased opportunities for talent discovery and development.
Strengthened sporting relationships and unity among the nine mandate states.', 
         N'Young athletes and sporting talents from the nine Niger Delta states.', 
         N'The sporting fiesta featured 17 Olympic-style sporting disciplines, including athletics, wrestling, weightlifting and football.
Download more pictures: https://drive.google.com/drive/folders/1c4A2xTu18ju3dWYVqYS05JMQV0glr5K7', 
         2, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- youth-sports-culture | order 3 | 2025 International Youth Day Celebration - 2025
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'2025 International Youth Day Celebration - 2025')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'2025 International Youth Day Celebration - 2025', 
         N'The Commission commemorated International Youth Day 2025 with empowerment and skills development initiatives aimed at strengthening the capacity of young people and preparing them for greater economic independence and productive participation in society.', 
         N'youth-sports-culture', 
         NULL, 
         N'Empower young people through skills acquisition and human capital development.
Promote self-reliance and economic independence among youths.
Increase awareness of opportunities for youth development and entrepreneurship.
Encourage youth participation in building a sustainable Niger Delta.', 
         N'1,800 beneficiaries reached across the nine Niger Delta states.
Increased awareness of youth empowerment opportunities.
Enhanced access to human capital development initiatives.
Promotion of self-sufficiency and sustainable livelihoods.', 
         N'Young people across the nine Niger Delta states.', 
         NULL, 
         3, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- youth-sports-culture | order 4 | Training and Establishment Programme for Persons with Disabilities in the Niger Delta region
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Training and Establishment Programme for Persons with Disabilities in the Niger Delta region')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Training and Establishment Programme for Persons with Disabilities in the Niger Delta region', 
         N'The Commission implemented a vocational skills acquisition and establishment programme for persons with disabilities in the Niger Delta region. The intervention was designed to equip beneficiaries with practical entrepreneurial skills and provide the necessary start-up support to establish income-generating ventures.', 
         N'youth-sports-culture', 
         NULL, 
         N'Promote economic inclusion and self-reliance among persons with disabilities.
Provide vocational and entrepreneurial skills training.
Facilitate the establishment of small-scale businesses through start-up support.
Expand opportunities for sustainable livelihoods and economic participation.', 
         N'720 beneficiaries trained across the nine states.
80 participants selected from each state.
Distribution of start-up packs and financial support to beneficiaries.
Skills acquired in shoemaking, bag crafting, soap production and juice processing.', 
         N'Persons with disabilities in the Niger Delta region.', 
         NULL, 
         4, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- youth-sports-culture | order 5 | Niger Delta Arts and Culture Expo - 2024 and 2025
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Niger Delta Arts and Culture Expo - 2024 and 2025')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Niger Delta Arts and Culture Expo - 2024 and 2025', 
         N'The Niger Delta Arts and Culture Expo is an initiative designed to showcase, preserve and promote the rich cultural heritage, artistic expressions and creative talents of the Niger Delta region. The Expo provides a platform for artists and cultural groups, to display their works, celebrate indigenous traditions and explore opportunities within the creative industry.', 
         N'youth-sports-culture', 
         N'Across the Niger Delta region.', 
         N'Promote and preserve the diverse cultural heritage of the Niger Delta region.
Showcase indigenous arts, crafts, fashion, music and dance.
Encourage youth participation in the creative industry.
Promote cultural tourism and creative entrepreneurship.', 
         N'Increased visibility of the region''s cultural heritage.
Promotion of indigenous arts and creative talents.
Greater opportunities for cultural exchange and collaboration.
Increased awareness of the tourism and economic potential of the region''s creative industry.', 
         N'Artists, cultural groups, youths and cultural practitioners across the nine Niger Delta states.', 
         NULL, 
         5, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- agriculture | order 1 | IFAD/FGN/NDDC/LIFE-ND Project - 2024 - Ongoing
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'IFAD/FGN/NDDC/LIFE-ND Project - 2024 - Ongoing')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'IFAD/FGN/NDDC/LIFE-ND Project - 2024 - Ongoing', 
         N'The NDDC, in partnership with the Federal Government and the International Fund for Agricultural Development (IFAD), supports the Livelihood Improvement Family Enterprises in the Niger Delta (LIFE-ND) Project. The initiative promotes agricultural entrepreneurship and livelihood improvement among women and young people through enterprise development, skills acquisition and support for agribusiness activities.', 
         N'agriculture', 
         NULL, 
         N'Improve livelihoods through agricultural entrepreneurship.
Promote sustainable agribusiness enterprises among women and youths.
Strengthen agricultural value chains and rural economic activities.
Create employment and income-generating opportunities.', 
         N'Increased opportunities for agricultural enterprise development.
Improved prospects for sustainable livelihoods and income generation.', 
         N'Women and youths in participating communities across Akwa Ibom, Rivers and Imo States.', 
         NULL, 
         1, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- agriculture | order 2 | Provision of Hand-held Tiller Machines and Training of Farmers in Cross River State
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Provision of Hand-held Tiller Machines and Training of Farmers in Cross River State')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Provision of Hand-held Tiller Machines and Training of Farmers in Cross River State', 
         N'The Commission provided hand-held tiller machines and training support to farmers in Cross River State to improve farming efficiency, expand cultivated farmland and promote agricultural productivity.', 
         N'agriculture', 
         NULL, 
         N'Improve farming operations through access to appropriate agricultural machinery.
Increase agricultural productivity and cultivated farm areas.
Promote employment and income generation through farming.', 
         N'Improved access to agricultural mechanisation.
Increased potential for farm expansion and higher crop yields.
Enhanced opportunities for employment and income generation.', 
         N'Farmers in Cross River State.', 
         NULL, 
         2, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- agriculture | order 3 | Training and Empowerment of Women and Youths in Livestock Farming and Agro-processing in Delta State - 2024
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Training and Empowerment of Women and Youths in Livestock Farming and Agro-processing in Delta State - 2024')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Training and Empowerment of Women and Youths in Livestock Farming and Agro-processing in Delta State - 2024', 
         N'The programme was designed to equip women and young people with practical skills in livestock management and agro-processing, enabling them to establish productive agricultural ventures and participate in the livestock value chain.', 
         N'agriculture', 
         NULL, 
         N'Build practical skills in livestock production and management.
Promote entrepreneurship and self-reliance among women and youths.
Encourage employment and wealth creation through livestock farming.', 
         N'200 women and youths trained.
Improved knowledge of livestock management.
Increased opportunities for meat production, employment and income generation.', 
         N'200 women and youths in Eku  Amukpe, Sapele Local Government Area of  Delta  State.', 
         NULL, 
         3, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- agriculture | order 4 | Capacity Building Programme on Commercial-Scale Rice Production and Processing at Michael Okpara University of Agriculture, Umudike - 2025
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Capacity Building Programme on Commercial-Scale Rice Production and Processing at Michael Okpara University of Agriculture, Umudike - 2025')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Capacity Building Programme on Commercial-Scale Rice Production and Processing at Michael Okpara University of Agriculture, Umudike - 2025', 
         N'The Commission organised a capacity-building programme on commercial-scale rice production and processing at Michael Okpara University of Agriculture, Umudike, Abia State. The initiative was designed to equip unemployed youths and women with the technical and entrepreneurial skills required to participate in commercial rice production and processing.', 
         N'agriculture', 
         NULL, 
         N'Promote commercial-scale rice production in the Niger Delta.
Develop agricultural entrepreneurship among women and youths.
Encourage employment and income generation across the rice value chain.
Contribute to regional food security.', 
         N'Improved capacity for commercial rice production and processing.
Enhanced opportunities for agricultural employment and entrepreneurship.
Increased potential for rice production and income generation.', 
         N'Unemployed youths and women across the Niger Delta region.', 
         NULL, 
         4, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- agriculture | order 5 | NDDC-Supported Cassava Outgrower Pilot Scheme - 2025
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'NDDC-Supported Cassava Outgrower Pilot Scheme - 2025')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'NDDC-Supported Cassava Outgrower Pilot Scheme - 2025', 
         N'The Commission initiated a cassava outgrower pilot scheme in Ebedebiri and other selected communities across the Niger Delta, in collaboration with Ebedebiri Starch Company. The programme seeks to strengthen cassava production and establish a reliable supply of raw materials for industrial processing, while creating economic opportunities for participating farmers.', 
         N'agriculture', 
         NULL, 
         N'Increase cassava production to support local starch processing industries.
Establish sustainable linkages between farmers and agro-processing companies.
Improve farmers'' income and promote employment generation.
Strengthen the agricultural value chain in the region.', 
         N'Increased opportunities for cassava farmers.
Improved potential for local sourcing of industrial raw materials.
Promotion of agricultural employment and income generation.
Strengthened collaboration between farmers and agro-processing enterprises.', 
         N'Cassava farmers in Ebedebiri and other participating communities across the Niger Delta.', 
         NULL, 
         5, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- agriculture | order 6 | Establishment of Aquaculture Training Centre in Umuahia South LGA, Abia State - 2025
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Establishment of Aquaculture Training Centre in Umuahia South LGA, Abia State - 2025')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Establishment of Aquaculture Training Centre in Umuahia South LGA, Abia State - 2025', 
         N'The Commission embarked on the establishment of an Aquaculture Training Centre in Umuahia South Local Government Area of Abia State to promote fish production, processing and agribusiness development. The initiative is designed to equip unemployed youths and women with practical skills for participation in the aquaculture value chain.', 
         N'agriculture', 
         NULL, 
         N'Promote fish production and aquaculture development.
Build technical and entrepreneurial capacity in fish farming and processing.
Create employment and income-generating opportunities.
Encourage private enterprise and investment in fisheries.', 
         N'Development of capacity for fish production and processing.
Increased opportunities for aquaculture entrepreneurship.
Promotion of employment and income generation.
Strengthened potential for local fish production.', 
         N'Unemployed youths and women across the Niger Delta region.', 
         NULL, 
         6, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- agriculture | order 7 | NDDC Rice and Cassava Farmers' Empowerment Programme - 2024
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'NDDC Rice and Cassava Farmers'' Empowerment Programme - 2024')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'NDDC Rice and Cassava Farmers'' Empowerment Programme - 2024', 
         N'The Commission initiated a rice and cassava farmers'' empowerment programme to promote large-scale agricultural production and strengthen the participation of women and youths in farming across the Niger Delta. The intervention focuses on expanding cultivated farmland, improving agricultural productivity and creating employment opportunities through rice and cassava production.', 
         N'agriculture', 
         NULL, 
         N'Promote large-scale rice and cassava cultivation.
Empower women and youths through agricultural participation.
Expand agricultural production and strengthen food security.
Generate employment and improve household income across the region.', 
         N'Programme target of 3,000 hectares for rice cultivation.
Programme target of 1,500 hectares for cassava cultivation.
Increased opportunities for agricultural employment and income generation.
Promotion of food production and agricultural development across the Niger Delta.', 
         N'Rice and cassava farmers, women and youths across the nine Niger Delta states, with implementation activities identified in Akwa Ibom, Rivers and Edo States.', 
         NULL, 
         7, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- commercial-industrial | order 1 | Compressed Natural Gas (CNG) Autogas Conversion Training Programme - 2025
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Compressed Natural Gas (CNG) Autogas Conversion Training Programme - 2025')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Compressed Natural Gas (CNG) Autogas Conversion Training Programme - 2025', 
         N'The NDDC, in partnership with the Presidential Compressed Natural Gas Initiative (PCNGI), sponsored a six-week technical training programme for 500 youths across the nine Niger Delta states. The programme equipped participants with practical skills in CNG vehicle conversion, system maintenance and safety standards to prepare them for emerging opportunities in the clean energy and automotive sectors.', 
         N'commercial-industrial', 
         N'Dakkada Skills Acquisition Centre, Uyo, Akwa Ibom State.', 
         N'Develop technical expertise in CNG vehicle conversion and maintenance.
Promote youth employment and entrepreneurship.
Support the adoption of cleaner energy solutions.
Position the Niger Delta as a hub for CNG conversion services.', 
         N'500 youths trained and graduated.
Improved technical capacity in CNG conversion and maintenance.
Enhanced opportunities for employment, entrepreneurship and technology transfer.', 
         N'500 youths from the nine Niger Delta states.', 
         N'CNG vehicle conversion, retrofitting, system maintenance and safety standards.
Graduation Ceremony pictures: https://drive.google.com/drive/folders/1-IVEOYJbBNzCChKUDFEFMDQ94WIHwmUT', 
         1, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- commercial-industrial | order 2 | Welding and Fabrication Training Programme - 2023
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Welding and Fabrication Training Programme - 2023')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Welding and Fabrication Training Programme - 2023', 
         N'The Commission implemented a specialised technical training programme in welding and fabrication across four designated training centres in the Niger Delta region. The initiative was designed to develop a pool of skilled and certified professionals equipped with relevant technical competencies to participate in the oil and gas, manufacturing, construction and other industrial sectors.', 
         N'commercial-industrial', 
         NULL, 
         N'Develop a pool of qualified professionals in welding and fabrication.
Strengthen technical and vocational skills among youths in the Niger Delta.
Promote local participation in industrial and oil and gas operations.
Equip participants with competencies aligned with opportunities under the Nigerian Oil and Gas Industry Content Development (Local Content) Act.', 
         N'Increased number of trained professionals in welding and fabrication.
Improved technical capacity in specialised industrial skills.
Enhanced employment and career opportunities within the industrial sector.', 
         N'Youths and other prospective technical professionals across the Niger Delta region.', 
         N'The programme covered:
Welding and fabrication | Fitting and machining | Instrumentation and control | Quality control | Occupational health and safety.
NigerWeld Training Centre | Mudiame Welding Institute | Izzisc Obus Institute of Marine Studies and Technology | Nigerian Institute of Welding Training Centre.', 
         2, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- commercial-industrial | order 3 | Women Entrepreneurs Business Development and Financial Literacy Training Programme - 2025
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Women Entrepreneurs Business Development and Financial Literacy Training Programme - 2025')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Women Entrepreneurs Business Development and Financial Literacy Training Programme - 2025', 
         N'The Niger Delta Development Commission (NDDC), in collaboration with the Society of Women Accountants of Nigeria (SWAN), Port Harcourt Chapter, organised a business development training programme for 180 women entrepreneurs across the Niger Delta. The programme was designed to strengthen women-led businesses through improved financial literacy, bookkeeping and business management skills.', 
         N'commercial-industrial', 
         NULL, 
         N'Strengthen the capacity of women-owned and women-led businesses.
Improve financial literacy, bookkeeping and financial management skills.
Promote effective business record-keeping and compliance awareness.
Enhance the sustainability, profitability and growth of micro, small and medium enterprises (MSMEs).
Promote women''s economic independence and entrepreneurship.', 
         N'180 women entrepreneurs commenced the training programme.
Participants received practical instruction in bookkeeping and financial record management.
Training covered tax awareness and the use of accounting tools, including Microsoft Excel and QuickBooks.
Improved knowledge and capacity for managing and sustaining small businesses.', 
         N'180 women entrepreneurs from across the nine Niger Delta states.', 
         NULL, 
         3, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- commercial-industrial | order 4 | Technical Skills Training Programme - 2025
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Technical Skills Training Programme - 2025')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Technical Skills Training Programme - 2025', 
         N'The NDDC trained 300 youths from the Niger Delta in technical skills to improve employability and address manpower needs in the oil and gas and manufacturing industries.', 
         N'commercial-industrial', 
         NULL, 
         N'Develop technical and vocational skills.
Promote youth employment and entrepreneurship.
Address skilled labour gaps in the oil and gas industry.
Reduce poverty and youth restiveness.', 
         N'300 youths successfully trained and graduated.
Improved capacity in specialised technical trades.
Enhanced employment and self-reliance opportunities.
Strengthened local manpower for industrial development.', 
         N'300 youths drawn from the nine Niger Delta states.', 
         N'Pipe fitting, scaffolding, forklift operations and sandblasting.', 
         4, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- commercial-industrial | order 5 | Skills Acquisition and Capacity Enhancement Programme - 2026
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Skills Acquisition and Capacity Enhancement Programme - 2026')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Skills Acquisition and Capacity Enhancement Programme - 2026', 
         N'The NDDC implemented an empowerment programme in Cross River State, training 500 youths in financial prudence and business management, while distributing 150 minibuses and 200 tricycles to beneficiaries to promote entrepreneurship and economic self-reliance.', 
         N'commercial-industrial', 
         NULL, 
         N'Promote youth entrepreneurship and self-reliance.
Build financial management and business skills.
Reduce unemployment and poverty.
Support local economic activities.', 
         N'500 youths trained in financial prudence and business management.
Take-off grants provided to trained beneficiaries.
150 minibuses distributed.
200 tricycles distributed.
Increased opportunities for income generation and small business development.', 
         N'500 youths trained, alongside beneficiaries of the 150 minibuses and 200 tricycles distributed in Cross River State.', 
         N'Financial prudence, business management and enterprise development.', 
         5, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- commercial-industrial | order 6 | Advanced Fashion and Garment Design Training Programme - 2026
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Advanced Fashion and Garment Design Training Programme - 2026')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Advanced Fashion and Garment Design Training Programme - 2026', 
         N'The NDDC provided advanced fashion and garment design training for 30 selected youths in Port Harcourt, building on its 2025 training programme for 100 participants to promote entrepreneurship and employment.', 
         N'commercial-industrial', 
         NULL, 
         N'Advance technical skills in fashion and garment production.
Promote youth entrepreneurship and self-reliance.
Develop competitive fashion brands.
Create employment and business opportunities.', 
         N'30 youths completed advanced training.
Improved capacity in garment production and entrepreneurship.
Enhanced opportunities for business ownership and job creation.
Strengthened prospects for growth in the Niger Delta fashion industry.', 
         N'30 youths selected from the 100 participants in the NDDC''s 2025 fashion design training programme.', 
         N'Advanced garment production, fashion design and entrepreneurial development.', 
         6, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

-- commercial-industrial | order 7 | Women's Digital and ICT Skills Empowerment Programme - 2026
IF NOT EXISTS (SELECT 1 FROM dbo.Programs WHERE Subject = N'Women''s Digital and ICT Skills Empowerment Programme - 2026')
BEGIN
    INSERT INTO dbo.Programs
        (Subject, Summary, Category, Location, Objectives, KeyOutcomes, Beneficiaries, AdditionalInfo,
         DisplayOrder, Enabled, PublishDate, DateCreated, CreatedBy)
    VALUES
        (N'Women''s Digital and ICT Skills Empowerment Programme - 2026', 
         N'The NDDC trained 100 women in Akwa Ibom State in ICT and digital marketing to strengthen their businesses, improve online visibility and access wider markets.', 
         N'commercial-industrial', 
         NULL, 
         N'Equip women with practical digital and ICT skills.
Promote women''s entrepreneurship and business growth.
Improve access to online markets and customers.
Encourage digital inclusion and economic empowerment.', 
         N'100 women successfully trained.
Android phones provided as starter packs.
Participants equipped with digital business and marketing skills.
Business domains created to support online presence.', 
         N'100 women from different sectors and professions across Akwa Ibom State.', 
         N'Digital marketing, online business management, email applications, branding, business networking and digital tools.
Download more pictures: https://photos.google.com/share/AF1QipNXWilpG0W1-oiaK8ZgjstAO5D5B7DBCQFQ2e0c95ZYzJ7ase8hVwP757mq36nCgw?key=eThTT1E2VVZWR1BobU5RSHFNckoydF9XdVhXVVF3', 
         7, 1, GETDATE(), GETDATE(), N'Seed');
END
GO

PRINT 'NDDC Seed 003 (Programmes) completed.';
GO