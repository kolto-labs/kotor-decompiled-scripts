#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oAreaObject;
	string string1;
	object oRedRakata412 = GetObjectByTag("RedRakata412", 0);
	object oBlackRakata412 = GetObjectByTag("BlackRakata412", 0);
	oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
	while (GetIsObjectValid(oAreaObject)) {
		string1 = GetTag(oAreaObject);
		if ((((string1 == "unk41_assaultdrd") || (string1 == "unk41_sithtroop")) || (string1 == "sithguard411"))) {
			ChangeToStandardFaction(oAreaObject, 1);
			if (((GetGlobalNumber("unk_redtemple") == 1) && (string1 != "unk41_sithtroop"))) {
				AssignCommand(oAreaObject, ActionAttack(oRedRakata412, 0));
			}
			else {
				if ((string1 != "unk41_sithtroop")) {
					AssignCommand(oAreaObject, ActionAttack(oBlackRakata412, 0));
				}
				else {
					AssignCommand(oAreaObject, ActionAttack(GetFirstPC(), 0));
				}
			}
		}
		oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
	}
	if ((GetGlobalNumber("unk_redtemple") == 1)) {
		DelayCommand(5.0, ApplyEffectToObject(0, EffectDeath(0, 1), oRedRakata412, 0.0));
	}
	else {
		DelayCommand(5.0, ApplyEffectToObject(0, EffectDeath(0, 1), oBlackRakata412, 0.0));
	}
}
