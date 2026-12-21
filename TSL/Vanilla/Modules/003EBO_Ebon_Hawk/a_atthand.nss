#include "k_inc_generic"

void main() {
	int nParam1 = GetScriptParameter(1);
	object oHandmaiden = GetObjectByTag("Handmaiden", 0);
	object oMaidInvis = GetObjectByTag("MaidInvis", 0);
	object oAtton = GetObjectByTag("Atton", 0);
	switch (nParam1) {
		case 1:
			ChangeToStandardFaction(oMaidInvis, 2);
			ChangeToStandardFaction(oHandmaiden, 4);
			AssignCommand(oHandmaiden, ActionDoCommand(CutsceneAttack(oMaidInvis, 479, 4, 0)));
			break;
		case 2:
			break;
	}
}
