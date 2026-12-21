#include "k_inc_utility"

void main() {
	int int1 = GetGlobalBoolean("DAN_RAHASHIA_DARK");
	if ((int1 == 0)) {
		UT_DarkSml(GetPCSpeaker());
		SetGlobalBoolean("DAN_RAHASHIA_DARK", 1);
	}
}
