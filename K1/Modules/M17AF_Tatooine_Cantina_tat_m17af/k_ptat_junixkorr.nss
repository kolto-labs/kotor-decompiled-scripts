#include "k_inc_tat"

int StartingConditional() {
	if (((GetGlobalNumber("kor_Final_Test") > 3) && (GetJunixSaidKorribanLocal() == 0))) {
		SetJunixSaidKorribanLocal(1);
		return 1;
	}
	else {
		return 0;
	}
}
