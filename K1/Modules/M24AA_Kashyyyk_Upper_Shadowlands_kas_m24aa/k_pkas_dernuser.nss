#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

void sub2(int intParam1, object objectParam2);

void sub2(int intParam1, object objectParam2) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(objectParam2, SW_PLOT_BOOLEAN_04, intParam1);
	}
	return;
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		object oPC = GetFirstPC();
		if (GetPoachersDeadGlobal() == 5) {
			sub2(1, GetArea(OBJECT_SELF));
			AddJournalQuestEntry("kas24_removepoachers", 40, 0);
			if (GetJournalEntry("kas24_tachpoaching") > 0) {
				AddJournalQuestEntry("kas24_tachpoaching", 50, 0);
			}
			ActionStartConversation(oPC, "", 0, 0, 1, "", "", "", "", "", "");
		}
	}
	else {
		if (int1 == 1002) {
		}
		else {
			if (int1 == 1003) {
			}
			else {
				if (int1 == 1004) {
				}
				else {
					if (int1 == 1005) {
					}
					else {
						if (int1 == 1006) {
						}
						else {
							if (int1 == 1007) {
								AddJournalQuestEntry("kas24_removepoachers", 40, 0);
								if (GetJournalEntry("kas24_tachpoaching") > 0) {
									AddJournalQuestEntry("kas24_tachpoaching", 50, 0);
								}
								sub2(1, GetArea(OBJECT_SELF));
							}
							else {
								if (int1 == 1008) {
								}
								else {
									if (int1 == 1009) {
									}
									else {
										if (int1 == 1010) {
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
