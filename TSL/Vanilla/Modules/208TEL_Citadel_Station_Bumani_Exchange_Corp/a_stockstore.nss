#include "k_inc_tres_old"

void StockHKPartOnSelf(string sRequestedRecipient) {
	int nPartIndex = 1;
	string sPartPrefix = "hkpart0";
	string sPartResRef;
	string sRecipientTag = "";
	object oPart = OBJECT_SELF;
	object oRecipient;
	if ((sRecipientTag != "")) {
		oRecipient = GetObjectByTag(sRecipientTag, 0);
	}
	else {
		oRecipient = OBJECT_SELF;
	}
	if ((GetJournalEntry("RebuildHK47") < 80)) {
		nPartIndex;
		while (GetIsObjectValid(oPart)) {
			sPartResRef = (sPartPrefix + IntToString(nPartIndex));
			oPart = GetItemPossessedBy(GetPartyLeader(), sPartResRef);
			(nPartIndex++);
		}
	}
	CreateItemOnObject(sPartResRef, oRecipient, 1, 0);
}

void main() {
	if ((GetLocalBoolean(OBJECT_SELF, 58) == 0)) {
		SetLocalBoolean(OBJECT_SELF, 58, 1);
		int nItemLevel;
		int nBundleMarker;
		int nStackSize = 1;
		string sItemTemplate;
		object oM_chano = GetObjectByTag("m_chano", 0);
		StockHKPartOnSelf("m_chano");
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
				CreateItemOnObject(sItemTemplate, oM_chano, nStackSize, 0);
			}
			(nItemLevel++);
		}
	}
}
