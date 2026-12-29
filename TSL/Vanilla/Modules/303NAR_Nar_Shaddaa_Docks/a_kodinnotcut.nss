void main() {
	int nParam1 = GetScriptParameter(1);
	if (nParam1 == 1) {
		object oDoor_Warehouse_Outer = GetObjectByTag("Door_Warehouse_Outer", 0);
		object oChamp = GetObjectByTag("champ", 0);
		object oWp_kodin_1 = GetObjectByTag("wp_kodin_1", 0);
		SetLocked(oDoor_Warehouse_Outer, 0);
		DelayCommand(0.1, AssignCommand(oDoor_Warehouse_Outer, ActionOpenDoor(oDoor_Warehouse_Outer)));
		AssignCommand(oChamp, ClearAllActions());
		AssignCommand(oChamp, ActionForceMoveToLocation(GetLocation(oWp_kodin_1), 0, 30.0));
	}
	else {
		if (nParam1 == 2) {
			object oDoor_Warehouse_Inner = GetObjectByTag("Door_Warehouse_Inner", 0);
			AssignCommand(oDoor_Warehouse_Inner, ActionUnlockObject(oDoor_Warehouse_Inner));
			DelayCommand(1.0, AssignCommand(oDoor_Warehouse_Inner, ActionOpenDoor(oDoor_Warehouse_Inner)));
			object oTarget = GetObjectByTag("Door_Warehouse_Outer", 0);
			AssignCommand(oTarget, ActionCloseDoor(oTarget));
			DelayCommand(1.0, AssignCommand(oTarget, ActionLockObject(oTarget)));
		}
		else {
			if (nParam1 == 3) {
				SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
				DelayCommand(1.0, SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0));
				DelayCommand(1.1, DestroyObject(GetObjectByTag("Champ", 0), 0.0, 1, 0.0, 0));
			}
		}
	}
}
