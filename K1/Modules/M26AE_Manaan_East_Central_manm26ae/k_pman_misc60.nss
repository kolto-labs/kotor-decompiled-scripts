int StartingConditional() {
	int int1 = ((GetGlobalBoolean("MAN_TYVARKC_DONE") == FALSE) && (GetGlobalBoolean("Kas_ChuunderDead") == TRUE));
	if (int1) {
		SetGlobalBoolean("MAN_TYVARKC_DONE", 1);
	}
	return int1;
}
