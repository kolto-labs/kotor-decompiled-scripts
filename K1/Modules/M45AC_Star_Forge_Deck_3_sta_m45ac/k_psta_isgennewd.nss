int StartingConditional() {
	int int1 = ((GetGlobalBoolean("STA_GEN_NEW") != TRUE) && (GetGlobalBoolean("STA_GEN_DESTROYED") != TRUE));
	return int1;
}
