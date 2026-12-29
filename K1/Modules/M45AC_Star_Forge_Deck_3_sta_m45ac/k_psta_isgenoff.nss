int StartingConditional() {
	int int1 = ((GetGlobalBoolean("STA_GEN_OFF") != TRUE) && (GetGlobalBoolean("STA_GEN_DESTROYED") != TRUE));
	return int1;
}
