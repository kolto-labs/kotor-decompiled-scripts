int StartingConditional() {
	int int1 = ((GetGlobalBoolean("G_PazzakDeck") == FALSE) && (GetGold(GetPCSpeaker()) >= 50));
	return int1;
}
