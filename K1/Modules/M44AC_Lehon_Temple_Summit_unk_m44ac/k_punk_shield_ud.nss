#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	int int1 = StringToInt(GetStringRight(GetTag(OBJECT_SELF), 1));
	int nUser = GetUserDefinedEventNumber();
	object oBastila = GetObjectByTag("bastila", 0);
	effect efDamageImmInc;
	Db_PostString("SHIELD ACTIVATED", 5, 5, 5.0);
	switch (nUser) {
		case 2000:
			SetPlotFlag(OBJECT_SELF, 0);
			switch (int1) {
				case 1:
					efDamageImmInc = EffectDamageImmunityIncrease(16, 100);
					ApplyEffectToObject(2, efDamageImmInc, oBastila, 0.0);
					break;
				case 2:
					efDamageImmInc = EffectDamageImmunityIncrease(32, 100);
					ApplyEffectToObject(2, efDamageImmInc, oBastila, 0.0);
					break;
				case 3:
					efDamageImmInc = EffectDamageImmunityIncrease(256, 100);
					ApplyEffectToObject(2, efDamageImmInc, oBastila, 0.0);
					break;
				case 4:
					efDamageImmInc = EffectDamageImmunityIncrease(2, 100);
					ApplyEffectToObject(2, efDamageImmInc, oBastila, 0.0);
					break;
				case 5:
					efDamageImmInc = EffectDamageImmunityIncrease(4, 100);
					ApplyEffectToObject(2, efDamageImmInc, oBastila, 0.0);
					break;
				case 6:
					efDamageImmInc = EffectDamageImmunityIncrease(1024, 100);
					ApplyEffectToObject(2, efDamageImmInc, oBastila, 0.0);
					break;
			}
			break;
	}
}
