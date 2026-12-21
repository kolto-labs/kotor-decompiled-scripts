#include "k_inc_tat"

int StartingConditional() {
	return ((GetHasSpell(6, GetPCSpeaker()) || GetHasSpell(14, GetPCSpeaker())) && (GetYukalPersuadeLocal() == 0));
}
