#include "k_inc_tat"

int StartingConditional() {
	if (((GetGlobalNumber("kor_Final_Test") > 3) && (GetGreetaSaidKorribanLocal() == 0))) {
		SetGreetaSaidKorribanLocal(1);
		return 1;
	}
	else {
		return 0;
	}
}
