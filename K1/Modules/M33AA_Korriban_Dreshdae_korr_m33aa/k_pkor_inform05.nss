int StartingConditional() {
	int nBool = GetGlobalBoolean("kas_ChuundarDead");
	if ((nBool == 1) && (d100(1) < Random(11))) {
		return 1;
	}
	return 0;
}
