#include "k_inc_utility"

void main() {
	SetGlobalBoolean("MAN_SSPARK2", 1);
	DelayCommand(1.5, UT_OverloadConduit("spark2", 10.0, 1));
}
