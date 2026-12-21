int StartingConditional() {
	int nGender = GetGender(GetPCSpeaker());
	int bMatchesGender;
	if ((nGender == 0)) {
		bMatchesGender = 1;
	}
	else {
		bMatchesGender = 0;
	}
	return (bMatchesGender && (!GetGlobalBoolean("TAR_DUELINPROGRESS")));
}
