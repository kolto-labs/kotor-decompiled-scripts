void main() {
	object oMandalorian = GetObjectByTag("mandalorian", 0);
	object oTarget = GetObjectByTag("mandalorian", 1);
	object oMand_lead = GetObjectByTag("mand_lead", 0);
	int nParam1 = GetScriptParameter(1);
	if (nParam1 == 1) {
		AssignCommand(oMandalorian, ClearAllActions());
		AssignCommand(oTarget, ClearAllActions());
		AssignCommand(oMand_lead, ClearAllActions());
		object oWP_mands_leave = GetObjectByTag("WP_mands_leave", 0);
		location lLoc = GetLocation(oWP_mands_leave);
		AssignCommand(oMand_lead, ActionMoveToLocation(lLoc, 0));
		DelayCommand(1.0, AssignCommand(oMandalorian, ActionMoveToLocation(lLoc, 0)));
		DelayCommand(1.5, AssignCommand(oTarget, ActionMoveToLocation(lLoc, 0)));
	}
	else {
		if (nParam1 == 2) {
			DelayCommand(0.5, DestroyObject(oMandalorian, 0.0, 0, 0.0, 0));
			DelayCommand(0.5, DestroyObject(oTarget, 0.0, 0, 0.0, 0));
			DelayCommand(1.0, DestroyObject(oMand_lead, 0.0, 0, 0.0, 0));
		}
	}
}
