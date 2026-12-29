int StartingConditional() {
	int nBool = GetGlobalBoolean("DAN_DORAK_DONE");
	if (nBool) {
		SetGlobalBoolean("DAN_DORAK_DONE", 0);
	}
	return nBool;
}
