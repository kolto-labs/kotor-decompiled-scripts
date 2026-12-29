int StartingConditional() {
	object oSpeaker = GetPCSpeaker();
	object object3 = GetItemPossessedBy(oSpeaker, "tat18_wraidplate");
	if (GetIsObjectValid(object3) == TRUE) {
		return 1;
	}
	else {
		return 0;
	}
}
