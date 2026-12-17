#include "k_inc_generic"

void main() {
	if ((((!GetIsObjectValid(GetItemPossessedBy(GetPartyLeader(), "g_w_SonicDet01"))) && (!GetIsObjectValid(GetItemPossessedBy(OBJECT_SELF, "g_w_SonicDet01")))) && GetLocalBoolean(OBJECT_SELF, 50))) {
		CreateItemOnObject("g_w_SonicDet01", OBJECT_SELF, 1, 0);
	}
	if ((((!GetLocalBoolean(OBJECT_SELF, 20)) && GetLocalBoolean(OBJECT_SELF, 40)) && GetIsObjectValid(GetItemInSlot(4, GetFirstPC())))) {
		SetLocalBoolean(OBJECT_SELF, 60, 1);
		SetLocalBoolean(OBJECT_SELF, 63, 1);
		SetLocalBoolean(OBJECT_SELF, 20, 1);
		int int7 = 0;
		object oSensor_droid;
		while ((int7 < 4)) {
			oSensor_droid = GetObjectByTag("sensor_droid", int7);
			ChangeToStandardFaction(oSensor_droid, 1);
			(int7++);
		}
		int7 = 0;
		if (GetIsXBox()) {
			DelayCommand(1.0, ActionStartConversation(GetFirstPC(), "combat", 0, 1, 1, "", "", "", "", "", "", 0, (-1), 260, 0));
		}
		else {
			DelayCommand(1.0, ActionStartConversation(GetFirstPC(), "combat", 0, 1, 1, "", "", "", "", "", "", 0, 10, 430, 0));
		}
	}
}
