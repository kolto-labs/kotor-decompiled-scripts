int StartingConditional() {
	int iGender = GetGender(GetPCSpeaker());
	if ((iGender == 1)) {
		return 1;
	}
	return 0;
}
