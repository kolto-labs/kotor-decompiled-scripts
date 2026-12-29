int StartingConditional() {
	int nBool = GetGlobalBoolean("DAN_ZHAR_TRAIN");
	if (nBool) {
		SetGlobalBoolean("DAN_ZHAR_TRAIN", 0);
	}
	return nBool;
}
