#include "k_inc_utility"

void main() {
	if ((UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01) == 0)) {
		object oK37_way_freedon = GetObjectByTag("k37_way_freedon", 0);
		object oNPC = GetPartyMemberByIndex(1);
		object oPartyMember = GetPartyMemberByIndex(2);
		if (GetIsObjectValid(oNPC)) {
			SetGlobalFadeOut(1.0, 1.0, 0.0, 0.0, 0.0);
			object oK37_way_pc1 = GetObjectByTag("k37_way_pc1", 0);
			location lLocation = GetLocation(oK37_way_pc1);
			UT_TeleportPartyMember(oNPC, lLocation);
			if (GetIsObjectValid(oPartyMember)) {
				object oK37_way_pc2 = GetObjectByTag("k37_way_pc2", 0);
				location location3 = GetLocation(oK37_way_pc2);
				UT_TeleportPartyMember(oPartyMember, location3);
			}
			SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
		}
		location location5 = GetLocation(oK37_way_freedon);
		object oK37_snd_appear = GetObjectByTag("k37_snd_appear", 0);
		CreateObject(1, "kor37_freedon", location5, 0);
		SoundObjectPlay(oK37_snd_appear);
		object oK37_dr_freedon = GetObjectByTag("k37_dr_freedon", 0);
		AssignCommand(oK37_dr_freedon, ActionCloseDoor(oK37_dr_freedon));
		AssignCommand(oK37_dr_freedon, ActionDoCommand(SetLocked(oK37_dr_freedon, 1)));
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
	}
}
