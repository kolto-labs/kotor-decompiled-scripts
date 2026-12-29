#include "k_inc_dan"

void main() {
	if ((IsObjectPartyMember(GetEnteringObject()) == 1)) {
		AwardStealthXP(GetFirstPC());
		SetMaxStealthXP(5000);
		SetCurrentStealthXP(5000);
		DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
	}
}
