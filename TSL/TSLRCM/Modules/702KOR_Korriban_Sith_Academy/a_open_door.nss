void main() {
	string sParam = GetScriptStringParameter();
	object oTarget = GetObjectByTag(sParam, 0);
	AssignCommand(oTarget, ActionUnlockObject(oTarget));
	AssignCommand(oTarget, ActionOpenDoor(oTarget));
}
