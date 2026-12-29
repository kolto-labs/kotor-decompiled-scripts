int StartingConditional() {
	int nBool = GetGlobalBoolean("G_Paz_JustPlayed");
	if (nBool) {
		SetGlobalBoolean("G_Paz_JustPlayed", 0);
	}
	return nBool;
}
