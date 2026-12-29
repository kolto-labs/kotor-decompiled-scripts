#include "k_inc_dan"

void main() {
	if (HasNeverTriggered()) {
		CreateItemOnObject("g_w_sbrcrstl03", GetFirstPC(), 1);
		ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "");
		DestroyObject(OBJECT_SELF, 3.0, 0, 0.0);
	}
}
