#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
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
