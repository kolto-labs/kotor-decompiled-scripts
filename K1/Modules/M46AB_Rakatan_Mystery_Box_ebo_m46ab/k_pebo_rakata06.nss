int StartingConditional() {
	int nBool = GetGlobalBoolean("EBO_RIDDLE5");
	int nGlobal = GetGlobalNumber("EBO_PC_RIDDLE");
	if ((nBool == 0) && (nGlobal >= 3)) {
		return 1;
	}
	return 0;
}
