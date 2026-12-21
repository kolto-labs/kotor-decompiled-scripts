#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	switch (nUser) {
		case 2000:
			ActionWait(3.0);
			ActionStartConversation(OBJECT_SELF, "", 0, 0, 0, "", "", "", "", "", "");
			break;
	}
}
