#include "k_inc_utility"
#include "k_inc_kor_quest"

void main() {
	int nUser = GetUserDefinedEventNumber();
	switch (nUser) {
		case 1:
			AurPostString("711kor_ud: 3RD VISION QUEST SUCCESS!", 5, 15, 5.0);
			QuestSuccess();
			break;
		case 2:
			AurPostString("711kor_ud: 3RD VISION QUEST FAILURE!", 5, 16, 5.0);
			QuestFail();
			break;
	}
}
