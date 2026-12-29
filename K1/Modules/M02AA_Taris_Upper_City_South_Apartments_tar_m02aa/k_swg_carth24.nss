int StartingConditional() {
	int nGlobal = GetGlobalNumber("K_SWG_CARTH");
	int nLevel = GetHitDice(GetFirstPC());
	int nGlobal2 = GetGlobalNumber("K_SWG_CARTH_LEVEL");
	int nGlobal3 = GetGlobalNumber("K_STAR_MAP");
	if (((nGlobal == 12) && (nGlobal3 > 29)) && (nLevel > nGlobal2)) {
		return 1;
	}
	return 0;
}
