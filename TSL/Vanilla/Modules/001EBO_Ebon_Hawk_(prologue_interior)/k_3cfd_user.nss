#include "k_inc_generic"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if ((GetLocalBoolean(OBJECT_SELF, 50) == 0)) {
			ClearAllActions();
			ActionPlayAnimation(44, 1.0, 10.0);
		}
	}
	else {
		if ((nUser == 1002)) {
		}
		else {
			if ((nUser == 1003)) {
			}
			else {
				if ((nUser == 1004)) {
					if ((GetLocalBoolean(OBJECT_SELF, 50) == 0)) {
						DelayCommand(0.1, ActionPlayAnimation(44, 1.0, 10.0));
					}
				}
				else {
					if ((nUser == 1005)) {
					}
					else {
						if ((nUser == 1006)) {
						}
						else {
							if ((nUser == 1007)) {
							}
							else {
								if ((nUser == 1008)) {
								}
								else {
									if ((nUser == 1009)) {
									}
									else {
										if ((nUser == 1010)) {
										}
										else {
											if ((nUser == 1011)) {
												if ((GetLocalBoolean(OBJECT_SELF, 50) == 0)) {
													ClearAllActions();
													ActionPlayAnimation(44, 1.0, 10.0);
												}
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
}
