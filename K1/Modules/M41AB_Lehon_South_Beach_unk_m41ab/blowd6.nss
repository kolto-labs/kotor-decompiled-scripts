#include "k_inc_unk"

void main() {
	object oEntering = GetEnteringObject();
	if ((GetIsObjectValid(oEntering) == 1)) {
		Db_PostString("object valid", 5, 5, 5.0);
	}
	AssignCommand(GetObjectByTag("bb6", 0), ApplyEffectToObject(0, EffectForcePushed(), oEntering, 0.0));
	UNK_RakDefence("unk41_dpillar5", 10.0, 1);
	UNK_RakDefence("unk41_dpillar6", 10.0, 1);
}
