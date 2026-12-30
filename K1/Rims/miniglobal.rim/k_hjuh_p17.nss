void main() {
	int iGender = GetGender(GetPCSpeaker());
	if ((iGender == 1)) {
		SetGlobalBoolean("T_JUHANIROM", 1);
	}
}

