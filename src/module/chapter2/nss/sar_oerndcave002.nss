//NW_IT_MSMLMISC11=Quartz Stone
object oReference=GetObjectByTag("wp_rndcaveN003");
object oTrsA=GetNearestObjectByTag("pl_stonepile001",oReference,1);
object oTrsB=GetNearestObjectByTag("pl_stonepile001",oReference,2);
object oEncA=GetObjectByTag("enc_eyeballB301");
object oEncB=GetObjectByTag("enc_dspiderB301");
object oEncC=GetObjectByTag("enc_hookhorrorB301");
object oEncD=GetObjectByTag("enc_hookhorrorB302");
object oMarkA=GetObjectByTag("wp_trapset004");
object oMarkB=GetObjectByTag("wp_trapset005");

void Setup()
{
 switch (d2())
  {
   case 1:
   SetEncounterActive(TRUE,oEncA);
   break;

   case 2:
   SetEncounterActive(TRUE,oEncB);
   CreateTrapAtLocation(TRAP_BASE_TYPE_STRONG_TANGLE,GetLocation(oMarkA),5.0,"scripttrap001",STANDARD_FACTION_HOSTILE,"sob_disarm001");
   CreateTrapAtLocation(TRAP_BASE_TYPE_STRONG_TANGLE,GetLocation(oMarkB),5.0,"scripttrap001",STANDARD_FACTION_HOSTILE,"sob_disarm001");
   break;
  }

 SetEncounterActive(TRUE,oEncC);
 SetEncounterActive(TRUE,oEncD);
 SetLocalInt(oTrsA,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oTrsB,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
}

void main()
{
 object oPC=GetEnteringObject();
 int nLevel=GetHitDice(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nRndA=Random(10)+1;
 object oArea=OBJECT_SELF;
 object oTrans=GetNearestObjectByTag("transporter002",oPC);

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
   Setup();
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else if (nRndA >= 7)
  {
   if (!GetEncounterActive(oEncA))
    {
     Setup();
    }
  }

 if (GetLocalInt(GetModule(),"BACKLOST")==TRUE)
  {
   SetLocalInt(oTrans,"BACKCHECK",TRUE);
   SetLocalObject(GetModule(),"BACKTRANS",oTrans);
  }
}
