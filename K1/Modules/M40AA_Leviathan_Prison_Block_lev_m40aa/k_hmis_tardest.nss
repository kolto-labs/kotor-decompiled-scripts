int StartingConditional() {
	int int1 = ((GetGlobalBoolean("Tar_Destroyed") == TRUE) && (GetGlobalBoolean("Mission_Taris") == FALSE));
	return int1;
}
