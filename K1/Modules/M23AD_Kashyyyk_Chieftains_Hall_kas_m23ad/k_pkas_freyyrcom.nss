#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

int StartingConditional() {
	if ((GetComputerTalkGlobal() == 1) && (GetAskAboutComputerLocal() == 0)) {
		return 1;
	}
	else {
		return 0;
	}
}
