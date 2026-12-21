#include "k_inc_utility"

void main() {
	ActionTakeItem(GetObjectByTag("RakghoulSerum", 0), GetPCSpeaker());
	SetGlobalNumber("Tar_RakSerum", 2);
	UT_DarkSml(GetPCSpeaker());
}
