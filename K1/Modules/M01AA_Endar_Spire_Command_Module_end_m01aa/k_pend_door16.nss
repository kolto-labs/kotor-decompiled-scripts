// Byte code does not match

#include "k_inc_end"

 void main() {
 	if (HasNeverTriggered()) {
 		SetTraskWillInitiate(0);
 		SetTraskState(TRASK_DEFAULT);
 		ExecuteScript("k_pman_npcstop", GetTrask(), 0xFFFFFFFF);
 		if (GetDistanceBetween(GetTrask(), GetFirstPC()) > 10.0) {
 			SetCommandable(1, GetFirstPC());
 			SetCommandable(1, GetTrask());
 			SetPartyLeader(0xFFFFFFFF);
 			SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
 			DelayCommand(0.1, SetGlobalFadeIn(0.0, 0.5, 0.0, 0.0, 0.0));
 		}
 		NoClicksFor(0.4);
 		DelayCommand(0.2, AssignCommand(GetObjectByTag("end_jedicut", 0), ActionStartConversation(GetFirstPC(), "", 0, 1, 0, "", "", "", "", "", "")));
 	}
 }
