#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oTar10_dockdoor = GetObjectByTag("tar10_dockdoor", 0);
	object object3 = OBJECT_SELF;
	object oTar10_wpbaydoor = GetObjectByTag("tar10_wpbaydoor", 0);
	SetGlobalBoolean("tar_ramdroid", 1);
	if (GetIsObjectValid(oTar10_dockdoor)) {
		Db_PostString("RAMMING SPEED!", 5, 5, 5.0);
		ClearAllActions();
		ActionMoveToObject(oTar10_wpbaydoor, 1, 1.0);
		ActionDoCommand(AssignCommand(oTar10_dockdoor, ActionOpenDoor(oTar10_dockdoor)));
		ActionDoCommand(ApplyEffectToObject(0, EffectDeath(0, 1), object3, 0.0));
		SetCommandable(0, object3);
	}
}
