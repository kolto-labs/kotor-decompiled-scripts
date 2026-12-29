int StartingConditional() {
	int nBool = GetGlobalBoolean("EBO_SASHA_SEENOW");
	int nBool2 = GetGlobalBoolean("EBO_SASHA_STARBIG");
	int nBool3 = GetGlobalBoolean("EBO_SASHA_ALLSAFE");
	int int7 = (Random(5) + 1);
	if (((nBool == 0) || (nBool2 == 0)) || (nBool3 == 0)) {
		return 1;
	}
	return 0;
}
