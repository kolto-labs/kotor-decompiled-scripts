// Prototypes
void sub3();
void sub2();
void sub1();

void sub3() {
	int int1 = 1;
	while (int1 < 4) {
		{
			string string1 = ("WP_militia1_0" + IntToString(int1));
			object object1 = GetObjectByTag(string1, 0);
			object oG_militia006 = CreateObject(1, "g_militia006", GetLocation(object1), 0);
			if (!GetIsObjectValid(oG_militia006)) {
				AurPostString("Invalid Melee Militia", 13, 15, 10.0);
			}
		}
		(int1++);
	}
}

void sub2() {
	int int1 = 1;
	while (int1 < 4) {
		{
			string string1 = ("WP_militia2_0" + IntToString(int1));
			object object1 = GetObjectByTag(string1, 0);
			object oG_militia007 = CreateObject(1, "g_militia007", GetLocation(object1), 0);
			if (!GetIsObjectValid(oG_militia007)) {
				AurPostString("Invalid Gun Militia", 13, 16, 10.0);
			}
		}
		(int1++);
	}
}

void sub1() {
	string string1 = "WP_zherron";
	object object1 = GetObjectByTag(string1, 0);
	object oG_militia004 = CreateObject(1, "g_militia004", GetLocation(object1), 0);
	if (!GetIsObjectValid(oG_militia004)) {
		AurPostString("Invalid Zherron", 13, 17, 10.0);
	}
}

void main() {
	int nParam1 = GetScriptParameter(1);
	switch (nParam1) {
		case 1:
			SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
			SetFadeUntilScript();
			ExecuteScript("a_clear_turrets", GetFirstPC(), 0xFFFFFFFF);
			sub1();
			sub2();
			sub3();
			SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
			break;
		case 2:
			break;
		case 3:
			{
				object oWP_merc2_01 = GetObjectByTag("WP_merc2_01", 0);
				object oWP_merc2_02 = GetObjectByTag("WP_merc2_02", 0);
				object oWP_merc2_03 = GetObjectByTag("WP_merc2_03", 0);
				object oWP_merc2_04 = GetObjectByTag("WP_merc2_04", 0);
				object oWP_merc2_05 = GetObjectByTag("WP_merc2_05", 0);
				object oWP_merc2_06 = GetObjectByTag("WP_merc2_06", 0);
				object oWP_merc2_07 = GetObjectByTag("WP_merc2_07", 0);
				CreateObject(1, "g_merc_az003", GetLocation(oWP_merc2_01), 0);
				CreateObject(1, "g_merc_az004", GetLocation(oWP_merc2_02), 0);
				CreateObject(1, "g_merc_az005", GetLocation(oWP_merc2_03), 0);
				CreateObject(1, "g_merc_az006", GetLocation(oWP_merc2_04), 0);
				CreateObject(1, "mercgun001", GetLocation(oWP_merc2_05), 0);
				CreateObject(1, "mercgun002", GetLocation(oWP_merc2_06), 0);
				CreateObject(1, "mercgun003", GetLocation(oWP_merc2_07), 0);
				object oG_merc_melee1 = GetObjectByTag("g_merc_melee1", 0);
				object oG_merc_melee2 = GetObjectByTag("g_merc_melee2", 0);
				object oG_merc_melee3 = GetObjectByTag("g_merc_melee3", 0);
				object oG_merc_melee4 = GetObjectByTag("g_merc_melee4", 0);
				object oG_merc_gun1 = GetObjectByTag("g_merc_gun1", 0);
				object oG_merc_gun2 = GetObjectByTag("g_merc_gun2", 0);
				object oG_merc_gun3 = GetObjectByTag("g_merc_gun3", 0);
				object oWP_merc3_01 = GetObjectByTag("WP_merc3_01", 0);
				object oWP_merc3_02 = GetObjectByTag("WP_merc3_02", 0);
				object oWP_merc3_03 = GetObjectByTag("WP_merc3_03", 0);
				object oWP_merc3_04 = GetObjectByTag("WP_merc3_04", 0);
				object oWP_merc3_05 = GetObjectByTag("WP_merc3_05", 0);
				object oWP_merc3_06 = GetObjectByTag("WP_merc3_06", 0);
				object oWP_merc3_07 = GetObjectByTag("WP_merc3_07", 0);
				ChangeToStandardFaction(oG_merc_melee1, 12);
				AssignCommand(oG_merc_melee1, ClearAllActions());
				AssignCommand(oG_merc_melee1, ActionMoveToLocation(GetLocation(oWP_merc3_01), 1));
				ChangeToStandardFaction(oG_merc_melee2, 12);
				AssignCommand(oG_merc_melee2, ClearAllActions());
				AssignCommand(oG_merc_melee2, ActionMoveToLocation(GetLocation(oWP_merc3_02), 1));
				ChangeToStandardFaction(oG_merc_melee3, 12);
				AssignCommand(oG_merc_melee3, ClearAllActions());
				AssignCommand(oG_merc_melee3, ActionMoveToLocation(GetLocation(oWP_merc3_03), 1));
				ChangeToStandardFaction(oG_merc_melee4, 12);
				AssignCommand(oG_merc_melee4, ClearAllActions());
				AssignCommand(oG_merc_melee4, ActionMoveToLocation(GetLocation(oWP_merc3_04), 1));
				ChangeToStandardFaction(oG_merc_gun1, 12);
				AssignCommand(oG_merc_gun1, ClearAllActions());
				AssignCommand(oG_merc_gun1, ActionMoveToLocation(GetLocation(oWP_merc3_05), 1));
				ChangeToStandardFaction(oG_merc_gun2, 12);
				AssignCommand(oG_merc_gun2, ClearAllActions());
				AssignCommand(oG_merc_gun2, ActionMoveToLocation(GetLocation(oWP_merc3_06), 1));
				ChangeToStandardFaction(oG_merc_gun3, 12);
				AssignCommand(oG_merc_gun3, ClearAllActions());
				AssignCommand(oG_merc_gun3, ActionMoveToLocation(GetLocation(oWP_merc3_07), 1));
				DelayCommand(10.0, SetDialogPlaceableCamera(6));
				DelayCommand(15.0, SetDialogPlaceableCamera(9));
			}
			break;
		case 4:
			{
				object oTarget = GetObjectByTag("WP_merc2_01", 0);
				object oTarget2 = GetObjectByTag("WP_merc2_02", 0);
				object oTarget3 = GetObjectByTag("WP_merc2_03", 0);
				object oTarget4 = GetObjectByTag("WP_merc2_04", 0);
				object oTarget5 = GetObjectByTag("WP_merc2_05", 0);
				object oTarget6 = GetObjectByTag("WP_merc2_06", 0);
				object oTarget7 = GetObjectByTag("WP_merc2_07", 0);
				CreateObject(1, "g_merc_az007", GetLocation(oTarget), 0);
				CreateObject(1, "g_merc_az008", GetLocation(oTarget2), 0);
				CreateObject(1, "g_merc_az009", GetLocation(oTarget3), 0);
				CreateObject(1, "mercgun004", GetLocation(oTarget5), 0);
				CreateObject(1, "mercgun005", GetLocation(oTarget6), 0);
				CreateObject(1, "mercgun006", GetLocation(oTarget7), 0);
				object oG_merc_melee5 = GetObjectByTag("g_merc_melee5", 0);
				object oG_merc_melee6 = GetObjectByTag("g_merc_melee6", 0);
				object oG_merc_melee7 = GetObjectByTag("g_merc_melee7", 0);
				object oG_merc_gun4 = GetObjectByTag("g_merc_gun4", 0);
				object oG_merc_gun5 = GetObjectByTag("g_merc_gun5", 0);
				object oG_merc_gun6 = GetObjectByTag("g_merc_gun6", 0);
				object oTarget8 = GetObjectByTag("WP_merc3_01", 0);
				object oTarget9 = GetObjectByTag("WP_merc3_02", 0);
				object oTarget10 = GetObjectByTag("WP_merc3_03", 0);
				object oTarget11 = GetObjectByTag("WP_merc3_04", 0);
				object oTarget12 = GetObjectByTag("WP_merc3_05", 0);
				object oTarget13 = GetObjectByTag("WP_merc3_06", 0);
				object oTarget14 = GetObjectByTag("WP_merc3_07", 0);
				ChangeToStandardFaction(oG_merc_melee5, 12);
				AssignCommand(oG_merc_melee5, ClearAllActions());
				AssignCommand(oG_merc_melee5, ActionMoveToLocation(GetLocation(oTarget8), 1));
				ChangeToStandardFaction(oG_merc_melee6, 12);
				AssignCommand(oG_merc_melee6, ClearAllActions());
				AssignCommand(oG_merc_melee6, ActionMoveToLocation(GetLocation(oTarget9), 1));
				ChangeToStandardFaction(oG_merc_melee7, 12);
				AssignCommand(oG_merc_melee7, ClearAllActions());
				AssignCommand(oG_merc_melee7, ActionMoveToLocation(GetLocation(oTarget10), 1));
				ChangeToStandardFaction(oG_merc_gun4, 12);
				AssignCommand(oG_merc_gun4, ClearAllActions());
				AssignCommand(oG_merc_gun4, ActionMoveToLocation(GetLocation(oTarget12), 1));
				ChangeToStandardFaction(oG_merc_gun5, 12);
				AssignCommand(oG_merc_gun5, ClearAllActions());
				AssignCommand(oG_merc_gun5, ActionMoveToLocation(GetLocation(oTarget13), 1));
				ChangeToStandardFaction(oG_merc_gun6, 12);
				AssignCommand(oG_merc_gun6, ClearAllActions());
				AssignCommand(oG_merc_gun6, ActionMoveToLocation(GetLocation(oTarget14), 1));
			}
			break;
		case 5:
			{
				object oTarget15 = GetObjectByTag("WP_merc2_01", 0);
				object oTarget16 = GetObjectByTag("WP_merc2_02", 0);
				object oTarget17 = GetObjectByTag("WP_merc2_03", 0);
				object oTarget18 = GetObjectByTag("WP_merc2_04", 0);
				object oTarget19 = GetObjectByTag("WP_merc2_05", 0);
				object oTarget20 = GetObjectByTag("WP_merc2_06", 0);
				object oTarget21 = GetObjectByTag("WP_merc2_07", 0);
				CreateObject(1, "g_merc_az003", GetLocation(oTarget15), 0);
				CreateObject(1, "g_merc_az004", GetLocation(oTarget16), 0);
				CreateObject(1, "g_merc_az005", GetLocation(oTarget17), 0);
				CreateObject(1, "g_merc_az006", GetLocation(oTarget18), 0);
				CreateObject(1, "mercgun001", GetLocation(oTarget19), 0);
				CreateObject(1, "mercgun002", GetLocation(oTarget20), 0);
				CreateObject(1, "mercgun003", GetLocation(oTarget21), 0);
				object oTarget22 = GetObjectByTag("g_merc_melee1", 0);
				object oTarget23 = GetObjectByTag("g_merc_melee2", 0);
				object oTarget24 = GetObjectByTag("g_merc_melee3", 0);
				object oTarget25 = GetObjectByTag("g_merc_melee4", 0);
				object oTarget26 = GetObjectByTag("g_merc_gun1", 0);
				object oTarget27 = GetObjectByTag("g_merc_gun2", 0);
				object oTarget28 = GetObjectByTag("g_merc_gun3", 0);
				object oTarget29 = GetObjectByTag("WP_merc3_01", 0);
				object oTarget30 = GetObjectByTag("WP_merc3_02", 0);
				object oTarget31 = GetObjectByTag("WP_merc3_03", 0);
				object oTarget32 = GetObjectByTag("WP_merc3_04", 0);
				object oTarget33 = GetObjectByTag("WP_merc3_05", 0);
				object oTarget34 = GetObjectByTag("WP_merc3_06", 0);
				object oTarget35 = GetObjectByTag("WP_merc3_07", 0);
				ChangeToStandardFaction(oTarget22, 12);
				AssignCommand(oTarget22, ClearAllActions());
				AssignCommand(oTarget22, ActionMoveToLocation(GetLocation(oTarget29), 1));
				ChangeToStandardFaction(oTarget23, 12);
				AssignCommand(oTarget23, ClearAllActions());
				AssignCommand(oTarget23, ActionMoveToLocation(GetLocation(oTarget30), 1));
				ChangeToStandardFaction(oTarget24, 12);
				AssignCommand(oTarget24, ClearAllActions());
				AssignCommand(oTarget24, ActionMoveToLocation(GetLocation(oTarget31), 1));
				ChangeToStandardFaction(oTarget25, 12);
				AssignCommand(oTarget25, ClearAllActions());
				AssignCommand(oTarget25, ActionMoveToLocation(GetLocation(oTarget32), 1));
				ChangeToStandardFaction(oTarget26, 12);
				AssignCommand(oTarget26, ClearAllActions());
				AssignCommand(oTarget26, ActionMoveToLocation(GetLocation(oTarget33), 1));
				ChangeToStandardFaction(oTarget27, 12);
				AssignCommand(oTarget27, ClearAllActions());
				AssignCommand(oTarget27, ActionMoveToLocation(GetLocation(oTarget34), 1));
				ChangeToStandardFaction(oTarget28, 12);
				AssignCommand(oTarget28, ClearAllActions());
				AssignCommand(oTarget28, ActionMoveToLocation(GetLocation(oTarget35), 1));
				DelayCommand(10.0, SetDialogPlaceableCamera(8));
				DelayCommand(15.0, SetDialogPlaceableCamera(9));
			}
			break;
	}
}
