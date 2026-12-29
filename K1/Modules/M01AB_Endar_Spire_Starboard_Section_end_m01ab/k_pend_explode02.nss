#include "k_inc_end"

void main() {
	if ((UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0)) {
		effect efVisual = EffectVisualEffect(3003, 0);
		object oEnd_explode01 = GetObjectByTag("end_explode01", 0);
		object oEnd_explode02 = GetObjectByTag("end_explode02", 0);
		object oEnd_sith03 = GetObjectByTag("end_sith03", 0);
		ApplyEffectAtLocation(0, efVisual, GetLocation(oEnd_explode01), 0.0);
		SignalEvent(oEnd_sith03, EventUserDefined(50));
		DelayCommand(0.5, ApplyEffectAtLocation(0, efVisual, GetLocation(oEnd_explode02), 0.0));
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		DelayCommand(30.0, UT_SetTalkedToBooleanFlag(OBJECT_SELF, 0));
	}
}
