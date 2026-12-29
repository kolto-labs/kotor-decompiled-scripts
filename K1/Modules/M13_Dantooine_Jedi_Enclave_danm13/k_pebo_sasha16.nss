int StartingConditional() {
	int nBool = GetGlobalBoolean("EBO_SASHA_YUM");
	int nBool2 = GetGlobalBoolean("EBO_SASHA_SUNHIGH");
	if ((nBool == 1) && (nBool2 == 1)) {
		return 1;
	}
	return 0;
}
