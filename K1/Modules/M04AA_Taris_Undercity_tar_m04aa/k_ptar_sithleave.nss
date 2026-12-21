#include "k_inc_utility"

// Prototypes
void sub1(object objectParam1, int intParam2);

void sub1(object objectParam1, int intParam2) {
	ActionForceMoveToObject(objectParam1, intParam2, 1.0, 30.0);
	ActionDoCommand(SetCommandable(1, OBJECT_SELF));
	SetCommandable(0, OBJECT_SELF);
}

void main() {
	object oTar04_hendarstop = GetObjectByTag("tar04_hendarstop", 0);
	AssignCommand(GetObjectByTag("tar04_sithcomm0", 0), sub1(oTar04_hendarstop, 0));
	DelayCommand(24.0, DestroyObject(GetObjectByTag("tar04_sithcomm0", 0), 0.0, 0, 0.0));
	AssignCommand(GetObjectByTag("tar04_sithtrooper0", 0), sub1(oTar04_hendarstop, 0));
	DelayCommand(24.0, DestroyObject(GetObjectByTag("tar04_sithtrooper0", 0), 0.0, 0, 0.0));
	AssignCommand(GetObjectByTag("tar04_sithtrooper0", 1), sub1(oTar04_hendarstop, 0));
	DelayCommand(24.0, DestroyObject(GetObjectByTag("tar04_sithtrooper0", 1), 0.0, 0, 0.0));
}
