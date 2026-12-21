#include "k_inc_utility"
#include "k_inc_generic_v1"

void main() {
	object oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
	while (GetIsObjectValid(oAreaObject)) {
		if ((!IsObjectPartyMember(oAreaObject))) {
			ChangeToStandardFaction(oAreaObject, 1);
			AssignCommand(oAreaObject, GN_DetermineCombatRound(OBJECT_INVALID));
		}
		oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
	}
	SetGlobalBoolean("TAR_BEKSHOSTILE", 1);
}
