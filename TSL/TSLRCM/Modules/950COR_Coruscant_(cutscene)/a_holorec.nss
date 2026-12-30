void main() {
	int nParam1 = GetScriptParameter(1);
	if (nParam1 == 1) {
		SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
		object oJediMaster1 = GetObjectByTag("JediMaster1", 0);
		object oJediMaster2 = GetObjectByTag("JediMaster2", 0);
		object oJediMaster3 = GetObjectByTag("JediMaster3", 0);
		object oJediMaster4 = GetObjectByTag("JediMaster4", 0);
		object oAtrisTemp = GetObjectByTag("AtrisTemp", 0);
		SetLockOrientationInDialog(oJediMaster1, 1);
		SetLockOrientationInDialog(oJediMaster2, 1);
		SetLockOrientationInDialog(oJediMaster3, 1);
		SetLockOrientationInDialog(oJediMaster4, 1);
		SetLockOrientationInDialog(oAtrisTemp, 1);
		AssignCommand(oJediMaster1, ActionPlayAnimation(36, 1.0, 1000.0));
		AssignCommand(oJediMaster2, ActionPlayAnimation(36, 1.0, 1000.0));
		AssignCommand(oJediMaster3, ActionPlayAnimation(36, 1.0, 1000.0));
		AssignCommand(oJediMaster4, ActionPlayAnimation(36, 1.0, 1000.0));
		AssignCommand(oAtrisTemp, ActionPlayAnimation(36, 1.0, 1000.0));
		DelayCommand(1.5, AssignCommand(GetFirstPC(), ActionMoveToObject(GetObjectByTag("wp_pc_1", 0), 0, 1.0)));
	}
	else {
		if (nParam1 == 2) {
			SetGlobalFadeOut(1.0, 2.0, 0.0, 0.0, 0.0);
		}
		else {
			if (nParam1 == 3) {
				DelayCommand(2.0, SetDialogPlaceableCamera(21));
				DelayCommand(4.0, SetDialogPlaceableCamera(15));
				DelayCommand(6.0, SetDialogPlaceableCamera(17));
				DelayCommand(8.0, SetDialogPlaceableCamera(19));
			}
			else {
				if (nParam1 == 4) {
					SetGlobalFadeIn(1.0, 2.0, 0.0, 0.0, 0.0);
				}
				else {
					if (nParam1 == 5) {
						object oTarget = GetObjectByTag("JediMaster1", 0);
						object oTarget2 = GetObjectByTag("JediMaster2", 0);
						object oTarget3 = GetObjectByTag("JediMaster3", 0);
						object oTarget4 = GetObjectByTag("JediMaster4", 0);
						object oTarget5 = GetObjectByTag("AtrisTemp", 0);
						SetLockOrientationInDialog(oTarget, 1);
						SetLockOrientationInDialog(oTarget2, 1);
						SetLockOrientationInDialog(oTarget3, 1);
						SetLockOrientationInDialog(oTarget4, 1);
						SetLockOrientationInDialog(oTarget5, 1);
						AssignCommand(oTarget, ClearAllActions());
						AssignCommand(oTarget2, ClearAllActions());
						AssignCommand(oTarget3, ClearAllActions());
						AssignCommand(oTarget4, ClearAllActions());
						AssignCommand(oTarget5, ClearAllActions());
						AssignCommand(oTarget, ActionPlayAnimation(19, 1.0, 1000.0));
						AssignCommand(oTarget2, ActionPlayAnimation(19, 1.0, 1000.0));
						AssignCommand(oTarget3, ActionPlayAnimation(19, 1.0, 1000.0));
						AssignCommand(oTarget4, ActionPlayAnimation(19, 1.0, 1000.0));
						AssignCommand(oTarget5, ActionPlayAnimation(19, 1.0, 1000.0));
					}
				}
			}
		}
	}
}
