#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	if ((IsObjectPartyMember(oEntering) || GetIsPC(oEntering))) {
		AssignCommand(oEntering, ActionJumpToObject(GetObjectByTag("tar05_swtrash1", 0), 1));
	}
}
