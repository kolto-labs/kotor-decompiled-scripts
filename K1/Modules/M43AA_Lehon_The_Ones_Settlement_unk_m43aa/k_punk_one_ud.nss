#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
	}
	else {
		if ((int1 == 1002)) {
		}
		else {
			if ((int1 == 1003)) {
			}
			else {
				if ((int1 == 1004)) {
				}
				else {
					if ((int1 == 1005)) {
					}
					else {
						if ((int1 == 1006)) {
						}
						else {
							if ((int1 == 1007)) {
								Db_PostString("THE ONE IS DEAD", 5, 5, 5.0);
								SetGlobalBoolean("Unk_One_Dead", 1);
								if ((GetGlobalBoolean("UNK_REDTALK") == 1)) {
									AddJournalQuestEntry("unk_trapped", 30, 0);
								}
								else {
									AddJournalQuestEntry("unk_trapped", 32, 0);
								}
							}
							else {
								if ((int1 == 1008)) {
								}
								else {
									if ((int1 == 1009)) {
									}
									else {
										if ((int1 == 1010)) {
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
