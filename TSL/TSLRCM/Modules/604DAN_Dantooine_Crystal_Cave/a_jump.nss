void main() {
	string sParam = GetScriptStringParameter();
	int nParam1 = GetScriptParameter(1);
	object oPC = GetFirstPC();
	if (sParam == "") {
		sParam = "wp_pc";
	}
	if (GetIsObjectValid(oPC)) {
		object oTarget = GetObjectByTag(sParam, 0);
		if (GetIsObjectValid(oTarget)) {
			DelayCommand(IntToFloat(nParam1), AssignCommand(oPC, ClearAllActions()));
			DelayCommand(IntToFloat(nParam1), AssignCommand(oPC, ActionJumpToLocation(GetLocation(oTarget))));
		}
	}
}
