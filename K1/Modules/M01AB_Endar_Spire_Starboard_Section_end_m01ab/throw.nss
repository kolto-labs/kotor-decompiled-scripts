#include "k_inc_end"

void PrintDebugMessage(string sText, int nX, int nY, float fDuration) {
}

void main() {
	string sDebug;
	object oTrask = GetTrask();
	if (GetIsObjectValid(oTrask)) {
		sDebug = "Valid ";
	}
	else {
		sDebug = "Not Valid ";
	}
	if (IsObjectPartyMember(oTrask)) {
		sDebug = (sDebug + "Is Party ");
	}
	else {
		sDebug = (sDebug + "Not Party ");
	}
	PrintDebugMessage(sDebug, 5, 5, 5.0);
	AssignCommand(oTrask, ClearAllActions());
	AssignCommand(oTrask, ActionMoveToObject(GetObjectByTag("testwp", 0), 0, 1.0));
}
