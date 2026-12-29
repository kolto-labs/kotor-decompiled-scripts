#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

void main() {
	object oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
	SetPoacherJobLocal(1);
	while (GetIsObjectValid(oAreaObject)) {
		if (GetTag(oAreaObject) == "kas24_tach") {
			ChangeToStandardFaction(oAreaObject, 1);
		}
		oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
	}
}
