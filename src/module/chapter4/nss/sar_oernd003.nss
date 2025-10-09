//object oReference=GetObjectByTag("wp_rnddarkN003");
object oRubbleA=GetObjectByTag("pl_rubble203");
object oRubbleB=GetObjectByTag("pl_rubble204");
object oRubbleC=GetObjectByTag("pl_rubble205");
object oRubbleD=GetObjectByTag("pl_rubble206");
object oChest=GetObjectByTag("pl_rndruin201");
object oEncA=GetObjectByTag("enc_skeleton201");
object oEncB=GetObjectByTag("enc_skeleton202");
object oEncC=GetObjectByTag("enc_wight201");
object oEncD=GetObjectByTag("enc_wight202");
object oEncE=GetObjectByTag("enc_wraith201");
object oEncF=GetObjectByTag("enc_wraith202");
object oEncG=GetObjectByTag("enc_mohrg201");


void Setup(int nRnd)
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

   case 3:
   SetEncounterActive(TRUE,oEncE);
   SetEncounterActive(TRUE,oEncF);
   break;
  }

 SetEncounterActive(TRUE,oEncG);
 SetLocalInt(oRubbleA,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oRubbleB,"PCTALK",0);
 SetLocalInt(oRubbleC,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oRubbleD,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 //SetLocalInt(oChest,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oChest,"ONCEDONE",FALSE);
 CreateTrapOnObject(TRAP_BASE_TYPE_DEADLY_NEGATIVE,oChest,STANDARD_FACTION_HOSTILE,"sob_disarm001");
 SetTrapDetectDC(oChest,20+d6(2));
 SetTrapDisarmDC(oChest,20+d10(4));
 SetLocked(oChest,TRUE);
 SetLockUnlockDC(oChest,25+d10(3));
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
