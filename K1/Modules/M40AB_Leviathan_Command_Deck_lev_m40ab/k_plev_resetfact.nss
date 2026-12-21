#include "k_inc_generic_v1"
#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
	while (GetIsObjectValid(oAreaObject)) {
		if ((!IsObjectPartyMember(oAreaObject))) {
			if ((GetStandardFaction(oAreaObject) == 4)) {
				ChangeToStandardFaction(oAreaObject, 1);
				DelayCommand(0.5, AssignCommand(oAreaObject, GN_DetermineCombatRound(OBJECT_INVALID)));
			}
			else {
				if (((GetTag(oAreaObject) == "assaultdrd") && (GetStandardFaction(oAreaObject) == 2))) {
					Db_PostString("CHANGING DROID FACTION", 5, 5, 5.0);
					DelayCommand(1.0, ChangeToStandardFaction(oAreaObject, 6));
					DelayCommand(0.5, AssignCommand(oAreaObject, GN_DetermineCombatRound(OBJECT_INVALID)));
				}
			}
		}
		oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
	}
}
