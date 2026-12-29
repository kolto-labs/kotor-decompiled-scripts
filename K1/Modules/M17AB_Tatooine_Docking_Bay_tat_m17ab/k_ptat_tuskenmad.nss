void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	object oTat18_tuskanfac = GetObjectByTag("tat18_tuskanfac", 0);
	AdjustReputation(oNPC, oTat18_tuskanfac, (-100));
	SetGlobalBoolean("tat_TuskenSuit", 0);
	SetGlobalBoolean("tat_TuskenMad", 1);
	effect efNext = GetFirstEffect(oNPC);
	while (GetIsEffectValid(efNext) == 1) {
		if (GetEffectType(efNext) == 62) {
			RemoveEffect(oNPC, efNext);
		}
		efNext = GetNextEffect(oNPC);
	}
	if (GetIsObjectValid(oMember) == TRUE) {
		efNext = GetFirstEffect(oMember);
		while (GetIsEffectValid(efNext) == 1) {
			if (GetEffectType(efNext) == 62) {
				RemoveEffect(oMember, efNext);
			}
			efNext = GetNextEffect(oMember);
		}
	}
	if (GetIsObjectValid(oMember2) == TRUE) {
		efNext = GetFirstEffect(oMember2);
		while (GetIsEffectValid(efNext) == 1) {
			if (GetEffectType(efNext) == 62) {
				RemoveEffect(oMember2, efNext);
			}
			efNext = GetNextEffect(oMember2);
		}
	}
}
