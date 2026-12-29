#include "k_inc_utility"

void main() {
	SetGlobalBoolean("MAN_SSPARK1", 1);
	DelayCommand(1.5, UT_OverloadConduit("spark1a", 10.0, 1));
	DelayCommand(1.5, UT_OverloadConduit("spark1b", 10.0, 1));
}
