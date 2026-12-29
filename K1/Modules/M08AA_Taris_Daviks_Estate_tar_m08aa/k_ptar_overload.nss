#include "k_inc_utility"

void main() {
	string string1 = GetTag(OBJECT_SELF);
	DelayCommand(1.0, UT_OverloadConduit(string1, 10.0, 1));
}
