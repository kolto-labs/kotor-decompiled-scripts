#include "k_inc_utility"
#include "k_inc_fakecombat"

void main() {
	int nActor;
	object oVulkar;
	nActor = 0;
	while ((nActor < 3)) {
		oVulkar = GetObjectByTag(("tar03_vulkcut" + IntToString(nActor)), 0);
		FAI_DisableFakeMode(oVulkar, 1);
		DelayCommand((1.0 + nActor), AssignCommand(oVulkar, ActionMoveToObject(GetObjectByTag("tar03_wpfight", 0), 1, 1.0)));
		(nActor++);
	}
}
