void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	object oJolee = GetObjectByTag("Jolee", 0);
	object oKas24_kinrath_01 = GetObjectByTag("kas24_kinrath_01", 0);
	object oKas24_kinrath_02 = GetObjectByTag("kas24_kinrath_02", 0);
	object oKas24_partymove2 = GetWaypointByTag("kas24_partymove2");
	AssignCommand(oNPC, ClearAllActions());
	AssignCommand(oMember, ClearAllActions());
	AssignCommand(oMember2, ClearAllActions());
	AssignCommand(oNPC, ActionMoveToObject(oKas24_partymove2, 0, 1.0));
	AssignCommand(oMember, ActionMoveToObject(oKas24_partymove2, 0, 1.0));
	AssignCommand(oMember2, ActionMoveToObject(oKas24_partymove2, 0, 1.0));
	AssignCommand(oJolee, ClearAllActions());
	ChangeToStandardFaction(oKas24_kinrath_01, 1);
	AssignCommand(oJolee, ActionAttack(oKas24_kinrath_01, 0));
	ApplyEffectToObject(0, EffectDamage(GetCurrentHitPoints(oKas24_kinrath_02), 8, 0), oKas24_kinrath_02, 0.0);
}
