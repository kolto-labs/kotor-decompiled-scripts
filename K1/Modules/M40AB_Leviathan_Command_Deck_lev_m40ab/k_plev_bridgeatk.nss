#include "k_inc_utility"

void main() {
	object oAreaObject;
	ChangeToStandardFaction(OBJECT_SELF, 1);
	oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
	while (GetIsObjectValid(oAreaObject)) {
		if ((GetTag(oAreaObject) == "lev40_saulguard")) {
			ChangeToStandardFaction(oAreaObject, 1);
		}
		oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
	}
	SetPlotFlag(GetObjectByTag("carth", 0), 1);
	SetPlotFlag(GetObjectByTag("bastila", 0), 1);
}
