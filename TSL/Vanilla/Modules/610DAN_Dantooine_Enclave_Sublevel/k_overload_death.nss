#include "k_inc_switch"
#include "k_inc_utility"

void main() {
	ActionDoCommand(UT_OverloadConduit(GetTag(OBJECT_SELF), 5.0, 1));
	DestroyObject(OBJECT_SELF, 0.0, 0, 0.0, 0);
}
