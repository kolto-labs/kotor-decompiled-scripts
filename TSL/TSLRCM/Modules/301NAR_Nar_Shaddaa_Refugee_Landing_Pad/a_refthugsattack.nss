void main() {
	int int1 = 0;
	string string1 = "ExchangeThug3";
	object oTarget = GetObjectByTag(string1, int1);
	while (oTarget != OBJECT_INVALID) {
		ChangeToStandardFaction(oTarget, 1);
		(int1++);
		oTarget = GetObjectByTag(string1, int1);
	}
	int1 = 0;
	string1 = "ExchangeThug4";
	oTarget = GetObjectByTag(string1, int1);
	while (oTarget != OBJECT_INVALID) {
		ChangeToStandardFaction(oTarget, 1);
		(int1++);
		oTarget = GetObjectByTag(string1, int1);
	}
}
