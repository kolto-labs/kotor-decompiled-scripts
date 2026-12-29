int StartingConditional() {
	int int1 = ((GetGlobalBoolean("YAV_SUVAMP") == TRUE) && (GetGlobalBoolean("G_PazzakDeck") == FALSE));
	return int1;
}
