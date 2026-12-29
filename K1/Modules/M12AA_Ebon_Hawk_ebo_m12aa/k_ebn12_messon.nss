#include "k_inc_ebonhawk"

void main() {
	NoClicksFor(0.7);
	DelayCommand(0.5, EBO_BastilaStartConversation());
	SetGlobalBoolean("K_MESSENGER_AVAILABLE", 0);
	SetGlobalBoolean("K_MAN_PORT_FEE", 0);
	SetGlobalBoolean("K_KOR_PORT_FEE", 0);
}
