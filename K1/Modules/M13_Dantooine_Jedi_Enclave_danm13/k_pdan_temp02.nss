int StartingConditional() {
	int nBool = GetGlobalBoolean("DAN_TEMP");
	if (nBool) {
		SetGlobalBoolean("DAN_TEMP", 0);
	}
	return nBool;
}
