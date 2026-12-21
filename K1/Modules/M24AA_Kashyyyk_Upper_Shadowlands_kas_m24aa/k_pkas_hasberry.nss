#include "k_inc_utility"

int StartingConditional() {
	if ((GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "kas24_hortberr")) == 1)) {
		return 1;
	}
	return 0;
}
