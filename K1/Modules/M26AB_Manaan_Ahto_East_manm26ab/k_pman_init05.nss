#include "k_inc_man_old"

void main() {
	object oEntering = GetEnteringObject();
	if ((IsObjectPartyMember(oEntering) && HasNeverTriggered())) {
		AssignCommand(GetObjectByTag("man26_sithbuy", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", "", 0));
	}
}
