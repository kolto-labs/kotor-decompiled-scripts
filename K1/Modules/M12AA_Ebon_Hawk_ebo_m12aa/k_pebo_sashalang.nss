int StartingConditional() {
	int nBool = GetGlobalBoolean("EBO_SASHA_NAME");
	int nBool2 = GetGlobalBoolean("EBO_SASHA_LANG");
	if ((nBool == 1) && (nBool2 == 0)) {
		return 1;
	}
	return 0;
}
