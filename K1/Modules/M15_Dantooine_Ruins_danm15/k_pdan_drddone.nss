int StartingConditional() {
	int int1 = (((GetGlobalBoolean("Dan_RakDroid_Build") == TRUE) && (GetGlobalBoolean("Dan_RakDroid_Forge") == TRUE)) && (GetGlobalBoolean("Dan_RakDroid_Time") == TRUE));
	return int1;
}
