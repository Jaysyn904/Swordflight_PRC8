#include "x2_inc_toollib"

object oReference=GetObjectByTag("wp_rnddarkN006");
object oRubbleA=GetNearestObjectByTag("rubble001",oReference,1);
object oRubbleB=GetNearestObjectByTag("rubble001",oReference,2);
object oEncA=GetObjectByTag("enc_basilisk601");
object oEncB=GetObjectByTag("enc_dspider601");
object oMark=GetObjectByTag("wp_trapset003");

void Setup()
{
 SetEncounterActive(TRUE,oEncA);
 SetEncounterActive(TRUE,oEncB);
 CreateTrapAtLocation(TRAP_BASE_TYPE_STRONG_TANGLE,GetLocation(oMark),5.0,"scripttrap001",STANDARD_FACTION_HOSTILE,"sob_disarm001");
 SetLocalInt(oRubbleA,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oRubbleB,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
}

void main()
{
 object oPC=GetEnteringObject();
 int nLevel=GetHitDice(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nRndA=Random(3)+1;
 int nRndB=Random(10)+1;
 object oArea=OBJECT_SELF;
 effect eStone=EffectPetrify();
 object oHookA=GetObjectByTag("hookhorror601");
 object oHookB=GetObjectByTag("hookhorror602");
 object oKobold=GetObjectByTag("kobold601");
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
   TLChangeAreaGroundTilesEx(oArea,X2_TL_GROUNDTILE_CAVEFLOOR,0.01);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eStone,oHookA);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eStone,oHookB);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eStone,oKobold);
   SendMessageToPC(oPC,"Bonus XP for deep exploration:");
   GiveXPToCreature(oPC,200/nLevel);
   Setup();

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
   if (!GetEncounterActive(oEncA) && !GetEncounterActive(oEncB))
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
