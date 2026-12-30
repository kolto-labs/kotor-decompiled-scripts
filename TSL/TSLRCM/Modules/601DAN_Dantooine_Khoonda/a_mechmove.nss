void main() {
	object oMechanic = GetObjectByTag("mechanic", 0);
	if (GetIsObjectValid(oMechanic)) {
		int nParam1 = GetScriptParameter(1);
		if (nParam1 == 0) {
			location lLoc = GetLocation(GetObjectByTag("wp_question", 0));
			AssignCommand(oMechanic, ClearAllActions());
			AssignCommand(oMechanic, ActionForceMoveToLocation(lLoc, 1, 30.0));
		}
		else {
			if (nParam1 == 1) {
				location lLoc2 = GetLocation(GetObjectByTag("wp_mech_home", 0));
				AssignCommand(oMechanic, ClearAllActions());
				AssignCommand(oMechanic, ActionForceMoveToLocation(lLoc2, 0, 30.0));
			}
		}
	}
}
