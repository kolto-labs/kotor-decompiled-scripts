void main() {
	int nParam1 = GetScriptParameter(1);
	object oNPC = GetFirstPC();
	location lPC = Location(Vector(122.1587, 149.1563, 0.1499999), 180.0);
	location lPM1 = Location(Vector(123.0031, 147.2146, 0.1674992), 180.0);
	location lPM2 = Location(Vector(119.9576, 148.2462, 0.15), 180.0);
	switch (nParam1) {
		case 0:
			SetGlobalFadeIn(0.5, 2.0, 0.0, 0.0, 0.0);
			SetPartyLeader(0xFFFFFFFF);
			AssignCommand(oNPC, ClearAllActions());
			location lStart = Location(Vector(121.6715, 104.7309, 1.154778), 175.0);
			AssignCommand(oNPC, ActionJumpToLocation(lStart));
			DelayCommand(0.5, AssignCommand(oNPC, ActionForceMoveToLocation(lPC, TRUE, 30.0)));
			oNPC = GetPartyMemberByIndex(1);
			AssignCommand(oNPC, ClearAllActions());
			AssignCommand(oNPC, ActionJumpToLocation(Location(Vector(123.1044, 102.8524, 1.624398), 180.0)));
			DelayCommand(0.5, AssignCommand(oNPC, ActionForceMoveToLocation(lPM1, TRUE, 30.0)));
			oNPC = GetPartyMemberByIndex(2);
			AssignCommand(oNPC, ClearAllActions());
			location lStart2 = Location(Vector(119.7747, 103.297, 1.513258), 180.0);
			AssignCommand(oNPC, ActionJumpToLocation(lStart2));
			DelayCommand(0.5, AssignCommand(oNPC, ActionForceMoveToLocation(lPM2, TRUE, 30.0)));
			{
				object oSion = GetObjectByTag("DarthSion", 0);
				location lSionStart = Location(Vector(121.55, 98.52, 2.7), 180.0);
				location lSionEnd = Location(Vector(121.55, 106.0, 1.0), 180.0);
				location lAssassinEnd = Location(Vector(119.69, 101.5, 1.4), 180.0);
				SetLightsaberPowered(oSion, TRUE, TRUE, FALSE);
				AssignCommand(oSion, JumpToLocation(lSionStart));
				AssignCommand(oSion, ActionForceMoveToLocation(lSionEnd, FALSE, 30.0));
				location lSpawn1 = Location(Vector(119.888, 94.97846, 3.15), 180.0);
				location lMove1 = Location(Vector(119.6874, 103.9205, 1.357382), 180.0);
				location lSpawn2 = Location(Vector(122.8143, 92.3206, 3.15), 180.0);
				location lMove2 = Location(Vector(123.4202, 100.1289, 2.305266), 178.6);
				object oAssassin1 = CreateObject(OBJECT_TYPE_CREATURE, "te_assassin", lSpawn1, 0);
				DelayCommand(2.5, AssignCommand(oAssassin1, ActionForceMoveToLocation(lAssassinEnd, TRUE, 30.0)));
				object oAssassin2 = CreateObject(OBJECT_TYPE_CREATURE, "sithassassin", lSpawn2, 0);
				DelayCommand(2.5, AssignCommand(oAssassin2, ActionForceMoveToLocation(lMove2, TRUE, 30.0)));
			}
			break;
		case 1:
			AssignCommand(oNPC, ClearAllActions());
			AssignCommand(oNPC, ActionJumpToLocation(lPC));
			oNPC = GetPartyMemberByIndex(1);
			AssignCommand(oNPC, ClearAllActions());
			AssignCommand(oNPC, ActionJumpToLocation(lPM1));
			oNPC = GetPartyMemberByIndex(2);
			AssignCommand(oNPC, ClearAllActions());
			AssignCommand(oNPC, ActionJumpToLocation(lStart2));
			break;
		case 2:
			AssignCommand(oNPC, ClearAllActions());
			location lExit = Location(Vector(121.4881, 159.2669, 0.15), 180.0);
			AssignCommand(oNPC, ActionForceMoveToLocation(lExit, TRUE, 30.0));
			oNPC = GetPartyMemberByIndex(1);
			AssignCommand(oNPC, ClearAllActions());
			location lExit1 = Location(Vector(122.9835, 157.8634, 0.15), 180.0);
			AssignCommand(oNPC, ActionForceMoveToLocation(lExit1, TRUE, 30.0));
			oNPC = GetPartyMemberByIndex(2);
			AssignCommand(oNPC, ClearAllActions());
			location lExit2 = Location(Vector(120.05, 157.9878, 0.15), 0.0);
			AssignCommand(oNPC, ActionForceMoveToLocation(lExit2, TRUE, 30.0));
			break;
		case 3:
			break;
		case 4:
			{
				object oSion = GetObjectByTag("DarthSion", 0);
				object oAssassin = GetObjectByTag("te_assassin", 0);
				location lTarget = Location(Vector(120.5, 105.0, 1.0), 180.0);
				AssignCommand(oSion, ClearAllActions());
				SetLightsaberPowered(oSion, TRUE, TRUE, FALSE);
				AssignCommand(oAssassin, ClearAllActions());
				AssignCommand(oAssassin, ActionForceMoveToLocation(lTarget, TRUE, 30.0));
				DelayCommand(0.2, AssignCommand(oSion, ActionPlayAnimation(10557, 1.0, 0.0)));
				DelayCommand(2.2, AssignCommand(oAssassin, ClearAllActions()));
				DelayCommand(2.2, ApplyEffectToObject(DURATION_TYPE_PERMANENT, EffectDeath(TRUE, FALSE, TRUE), oAssassin, 0.0));
				DelayCommand(2.2, PlaySound("a_sithass_die"));
				DelayCommand(3.0, AssignCommand(oSion, SetFacing(180.0)));
			}
			break;
	}
}
