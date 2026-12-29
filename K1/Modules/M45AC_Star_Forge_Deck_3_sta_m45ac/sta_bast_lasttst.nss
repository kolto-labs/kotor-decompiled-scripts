int StartingConditional() {
	int int1;
	if (GetGlobalBoolean("K_PSTA_BASTSAVE") == TRUE) {
		return 1;
	}
	else {
		return 0;
	}
}
