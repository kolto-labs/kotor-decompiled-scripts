#include "k_inc_utility"

void main() {
	int nBool = GetGlobalBoolean("DAN_RAHASHIA_DARK");
	if (nBool == 0) {
		UT_DarkSml(GetPCSpeaker());
		SetGlobalBoolean("DAN_RAHASHIA_DARK", 1);
	}
}
