int StartingConditional() {
	string sParam = GetScriptStringParameter();
	object oTarget = GetObjectByTag(sParam, 0);
	if (GetIsObjectValid(oTarget)) {
		return 1;
	}
	return 0;
}
