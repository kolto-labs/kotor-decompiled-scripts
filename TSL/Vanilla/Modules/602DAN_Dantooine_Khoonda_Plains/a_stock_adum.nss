#include "k_inc_tres_old"

void main() {
	if ((GetLocalBoolean(OBJECT_SELF, 58) == 0)) {
		SetLocalBoolean(OBJECT_SELF, 58, 1);
		int nItemLevel;
		int nBundleMarker;
		int nStackSize = 1;
		string sItemTemplate = GetTreasureNormal((Random(15) + 1), 110);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("store_adum", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(15) + 1), 120);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("store_adum", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(15) + 1), 130);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("store_adum", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(15) + 1), 200);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("store_adum", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(15) + 1), 200);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("store_adum", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(20) + 1), 310);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("store_adum", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(20) + 1), 320);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("store_adum", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(20) + 1), 330);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("store_adum", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(20) + 1), 300);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("store_adum", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(20) + 1), 300);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("store_adum", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(20) + 1), 300);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("store_adum", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(15) + 1), 400);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("store_adum", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(15) + 1), 400);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("store_adum", 0), nStackSize, 0);
		nItemLevel;
		while ((nItemLevel < 21)) {
			{
				string string15 = GetTreasureNormal(nItemLevel, 100);
				if ((nItemLevel < 10)) {
				nStackSize = (Random(2) + 1);
				}
				else {
				nStackSize = 1;
				}
				if (((nBundleMarker = FindSubString(string15, "[")) >= 0)) {
				nStackSize = StringToInt(GetSubString(string15, (nBundleMarker + 1), 4));
				sItemTemplate = GetSubString(string15, 0, nBundleMarker);
				}
				else {
				sItemTemplate = string15;
				}
				CreateItemOnObject(sItemTemplate, GetObjectByTag("store_adum", 0), nStackSize, 0);
			}
			(nItemLevel++);
		}
	}
}
