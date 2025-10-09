void main()
{
 object oPC=GetExitingObject();
 object oEncA=GetObjectByTag("enc_rndfarm101");
 object oEncB=GetObjectByTag("enc_rndfarm102");
 int nDead=GetLocalInt(GetModule(),"PCDEAD");
 int nDiffA=ENCOUNTER_DIFFICULTY_NORMAL;
 int nDiffB=ENCOUNTER_DIFFICULTY_NORMAL;
 int nRndA=Random(10)+1;
 int nRndB=Random(20)+1;

 if (nRndA < 4)
  nDiffA=ENCOUNTER_DIFFICULTY_EASY;

 else if (nRndA > 7)
  nDiffA=ENCOUNTER_DIFFICULTY_HARD;

 if (nRndB < 7)
  nDiffB=ENCOUNTER_DIFFICULTY_EASY;

 else if (nRndB > 14)
  nDiffB=ENCOUNTER_DIFFICULTY_HARD;


 if (GetIsPC(oPC) && nDead==FALSE)
  {
   if (!GetEncounterActive(oEncA))
    {
     SetEncounterDifficulty(nDiffA,oEncA);
     SetEncounterActive(TRUE,oEncA);
    }

   if (!GetEncounterActive(oEncB))
    {
     SetEncounterDifficulty(nDiffB,oEncB);
     SetEncounterActive(TRUE,oEncB);
    }
  }
}
