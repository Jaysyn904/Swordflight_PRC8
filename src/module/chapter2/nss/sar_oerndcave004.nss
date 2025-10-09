object oReference=GetObjectByTag("wp_rndcaveN005");
object oTrsA=GetNearestObjectByTag("pl_stonepile001",oReference,1);
object oTrsB=GetNearestObjectByTag("pl_stonepile001",oReference,2);
object oEncA=GetObjectByTag("enc_eyeballB501");
object oEncB=GetObjectByTag("enc_hookhorrorB501");
object oEncC=GetObjectByTag("enc_stingerB501");
object oEncD=GetObjectByTag("enc_stingerB502");

void Setup()
{
 switch (d3())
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
