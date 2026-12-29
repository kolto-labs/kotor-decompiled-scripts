#include "k_inc_utility"

void main() {
	if ((!GetLocalBoolean(OBJECT_SELF, 50))) {
		UT_LightMed(GetPCSpeaker());
	}
}
