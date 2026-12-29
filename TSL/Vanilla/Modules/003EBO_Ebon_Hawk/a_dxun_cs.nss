#include "k_inc_hawk"

// Prototypes
void sub2();
void sub1();

void sub2() {
	string string1;
	int nGlobal = GetGlobalNumber("003EBO_BACKGROUND");
	switch (nGlobal) {
		case 0:
			string1 = "holo_per";
			break;
		case 1:
			string1 = "holo_tel";
			break;
		case 2:
			string1 = "holo_tel";
			break;
		case 3:
			string1 = "holo_nar";
			break;
		case 4:
			string1 = "holo_dxn";
			break;
		case 5:
			string1 = "holo_dan";
			break;
		case 6:
			string1 = "holo_kor";
			break;
		case 7:
			string1 = "";
			break;
		case 8:
			string1 = "";
			break;
		case 9:
			string1 = "holo_mal";
			break;
		case 10:
			string1 = "";
			break;
		default:
			AurPostString("EBO ERROR: No background sepcified!", 15, 15, 10.0);
	}
	object oHologram = GetObjectByTag("hologram", 0);
	if (GetIsObjectValid(oHologram)) {
		DestroyObject(oHologram, 0.0, 0, 0.0, 0);
	}
	if ((string1 != "")) {
		object object3 = CreateObject(64, string1, GetLocation(GetObjectByTag("WP_hologram", 0)), 0);
		if (GetIsObjectValid(object3)) {
			DelayCommand(1.0, AssignCommand(object3, ActionPlayAnimation(204, 1.0, 0.0)));
		}
	}
}

void sub1() {
	string string1 = "003EBOq";
	int nGlobal = GetGlobalNumber("003EBO_BACKGROUND");
	switch (nGlobal) {
		case 0:
			nGlobal = 1;
			break;
		case 1:
			nGlobal = 2;
			break;
		case 2:
			nGlobal = 3;
			break;
		case 3:
			nGlobal = 4;
			break;
		case 4:
			nGlobal = 5;
			break;
		case 5:
			nGlobal = 6;
			break;
		case 6:
			nGlobal = 7;
			break;
		case 7:
			nGlobal = 8;
			break;
		case 8:
			nGlobal = 9;
			break;
		case 9:
			nGlobal = 10;
			break;
		case 10:
			nGlobal = 11;
			break;
		default:
			AurPostString("EBO ERROR: No background sepcified!", 15, 15, 10.0);
	}
	PlayRoomAnimation(string1, nGlobal);
}

void main() {
	int nParam1 = GetScriptParameter(1);
	switch (nParam1) {
		case 1:
			SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
			break;
		case 2:
			SetGlobalNumber("401DXN_STARTED", 3);
			PlayMovie("ONDScn02", 0);
			break;
		case 3:
			QueueMovie("OndScn03", 1);
			QueueMovie("OndMov03", 1);
			SetGlobalNumber("003EBO_BACKGROUND", 4);
			SetGlobalNumber("003EBO_RETURN_DEST", 4);
			sub1();
			sub2();
			PlayMovieQueue(1);
			break;
		case 4:
			{
				object oAtton = GetObjectByTag("Atton", 0);
				object oKreia = GetObjectByTag("Kreia", 0);
				object oPC = GetFirstPC();
				AssignCommand(oAtton, ClearAllActions());
				AssignCommand(oKreia, ClearAllActions());
				AssignCommand(oPC, ClearAllActions());
				AssignCommand(oAtton, ActionStartConversation(oPC, "ond_rece", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
			}
			break;
		case 5:
			break;
		case 6:
			break;
	}
}
