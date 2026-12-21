#include "k_inc_utility"

void main() {
	object oPtar_missdoor1 = GetObjectByTag("ptar_missdoor0", 0);
	AssignCommand(oPtar_missdoor1, ActionOpenDoor(oPtar_missdoor1));
	oPtar_missdoor1 = GetObjectByTag("ptar_missdoor1", 0);
	AssignCommand(oPtar_missdoor1, ActionOpenDoor(oPtar_missdoor1));
}
