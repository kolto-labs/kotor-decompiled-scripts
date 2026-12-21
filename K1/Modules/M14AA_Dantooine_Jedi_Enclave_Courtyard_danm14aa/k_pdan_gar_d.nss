#include "k_inc_dan"

void main() {
	int nUser = GetUserDefinedEventNumber();
	switch (nUser) {
		case 10:
			PlotLeave("dan14aa_WP_gar_0", 1, 4, 0);
			break;
		case 20:
			ClearAllActions();
			ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "");
			break;
	}
}
