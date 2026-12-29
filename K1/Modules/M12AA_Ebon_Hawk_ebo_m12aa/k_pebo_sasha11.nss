int StartingConditional() {
	int nBool = GetGlobalBoolean("EBO_SASHA_SEENOW");
	int nBool2 = GetGlobalBoolean("EBO_SASHA_STARBIG");
	int nBool3 = GetGlobalBoolean("EBO_SASHA_ALLSAFE");
	if (((nBool == 1) && (nBool2 == 1)) && (nBool3 == 1)) {
		return 1;
	}
	return 0;
}
