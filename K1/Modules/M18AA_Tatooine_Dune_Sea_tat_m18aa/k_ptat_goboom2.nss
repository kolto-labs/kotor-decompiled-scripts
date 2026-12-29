void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	object oTat18_10tanis_01 = GetObjectByTag("tat18_10tanis_01", 0);
	if (GetIsObjectValid(oTat18_10tanis_01)) {
		ApplyEffectToObject(0, EffectDamage(GetCurrentHitPoints(oTat18_10tanis_01), 8, 0), oTat18_10tanis_01, 0.0);
	}
	ApplyEffectToObject(0, EffectDamage(20, 8, 0), oNPC, 0.0);
	ApplyEffectToObject(0, EffectDamage(20, 8, 0), oMember, 0.0);
	ApplyEffectToObject(0, EffectDamage(20, 8, 0), oMember2, 0.0);
}
