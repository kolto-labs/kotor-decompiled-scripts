void main() {
	int nUser = GetUserDefinedEventNumber();
	switch (nUser) {
		case 2000:
			ActionWait(2.0);
			ActionResumeConversation();
			break;
	}
}
