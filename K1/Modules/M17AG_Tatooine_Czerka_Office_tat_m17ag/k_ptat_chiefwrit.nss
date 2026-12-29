int StartingConditional() {
	object oSpeaker = GetPCSpeaker();
	object object3 = GetItemPossessedBy(oSpeaker, "tat20_gaffichief");
	if (GetIsObjectValid(object3) == TRUE) {
		return 1;
	}
	else {
		return 0;
	}
}
