int StartingConditional() {
	int nBool = GetGlobalBoolean("EBO_SASHA_LANG");
	int nBool2 = GetGlobalBoolean("EBO_SASHA_MANLOREY");
	if ((nBool == 0) && (nBool2 == 1)) {
		return 1;
	}
	return 0;
}
