#include "k_inc_kas"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		object oPC = GetFirstPC();
		if ((GetPoachersDeadGlobal() == 5)) {
			SetPoachersKilledLocal(1, GetArea(OBJECT_SELF));
			AddJournalQuestEntry("kas24_removepoachers", 40, 0);
			if ((GetJournalEntry("kas24_tachpoaching") > 0)) {
				AddJournalQuestEntry("kas24_tachpoaching", 50, 0);
			}
			ActionStartConversation(oPC, "", 0, 0, 1, "", "", "", "", "", "");
		}
	}
	else {
		if ((nUser == 1002)) {
		}
		else {
			if ((nUser == 1003)) {
			}
			else {
				if ((nUser == 1004)) {
				}
				else {
					if ((nUser == 1005)) {
					}
					else {
						if ((nUser == 1006)) {
						}
						else {
							if ((nUser == 1007)) {
								AddJournalQuestEntry("kas24_removepoachers", 40, 0);
								if ((GetJournalEntry("kas24_tachpoaching") > 0)) {
									AddJournalQuestEntry("kas24_tachpoaching", 50, 0);
								}
								SetPoachersKilledLocal(1, GetArea(OBJECT_SELF));
							}
							else {
								if ((nUser == 1008)) {
								}
								else {
									if ((nUser == 1009)) {
									}
									else {
										if ((nUser == 1010)) {
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
}
