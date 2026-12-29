int StartingConditional() {
	int int1 = (((GetGlobalNumber("TAR_RANDOM_TALK") == 0) && (GetGlobalBoolean("Tar_SwoopRace") == TRUE)) && (GetPCSpeaker() == GetFirstPC()));
	return int1;
}
