int StartingConditional() {
	object oSpeaker = GetPCSpeaker();
	object object3 = GetItemPossessedBy(oSpeaker, "g_i_pazdeck");
	if (GetIsObjectValid(object3) == FALSE) {
		return 1;
	}
	else {
		return 0;
	}
}
