void main() {
	int int1 = 0;
	string string1 = "g0t0droid";
	object oTarget = GetObjectByTag(string1, int1);
	if (!GetGlobalNumber("351NAR_Droid01")) {
		GivePlotXP("Nar_Shaddaa_Plot_Base_XP", 50);
	}
	SetGlobalNumber("351NAR_Droid01", 1);
	while (oTarget != OBJECT_INVALID) {
		ChangeToStandardFaction(oTarget, 2);
		SetLockOrientationInDialog(oTarget, 1);
		(int1++);
		oTarget = GetObjectByTag(string1, int1);
	}
}
