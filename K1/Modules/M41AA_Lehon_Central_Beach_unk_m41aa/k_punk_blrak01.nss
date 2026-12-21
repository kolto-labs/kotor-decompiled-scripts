#include "k_inc_unk"

void main() {
	object oAreaObject;
	SetGlobalBoolean("Unk_BlackRakata", 1);
	oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
	while (GetIsObjectValid(oAreaObject)) {
		if ((FindSubString(GetTag(oAreaObject), "blackrakata") >= 0)) {
			UNK_MarkForCleanup(oAreaObject);
		}
		oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
	}
	StartNewModule("unk_m43aa", "unk43_sw43aa08", "", "", "", "", "", "");
}
