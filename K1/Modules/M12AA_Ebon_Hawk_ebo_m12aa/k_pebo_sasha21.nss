int StartingConditional() {
	int nBool = GetGlobalBoolean("EBO_SASHA_YUM");
	int nBool2 = GetGlobalBoolean("EBO_SASHA_SUNHIGH");
	int int5 = (Random(5) + 1);
	if ((nBool == 0) || (nBool2 == 0)) {
		return 1;
	}
	return 0;
}
