#include "k_inc_utility"

int StartingConditional() {
	if ((GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "tat18_dragonprl")) == 1)) {
		return 1;
	}
	else {
		return 0;
	}
}
