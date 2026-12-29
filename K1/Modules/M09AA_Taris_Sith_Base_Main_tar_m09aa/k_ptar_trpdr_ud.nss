#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	int int1 = GetUserDefinedEventNumber();
	switch (int1) {
		case 2000:
			ApplyEffectToObject(0, EffectVisualEffect(6002, 0), GetFirstPC(), 0.0);
			PlayRumblePattern(14);
			Db_PostString("PLAYING RUMBLE SOUND", 5, 6, 5.0);
			PlaySound("as_ot_camrumb_05");
			break;
	}
}
