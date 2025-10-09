void main()
{
 object oPC=GetEnteringObject();
 object oBaseArea=GetObjectByTag("ar_thorl001");
 object oSelf=OBJECT_SELF;
 int nWeather=GetWeather(oBaseArea);
 int nSkybox=GetSkyBox(oSelf);
 object oEncA=GetObjectByTag("enc_rndfarm103");
 object oEncB=GetObjectByTag("enc_rndfarm104");
 object oEncC=GetObjectByTag("enc_rndfarm105");
 object oEncD=GetObjectByTag("enc_rndfarm106");
 int nDiffA=ENCOUNTER_DIFFICULTY_NORMAL;
 int nDiffB=ENCOUNTER_DIFFICULTY_NORMAL;
 int nDiffC=ENCOUNTER_DIFFICULTY_NORMAL;
 int nDiffD=ENCOUNTER_DIFFICULTY_NORMAL;
 int nRndA=Random(10)+1;
 int nRndB=Random(20)+1;
 int nRndC=Random(40)+1;
 int nRndD=Random(80)+1;
 /*object oBush=GetObjectByTag("pl_fenbush101");
 object oRockA=GetObjectByTag("pl_rndrock101");
 object oRockB=GetObjectByTag("pl_rndrock102");
 int nRndE=Random(9)+1;
 location lChest=GetLocation(GetObjectByTag("wp_rndcave005"));
 object oChestA=GetObjectByTag("pl_rndloot101");
 object oChestB=GetObjectByTag("pl_rndmimic101");
 int nRndF=d2();*/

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

 if (!GetEncounterActive(oEncD))
  {
   SetEncounterDifficulty(nDiffD,oEncD);
   //SetEncounterActive(TRUE,oEncD);
  }
}
