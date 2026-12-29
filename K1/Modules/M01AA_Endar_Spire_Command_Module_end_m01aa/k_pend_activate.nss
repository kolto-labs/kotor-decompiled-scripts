#include "k_inc_end"

void main() {
	object object1 = GetItemActivator();
	string string1 = GetTag(GetItemActivated());
	if (((IsObjectPartyMember(object1) && ((string1 == "G_I_MEDEQPMNT02") || (string1 == "g_i_medeqpmnt01"))) && (GetTraskState() == TRASK_MUST_MEDPACK))) {
		SetTraskState(TRASK_DEFAULT);
	}
}
