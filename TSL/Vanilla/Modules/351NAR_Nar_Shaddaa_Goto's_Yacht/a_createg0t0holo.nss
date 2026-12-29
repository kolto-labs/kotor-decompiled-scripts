#include "k_inc_utility"

// Prototypes
void sub1();

void sub1() {
	object oWP_G0T0HOLO_1 = GetObjectByTag("WP_G0T0HOLO_1", 0);
	effect efVisual = EffectVisualEffect(9010, 0);
	effect effect3 = EffectVisualEffect(4034, 0);
	CreateObject(1, "n_calonord001", GetLocation(oWP_G0T0HOLO_1), 0);
	PlaySound("v_imp_stun");
	object oGotoHolo = GetObjectByTag("GotoHolo", 0);
	DelayCommand(0.1, ApplyEffectToObject(2, efVisual, oGotoHolo, 0.0));
}

void main() {
	DelayCommand(0.7, sub1());
}
