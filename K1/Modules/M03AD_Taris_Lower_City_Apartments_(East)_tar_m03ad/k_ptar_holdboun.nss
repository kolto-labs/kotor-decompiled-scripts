int StartingConditional() {
	int int1 = ((GetGlobalBoolean("Tar_DiaBounty") == TRUE) && (GetGlobalNumber("Tar_Holdan") < 10));
	return int1;
}
