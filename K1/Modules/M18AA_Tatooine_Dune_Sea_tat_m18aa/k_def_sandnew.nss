#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	SetNPCAIStyle(OBJECT_SELF, 4);
	GN_SetSpawnInCondition(SW_FLAG_DYNAMIC_COMBAT_ZONE, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	int nGlobal = GetGlobalNumber("PTAT_SPN_TUSKAN");
	nGlobal = (nGlobal / 3);
	if ((nGlobal == 0)) {
		nGlobal = 1;
	}
	object object1 = GetObjectByTag(("Ambush_0" + IntToString(nGlobal)), 0);
	Db_PostString("working", 5, 8, 3.0);
	Db_PostString(GetTag(object1), 5, 10, 3.0);
	ClearAllActions();
	DelayCommand(1.0, ActionForceMoveToObject(object1, 1, 3.0, 30.0));
}
