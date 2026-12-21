#include "k_inc_utility"

void main() {
	if ((!GetLocalBoolean(OBJECT_SELF, 50))) {
		UT_DarkSml(GetPCSpeaker());
		SetLocalBoolean(OBJECT_SELF, 50, 1);
	}
}
