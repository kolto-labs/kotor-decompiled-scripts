int StartingConditional() {
	int int1 = ((GetGlobalNumber("KOR_TORT_END") != 4) && ((GetGlobalBoolean("KOR_TORTURE_TELL") == TRUE) || (GetGlobalBoolean("KOR_TORTURE_DRUG") == TRUE)));
	return int1;
}
