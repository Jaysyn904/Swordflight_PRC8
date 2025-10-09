void main()
{
 object oPC=GetExitingObject();
 int nLevel=GetHitDice(oPC);
 object oEnc=GetObjectByTag("encspec_thug001");
 object oTrash=GetObjectByTag("ambushtrash001");
 int nAmbush=GetLocalInt(GetModule(),"AMBUSHA")+1;
 int nDead=GetLocalInt(GetModule(),"PCDEAD");
 //int nDone=GetLocalInt(OBJECT_SELF,"DIFFSHIFT");

 if (GetIsPC(oPC) && nDead==FALSE)
  {
   if (nAmbush <= 10)
    {
     SetLocalInt(GetModule(),"AMBUSHA",nAmbush);
    }

   /*if (nLevel > 7 && nDone==FALSE)
    {
     SetEncounterDifficulty(ENCOUNTER_DIFFICULTY_HARD,oEnc);
     SetLocalInt(OBJECT_SELF,"DIFFSHIFT",TRUE);
    }*/

   SetLocalInt(oTrash,"PCTALK",0);

   if (!GetEncounterActive(oEnc))
    {
     SetEncounterActive(TRUE,oEnc);
    }
  }
}
