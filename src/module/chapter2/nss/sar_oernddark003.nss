object oReference=GetObjectByTag("wp_rnddarkN003");
object oRubbleA=GetNearestObjectByTag("rubble001",oReference,1);
object oRubbleB=GetNearestObjectByTag("rubble001",oReference,2);
object oRubbleC=GetNearestObjectByTag("rubble001",oReference,3);
object oEncA=GetObjectByTag("enc_hookhorror301");
object oEncB=GetObjectByTag("enc_dspider301");
object oEncC=GetObjectByTag("enc_dspider302");
object oEncD=GetObjectByTag("enc_kobold301");
object oMarkA=GetObjectByTag("wp_trapset001");
object oMarkB=GetObjectByTag("wp_trapset002");

void Setup(int nRnd)
{
 switch (nRnd)
  {
   case 1:
   SetEncounterActive(TRUE,oEncA);
   break;

   case 2:
   SetEncounterActive(TRUE,oEncB);
   SetEncounterActive(TRUE,oEncC);
   CreateTrapAtLocation(TRAP_BASE_TYPE_STRONG_TANGLE,GetLocation(oMarkA),9.0,"scripttrap001",STANDARD_FACTION_HOSTILE,"sob_disarm001");
   CreateTrapAtLocation(TRAP_BASE_TYPE_STRONG_TANGLE,GetLocation(oMarkB),5.0,"scripttrap001",STANDARD_FACTION_HOSTILE,"sob_disarm001");
   break;

   case 3:
   SetEncounterActive(TRUE,oEncD);
   break;
  }

 SetLocalInt(oRubbleA,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oRubbleB,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oRubbleC,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
}

void main()
{
 object oPC=GetEnteringObject();
 int nLevel=GetHitDice(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nRndA=Random(3)+1;
 int nRndB=Random(10)+1;
 object oTrans=GetNearestObjectByTag("transporter002",oPC);
 int nTablet=GetLocalInt(GetModule(),"PLACETABLET");

 if (!GetIsPC(oPC))
  return;

 //Irritatingly enough, it turns out Area OnEnter scripts run when reloading a saved game. This check should stop that.
 //Transport script sets it false.
 if (GetLocalInt(GetModule(),"RNDCHECKA")==TRUE)
  return;

 SetLocalInt(GetModule(),"RNDCHECKA",TRUE);

 if (nDone==FALSE)
  {
   SendMessageToPC(oPC,"Bonus XP for deep exploration:");
   GiveXPToCreature(oPC,200/nLevel);
   Setup(nRndA);

   if (nTablet==1)
    {
     CreateItemOnObject("tablet002",oRubbleA);
     SetLocalInt(GetModule(),"PLACETABLET",2);
    }

   else if (nTablet < 1)
    {
     SetLocalInt(GetModule(),"PLACETABLET",1);
    }

   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else if (nRndB >= 8)
  {
   if (!GetEncounterActive(oEncA) && !GetEncounterActive(oEncB)  && !GetEncounterActive(oEncD)) //&& !GetEncounterActive(oEncC)
    {
     Setup(nRndA);
    }
  }

 if (GetLocalInt(GetModule(),"BACKLOST")==TRUE)
  {
   SetLocalInt(oTrans,"BACKCHECK",TRUE);
   SetLocalObject(GetModule(),"BACKTRANS",oTrans);
  }
}
