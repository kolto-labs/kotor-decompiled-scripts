int StartingConditional() {
	int int1 = ((GetGlobalBoolean("MAN_SUNRYF_DONE") == TRUE) || (GetGlobalBoolean("MAN_SUNRYJF_DONE") == TRUE));
	return int1;
}
