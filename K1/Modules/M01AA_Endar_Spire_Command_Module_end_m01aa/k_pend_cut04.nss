// Byte code does not match

#include "k_inc_end"

 void sub4();

 void sub4() {
 	RemovePartyMember(0);
 }

 void main() {
 	if (IsObjectPartyMember(GetEnteringObject()) && HasNeverTriggered()) {
 		SetPartyLeader(0xFFFFFFFF);
 		DelayCommand(0.1, sub4());
 		AssignCommand(GetCutsceneObject(3), ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", ""));
 	}
 }
