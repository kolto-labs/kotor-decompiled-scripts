#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oEntering = GetEnteringObject();
	if (((GetIsPC(oEntering) == 0) && (IsObjectPartyMember(oEntering) == 0))) {
		DestroyObject(oEntering, 0.0, 0, 0.0);
		PlayMovie("5_8e");
	}
}
