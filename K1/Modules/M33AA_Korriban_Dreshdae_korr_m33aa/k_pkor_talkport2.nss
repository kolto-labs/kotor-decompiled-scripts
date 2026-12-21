#include "k_inc_utility"
#include "k_inc_kor33"

int StartingConditional() {
	if (((!GetPortAuthorityTalkedToLocal()) && (!GetLooksLikeJedi()))) {
		return 1;
	}
	return 0;
}
