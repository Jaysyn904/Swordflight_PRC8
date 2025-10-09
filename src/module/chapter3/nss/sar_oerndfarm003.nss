void main()
{
 object oPC=GetEnteringObject();
 object oBaseArea=GetObjectByTag("ar_thorl001");
 object oSelf=OBJECT_SELF;
 int nWeather=GetWeather(oBaseArea);
 int nSkybox=GetSkyBox(oSelf);
 object oEncA=GetObjectByTag("enc_rndfarm111");
 object oEncB=GetObjectByTag("enc_rndfarm112");
 object oEncC=GetObjectByTag("enc_rndfarm113");
 object oEncD=GetObjectByTag("enc_rndfarm114");
 object oEncE=GetObjectByTag("enc_rndfarm122");
 object oEncF=GetObjectByTag("enc_rndfarm123");
 int nDiffA=ENCOUNTER_DIFFICULTY_NORMAL;
 int nDiffB=ENCOUNTER_DIFFICULTY_NORMAL;
 int nDiffC=ENCOUNTER_DIFFICULTY_NORMAL;
 int nDiffD=ENCOUNTER_DIFFICULTY_NORMAL;
 int nDiffE=ENCOUNTER_DIFFICULTY_NORMAL;
 int nDiffF=ENCOUNTER_DIFFICULTY_NORMAL;
 int nRndA=Random(10)+1;
 int nRndB=Random(20)+1;
 int nRndC=Random(40)+1;
 int nRndD=Random(80)+1;
 int nRndE=Random(10)+1;
 int nRndF=Random(10)+1;

 if (!GetIsPC(oPC))
  return;

 if (nRndA < 4)
  nDiffA=ENCOUNTER_DIFFICULTY_EASY;

 else if (nRndA > 7)
  nDiffA=ENCOUNTER_DIFFICULTY_HARD;

 if (nRndB < 7)
  nDiffB=ENCOUNTER_DIFFICULTY_EASY;

 else if (nRndB > 14)
  nDiffB=ENCOUNTER_DIFFICULTY_HARD;

 if (nRndC < 13)
  nDiffC=ENCOUNTER_DIFFICULTY_EASY;

 else if (nRndC > 28)
  nDiffC=ENCOUNTER_DIFFICULTY_HARD;

 if (nRndD < 25)
  nDiffD=ENCOUNTER_DIFFICULTY_EASY;

 else if (nRndD > 56)
  nDiffD=ENCOUNTER_DIFFICULTY_HARD;

 if (nRndE < 4)
  nDiffE=ENCOUNTER_DIFFICULTY_EASY;

 else if (nRndE > 7)
  nDiffE=ENCOUNTER_DIFFICULTY_HARD;

 if (nRndF < 4)
  nDiffF=ENCOUNTER_DIFFICULTY_EASY;

 else if (nRndF > 7)
  nDiffF=ENCOUNTER_DIFFICULTY_HARD;

 if (nWeather==WEATHER_RAIN)
  {
   SetWeather(oSelf,WEATHER_RAIN);
   SetSkyBox(SKYBOX_GRASS_STORM,oSelf);
  }

 else
  {
   SetWeather(oSelf,WEATHER_CLEAR);
   SetSkyBox(SKYBOX_GRASS_CLEAR,oSelf);
  }

 if (!GetEncounterActive(oEncA))
  {
   SetEncounterDifficulty(nDiffA,oEncA);
   //SetEncounterActive(TRUE,oEncA);
  }

 if (!GetEncounterActive(oEncB))
  {
   SetEncounterDifficulty(nDiffB,oEncB);
   //SetEncounterActive(TRUE,oEncB);
  }

 if (!GetEncounterActive(oEncC))
  {
   SetEncounterDifficulty(nDiffC,oEncC);
   //SetEncounterActive(TRUE,oEncC);
  }

 if (!GetEncounterActive(oEncE))
  {
   SetEncounterDifficulty(nDiffE,oEncE);
   //SetEncounterActive(TRUE,oEncD);
  }

 if (!GetEncounterActive(oEncF))
  {
   SetEncounterDifficulty(nDiffF,oEncF);
   //SetEncounterActive(TRUE,oEncD);
  }
}
