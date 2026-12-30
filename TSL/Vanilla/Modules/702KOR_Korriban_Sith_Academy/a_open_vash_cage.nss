#include "k_inc_treas_k2"

void main() {
	object oCage = GetObjectByTag("cage_jedi");
	if (!GetLocalBoolean(oCage, 40)) {
		SetLocalBoolean(oCage, 40, TRUE);
		int i = 1;
		string sLSpart = "lspart0";
		string sItem;
		string sString = GetScriptStringParameter();
		object oItem = OBJECT_SELF;
		object oRecipient;
		if(sString != "") oRecipient = GetObjectByTag(sString);
		else oRecipient = GetPartyLeader();
		if(GetJournalEntry("LightsaberQuest") < 40)
		{
			for(i; GetIsObjectValid(oItem); i++)
			{
				sItem = sLSpart + IntToString(i);
				oItem = GetItemPossessedBy (GetPartyLeader(),sItem);
			}
			AddJournalQuestEntry("LightsaberQuest",10*i);
		}
		else sItem = GetTreasureSpecific(13, 140);
		CreateItemOnObject( sItem, oRecipient, 1 );
	}
}
