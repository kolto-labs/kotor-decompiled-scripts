#include "k_inc_end"

void main() {
	int nUser = GetUserDefinedEventNumber();
	switch (nUser) {
		case 1005:
			if ((GetTag(GetLastHostileActor(OBJECT_SELF)) == "end_droid02")) {
				ApplyEffectToObject(0, EffectDeath(0, 1), OBJECT_SELF, 0.0);
			}
			break;
		case 1007:
			SetGlobalNumber("END_SITH_DEAD", (GetGlobalNumber("END_SITH_DEAD") + 1));
			if ((GetGlobalNumber("END_SITH_DEAD") == 4)) {
				SetGlobalBoolean("END_BRIDGE_COMBAT", 0);
				GivePlotXP("end_tutorial", 25);
				if ((GetXP(GetFirstPC()) <= 1000)) {
					SetXP(GetFirstPC(), 1000);
				}
				SetTraskState(TRASK_LEVEL_INIT);
				CancelCombat(GetTrask());
				TalkTrask();
			}
	}
}
