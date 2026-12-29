#include "k_inc_utility"

void main() {
	int int1 = GetGlobalBoolean("DAN_RAHASHIA_LIGHT");
	if ((int1 == 0)) {
		UT_LightSml(GetPCSpeaker());
		SetGlobalBoolean("DAN_RAHASHIA_LIGHT", 1);
	}
}
