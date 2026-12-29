#include "k_inc_utility"
#include "k_inc_debug"

void sub3();
void sub2();

void sub3() {
	object oBastila = GetObjectByTag("Bastila", 0);
	object oCarth = GetObjectByTag("Carth", 0);
	object oJolee = GetObjectByTag("Jolee", 0);
	object oCand = GetObjectByTag("Cand", 0);
	object oHK47 = GetObjectByTag("HK47", 0);
	object oJuhani = GetObjectByTag("Juhani", 0);
	object oT3M4 = GetObjectByTag("T3M4", 0);
	object oZaalbar = GetObjectByTag("Zaalbar", 0);
	object oMission = GetObjectByTag("Mission", 0);
	if (GetIsObjectValid(oBastila)) {
		DestroyObject(oBastila, 0.0, 0, 0.0);
		Db_PostString("Destroying Bastila", 10, 10, 5.0);
	}
	if (GetIsObjectValid(oCarth)) {
		SaveNPCState(2);
		DestroyObject(oCarth, 0.0, 0, 0.0);
		Db_PostString("Destroying and Saving Carth", 10, 10, 5.0);
	}
	if (GetIsObjectValid(oJolee)) {
		DestroyObject(oJolee, 0.0, 0, 0.0);
		Db_PostString("Destroying Jolee", 10, 10, 5.0);
	}
	if (GetIsObjectValid(oCand)) {
		DestroyObject(oCand, 0.0, 0, 0.0);
		Db_PostString("Destroying Cand", 10, 10, 5.0);
	}
	if (GetIsObjectValid(oHK47)) {
		DestroyObject(oHK47, 0.0, 0, 0.0);
		Db_PostString("Destroying HK47", 10, 10, 5.0);
	}
	if (GetIsObjectValid(oJuhani)) {
		DestroyObject(oJuhani, 0.0, 0, 0.0);
		Db_PostString("Destroying Juhani", 10, 10, 5.0);
	}
	if (GetIsObjectValid(oT3M4)) {
		DestroyObject(oT3M4, 0.0, 0, 0.0);
		Db_PostString("Destroying T3M4", 10, 10, 5.0);
	}
	if (GetIsObjectValid(oZaalbar)) {
		DestroyObject(oZaalbar, 0.0, 0, 0.0);
		Db_PostString("Destroying Zaalbar", 10, 10, 5.0);
	}
	if (GetIsObjectValid(oMission)) {
		DestroyObject(oMission, 0.0, 0, 0.0);
		Db_PostString("Destroying Mission", 10, 10, 5.0);
	}
}

void sub2() {
	RemovePartyMember(0);
	RemovePartyMember(1);
	RemovePartyMember(2);
	RemovePartyMember(3);
	RemovePartyMember(4);
	RemovePartyMember(5);
	RemovePartyMember(6);
	RemovePartyMember(7);
	RemovePartyMember(8);
}

void main() {
	object oNearestK45_door_bast1 = GetNearestObjectByTag("k45_door_bast1", OBJECT_SELF, 1);
	object oNPC = GetPartyMemberByIndex(0);
	UT_ActionPauseConversation(2.5);
	AssignCommand(oNPC, SetFacingPoint(GetPosition(oNearestK45_door_bast1)));
	AssignCommand(oNearestK45_door_bast1, ActionCloseDoor(OBJECT_SELF));
	DelayCommand(1.0, SetLocked(oNearestK45_door_bast1, 1));
	DelayCommand(1.9499999, sub2());
	DelayCommand(1.9599999, sub3());
}
