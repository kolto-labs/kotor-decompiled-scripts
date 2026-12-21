#include "k_inc_utility"

// Prototypes
void sub1(object objectParam1, int intParam2);

void sub1(object objectParam1, int intParam2) {
	ActionForceMoveToObject(objectParam1, intParam2, 1.0, 30.0);
	ActionDoCommand(SetCommandable(1, OBJECT_SELF));
	SetCommandable(0, OBJECT_SELF);
}

void main() {
	AssignCommand(GetObjectByTag("OutcastWoman043", 0), sub1(GetObjectByTag("tar04_hendartent", 0), 0));
}
