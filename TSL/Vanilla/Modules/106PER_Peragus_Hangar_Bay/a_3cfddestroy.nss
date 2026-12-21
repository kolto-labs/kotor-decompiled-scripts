#include "k_inc_utility"

// Prototypes
void sub1(object objectParam1, int intParam2);

void sub1(object objectParam1, int intParam2) {
	location location1 = GetLocation(objectParam1);
	effect efVisual = EffectVisualEffect(intParam2, 0);
	effect effect3 = EffectVisualEffect(1044, 0);
	ApplyEffectAtLocation(0, efVisual, location1, 0.0);
	DelayCommand(0.1, ApplyEffectAtLocation(0, effect3, location1, 0.0));
	DelayCommand(0.1, DestroyObject(objectParam1, 0.0, 1, 0.0, 0));
}

void main() {
	object oBlastDoor = GetObjectByTag("BlastDoor", 0);
	object o3CFDBroke = GetObjectByTag("3CFDBroke", 0);
	object oCylinder1 = GetObjectByTag("Cylinder1", 0);
	object oCylinder2 = GetObjectByTag("Cylinder2", 0);
	if (GetIsObjectValid(o3CFDBroke)) {
		object oInvItem = GetFirstItemInInventory(oCylinder1);
		while (GetIsObjectValid(oInvItem)) {
			DestroyObject(oInvItem, 0.0, 0, 0.0, 0);
			oInvItem = GetNextItemInInventory(oCylinder1);
		}
		oInvItem = GetFirstItemInInventory(oCylinder2);
		while (GetIsObjectValid(oInvItem)) {
			DestroyObject(oInvItem, 0.0, 0, 0.0, 0);
			oInvItem = GetNextItemInInventory(oCylinder2);
		}
		DelayCommand(0.7, sub1(o3CFDBroke, 3003));
		DelayCommand(0.8, sub1(oCylinder1, 4034));
		DelayCommand(0.8, sub1(oCylinder2, 4034));
	}
	SetLocked(oBlastDoor, 0);
	DelayCommand(0.7, AssignCommand(oBlastDoor, ActionOpenDoor(oBlastDoor)));
}
