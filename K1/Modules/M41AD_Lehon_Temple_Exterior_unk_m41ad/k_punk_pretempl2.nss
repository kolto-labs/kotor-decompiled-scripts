#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	if ((GetGlobalNumber("DAN_JUHANI_PLOT") != 2)) {
		AddPartyMember(4, GetObjectByTag("jolee", 0));
		AddPartyMember(5, GetObjectByTag("juhani", 0));
	}
	else {
		AddPartyMember(4, GetObjectByTag("jolee", 0));
	}
	AssignCommand(GetArea(OBJECT_SELF), DelayCommand(0.5, StartNewModule("STUNT_19", "", "", "", "", "", "", "")));
	DestroyObject(GetObjectByTag("unk41_rakguide2", 0), 0.0, 0, 0.0);
	DestroyObject(GetObjectByTag("unk41_rakguide3", 0), 0.0, 0, 0.0);
	DestroyObject(GetObjectByTag("unk41_rakguide4", 0), 0.0, 0, 0.0);
	DestroyObject(GetObjectByTag("unk41_rakguide5", 0), 0.0, 0, 0.0);
	DestroyObject(GetObjectByTag("rak_fire", 0), 0.0, 0, 0.0);
	DelayCommand(0.2, DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
}
