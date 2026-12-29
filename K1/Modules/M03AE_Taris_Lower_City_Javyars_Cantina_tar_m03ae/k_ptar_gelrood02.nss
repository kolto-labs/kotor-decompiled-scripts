int StartingConditional() {
	int int1 = ((GetGlobalBoolean("G_Paz_JustPlayed") == TRUE) && (GetLastPazaakResult() == 1));
	return int1;
}
