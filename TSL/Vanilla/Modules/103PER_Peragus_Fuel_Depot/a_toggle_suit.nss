#include "k_inc_disguise"

void main() {
	int int1 = 0;
	object oNPC = GetPartyMemberByIndex(0);
	object object3 = GetPartyMemberByIndex(1);
	object object5 = GetPartyMemberByIndex(2);
	effect efNext = GetFirstEffect(oNPC);
	while ((GetIsEffectValid(efNext) == 1)) {
		if ((GetEffectType(efNext) == 62)) {
			int1 = (int1 + 1);
		}
		efNext = GetNextEffect(oNPC);
	}
	if ((GetIsObjectValid(object3) == 1)) {
		efNext = GetFirstEffect(object3);
		while ((GetIsEffectValid(efNext) == 1)) {
			if ((GetEffectType(efNext) == 62)) {
				int1 = (int1 + 1);
			}
			efNext = GetNextEffect(object3);
		}
	}
	if ((GetIsObjectValid(object5) == 1)) {
		efNext = GetFirstEffect(object5);
		while ((GetIsEffectValid(efNext) == 1)) {
			if ((GetEffectType(efNext) == 62)) {
				int1 = (int1 + 1);
			}
			efNext = GetNextEffect(object5);
		}
	}
	if ((int1 == 0)) {
		DonSpaceSuit();
	}
	else {
		RemoveDisguises();
	}
}
