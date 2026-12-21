#include "k_inc_treas_k2"

void main() {
	if ((GetLocalBoolean(OBJECT_SELF, 58) == 0)) {
		SetLocalBoolean(OBJECT_SELF, 58, 1);
		int nItemLevel = 6;
		int nBundleMarker;
		int nStackSize = 1;
		string sItemTemplate = GetTreasureNormal((Random(5) + 5), 440);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("store_daraala", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(5) + 9), 440);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("store_daraala", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(5) + 13), 440);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("store_daraala", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(5) + 13), 244);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("store_daraala", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(5) + 13), 244);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("store_daraala", 0), nStackSize, 0);
		nItemLevel;
		while ((nItemLevel < 21)) {
			{
				string string7 = GetTreasureNormal(nItemLevel, 240);
				if ((nItemLevel < 10)) {
				nStackSize = (Random(2) + 1);
				}
				else {
				nStackSize = 1;
				}
				if (((nBundleMarker = FindSubString(string7, "[")) >= 0)) {
				nStackSize = StringToInt(GetSubString(string7, (nBundleMarker + 1), 4));
				sItemTemplate = GetSubString(string7, 0, nBundleMarker);
				}
				else {
				sItemTemplate = string7;
				}
				CreateItemOnObject(sItemTemplate, GetObjectByTag("store_daraala", 0), nStackSize, 0);
			}
			(nItemLevel++);
		}
	}
}
