void main() {
	PlaySound("cs_swoopboo");
	SetGlobalBoolean("MAN_JUST_RACED", 0);
	ActionPauseConversation();
	ExecuteScript("k_pman_player05", GetFirstPC(), 0xFFFFFFFF);
	int int1 = 1;
	object oTarget = GetObjectByTag(("man26_swoop" + IntToString(int1)), 0);
	while (GetIsObjectValid(oTarget)) {
		DelayCommand((IntToFloat(Random(5)) / 10.0), ExecuteScript("k_pman_cheer03", oTarget, 0xFFFFFFFF));
		(int1++);
		oTarget = GetObjectByTag(("man26_swoop" + IntToString(int1)), 0);
	}
}
