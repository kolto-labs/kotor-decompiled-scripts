#include "k_inc_utility"

void main() {
	object oAreaObject;
	int nLen;
	switch (GetGlobalNumber("711KOR_Vision_Track")) {
		case 1:
			UT_DarkHigh(GetPCSpeaker());
			IncrementGlobalNumber("711KOR_Vision_Track", 1);
			AurPostString(("Vision Track - " + IntToString(GetGlobalNumber("711KOR_Vision_Track"))), 5, 5, 2.0);
			oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
			nLen = GetStringLength("g_repsold");
			while (GetIsObjectValid(oAreaObject)) {
				if ((GetStringLeft(GetTag(oAreaObject), nLen) == "g_repsold")) {
					DestroyObject(oAreaObject, 0.0, 0, 0.0, 0);
				}
				oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
			}
			break;
	}
}
