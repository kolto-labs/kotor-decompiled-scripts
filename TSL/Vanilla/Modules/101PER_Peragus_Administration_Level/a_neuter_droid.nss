void main() {
	int nParam1 = GetScriptParameter(1);
	SetGlobalNumber("101PER_Switch", nParam1);
	int int3 = 0;
	string string1 = "g_assassindrd01";
	object oTarget = GetObjectByTag(string1, int3);
	while (oTarget != OBJECT_INVALID) {
		ChangeToStandardFaction(oTarget, 5);
		SetLockOrientationInDialog(oTarget, 1);
		(int3++);
		oTarget = GetObjectByTag(string1, int3);
	}
	AurPostString((("a_neuter_droid: " + IntToString(int3)) + " droids have been shut down."), 5, 5, 5.0);
	GiveXPToCreature(GetFirstPC(), (int3 * 50));
}
