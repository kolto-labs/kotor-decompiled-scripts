int StartingConditional() {
	int int1 = ((GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "dan_map1")) == FALSE) || (GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "dan_map2")) == FALSE));
	return int1;
}
