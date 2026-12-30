#include "k_inc_utility"

void main() {
	object oNearestExchangeThug302_3 = GetNearestObjectByTag("ExchangeThug302_3", GetPartyMemberByIndex(0), 1);
	if (GetIsObjectValid(oNearestExchangeThug302_3)) {
		if (((GetStandardFaction(oNearestExchangeThug302_3) != 1) && (GetDistanceToObject(oNearestExchangeThug302_3) < 12.0))) {
			SetKeepStealthInDialog(1);
			IncrementGlobalNumber("302_AngryExchangeThug", 1);
			AssignCommand(oNearestExchangeThug302_3, ClearAllActions());
			DelayCommand(1.0, AssignCommand(oNearestExchangeThug302_3, ActionStartConversation(GetFirstPC(), "thgyll02", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
		}
	}
}
