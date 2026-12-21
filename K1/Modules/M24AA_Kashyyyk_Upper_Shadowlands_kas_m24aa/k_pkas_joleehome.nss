#include "k_inc_kas"

void main() {
	object oJolee = GetObjectByTag("Jolee", 0);
	object oKas24_joleeway1 = GetWaypointByTag("kas24_joleeway1");
	object oKas24_joleeway2 = GetWaypointByTag("kas24_joleeway2");
	object oKas24_joleeway3 = GetWaypointByTag("kas24_joleeway3");
	object oKas24_joleeway4 = GetWaypointByTag("kas24_joleeway4");
	object oKas24_joleeway5 = GetWaypointByTag("kas24_joleeway5");
	object oKas24_joleehome = GetWaypointByTag("kas24_joleehome");
	AssignCommand(oJolee, ClearAllActions());
	AssignCommand(oJolee, SetJoleeHomeLocal(1));
	AssignCommand(oJolee, ChangeToStandardFaction(OBJECT_SELF, 5));
	AssignCommand(oJolee, UT_SetTalkedToBooleanFlag(OBJECT_SELF, 0));
	AssignCommand(oJolee, ActionForceMoveToObject(oKas24_joleeway1, 1, 1.0, 10.0));
	AssignCommand(oJolee, ActionForceMoveToObject(oKas24_joleeway2, 1, 1.0, 10.0));
	AssignCommand(oJolee, ActionForceMoveToObject(oKas24_joleeway3, 1, 1.0, 10.0));
	AssignCommand(oJolee, ActionForceMoveToObject(oKas24_joleeway4, 1, 1.0, 10.0));
	AssignCommand(oJolee, ActionForceMoveToObject(oKas24_joleeway5, 1, 1.0, 10.0));
	AssignCommand(oJolee, ActionForceMoveToObject(oKas24_joleehome, 1, 1.0, 30.0));
	AssignCommand(oJolee, ActionDoCommand(DelayCommand(1.0, SetFacing(GetFacing(oKas24_joleehome)))));
	AssignCommand(oJolee, ActionDoCommand(SetCommandable(1, OBJECT_SELF)));
	AssignCommand(oJolee, SetCommandable(0, OBJECT_SELF));
}
