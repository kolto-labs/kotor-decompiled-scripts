int StartingConditional() {
	int int1 = (((GetGlobalBoolean("DAN_Deesra") == FALSE) && (GetGlobalNumber("DAN_JEDI_PLOT") >= 7)) && (GetGlobalBoolean("G_Lightside_Plot") == FALSE));
	if (int1) {
		SetGlobalBoolean("DAN_Deesra", 1);
	}
	return int1;
}
