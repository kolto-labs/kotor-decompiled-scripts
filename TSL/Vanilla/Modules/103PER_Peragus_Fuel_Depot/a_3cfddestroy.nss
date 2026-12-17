#include "k_inc_utility"

void main() {
	object oBlastDoor = GetObjectByTag("BlastDoor", 0);
	object o3CFDBroke = GetObjectByTag("3CFDBroke", 0);
	object oCylinder1 = GetObjectByTag("Cylinder1", 0);
	object oCylinder2 = GetObjectByTag("Cylinder2", 0);
	effect efVisual = EffectVisualEffect(4034, 0);
	if (GetIsObjectValid(o3CFDBroke)) {
		DelayCommand(0.7, ApplyEffectToObject(2, efVisual, o3CFDBroke, 0.0));
		DelayCommand(0.7, ApplyEffectToObject(2, efVisual, oCylinder1, 0.0));
		DelayCommand(0.7, ApplyEffectToObject(2, efVisual, oCylinder2, 0.0));
		DelayCommand(2.7, DestroyObject(o3CFDBroke, 0.0, 0, 0.0, 0));
		DelayCommand(2.8, DestroyObject(oCylinder1, 0.0, 0, 0.0, 0));
		DelayCommand(2.8, DestroyObject(oCylinder2, 0.0, 0, 0.0, 0));
		DelayCommand(2.8, DestroyObject(oCylinder2, 0.0, 0, 0.0, 0));
	}
	SetLocked(oBlastDoor, 0);
	DelayCommand(0.7, AssignCommand(oBlastDoor, ActionOpenDoor(oBlastDoor)));
}
