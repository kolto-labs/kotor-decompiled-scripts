int StartingConditional() {
	int int1;
	object oUser = GetLastUsedBy();
	object object3 = GetItemPossessedBy(oUser, "kas25_datapad");
	if (GetIsObjectValid(object3)) {
		return 1;
	}
	else {
		return 0;
	}
}
