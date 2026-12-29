int StartingConditional() {
	int int1 = ((GetGlobalBoolean("Tar_SwoopRace") == TRUE) && (GetPCSpeaker() == GetFirstPC()));
	return int1;
}
