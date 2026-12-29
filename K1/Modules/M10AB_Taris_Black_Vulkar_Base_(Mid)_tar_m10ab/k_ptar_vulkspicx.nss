#include "k_inc_util_old"

void sub1(object objectParam1, int intParam2);

void sub1(object objectParam1, int intParam2) {
	ActionForceMoveToObject(objectParam1, intParam2, 1.0, 30.0);
	ActionDoCommand(SetCommandable(1, OBJECT_SELF));
	SetCommandable(0, OBJECT_SELF);
}

void main() {
	AssignCommand(GetObjectByTag("VulkarMech04", 0), sub1(GetObjectByTag("JunkyEscape", 0), 1));
	DelayCommand(15.0, DestroyObject(GetObjectByTag("VulkarMech04", 0), 0.0, 0, 0.0));
}
