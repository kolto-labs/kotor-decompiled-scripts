void main() {
	object oPazaakDen = GetObjectByTag("PazaakDen", 0);
	object oTarget = GetObjectByTag("PazaakDen", 1);
	SetLocked(oPazaakDen, 0);
	SetLocked(oTarget, 0);
	DelayCommand(0.5, AssignCommand(oPazaakDen, ActionOpenDoor(oPazaakDen)));
	DelayCommand(0.5, AssignCommand(oTarget, ActionOpenDoor(oTarget)));
}
