int StartingConditional() {
	int nBool = GetGlobalBoolean("EBO_SASHA_NINES");
	int int3 = (Random(5) + 1);
	if (nBool == 0) {
		return 1;
	}
	return 0;
}
