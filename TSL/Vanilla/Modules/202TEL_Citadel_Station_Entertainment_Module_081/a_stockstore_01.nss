#include "k_inc_treas_k2"

void main() {
	if ((GetLocalBoolean(OBJECT_SELF, 58) == 0)) {
		SetLocalBoolean(OBJECT_SELF, 58, 1);
		int nItemLevel;
		int nBundleMarker;
		int nStackSize = 1;
		string sItemTemplate = GetTreasureNormal((Random(15) + 1), 100);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("m_202_001", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(15) + 1), 245);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("m_202_001", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(15) + 1), 100);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("m_202_001", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(15) + 1), 200);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("m_202_001", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(15) + 1), 200);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("m_202_001", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(15) + 1), 300);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("m_202_001", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(15) + 1), 300);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("m_202_001", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(15) + 1), 400);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("m_202_001", 0), nStackSize, 0);
		sItemTemplate = GetTreasureNormal((Random(15) + 1), 400);
		CreateItemOnObject(sItemTemplate, GetObjectByTag("m_202_001", 0), nStackSize, 0);
		nItemLevel;
		while ((nItemLevel < 25)) {
			{
				string string11 = GetTreasureNormal(nItemLevel, 0);
				if ((nItemLevel < 10)) {
				nStackSize = (Random(2) + 1);
				}
				else {
				nStackSize = 1;
				}
				if (((nBundleMarker = FindSubString(string11, "[")) >= 0)) {
				nStackSize = StringToInt(GetSubString(string11, (nBundleMarker + 1), 4));
				sItemTemplate = GetSubString(string11, 0, nBundleMarker);
				}
				else {
				sItemTemplate = string11;
				}
				CreateItemOnObject(sItemTemplate, GetObjectByTag("m_202_001", 0), nStackSize, 0);
			}
			(nItemLevel++);
		}
	}
}
