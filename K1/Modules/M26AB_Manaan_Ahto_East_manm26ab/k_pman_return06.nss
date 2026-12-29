void main() {
	PlaySound("cs_swoopboo");
	ActionPauseConversation();
	ExecuteScript("k_pman_player04", GetFirstPC(), 0xFFFFFFFF);
	int int1 = 1;
	object oTarget = GetObjectByTag(("man26_swoop" + IntToString(int1)), 0);
	while (GetIsObjectValid(oTarget)) {
		DelayCommand((IntToFloat(Random(5)) / 10.0), ExecuteScript("k_pman_cheer04", oTarget, 0xFFFFFFFF));
		(int1++);
		oTarget = GetObjectByTag(("man26_swoop" + IntToString(int1)), 0);
	}
}
