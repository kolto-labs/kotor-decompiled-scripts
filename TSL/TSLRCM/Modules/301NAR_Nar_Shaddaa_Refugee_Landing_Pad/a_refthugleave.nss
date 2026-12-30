void main() {
	object oSW_EXIT = GetWaypointByTag("SW_EXIT");
	int int1 = 0;
	string string1 = "ExchangeThug3";
	object oTarget = GetObjectByTag(string1, int1);
	while (oTarget != OBJECT_INVALID) {
		AssignCommand(oTarget, ActionMoveToObject(oSW_EXIT, 0, 1.0));
		DelayCommand(2.5, DestroyObject(oTarget, 0.0, 0, 0.0, 0));
		(int1++);
		oTarget = GetObjectByTag(string1, int1);
	}
	int1 = 0;
	string1 = "ExchangeThug4";
	oTarget = GetObjectByTag(string1, int1);
	while (oTarget != OBJECT_INVALID) {
		AssignCommand(oTarget, ActionMoveToObject(oSW_EXIT, 0, 1.0));
		DelayCommand(2.5, DestroyObject(oTarget, 0.0, 0, 0.0, 0));
		(int1++);
		oTarget = GetObjectByTag(string1, int1);
	}
}
