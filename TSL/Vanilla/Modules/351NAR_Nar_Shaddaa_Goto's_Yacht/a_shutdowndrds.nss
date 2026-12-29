void main() {
	int int1 = 0;
	string string1 = "g0t0droid";
	object oTarget = GetObjectByTag(string1, int1);
	while (oTarget != OBJECT_INVALID) {
		ChangeToStandardFaction(oTarget, 5);
		SetLockOrientationInDialog(oTarget, 1);
		(int1++);
		oTarget = GetObjectByTag(string1, int1);
	}
	AurPostString((("a_neuter_droid: " + IntToString(int1)) + " droids have been shut down."), 5, 5, 5.0);
}
