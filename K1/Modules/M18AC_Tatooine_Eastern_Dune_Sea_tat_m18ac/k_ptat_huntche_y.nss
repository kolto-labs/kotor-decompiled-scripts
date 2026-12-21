#include "k_inc_tat"

int StartingConditional() {
	if ((GetPlayerSaidYesHuntLocal() == 1)) {
		return 1;
	}
	else {
		return 0;
	}
}
