int StartingConditional() {
	int int1 = (((GetGlobalBoolean("Lev_MalBetray") == TRUE) && (GetGlobalBoolean("Lev_MalBetray_2") == FALSE)) && (GetGlobalNumber("Lev_MalTalk") != 4));
	return int1;
}
