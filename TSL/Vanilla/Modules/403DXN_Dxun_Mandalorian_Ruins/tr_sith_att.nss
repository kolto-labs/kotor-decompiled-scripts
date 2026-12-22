void main()
{
	object oEntering = GetEnteringObject();
	if (!GetIsPartyLeader(oEntering))
		return;
	if (GetLocalBoolean(OBJECT_SELF, 40))
		return;
	if (GetGlobalNumber("403DXN_Sith_Attack") == 0)
		return;
	SetLocalBoolean(OBJECT_SELF, 40, TRUE);
	location lSpawn;
	vector vSpawn;
	float fUnusedX;
	float fUnusedY;
	float fFacing;
	object oWaypoint;
	int nSith;
	if (GetTag(OBJECT_SELF) == "tr_sith_att_1")
	{
		if (GetGlobalNumber("403DXN_Sith_Attack") != 1)
			return;
		AssignCommand(GetObjectByTag("g_mandalore"), ActionStartConversation(GetFirstPC(), "sith_att"));
		CreateObject(OBJECT_TYPE_CREATURE, "sith_ass_403", GetLocation(GetObjectByTag("WP_SITH_SPAWN_TRIG1")));
		CreateObject(OBJECT_TYPE_CREATURE, "sith_ass_403", GetLocation(GetObjectByTag("WP_SITH_SPAWN_TRIG2")));
		CreateObject(OBJECT_TYPE_CREATURE, "sith_ass_403", GetLocation(GetObjectByTag("WP_SITH_SPAWN_TRIG3")));
	}
	if (GetTag(OBJECT_SELF) == "tr_sith_att_2")
	{
		AurPostString("Spawn in Wave", 5, 5, 5.0);
		oWaypoint = GetObjectByTag("sp_sith_ass_4038");
		fFacing = GetFacing(oWaypoint);
		CreateObject(OBJECT_TYPE_CREATURE, "sith_ass_403", GetLocation(oWaypoint));
		for (nSith = 1; nSith <= 5; nSith++)
		{
			vSpawn = GetPositionFromLocation(GetLocation(oWaypoint)) + Vector(0.0, 2.6 * IntToFloat(nSith), 0.0);
			ActionWait(0.2);
			CreateObject(OBJECT_TYPE_CREATURE, "sith_ass_403", Location(vSpawn, fFacing));
		}
		DelayCommand(3.0, SetLocalBoolean(GetObjectByTag("To_402"), 52, TRUE));
		SetLocalNumber(GetArea(GetFirstPC()), 25, 4);
	}
}
