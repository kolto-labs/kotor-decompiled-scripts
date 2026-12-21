#include "k_inc_utility"

void main() {
	if (((!IsStealthed(GetPartyLeader())) && (!GetLocalBoolean(OBJECT_SELF, 55)))) {
		object oNearestExchangeThug302_3 = GetNearestObjectByTag("ExchangeThug302_3", GetPartyLeader(), 1);
		SetLocalBoolean(OBJECT_SELF, 55, 1);
		if (((GetStandardFaction(oNearestExchangeThug302_3) != 1) && (GetDistanceToObject(oNearestExchangeThug302_3) < 12.0))) {
			IncrementGlobalNumber("302_AngryExchangeThug", 1);
			AssignCommand(oNearestExchangeThug302_3, ClearAllActions());
			SetKeepStealthInDialog(1);
			ActionStartConversation(oNearestExchangeThug302_3, "thgyll02", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0);
			ChangeToStandardFaction(oNearestExchangeThug302_3, 1);
			DelayCommand(1.0, AssignCommand(oNearestExchangeThug302_3, ActionAttack(GetPartyLeader(), 0)));
		}
	}
}
