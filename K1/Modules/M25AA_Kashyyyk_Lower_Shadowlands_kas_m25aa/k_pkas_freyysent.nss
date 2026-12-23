#include "k_inc_kas"

int StartingConditional() {
	if (GetFreyyrJobLocal(GetArea(OBJECT_SELF))) {
		return 1;
	}
	else {
		return 0;
	}
}
