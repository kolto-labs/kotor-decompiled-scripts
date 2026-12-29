#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	if (((IsAvailableCreature(0) && IsAvailableCreature(2)) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		location location1;
		object oPebn_zaalbar;
		object oZaalbar;
		int int4 = 0;
		UT_ClearAllPartyMembers();
		if ((IsAvailableCreature(0) || (int4 == 1))) {
			oZaalbar = GetObjectByTag("bastila", 0);
			oPebn_zaalbar = GetWaypointByTag("pebn_bastila");
			location1 = GetLocation(oPebn_zaalbar);
			if ((GetIsObjectValid(oPebn_zaalbar) && (!GetIsObjectValid(oZaalbar)))) {
				DelayCommand(2.0, UT_CreateObject(1, "p_bastilla", location1));
			}
		}
		if ((IsAvailableCreature(1) || (int4 == 1))) {
			oZaalbar = GetObjectByTag("cand", 0);
			oPebn_zaalbar = GetWaypointByTag("pebn_canderous");
			location1 = GetLocation(oPebn_zaalbar);
			if ((GetIsObjectValid(oPebn_zaalbar) && (!GetIsObjectValid(oZaalbar)))) {
				DelayCommand(2.0, UT_CreateObject(1, "p_cand", location1));
			}
		}
		if ((IsAvailableCreature(2) || (int4 == 1))) {
			oZaalbar = GetObjectByTag("carth", 0);
			oPebn_zaalbar = GetWaypointByTag("pebn_carth");
			location1 = GetLocation(oPebn_zaalbar);
			if ((GetIsObjectValid(oPebn_zaalbar) && (!GetIsObjectValid(oZaalbar)))) {
				DelayCommand(2.0, UT_CreateObject(1, "p_carth", location1));
			}
		}
		if ((IsAvailableCreature(3) || (int4 == 1))) {
			oZaalbar = GetObjectByTag("hk47", 0);
			oPebn_zaalbar = GetWaypointByTag("pebn_hk47");
			location1 = GetLocation(oPebn_zaalbar);
			if ((GetIsObjectValid(oPebn_zaalbar) && (!GetIsObjectValid(oZaalbar)))) {
				DelayCommand(2.0, UT_CreateObject(1, "p_hk47", location1));
			}
		}
		if ((IsAvailableCreature(4) || (int4 == 1))) {
			oZaalbar = GetObjectByTag("jolee", 0);
			oPebn_zaalbar = GetWaypointByTag("pebn_jolee");
			location1 = GetLocation(oPebn_zaalbar);
			if ((GetIsObjectValid(oPebn_zaalbar) && (!GetIsObjectValid(oZaalbar)))) {
				DelayCommand(2.0, UT_CreateObject(1, "p_jolee", location1));
			}
		}
		if ((IsAvailableCreature(5) || (int4 == 1))) {
			oZaalbar = GetObjectByTag("juhani", 0);
			oPebn_zaalbar = GetWaypointByTag("pebn_juhani");
			location1 = GetLocation(oPebn_zaalbar);
			if ((GetIsObjectValid(oPebn_zaalbar) && (!GetIsObjectValid(oZaalbar)))) {
				DelayCommand(2.0, UT_CreateObject(1, "p_juhani", location1));
			}
		}
		if ((IsAvailableCreature(6) || (int4 == 1))) {
			oZaalbar = GetObjectByTag("mission", 0);
			oPebn_zaalbar = GetWaypointByTag("pebn_mission");
			location1 = GetLocation(oPebn_zaalbar);
			if ((GetIsObjectValid(oPebn_zaalbar) && (!GetIsObjectValid(oZaalbar)))) {
				DelayCommand(2.0, UT_CreateObject(1, "p_mission", location1));
			}
		}
		if ((IsAvailableCreature(7) || (int4 == 1))) {
			oZaalbar = GetObjectByTag("t3m4", 0);
			oPebn_zaalbar = GetWaypointByTag("pebn_t3m4");
			location1 = GetLocation(oPebn_zaalbar);
			if ((GetIsObjectValid(oPebn_zaalbar) && (!GetIsObjectValid(oZaalbar)))) {
				DelayCommand(2.0, UT_CreateObject(1, "p_t3m4", location1));
			}
		}
		if ((IsAvailableCreature(8) || (int4 == 1))) {
			oZaalbar = GetObjectByTag("zaalbar", 0);
			oPebn_zaalbar = GetWaypointByTag("pebn_zaalbar");
			location1 = GetLocation(oPebn_zaalbar);
			if ((GetIsObjectValid(oPebn_zaalbar) && (!GetIsObjectValid(oZaalbar)))) {
				DelayCommand(2.0, UT_CreateObject(1, "p_zaalbar", location1));
			}
		}
		Db_PostString("SPAWNING CARTH AND BASTILA", 5, 5, 5.0);
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		SetGlobalFadeIn(0.0, 2.0, 0.0, 0.0, 0.0);
		DelayCommand(2.0, AssignCommand(GetObjectByTag("bastila", 0), ActionStartConversation(GetObjectByTag("carth", 0), "tar02_carbast", 0, 0, 0, "", "", "", "", "", "")));
	}
}
