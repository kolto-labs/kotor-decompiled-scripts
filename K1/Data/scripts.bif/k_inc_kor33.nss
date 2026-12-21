// Inferred from six Shaardan scripts in Dreshdae.
void SetShaarGlobal(int nState) {
	SetGlobalNumber("KOR33_SHAARDAN", nState);
}

// Dreshdae dialogue flags and progress counters.

int GetFreightRandomGlobal() {
	return GetGlobalNumber("KOR_FREIGHT_RAND");
}

int GetKnowsAcademyGlobal() {
	return GetGlobalNumber("KOR_KNOW_ACADEMY");
}

int GetKnowsExcavationGlobal() {
	return GetGlobalNumber("KOR_KNOW_EXCAV");
}

int GetKnowsShyrackGlobal() {
	return GetGlobalNumber("KOR_KNOW_SHYRACK");
}

int GetSithTestGlobal() {
	return GetGlobalNumber("KOR_SITHTEST");
}

int GetTalkedToCzerkaGlobal() {
	return GetGlobalNumber("KOR_TALK_CZERKA");
}

int GetTalkedToFirstPilotGlobal() {
	return GetGlobalBoolean("KOR_TALK_PILOT1");
}

int GetTalkedToSecondPilotGlobal() {
	return GetGlobalBoolean("KOR_TALK_PILOT2");
}

void SetMedallionGlobal(int bValue) {
	SetGlobalBoolean("KOR33_MEDALLION", bValue);
}

void SetFreightRandomGlobal(int nValue) {
	SetGlobalNumber("KOR_FREIGHT_RAND", nValue);
}

void SetKnowsAcademyGlobal(int nValue) {
	SetGlobalNumber("KOR_KNOW_ACADEMY", nValue);
}

void SetKnowsExcavationGlobal(int nValue) {
	SetGlobalNumber("KOR_KNOW_EXCAV", nValue);
}

void SetKnowsShyrackGlobal(int nValue) {
	SetGlobalNumber("KOR_KNOW_SHYRACK", nValue);
}

void SetKnowsYuthuraGlobal(int bValue) {
	SetGlobalBoolean("KOR_KNOW_YUTHURA", bValue);
}

void SetTalkedToCzerkaGlobal(int nValue) {
	SetGlobalNumber("KOR_TALK_CZERKA", nValue);
}

void SetTalkedToFirstPilotGlobal(int bValue) {
	SetGlobalBoolean("KOR_TALK_PILOT1", bValue);
}

void SetTalkedToSecondPilotGlobal(int bValue) {
	SetGlobalBoolean("KOR_TALK_PILOT2", bValue);
}

int GetHasJediRobes() {
	object oBodyItem = GetItemInSlot(INVENTORY_SLOT_BODY, GetFirstPC());
	if ((((GetBaseItemType(oBodyItem) == BASE_ITEM_JEDI_ROBE) || (GetBaseItemType(oBodyItem) == BASE_ITEM_JEDI_KNIGHT_ROBE)) || (GetBaseItemType(oBodyItem) == BASE_ITEM_JEDI_MASTER_ROBE))) {
		return TRUE;
	}
	return FALSE;
}

int GetHasLightsaber() {
	object oLeftWeapon = GetItemInSlot(INVENTORY_SLOT_LEFTWEAPON, GetFirstPC());
	object oRightWeapon = GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, GetFirstPC());
	if (((((((GetBaseItemType(oLeftWeapon) == BASE_ITEM_DOUBLE_BLADED_LIGHTSABER) || (GetBaseItemType(oLeftWeapon) == BASE_ITEM_LIGHTSABER)) || (GetBaseItemType(oLeftWeapon) == BASE_ITEM_SHORT_LIGHTSABER)) || (GetBaseItemType(oRightWeapon) == BASE_ITEM_DOUBLE_BLADED_LIGHTSABER)) || (GetBaseItemType(oRightWeapon) == BASE_ITEM_LIGHTSABER)) || (GetBaseItemType(oRightWeapon) == BASE_ITEM_SHORT_LIGHTSABER))) {
		return TRUE;
	}
	return FALSE;
}

int GetLooksLikeJedi() {
	object oLeftWeapon = GetItemInSlot(INVENTORY_SLOT_LEFTWEAPON, GetFirstPC());
	object oRightWeapon = GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, GetFirstPC());
	object oBodyItem = GetItemInSlot(INVENTORY_SLOT_BODY, GetFirstPC());
	if ((((((((((GetBaseItemType(oLeftWeapon) == BASE_ITEM_DOUBLE_BLADED_LIGHTSABER) || (GetBaseItemType(oLeftWeapon) == BASE_ITEM_LIGHTSABER)) || (GetBaseItemType(oLeftWeapon) == BASE_ITEM_SHORT_LIGHTSABER)) || (GetBaseItemType(oRightWeapon) == BASE_ITEM_DOUBLE_BLADED_LIGHTSABER)) || (GetBaseItemType(oRightWeapon) == BASE_ITEM_LIGHTSABER)) || (GetBaseItemType(oRightWeapon) == BASE_ITEM_SHORT_LIGHTSABER)) || (GetBaseItemType(oBodyItem) == BASE_ITEM_JEDI_ROBE)) || (GetBaseItemType(oBodyItem) == BASE_ITEM_JEDI_KNIGHT_ROBE)) || (GetBaseItemType(oBodyItem) == BASE_ITEM_JEDI_MASTER_ROBE))) {
		return TRUE;
	}
	return FALSE;
}

int GetMechanicTalkedToLocal() {
	return UT_GetTalkedToBooleanFlag(OBJECT_SELF);
}

void SetMechanicTalkedToLocal(int bValue) {
	UT_SetTalkedToBooleanFlag(OBJECT_SELF, bValue);
}

int GetPortAuthorityTalkedToLocal() {
	return UT_GetTalkedToBooleanFlag(OBJECT_SELF);
}

void SetPortAuthorityTalkedToLocal(int bValue) {
	UT_SetTalkedToBooleanFlag(OBJECT_SELF, bValue);
}

int GetPortOpenGlobal() {
	return GetGlobalBoolean("KOR_PORT_OPEN");
}
