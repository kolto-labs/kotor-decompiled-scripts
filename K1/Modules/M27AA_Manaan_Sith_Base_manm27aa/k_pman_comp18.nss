int StartingConditional() {
	int int1 = (((GetGlobalBoolean("MAN_FC") == FALSE) && (GetGlobalBoolean("MAN_FCO") == FALSE)) && (GetGlobalBoolean("MAN_SSPARK1") == FALSE));
	return int1;
}
