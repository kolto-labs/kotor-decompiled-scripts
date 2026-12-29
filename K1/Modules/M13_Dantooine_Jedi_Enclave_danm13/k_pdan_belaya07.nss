int StartingConditional() {
	int int1 = ((GetGlobalBoolean("DAN_VROOKBB_DONE") == FALSE) && (GetGlobalBoolean("KOR_BELAYA") == TRUE));
	if (int1) {
		SetGlobalBoolean("DAN_VROOKBB_DONE", 1);
	}
	return int1;
}
