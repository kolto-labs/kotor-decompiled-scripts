#include "k_inc_switch"

void main() {
	SetGlobalNumber("000_Zezkaiell_Dead", 1);
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	if ((((GetGlobalNumber("000_Kavar_Dead") == 1) && (GetGlobalNumber("000_Vrook_Dead") == 1)) && (GetGlobalNumber("000_Zezkaiell_Dead") == 1))) {
		object oKreia = GetObjectByTag("Kreia", 0);
		object oLocked1 = GetObjectByTag("Locked1", 0);
		object oLocked2 = GetObjectByTag("Locked2", 0);
		DelayCommand(0.5, SetLocked(oLocked1, 0));
		DelayCommand(0.5, SetLocked(oLocked2, 0));
		DelayCommand(0.5, AssignCommand(oLocked1, ActionOpenDoor(oLocked1)));
		DelayCommand(0.5, AssignCommand(oLocked2, ActionOpenDoor(oLocked2)));
		if (GetIsObjectValid(oKreia)) {
			AssignCommand(oKreia, ClearAllActions());
			AssignCommand(oKreia, ActionStartConversation(GetFirstPC(), "krealone", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
		}
	}
}
