#include "k_inc_utility"

// Prototypes
object sub2(object objectParam1, string stringParam2);
void sub1(object objectParam1);

object sub2(object objectParam1, string stringParam2) {
	if ((GetIsObjectValid(objectParam1) && (stringParam2 != ""))) {
		location location1 = GetLocation(objectParam1);
		DestroyObject(objectParam1, 0.0, 1, 0.0);
		return CreateObject(1, stringParam2, location1, 0);
	}
	else {
		return OBJECT_INVALID;
	}
}

void sub1(object objectParam1) {
	sub2(objectParam1, "tar04_rakghoul");
}

void main() {
	SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
	sub1(GetObjectByTag("republicso", 0));
}
