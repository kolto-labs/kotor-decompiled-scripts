#include "k_inc_utility"

void main() {
	int nBool = GetGlobalBoolean("DAN_RAHASHIA_LIGHT");
	if (nBool == 0) {
		UT_LightSml(GetPCSpeaker());
		SetGlobalBoolean("DAN_RAHASHIA_LIGHT", 1);
	}
}
