SELECT 
	COALESCE(MSS_SCHOOL.SKL_SCHOOL_NAME, '') as Staff_School_Name,
	COALESCE(MSS_SCHOOL.SKL_SCHOOL_ID, '') as Staff_School_Number,
	MSS_PERSON.PSN_NAME_FIRST as Staff_First_Name,
	COALESCE(MSS_PERSON.PSN_NAME_MIDDLE, '') as Staff_Middle_Name,
	MSS_PERSON.PSN_NAME_LAST as Staff_Last_Name,
	MSS_STAFF.STF_OID as Staff_Number,
	'' as Staff_Address,
	'' as Staff_City,
	'' as Staff_Province,
	'' as Staff_Postal_Code,
	'' as Staff_Phone,
	'' as 'Reserved-1',
	COALESCE(MSS_STAFF.STF_HOMEROOM,'') as 'Staff_Classroom/Homeroom',
	'' as Staff_Grade,
	'' as 'Staff_Parent/Guardian1_First_Name',
	'' as 'Staff_Parent/Guardian1_Last_Name',
	'' as 'Staff_Parent/Guardian2_First_Name',
	'' as 'Staff_Parent/Guardian2_Last_Name',
	COALESCE(FORMAT(MSS_PERSON.PSN_DOB,'MM/dd/yyyy'),'') as Staff_DOB,
	'' as 'Reserved-2',
	COALESCE(MSS_PERSON.PSN_EMAIL_01,'') as Staff_Email,
	'' as 'Reserved-3',
	'' as 'Reserved-4'
FROM
	MSS_STAFF
	LEFT OUTER JOIN MSS_PERSON ON MSS_STAFF.STF_PSN_OID=MSS_PERSON.PSN_OID
	LEFT OUTER JOIN MSS_SCHOOL ON MSS_STAFF.STF_SKL_OID=MSS_SCHOOL.SKL_OID
WHERE
	MSS_STAFF.STF_STATUS IN ('Active')
ORDER BY
	MSS_SCHOOL.SKL_SCHOOL_NAME ASC,
	MSS_PERSON.PSN_NAME_LAST ASC,
	MSS_PERSON.PSN_NAME_FIRST ASC