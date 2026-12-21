#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	int nUser = GetUserDefinedEventNumber();
	object oUnk44_evilbastila = GetObjectByTag("unk44_evilbastila", 0);
	switch (nUser) {
		case 2000:
			Db_PostString("SHIELD ACTIVATED", 5, 7, 1.0);
			ApplyEffectToObject(2, EffectDamageResistance(1, 5000, 0), oUnk44_evilbastila, 0.0);
			ApplyEffectToObject(2, EffectDamageResistance(2, 5000, 0), oUnk44_evilbastila, 0.0);
			ApplyEffectToObject(2, EffectDamageResistance(4, 5000, 0), oUnk44_evilbastila, 0.0);
			break;
	}
}
