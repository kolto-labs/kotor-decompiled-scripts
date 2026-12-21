#include "k_inc_utility"

void main() {
	object oNPC;
	object oTar05_wpservc;
	int int1;
	oNPC = GetObjectByTag("tar05_servdrlck", 0);
	SetLocked(oNPC, 0);
	SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
	int1 = 0;
	while ((int1 < GetPartyMemberCount())) {
		if (GetIsObjectValid(oNPC = GetPartyMemberByIndex(int1))) {
			switch (int1) {
				case 1:
					oTar05_wpservc = GetObjectByTag("tar05_wpserva", 0);
					break;
				case 2:
					oTar05_wpservc = GetObjectByTag("tar05_wpservb", 0);
					break;
				default:
					oTar05_wpservc = GetObjectByTag("tar05_wpservc", 0);
					break;
			}
			DelayCommand(1.0, AssignCommand(oNPC, ClearAllActions()));
			DelayCommand(1.0, AssignCommand(oNPC, ActionJumpToObject(oTar05_wpservc, 0)));
		}
		(int1++);
	}
	DelayCommand(1.0, SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0));
}
