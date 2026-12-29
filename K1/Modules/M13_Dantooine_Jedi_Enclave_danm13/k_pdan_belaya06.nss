int StartingConditional() {
	int int1 = ((GetGlobalBoolean("DAN_VANDARB_DONE") == FALSE) && (GetGlobalBoolean("KOR_BELAYA") == TRUE));
	if (int1) {
		SetGlobalBoolean("DAN_VANDARB_DONE", 1);
	}
	return int1;
}
