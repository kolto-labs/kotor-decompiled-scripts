void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	int int1 = (GetMaxHitPoints(oNPC) - GetCurrentHitPoints(oNPC));
	if (int1 > 0) {
		if (GetIsObjectValid(oNPC)) {
			ApplyEffectToObject(0, EffectHeal(int1), oNPC, 0.0);
		}
	}
	int1 = (GetMaxHitPoints(oMember) - GetCurrentHitPoints(oMember));
	if (int1 > 0) {
		if (GetIsObjectValid(oMember)) {
			ApplyEffectToObject(0, EffectHeal(int1), oMember, 0.0);
		}
	}
	int1 = (GetMaxHitPoints(oMember2) - GetCurrentHitPoints(oMember2));
	if (int1 > 0) {
		if (GetIsObjectValid(oMember2)) {
			ApplyEffectToObject(0, EffectHeal(int1), oMember2, 0.0);
		}
	}
}
