#include "k_inc_tres_old"

void main() {
	if ((GetLocalBoolean(OBJECT_SELF, 58) == 0)) {
		SetLocalBoolean(OBJECT_SELF, 58, 1);
		int nItemLevel;
		int nBundleMarker;
		int nStackSize = 1;
		string sItemTemplate;
		string string2;
		nItemLevel;
		while ((nItemLevel < 20)) {
			if ((nItemLevel > 10)) {
				sItemTemplate = GetTreasureNormal(nItemLevel, 400);
			}
			else {
				sItemTemplate = GetTreasureNormal(nItemLevel, 0);
			}
			if (((nBundleMarker = FindSubString(sItemTemplate, "[")) >= 0)) {
				nStackSize = StringToInt(GetSubString(sItemTemplate, (nBundleMarker + 1), 4));
				string2 = GetSubString(sItemTemplate, 0, nBundleMarker);
			}
			else {
				string2 = sItemTemplate;
			}
			CreateItemOnObject(string2, GetObjectByTag("store_geg", 0), nStackSize, 0);
			(nItemLevel++);
		}
	}
}
