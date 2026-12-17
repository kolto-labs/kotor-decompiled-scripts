#include "k_inc_switch"

void main() {
	int int1 = GetJournalEntry("30001");
	int int3 = GetJournalEntry("30004");
	int int5 = GetJournalEntry("30003");
	IncrementGlobalNumber("300NAR_Exchange_Gap", 1);
	GivePlotXP("Nar_Shaddaa_Plot_Base_XP", 100);
	if (((((int1 == 5) || (int1 == 4)) || (int1 == 6)) || (int1 == 22))) {
		AddJournalQuestEntry("30001", 23, 0);
	}
	else {
		if (((int1 == 21) || (int1 == 31))) {
			AddJournalQuestEntry("30001", 30, 0);
		}
		else {
			if ((int1 != 0)) {
				AddJournalQuestEntry("30001", 20, 1);
			}
		}
	}
	if ((int3 != 0)) {
		AddJournalQuestEntry("30004", 32, 1);
		if (((int5 == 22) || (int5 == 11))) {
			AddJournalQuestEntry("30004", 42, 1);
		}
		if ((int5 == 12)) {
			AddJournalQuestEntry("30004", 44, 1);
		}
	}
	SetGlobalNumber("302NAR_Saquesh", 2);
	object oExchangeDoor = GetObjectByTag("ExchangeDoor", 0);
	SetLocked(oExchangeDoor, 0);
	DelayCommand(1.0, AssignCommand(oExchangeDoor, ActionOpenDoor(oExchangeDoor)));
}
