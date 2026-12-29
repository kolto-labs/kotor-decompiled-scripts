int StartingConditional() {
	int int1 = ((GetGlobalBoolean("Lev_MalBetray") == TRUE) && (GetGlobalNumber("Lev_MalTalk") >= 3));
	return int1;
}
