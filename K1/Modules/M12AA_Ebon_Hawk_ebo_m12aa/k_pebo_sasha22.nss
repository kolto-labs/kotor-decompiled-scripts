int StartingConditional() {
	int nBool = GetGlobalBoolean("EBO_SASHA_STORY");
	int int3 = (Random(5) + 1);
	if (nBool == 0) {
		if (int3 > 1) {
			return 1;
		}
	}
	return 0;
}
