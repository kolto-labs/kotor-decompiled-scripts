int StartingConditional() {
	int int1 = ((GetGlobalBoolean("UNK_RedConch") == TRUE) && GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "punk_conch")));
	return int1;
}
