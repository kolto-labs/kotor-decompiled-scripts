#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_hawk"

void main() {
	int nParam1 = GetScriptParameter(1);
	switch (nParam1) {
		case 1:
			SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
			break;
		case 2:
			SetGlobalNumber("401DXN_STARTED", 3);
			PlayMovie("ONDScn02", 0);
			break;
		case 3:
			QueueMovie("OndScn03", 1);
			QueueMovie("OndMov03", 1);
			SetGlobalNumber("003EBO_BACKGROUND", 4);
			SetGlobalNumber("003EBO_RETURN_DEST", 4);
			SetBackground();
			SetHologramWorld();
			PlayMovieQueue(1);
			break;
		case 4:
			{
				object oAtton = GetObjectByTag("Atton", 0);
				object oKreia = GetObjectByTag("Kreia", 0);
				object oPC = GetFirstPC();
				AssignCommand(oAtton, ClearAllActions());
				AssignCommand(oKreia, ClearAllActions());
				AssignCommand(oPC, ClearAllActions());
				AssignCommand(oAtton, ActionStartConversation(oPC, "ond_rece", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
			}
			break;
		case 5:
			break;
		case 6:
			break;
	}
}
