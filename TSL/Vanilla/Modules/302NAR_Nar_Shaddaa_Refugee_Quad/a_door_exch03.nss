#include "k_inc_utility"

void main() {
	if ((!GetLocalBoolean(OBJECT_SELF, 55))) {
		object oNearestExchangeThug302_3 = GetNearestObjectByTag("ExchangeThug302_3", GetPartyLeader(), 1);
		object object4 = GetNearestObjectByTag("ExchangeThug302_3", GetPartyLeader(), 2);
		SetLocalBoolean(OBJECT_SELF, 55, 1);
		if (((GetStandardFaction(oNearestExchangeThug302_3) != 1) && (GetDistanceBetween(oNearestExchangeThug302_3, GetPartyLeader()) < 12.0))) {
			IncrementGlobalNumber("302_AngryExchangeThug", 2);
			AssignCommand(oNearestExchangeThug302_3, ClearAllActions());
			AssignCommand(object4, ClearAllActions());
			SetKeepStealthInDialog(1);
			ActionStartConversation(oNearestExchangeThug302_3, "thgyll02", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0);
			ChangeToStandardFaction(oNearestExchangeThug302_3, 1);
			ChangeToStandardFaction(object4, 1);
			DelayCommand(1.0, AssignCommand(oNearestExchangeThug302_3, ActionAttack(GetPartyLeader(), 0)));
			DelayCommand(1.0, AssignCommand(object4, ActionAttack(GetPartyLeader(), 0)));
		}
	}
}
