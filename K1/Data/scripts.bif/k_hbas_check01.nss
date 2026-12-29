int StartingConditional()
{
	int bResult = (GetGlobalNumber("G_FinalChoice") == 1) && ((GetGlobalBoolean("UNK_DISRUPT_OFF") == FALSE) || (GetGlobalBoolean("UNK_SHIELD_OFF") == FALSE));
	return bResult;
}
