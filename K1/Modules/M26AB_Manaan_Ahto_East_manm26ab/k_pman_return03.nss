void main() {
	PlaySound("cs_swoopcheer");
	ActionPauseConversation();
	ActionWait(2.0);
	ActionResumeConversation();
	int int1 = 1;
	object oTarget = GetObjectByTag(("man26_swoop" + IntToString(int1)), 0);
	while (GetIsObjectValid(oTarget)) {
		DelayCommand((IntToFloat(Random(5)) / 10.0), ExecuteScript("k_pman_cheer02", oTarget, 0xFFFFFFFF));
		(int1++);
		oTarget = GetObjectByTag(("man26_swoop" + IntToString(int1)), 0);
	}
}
