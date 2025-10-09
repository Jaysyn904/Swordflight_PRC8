//NW_IT_MSMLMISC11=Quartz Stone
object oReference=GetObjectByTag("wp_rndcaveN004");
object oTrsA=GetNearestObjectByTag("quartzstone001",oReference,1);
object oTrsB=GetNearestObjectByTag("pl_stonepile001",oReference,1);
object oTrsC=GetNearestObjectByTag("pl_stonepile001",oReference,2);
object oTrsD=GetNearestObjectByTag("quartzstone001",oReference,2);
object oTrsE=GetNearestObjectByTag("pl_stonepile001",oReference,3);
object oEncA=GetObjectByTag("enc_dspiderB401");
object oMark=GetObjectByTag("wp_trapset006");

void Setup()
{
 SetEncounterActive(TRUE,oEncA);
 CreateTrapAtLocation(TRAP_BASE_TYPE_STRONG_TANGLE,GetLocation(oMark),5.0,"scripttrap001",STANDARD_FACTION_HOSTILE,"sob_disarm001");
 CreateItemOnObject("nw_it_msmlmisc11",oTrsA);
 CreateItemOnObject("nw_it_msmlmisc11",oTrsD);
 SetLocalInt(oTrsB,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oTrsC,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oTrsE,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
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

 else if (nRndA >= 8)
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
