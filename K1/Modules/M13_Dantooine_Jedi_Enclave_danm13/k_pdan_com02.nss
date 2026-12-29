int StartingConditional() {
	int int1 = ((GetGlobalBoolean("DAN_KARALC_DONE") == FALSE) && (GetGlobalBoolean("Kas_ChuunderDead") == TRUE));
	if (int1) {
		SetGlobalBoolean("DAN_KARALC_DONE", 1);
	}
	return int1;
}
