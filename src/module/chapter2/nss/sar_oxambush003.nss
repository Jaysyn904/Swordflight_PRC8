void main()
{
 object oPC=GetExitingObject();
 int nAmbush=GetLocalInt(GetModule(),"AMBUSHC")+1;
 int nRnd=Random(2)+1;
 object oEncA=GetObjectByTag("encspec_blzorc001");
 object oEncB=GetObjectByTag("encspec_ogre001");
 object oEncC=GetObjectByTag("encspec_goblinoid001");
 object oEncD=GetObjectByTag("encspec_giant001");
 //object oTrash=GetObjectByTag("ambushtrash003");
 int nDead=GetLocalInt(GetModule(),"PCDEAD");

 if (GetIsPC(oPC) && nDead==FALSE)
  {
   if (nAmbush < 10)
    {
     SetLocalInt(GetModule(),"AMBUSHC",nAmbush);
    }

   //SetLocalInt(oTrash,"PCTALK",0);

   if (!GetEncounterActive(oEncA) && !GetEncounterActive(oEncB) && !GetEncounterActive(oEncC) && !GetEncounterActive(oEncD))
    {
     switch (nRnd)
      {
       case 1:
       SetEncounterActive(TRUE,oEncA);
       SetEncounterActive(TRUE,oEncB);
       break;

       case 2:
       SetEncounterActive(TRUE,oEncC);
       SetEncounterActive(TRUE,oEncD);
       break;
      }
    }
   }
}
