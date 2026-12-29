int StartingConditional() {
	object oSpeaker = GetPCSpeaker();
	object object3 = GetItemPossessedBy(oSpeaker, "tat18_dragonprl");
	object object5 = GetItemPossessedBy(oSpeaker, "tat18_wraidplate");
	object object7 = GetItemPossessedBy(oSpeaker, "tat17_wraidplate");
	if (((GetIsObjectValid(object3) == FALSE) && (GetIsObjectValid(object7) == FALSE)) && (GetIsObjectValid(object5) == FALSE)) {
		return 1;
	}
	else {
		return 0;
	}
}
