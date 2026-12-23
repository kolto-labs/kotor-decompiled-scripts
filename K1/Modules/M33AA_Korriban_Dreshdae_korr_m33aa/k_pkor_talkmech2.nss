#include "k_inc_utility"

// Prototypes
void sub2(object objectParam1, int intParam2);
void sub1(int intParam1);

void sub2(object objectParam1, int intParam2) {
	if (GetIsObjectValid(objectParam1)) {
		if (((intParam2 == 1) || (intParam2 == 0))) {
			SetLocalBoolean(objectParam1, SW_PLOT_HAS_TALKED_TO, intParam2);
		}
	}
}

void sub1(int intParam1) {
	sub2(OBJECT_SELF, intParam1);
}

void main() {
	sub1(1);
}
