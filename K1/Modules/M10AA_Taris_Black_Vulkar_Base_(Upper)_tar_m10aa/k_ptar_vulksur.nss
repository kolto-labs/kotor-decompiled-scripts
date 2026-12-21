#include "k_inc_utility"

// Prototypes
void sub1(object objectParam1, int intParam2);

void sub1(object objectParam1, int intParam2) {
	ActionForceMoveToObject(objectParam1, intParam2, 1.0, 30.0);
	ActionDoCommand(SetCommandable(1, OBJECT_SELF));
	SetCommandable(0, OBJECT_SELF);
}

void main() {
	object object1 = OBJECT_SELF;
	DelayCommand(6.0, DestroyObject(object1, 0.0, 0, 0.0));
	sub1(GetObjectByTag("tar10_sw10aa", 0), 1);
}
