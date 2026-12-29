int StartingConditional() {
	int nBool = GetGlobalBoolean("EBO_SASHA_NAME");
	int nGlobal = GetGlobalNumber("EBO_SASHA_PLOT");
	if (((nBool == 1) && (nGlobal != 3)) && (nGlobal > 0)) {
		return 1;
	}
	return 0;
}
