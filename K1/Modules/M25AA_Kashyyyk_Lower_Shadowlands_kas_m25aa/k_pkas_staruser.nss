void main() {
	int nUser = GetUserDefinedEventNumber();
	switch (nUser) {
		case 100:
			ExecuteScript("k_pkas_starmap", OBJECT_SELF, 0xFFFFFFFF);
			break;
	}
}
