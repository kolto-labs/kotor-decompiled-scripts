#include "k_inc_fab"

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 40)) {
		return;
	}
	SetLocalBoolean(OBJECT_SELF, 40, 1);
	if ((GetObjectByTag("corpse_tr_hssiss", 0) == OBJECT_SELF)) {
		FAB_Spawn("hssiss", 0);
		FAB_Spawn("hssiss", 1);
		FAB_Spawn("hssiss", 2);
	}
	else {
		if ((GetObjectByTag("corpse_tr_hss001", 0) == OBJECT_SELF)) {
			FAB_Spawn("hssiss", 3);
			FAB_Spawn("hssiss", 4);
			FAB_Spawn("hssiss", 5);
		}
		else {
			if ((GetObjectByTag("corpse_tr_hss002", 0) == OBJECT_SELF)) {
				FAB_Spawn("hssiss", 6);
				FAB_Spawn("hssiss", 7);
			}
			else {
				if ((GetObjectByTag("corpse_tr_hss003", 0) == OBJECT_SELF)) {
					FAB_Spawn("hssiss", 8);
					FAB_Spawn("hssiss", 9);
					FAB_Spawn("hssiss", 10);
				}
				else {
					if ((GetObjectByTag("corpse_tr_hss004", 0) == OBJECT_SELF)) {
						FAB_Spawn("hssiss", 11);
						FAB_Spawn("hssiss", 12);
					}
					else {
						if ((GetObjectByTag("corpse_tr_hss005", 0) == OBJECT_SELF)) {
							FAB_Spawn("hssiss", 13);
							FAB_Spawn("hssiss", 14);
							FAB_Spawn("hssiss", 15);
						}
						else {
							if ((GetObjectByTag("corpse_tr_hss006", 0) == OBJECT_SELF)) {
								FAB_Spawn("hssiss", 16);
								FAB_Spawn("hssiss", 17);
							}
						}
					}
				}
			}
		}
	}
	if ((!GetGlobalNumber("701KOR_Hssiss"))) {
		object oKreia_invis = GetObjectByTag("kreia_invis", 0);
		if ((!GetIsObjectValid(oKreia_invis))) {
			AurPostString("Kreia not valid, exiting", 5, 5, 5.0);
			return;
		}
		SetGlobalNumber("701KOR_Hssiss", 1);
		AssignCommand(GetObjectByTag("hssiss", 0), ActionStartConversation(GetFirstPC(), "kreia_kr", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
	}
}
