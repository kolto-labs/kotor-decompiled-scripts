int StartingConditional() {
	int nBool = GetGlobalBoolean("EBO_PUZZLE4");
	int nGlobal = GetGlobalNumber("EBO_PC_RIDDLE");
	if ((nBool == 0) && (nGlobal >= 2)) {
		return 1;
	}
	return 0;
}
