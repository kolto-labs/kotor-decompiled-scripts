void main() {
	int nParam1 = GetScriptParameter(1);
	if (nParam1 == 2) {
		object oDancer = GetObjectByTag("Dancer", 0);
		object oTarget = GetObjectByTag("Dancer", 1);
		object oTarget2 = GetObjectByTag("Dancer", 2);
		AssignCommand(oDancer, ClearAllActions());
		AssignCommand(oTarget, ClearAllActions());
		AssignCommand(oTarget2, ClearAllActions());
		AssignCommand(oDancer, ActionMoveToObject(GetObjectByTag("wp_exitcantina", 0), 0, 1.0));
		AssignCommand(oTarget, ActionMoveToObject(GetObjectByTag("wp_exitcantina", 0), 0, 1.0));
		AssignCommand(oTarget2, ActionMoveToObject(GetObjectByTag("wp_exitcantina", 0), 0, 1.0));
		DelayCommand(6.0, DestroyObject(oDancer, 0.0, 0, 0.0, 0));
		DelayCommand(6.0, DestroyObject(oTarget, 0.0, 0, 0.0, 0));
		DelayCommand(6.0, DestroyObject(oTarget2, 0.0, 0, 0.0, 0));
	}
	else {
		if (nParam1 == 3) {
			if (GetGlobalNumber("303NAR_Dancer") == 1) {
				object oPC = GetFirstPC();
				CreateItemOnObject("g_danceroutfit", oPC, 1, 0);
				AssignCommand(oPC, ClearAllActions());
				AssignCommand(oPC, ActionUnequipItem(GetItemInSlot(1, oPC), 0));
				AssignCommand(oPC, ActionEquipItem(GetObjectByTag("DancersOutfit", 0), 1, 0));
			}
			else {
				if (GetGlobalNumber("303NAR_Dancer") == 2) {
					object oMira = GetObjectByTag("Mira", 0);
					CreateItemOnObject("g_danceroutfit", oMira, 1, 0);
					AssignCommand(oMira, ClearAllActions());
					AssignCommand(oMira, ActionUnequipItem(GetItemInSlot(1, oMira), 0));
					AssignCommand(oMira, ActionEquipItem(GetObjectByTag("DancersOutfit", 0), 1, 0));
				}
				else {
					if (GetGlobalNumber("303NAR_Dancer") == 3) {
						object oHandmaiden = GetObjectByTag("Handmaiden", 0);
						CreateItemOnObject("g_danceroutfit", oHandmaiden, 1, 0);
						AssignCommand(oHandmaiden, ClearAllActions());
						AssignCommand(oHandmaiden, ActionUnequipItem(GetItemInSlot(1, oHandmaiden), 0));
						AssignCommand(oHandmaiden, ActionEquipItem(GetObjectByTag("DancersOutfit", 0), 1, 0));
					}
				}
			}
		}
		else {
			if (nParam1 == 4) {
				DestroyObject(GetObjectByTag("TwilekDomo", 0), 0.0, 0, 0.0, 0);
				SetGlobalNumber("301NAR_Domo", 3);
				StartNewModule("303NAR", "from_301NAR_cantina", "", "", "", "", "", "");
			}
		}
	}
}
