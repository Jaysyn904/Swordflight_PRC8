void main()
{
 object oPC=GetExitingObject();
 int nAmbush=GetLocalInt(GetModule(),"AMBUSHB")+1;
 int nRnd=Random(3)+1;
 object oEncA=GetObjectByTag("encspec_beetle001");
 object oEncB=GetObjectByTag("encspec_gelcube001");
 object oEncC=GetObjectByTag("encspec_wererat001");
 object oEncD=GetObjectByTag("encspec_rat001");
 object oTrash=GetObjectByTag("ambushtrash002");
 int nDead=GetLocalInt(GetModule(),"PCDEAD");

 if (GetIsPC(oPC) && nDead==FALSE)
  {
   if (nAmbush < 10)
    {
     SetLocalInt(GetModule(),"AMBUSHB",nAmbush);
    }

   SetLocalInt(oTrash,"PCTALK",0);

   if (!GetEncounterActive(oEncA) && !GetEncounterActive(oEncB) && !GetEncounterActive(oEncC) && !GetEncounterActive(oEncD))
    {
     switch (nRnd)
      {
       case 1:
       SetEncounterActive(TRUE,oEncA);
       break;

       case 2:
       SetEncounterActive(TRUE,oEncB);
       break;

       case 3:
       SetEncounterActive(TRUE,oEncC);
       SetEncounterActive(TRUE,oEncD);
       break;
      }
    }
   }
}
