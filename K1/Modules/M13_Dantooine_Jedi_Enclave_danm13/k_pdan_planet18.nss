int StartingConditional() {
	int int1 = ((GetGlobalBoolean("DAN_VANDARR_DONE") == TRUE) && (GetGlobalBoolean("DAN_VANDAR_DONE") == FALSE));
	if (int1) {
		SetGlobalBoolean("DAN_VANDAR_DONE", 1);
	}
	return int1;
}
