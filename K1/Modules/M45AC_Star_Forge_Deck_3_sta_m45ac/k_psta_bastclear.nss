#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(1);
	object oPartyMember = GetPartyMemberByIndex(2);
	if (GetIsObjectValid(oNPC)) {
		AssignCommand(oNPC, ClearAllEffects());
	}
	if (GetIsObjectValid(oPartyMember)) {
		AssignCommand(oNPC, ClearAllEffects());
	}
}
