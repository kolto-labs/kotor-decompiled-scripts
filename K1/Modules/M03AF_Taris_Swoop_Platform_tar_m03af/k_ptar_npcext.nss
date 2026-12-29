#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	if (((((!GetIsPC(oEntering)) && (!IsObjectPartyMember(oEntering))) && (GetTag(oEntering) != "Bastilla03")) && (GetTag(oEntering) != "Brejik031"))) {
		DestroyObject(oEntering, 0.0, 0, 0.0);
	}
}
