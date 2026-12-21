#include "k_inc_man_old"

void main() {
	int nUser = GetUserDefinedEventNumber();
	switch (nUser) {
		case 100:
			AssignCommand(GetObjectByTag("man26_selcutobj", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", "", 0));
	}
}
