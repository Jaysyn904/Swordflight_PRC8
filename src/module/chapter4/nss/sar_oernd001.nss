//object oReference=GetObjectByTag("wp_rnddarkN001");
object oInteractA=GetObjectByTag("pl_umushroom201");
object oInteractB=GetObjectByTag("pl_quartzblue201");
object oRubbleA=GetObjectByTag("pl_rubble207");
object oRubbleB=GetObjectByTag("pl_rubble208");
object oEncA=GetObjectByTag("enc_drider201");
object oEncB=GetObjectByTag("enc_drider202");
object oEncC=GetObjectByTag("enc_kuotoa201");
object oEncD=GetObjectByTag("enc_kuotoa202");
object oEncE=GetObjectByTag("enc_hkhr201");
object oEncF=GetObjectByTag("enc_hkhr202");
object oEncG=GetObjectByTag("enc_grender201");
object oChest=GetObjectByTag("pl_rndruin202");

void Setup(int nRnd)
{
 switch (nRnd)
  {
   case 1:
   SetEncounterActive(TRUE,oEncA);
   SetEncounterActive(TRUE,oEncB);
   CreateTrapOnObject(TRAP_BASE_TYPE_DEADLY_ACID_SPLASH,oChest,STANDARD_FACTION_HOSTILE,"sob_disarm001");
   break;

   case 2:
   SetEncounterActive(TRUE,oEncC);
   SetEncounterActive(TRUE,oEncD);
   CreateTrapOnObject(TRAP_BASE_TYPE_DEADLY_SPIKE,oChest,STANDARD_FACTION_HOSTILE,"sob_disarm001");
   break;

   case 3:
   SetEncounterActive(TRUE,oEncE);
   SetEncounterActive(TRUE,oEncF);
   SetEncounterActive(TRUE,oEncG);
   CreateTrapOnObject(TRAP_BASE_TYPE_DEADLY_ELECTRICAL,oChest,STANDARD_FACTION_HOSTILE,"sob_disarm001");
   break;
  }

 SetLocalInt(oInteractA,"PCTALK",0);
 SetLocalInt(oInteractB,"PCTALK",0);
 SetLocalInt(oInteractB,"ONCEDONE",0);
 SetLocalInt(oInteractB,"ONCEDONE2",0);
 SetLocalInt(oRubbleA,"PCTALK",0);
 SetLocalInt(oRubbleB,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oChest,"ONCEDONE",FALSE);
 SetTrapDetectDC(oChest,20+d6(2));
 SetTrapDisarmDC(oChest,20+d10(3));
 //SetLocked(oChest,TRUE);
 //SetLockUnlockDC(oChest,25+d6(3));
}

void main()
{
 object oPC=GetEnteringObject();
 int nLevel=GetHitDice(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nRndA=Random(3)+1;
 int nRndB=Random(10)+1;
 //object oTrans=GetNearestObject(OBJECT_TYPE_DOOR,oPC);

 if (!GetIsPC(oPC))
  return;

 //Irritatingly enough, it turns out Area OnEnter scripts run when reloading a saved game. This check should stop that.
 //Transport script sets it false.
 if (GetLocalInt(GetModule(),"RNDCHECKA")==TRUE)
  return;

 SetLocalInt(GetModule(),"RNDCHECKA",TRUE);

 if (nDone==FALSE)
  {
   SendMessageToPC(oPC,"Bonus XP for exploration:");
   GiveXPToCreature(oPC,500/nLevel);
   Setup(nRndA);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else if (nRndB >= 7)
  {
   if (!GetEncounterActive(oEncA) && !GetEncounterActive(oEncB) && !GetEncounterActive(oEncC) &&
       !GetEncounterActive(oEncD) && !GetEncounterActive(oEncE) && !GetEncounterActive(oEncF) && !GetEncounterActive(oEncG))
    {
     Setup(nRndA);
    }
  }

 /*if (GetLocalInt(GetModule(),"BACKLOST")==TRUE)
  {
   SetLocalInt(oTrans,"BACKCHECK",TRUE);
   SetLocalObject(GetModule(),"BACKTRANS",oTrans);
  }*/
}
