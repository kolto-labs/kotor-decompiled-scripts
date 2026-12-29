void main() {
	SetGlobalBoolean("EBO_SASHA_MANLOREY", 1);
	int nBool = GetGlobalBoolean("EBO_SASHA_MANLOREY");
	int nBool2 = GetGlobalBoolean("EBO_SASHA_STORY");
	int nBool3 = GetGlobalBoolean("EBO_SASHA_SEENOW");
	int nBool4 = GetGlobalBoolean("EBO_SASHA_STARBIG");
	int nBool5 = GetGlobalBoolean("EBO_SASHA_NINES");
	int nBool6 = GetGlobalBoolean("EBO_SASHA_BADS");
	int nBool7 = GetGlobalBoolean("EBO_SASHA_YUM");
	int nBool8 = GetGlobalBoolean("EBO_SASHA_ALLSAFE");
	int nBool9 = GetGlobalBoolean("EBO_SASHA_SUNHIGH");
	if ((((((((nBool2 == 1) && (nBool3 == 1)) && (nBool4 == 1)) && (nBool5 == 1)) && (nBool6 == 1)) && (nBool7 == 1)) && (nBool8 == 1)) && (nBool9 == 1)) {
		SetGlobalBoolean("EBO_SASHA_LANG", 1);
	}
}
