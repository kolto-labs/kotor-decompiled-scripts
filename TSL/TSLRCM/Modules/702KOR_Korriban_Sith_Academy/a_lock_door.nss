void main() {
	string sParam = GetScriptStringParameter();
	object oTarget = GetObjectByTag(sParam, 0);
	AssignCommand(oTarget, ActionLockObject(oTarget));
	AssignCommand(oTarget, ActionCloseDoor(oTarget));
}
