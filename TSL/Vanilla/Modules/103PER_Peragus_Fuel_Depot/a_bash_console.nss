void main() {
	object oSpeaker = GetPCSpeaker();
	object oTarget = GetObjectByTag(GetScriptStringParameter(), 0);
	if (GetIsObjectValid(oTarget) == FALSE) {
		oTarget = OBJECT_SELF;
	}
	ChangeToStandardFaction(oTarget, 1);
	AssignCommand(oSpeaker, ClearAllActions());
	AssignCommand(oSpeaker, ActionAttack(oTarget, 0));
}
