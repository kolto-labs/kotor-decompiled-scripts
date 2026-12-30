// Reconstructed earlier galaxy map and transit helpers. The original include name is unknown.

// Prototypes
string ST_GetTakeOffRender();
string ST_GetLandingRender();
void ST_PlayLevCaptureStunt();
int EBO_GetPlanetFrom2DA(int nPlanetIndex);

string ST_GetTakeOffRender() {
	int nPlanet = GetGlobalNumber("K_CURRENT_NUMBER");
	if ((nPlanet == 15)) {
		return "05_2c";
	}
	else {
		if ((nPlanet == 20)) {
			return "05_4c";
		}
		else {
			if ((nPlanet == 25)) {
				return "05_5c";
			}
			else {
				if ((nPlanet == 30)) {
					return "05_7c";
				}
				else {
					if ((nPlanet == 35)) {
						return "05_3c";
					}
					else {
						if ((nPlanet == 40)) {
							return "NULL";
						}
						else {
							if ((nPlanet == 45)) {
								return "05_8c";
							}
						}
					}
				}
			}
		}
	}
	return "NULL";
}

string ST_GetLandingRender() {
	int nPlanet = GetGlobalNumber("K_FUTURE_NUMBER");
	if ((nPlanet == 15)) {
		return "05_2a";
	}
	else {
		if ((nPlanet == 20)) {
			return "05_4a";
		}
		else {
			if ((nPlanet == 25)) {
				return "05_5a";
			}
			else {
				if ((nPlanet == 30)) {
					return "05_7a";
				}
				else {
					if ((nPlanet == 35)) {
						return "05_3a";
					}
					else {
						if ((nPlanet == 40)) {
							return "NULL";
						}
						else {
							if ((nPlanet == 45)) {
								return "05_8a";
							}
						}
					}
				}
			}
		}
	}
	return "NULL";
}

void ST_PlayLevCaptureStunt() {
	StartNewModule("ebo_m44aa", "", "17", "", "", "", "", "");
}

int EBO_GetPlanetFrom2DA(int nPlanetIndex) {
	if ((nPlanetIndex == 0)) {
		return 5;
	}
	else {
		if ((nPlanetIndex == 1)) {
			return 10;
		}
		else {
			if ((nPlanetIndex == 2)) {
				return 15;
			}
			else {
				if ((nPlanetIndex == 3)) {
					return 20;
				}
				else {
					if ((nPlanetIndex == 4)) {
						return 25;
					}
					else {
						if ((nPlanetIndex == 5)) {
							return 30;
						}
						else {
							if ((nPlanetIndex == 6)) {
								return 35;
							}
							else {
								if ((nPlanetIndex == 7)) {
									return 40;
								}
								else {
									if ((nPlanetIndex == 8)) {
										return 45;
									}
									else {
										if ((nPlanetIndex == 9)) {
											return 50;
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
	return (-1);
}
