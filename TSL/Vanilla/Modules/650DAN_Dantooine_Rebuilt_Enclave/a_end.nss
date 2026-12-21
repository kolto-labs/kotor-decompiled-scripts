#include "k_inc_utility"

// Prototypes
int sub3();
int sub2();
int sub1();

int sub3() {
	int nAlign = GetGoodEvilValue(GetPCSpeaker());
	if (((nAlign >= 0) && (nAlign < 20))) {
		return 1;
	}
	else {
		return 0;
	}
}

int sub2() {
	int nAlign = GetGoodEvilValue(GetPCSpeaker());
	if (((nAlign >= 20) && (nAlign < 40))) {
		return 1;
	}
	else {
		return 0;
	}
}

int sub1() {
	if ((sub2() || sub3())) {
		return 1;
	}
	else {
		return 0;
	}
}

void main() {
	object oVrook = GetObjectByTag("Vrook", 0);
	object oKavar = GetObjectByTag("Kavar", 0);
	object oKreia = GetObjectByTag("Kreia", 0);
	object oZezkaiell = GetObjectByTag("Zezkaiell", 0);
	AssignCommand(oVrook, ActionJumpToObject(GetObjectByTag("WP_VROOK_2", 0), 0));
	AssignCommand(oKavar, ActionJumpToObject(GetObjectByTag("WP_KAVAR", 0), 0));
	AssignCommand(oZezkaiell, ActionJumpToObject(GetObjectByTag("WP_ZEZKAIELL", 0), 0));
	AssignCommand(oVrook, ActionPlayAnimation(26, 1.0, (-1.0)));
	AssignCommand(oKavar, ActionPlayAnimation(26, 1.0, (-1.0)));
	AssignCommand(oZezkaiell, ActionPlayAnimation(26, 1.0, (-1.0)));
	if (sub1()) {
		GrantSpell(177, GetFirstPC());
		DelayCommand(0.5, DisplayMessageBox(136054, "lbl_idside"));
	}
	else {
		GrantSpell(180, GetFirstPC());
		DelayCommand(0.5, DisplayMessageBox(136053, "lbl_ilside"));
	}
}
