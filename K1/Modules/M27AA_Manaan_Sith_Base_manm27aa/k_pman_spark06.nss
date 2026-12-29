#include "k_inc_utility"

void main() {
	SetGlobalBoolean("MAN_SSPARK3", 1);
	DelayCommand(1.5, UT_OverloadConduit("spark3", 10.0, 1));
}
