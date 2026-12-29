int StartingConditional() {
	int int1 = (((GetGlobalBoolean("Dan_wife") == FALSE) && (GetGlobalNumber("DAN_BOLOOK_STATE") >= 1)) && (GetGlobalBoolean("Dan_HandRelate") == FALSE));
	return int1;
}
