#include "k_inc_tat"

int StartingConditional() {
	if (((GetPlayerSaidNoHuntLocal() == 1) && (GetPlayerSaidYesHuntLocal() == 0))) {
		return 1;
	}
	else {
		return 0;
	}
}
