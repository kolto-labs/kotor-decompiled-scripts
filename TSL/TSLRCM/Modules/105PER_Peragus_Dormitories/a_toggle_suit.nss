#include "k_inc_disguise"

void main() {
	int int1 = 0;
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	effect efNext = GetFirstEffect(oNPC);
	while (GetIsEffectValid(efNext) == 1) {
		if (GetEffectType(efNext) == 62) {
			int1 = (int1 + 1);
		}
		efNext = GetNextEffect(oNPC);
	}
	if (GetIsObjectValid(oMember) == TRUE) {
		efNext = GetFirstEffect(oMember);
		while (GetIsEffectValid(efNext) == 1) {
			if (GetEffectType(efNext) == 62) {
				int1 = (int1 + 1);
			}
			efNext = GetNextEffect(oMember);
		}
	}
	if (GetIsObjectValid(oMember2) == TRUE) {
		efNext = GetFirstEffect(oMember2);
		while (GetIsEffectValid(efNext) == 1) {
			if (GetEffectType(efNext) == 62) {
				int1 = (int1 + 1);
			}
			efNext = GetNextEffect(oMember2);
		}
	}
	if (int1 == 0) {
		DonSpaceSuit();
	}
	else {
		RemoveDisguises();
	}
}
