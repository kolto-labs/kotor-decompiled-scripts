#include "k_inc_utility"

int StartingConditional() {
	if ((GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "tat20aa_westmap")) == 0)) {
		return 1;
	}
	return 0;
}
