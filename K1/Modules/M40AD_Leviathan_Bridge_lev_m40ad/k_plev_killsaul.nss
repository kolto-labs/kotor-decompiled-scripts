#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oSaulKarath402 = GetObjectByTag("SaulKarath402", 0);
	if (GetIsObjectValid(oSaulKarath402)) {
		Db_PostString("SAUL DIES", 5, 5, 5.0);
	}
	else {
		Db_PostString("BAD SAUL", 5, 5, 5.0);
	}
	AssignCommand(GetObjectByTag("Carth", 0), ClearAllActions());
	DelayCommand(0.2, AssignCommand(GetObjectByTag("Carth", 0), ClearAllActions()));
	SetPlotFlag(oSaulKarath402, 0);
	SetMinOneHP(oSaulKarath402, 0);
	ApplyEffectToObject(0, EffectDeath(0, 1), oSaulKarath402, 0.0);
}
