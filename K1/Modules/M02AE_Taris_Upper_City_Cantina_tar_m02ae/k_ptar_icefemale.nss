int StartingConditional() {
	int nGender = GetGender(GetPCSpeaker());
	int bMatchesGender;
	if ((nGender == 1)) {
		bMatchesGender = 1;
	}
	else {
		bMatchesGender = 0;
	}
	return (bMatchesGender && (!GetGlobalBoolean("TAR_DUELINPROGRESS")));
}
