int StartingConditional() {
	int nBool = GetGlobalBoolean("KOR_JORAK_MEET");
	if ((nBool == 1) && (d100(1) < Random(25))) {
		return 1;
	}
	return 0;
}
