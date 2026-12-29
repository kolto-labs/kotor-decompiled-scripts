void main() {
	object oUser = GetLastUsedBy();
	object oK_pkor_itm_art01 = GetObjectByTag("k_pkor_itm_art01", 0);
	ActionGiveItem(oK_pkor_itm_art01, oUser);
	CreateItemOnObject("k_pkor_itm_art01", oUser, 1);
}
