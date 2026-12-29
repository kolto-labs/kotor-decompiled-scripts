int StartingConditional() {
	int int1 = ((GetGlobalBoolean("DAN_NEMOB_DONE") == TRUE) && (GetGlobalBoolean("DAN_VROOKB_DONE") == FALSE));
	if (int1) {
		SetGlobalBoolean("DAN_VROOKB_DONE", 1);
	}
	return int1;
}
