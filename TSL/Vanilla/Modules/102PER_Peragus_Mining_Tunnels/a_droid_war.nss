void main() {
	string string1 = "g_assassindrd01";
	int int1 = 0;
	object oTarget = GetObjectByTag(string1, int1);
	while (GetIsObjectValid(oTarget)) {
		ChangeToStandardFaction(oTarget, 21);
		(int1++);
		oTarget = GetObjectByTag(string1, int1);
	}
}
