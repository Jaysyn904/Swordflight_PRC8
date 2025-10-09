#include "x0_i0_henchman"

//NW_IT_MSMLMISC11=Quartz Stone
object oReference=GetObjectByTag("wp_rndcaveN002");
//object oTrsA=GetNearestObjectByTag("quartzstone001",oReference,1);
//object oTrsB=GetNearestObjectByTag("quartzstone001",oReference,2);
object oTrsC=GetNearestObjectByTag("pl_stonepile001",oReference,1);
object oEncA=GetObjectByTag("enc_basiliskB201");

void Setup()
{
 SetEncounterActive(TRUE,oEncA);
 //CreateItemOnObject("nw_it_msmlmisc11",oTrsA);
 //CreateItemOnObject("nw_it_msmlmisc11",oTrsB);
 SetLocalInt(oTrsC,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
}

void main()
{
 object oPC=GetEnteringObject();
 int nLevel=GetHitDice(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nRndA=Random(10)+1;
 object oArea=OBJECT_SELF;
 object oTrans=GetNearestObjectByTag("transporter002",oPC);
 object oBar=GetObjectByTag("barghun001");
 effect eStone=EffectPetrify();

 if (!GetIsPC(oPC))
  return;

 //Irritatingly enough, it turns out Area OnEnter scripts run when reloading a saved game. This check should stop that.
 //Transport script sets it false.
 if (GetLocalInt(GetModule(),"RNDCHECKA")==TRUE)
  return;

 SetLocalInt(GetModule(),"RNDCHECKA",TRUE);

 if (nDone==FALSE)
  {
   LevelHenchmanUpTo(oBar,5,CLASS_TYPE_DWARVEN_DEFENDER,30,PACKAGE_FIGHTER,PACKAGE_DWARVEN_DEFENDER);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eStone,oBar);
   SendMessageToPC(oPC,"Bonus XP for deep exploration:");
   GiveXPToCreature(oPC,200/nLevel);
   Setup();
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else if (nRndA >= 9)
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
