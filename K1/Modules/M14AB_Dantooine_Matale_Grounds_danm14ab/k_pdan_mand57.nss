// Byte code does not match

void main() {
	int nUser = GetUserDefinedEventNumber();
	switch (nUser) {
		case 100:
			ActionWait(3.0);
			ActionStartConversation(GetFirstPC(), "dan14ab_cut01", 0, 0, 1, "", "", "", "", "", "");
			break;
	}
 }
