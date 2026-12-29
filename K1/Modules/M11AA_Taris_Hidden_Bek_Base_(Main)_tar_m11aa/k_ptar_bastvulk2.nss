int StartingConditional() {
	int int1 = ((GetGlobalBoolean("Tar_BastVulk") == TRUE) && (GetGlobalBoolean("Tar_GadonMission") != TRUE));
	return int1;
}
