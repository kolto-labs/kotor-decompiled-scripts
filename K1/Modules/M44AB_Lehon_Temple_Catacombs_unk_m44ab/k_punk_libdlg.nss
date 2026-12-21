#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	Db_PostString("INITIATING DIALOG...", 5, 5, 5.0);
	ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", "");
}
