int StartingConditional() {
	int int1 = ((GetGlobalBoolean("G_Paz_JustPlayed") == TRUE) && (GetLastPazaakResult() == 0));
	return int1;
}
