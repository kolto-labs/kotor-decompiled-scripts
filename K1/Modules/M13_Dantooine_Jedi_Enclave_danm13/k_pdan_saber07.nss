int StartingConditional() {
	int nBool = GetGlobalBoolean("DAN_SABER_DONE");
	if (nBool) {
		SetGlobalBoolean("DAN_SABER_DONE", 0);
	}
	return nBool;
}
