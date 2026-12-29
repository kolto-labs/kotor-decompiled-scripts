int StartingConditional() {
	int nBool = GetGlobalBoolean("EBO_PUZZLE3");
	int nGlobal = GetGlobalNumber("EBO_PC_RIDDLE");
	if ((nBool == 0) && (nGlobal != 0)) {
		return 1;
	}
	return 0;
}
