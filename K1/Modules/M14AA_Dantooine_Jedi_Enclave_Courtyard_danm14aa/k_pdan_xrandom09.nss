int StartingConditional() {
	int bResult;
	int nRandom;

	bResult = (nRandom > 0 && nRandom < 6) && (GetGlobalNumber("DAN_RANDOM") == (5 || 6));

	return bResult;
}
