#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	
	object oSpeaker = GetPCSpeaker();
	
	CreateItemOnObject("G_w_Vbroswrd05", oSpeaker, 1);
}
