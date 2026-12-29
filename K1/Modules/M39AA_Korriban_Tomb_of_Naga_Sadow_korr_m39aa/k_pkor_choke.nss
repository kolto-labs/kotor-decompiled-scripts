void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	object oK39_way_grenade = GetObjectByTag("k39_way_grenade", 0);
	location lLoc = GetLocation(oK39_way_grenade);
	location lLoc2 = GetLocation(oNPC);
	effect efVisual = EffectVisualEffect(3006, 0);
	PlayRumblePattern(14);
	ApplyEffectAtLocation(0, efVisual, lLoc, 0.0);
	ActionPauseConversation();
	if (GetIsObjectValid(oNPC)) {
		AssignCommand(oNPC, ClearAllActions());
		AssignCommand(oNPC, ActionPlayAnimation(26, 1.0, 8.0));
	}
	if (GetIsObjectValid(oMember)) {
		AssignCommand(oMember, ClearAllActions());
		AssignCommand(oMember, ActionPlayAnimation(30, 1.0, (-1.0)));
	}
	if (GetIsObjectValid(oMember2)) {
		AssignCommand(oMember2, ClearAllActions());
		AssignCommand(oMember2, ActionPlayAnimation(30, 1.0, (-1.0)));
	}
	ActionWait(1.0);
	ActionResumeConversation();
}
