int StartingConditional() {
	object oSpeaker = GetPCSpeaker();
	object object3 = GetItemPossessedBy(oSpeaker, "tat17_huntpermit");
	if ((GetIsObjectValid(object3) == TRUE) && (GetGlobalBoolean("tat_TuskenDead") == FALSE)) {
		return 1;
	}
	else {
		return 0;
	}
}
