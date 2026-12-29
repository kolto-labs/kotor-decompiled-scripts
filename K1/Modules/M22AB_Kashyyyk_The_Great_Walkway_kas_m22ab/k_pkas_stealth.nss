#include "k_inc_dan"

void main() {
	if ((IsObjectPartyMember(GetEnteringObject()) && HasNeverTriggered())) {
		AwardStealthXP(GetFirstPC());
		SetMaxStealthXP(1000);
		SetCurrentStealthXP(1000);
		DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
	}
}
