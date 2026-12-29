#include "k_inc_dan"

void main() {
	if ((IsObjectPartyMember(GetEnteringObject()) == 1)) {
		AwardStealthXP(GetFirstPC());
		DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
	}
}
