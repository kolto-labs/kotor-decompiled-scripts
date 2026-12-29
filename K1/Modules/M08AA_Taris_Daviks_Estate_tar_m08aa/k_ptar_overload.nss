#include "k_inc_utility"

void main() {
	string sTag = GetTag(OBJECT_SELF);
	DelayCommand(1.0, UT_OverloadConduit(sTag, 10.0, 1));
}
