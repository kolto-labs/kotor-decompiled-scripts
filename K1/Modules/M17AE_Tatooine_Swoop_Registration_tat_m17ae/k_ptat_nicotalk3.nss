#include "k_inc_tat_old"

int StartingConditional() {
	if (((GetCelisNicoInfoLocal() == 1) && (GetNicoTalkTimesSubstituteLocal() == 1))) {
		return 1;
	}
	else {
		return 0;
	}
}
