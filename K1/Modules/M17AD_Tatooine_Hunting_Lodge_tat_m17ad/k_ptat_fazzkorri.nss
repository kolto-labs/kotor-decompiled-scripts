#include "k_inc_tat"

int StartingConditional() {
	if (((GetGlobalNumber("kor_Final_Test") > 3) && (GetFazzaSaidKorribanLocal() == 0))) {
		SetFazzaSaidKorribanLocal(1);
		return 1;
	}
	else {
		return 0;
	}
}
