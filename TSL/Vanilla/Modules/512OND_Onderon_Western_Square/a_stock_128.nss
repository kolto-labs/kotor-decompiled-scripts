#include "k_inc_quest_hk_old"

void main() {
	if ((GetLocalBoolean(OBJECT_SELF, 58) == 0)) {
		SetLocalBoolean(OBJECT_SELF, 58, 1);
		int nItemLevel;
		int nBundleMarker;
		int nStackSize = 1;
		string sItemTemplate;
		GiveHKPart("store_128");
		nItemLevel;
		while ((nItemLevel < 20)) {
			{
				string string2 = GetTreasureNormal(nItemLevel, 500);
				if ((nItemLevel < 10)) {
				nStackSize = (Random(2) + 1);
				}
				else {
				nStackSize = 1;
				}
				if (((nBundleMarker = FindSubString(string2, "[")) >= 0)) {
				nStackSize = StringToInt(GetSubString(string2, (nBundleMarker + 1), 4));
				sItemTemplate = GetSubString(string2, 0, nBundleMarker);
				}
				else {
				sItemTemplate = string2;
				}
				CreateItemOnObject(sItemTemplate, GetObjectByTag("store_128", 0), nStackSize, 0);
			}
			(nItemLevel++);
		}
	}
}
