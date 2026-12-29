#include "k_inc_end"

void main() {
	object object1 = GetItemActivator();
	string sTag = GetTag(GetItemActivated());
	if ((IsObjectPartyMember(object1) && ((sTag == "G_I_MEDEQPMNT02") || (sTag == "g_i_medeqpmnt01"))) && (GetTraskState() == TRASK_MUST_MEDPACK)) {
		SetTraskState(TRASK_DEFAULT);
	}
}
