int StartingConditional() {
	object oSpeaker = GetPCSpeaker();
	object object3 = GetItemPossessedBy(oSpeaker, "kas24_bowcasbolt");
	if (GetIsObjectValid(object3) == TRUE) {
		return 1;
	}
	else {
		return 0;
	}
}
