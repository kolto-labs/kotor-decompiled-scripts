#include "k_inc_tat_combat"

void main() {
	object oEntering = GetEnteringObject();
	if (((GetTag(oEntering) == "tat18_tusken03") || (GetTag(oEntering) == "tat18_tusken04"))) {
		object oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
		while ((GetIsObjectValid(oAreaObject) == 1)) {
			if (((((GetTag(oAreaObject) == "tat18_13craw1_01") || (GetTag(oAreaObject) == "tat18_13craw1_02")) || (GetTag(oAreaObject) == "tat18_13craw1_03")) || (GetTag(oAreaObject) == "tat18_13craw2_01"))) {
				ChangeToStandardFaction(oAreaObject, 2);
				AssignCommand(oAreaObject, ClearAllActions());
				AssignCommand(oAreaObject, GN_DetermineCombatRound(OBJECT_INVALID));
			}
			oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
		}
		DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
	}
}
