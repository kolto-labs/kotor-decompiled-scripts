#include "k_inc_kas"

int StartingConditional() {
	if (((GetGlobalNumber("kor_Final_Test") > 3) && (GetEliSaidKorribanLocal() == 0))) {
		SetEliSaidKorribanLocal(1, OBJECT_SELF);
		return 1;
	}
	else {
		return 0;
	}
}
