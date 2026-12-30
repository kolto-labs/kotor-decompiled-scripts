void main() {
	string sParam = GetScriptStringParameter();
	int nParam1 = GetScriptParameter(1);
	object oTarget = GetObjectByTag(sParam, 0);
	DelayCommand(IntToFloat(nParam1), AssignCommand(oTarget, ActionUnlockObject(oTarget)));
	DelayCommand(IntToFloat(nParam1), AssignCommand(oTarget, ActionOpenDoor(oTarget)));
}
