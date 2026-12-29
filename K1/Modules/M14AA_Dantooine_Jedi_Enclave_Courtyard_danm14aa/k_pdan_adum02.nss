int StartingConditional() {
	int int1 = ((GetGlobalBoolean("DAN_RUINS_GONE") == TRUE) && (GetGlobalBoolean("DAN_STARMAP_DONE") == FALSE));
	return int1;
}
