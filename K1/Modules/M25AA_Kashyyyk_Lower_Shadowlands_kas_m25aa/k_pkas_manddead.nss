#include "k_inc_utility"
#include "k_inc_generic"

int StartingConditional() {
	object oSpeaker = GetPCSpeaker();
	if (GetIsObjectValid(GetItemPossessedBy(oSpeaker, "kas25_mandhelmet"))) {
		return 1;
	}
	else {
		return 0;
	}
}
