#include "prc_inc_spells"
#include "inc_utility"	

float GetHPPercent(object oCritter)
 {
  float fMax=IntToFloat(GetMaxHitPoints(oCritter));
  float fCurrent=IntToFloat(GetCurrentHitPoints(oCritter));
  float fPercent=fCurrent/fMax;

  return fPercent;
 }

void DragonJump(object oCritter, object oFoe)
 {
  location lSelf=GetLocation(oCritter);
  int nRndA=Random(4)+7;
  location lJump=GetLocation(GetNearestObjectByTag("wp_dracblue001",OBJECT_SELF,nRndA));
  effect eFly=EffectDisappearAppear(lJump,1);
  int nHeal = GetMaxHitPoints(oCritter) - GetCurrentHitPoints(oCritter);
  effect eHeal = EffectHeal(nHeal);
  effect eVisHeal = EffectVisualEffect(VFX_IMP_RESTORATION_GREATER);


  AssignCommand(oCritter,ClearAllActions());

  ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eFly,oCritter,3.3);
  AssignCommand(oCritter,JumpToLocation(lJump));
  DelayCommand(1.5,FloatingTextStringOnCreature("The dragon flies up and descends in a different part of the clearing. All his wounds appear to have healed by the time he comes down.",oFoe));
  ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oCritter);
  ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisHeal,oCritter);
 }

void DragonBlast(object oDragon)
 {
  //object oTarget=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY,oDragon,1);
  //effect eFog=EffectAreaOfEffect(AOE_PER_ENTANGLE,"ss_coldfog001","ss_coldfog002","****");
  effect eVis=EffectVisualEffect(VFX_IMP_LIGHTNING_M);
  effect eStrike=EffectDamage(d6(27),DAMAGE_TYPE_ELECTRICAL);
  effect eZapA=EffectLinkEffects(eVis,eStrike);
  effect eZapB=EffectDamage(d8(4),DAMAGE_TYPE_SONIC);
  effect eZapC=EffectDeaf();
  object oTarget=GetFirstObjectInShape(SHAPE_SPHERE, 36.0, GetLocation(OBJECT_SELF));

  while(GetIsObjectValid(oTarget))
  {
   if (GetObjectType(oTarget)==OBJECT_TYPE_CREATURE && GetIsEnemy(oTarget))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eZapA,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eZapB,oTarget);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eZapC,oTarget,45.0);
     //ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eFog,GetLocation(oTarget),45.0); //This appears to freeze/crash the game with great regularity
    }

   oTarget=GetNextObjectInShape(SHAPE_SPHERE, 36.0, GetLocation(OBJECT_SELF));
  }
 }

void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR, PLAYER_CHAR_IS_PC);
 float fHP=GetHPPercent(OBJECT_SELF);
 //int nCount=GetLocalInt(OBJECT_SELF,"JUMPCOUNT")+1;
 int nCount=GetLocalInt(OBJECT_SELF,"QUORDHIT");
 int nDone=GetLocalInt(OBJECT_SELF,"SPEAKDONE");

 if(nUser == EVENT_DAMAGED) // DAMAGED
  {
   if (PRCGetHasEffect(EFFECT_TYPE_TIMESTOP))
    return;

   else if (fHP < 0.8 && nCount < 10)
    {
     SpeakString("Ha! You really think such pathetic attacks could hurt me?");
     DragonJump(OBJECT_SELF,oPC);
    }

   else if (fHP < 0.75 && nDone==0)
    {
     SpeakString("What...what has happened to me? I can't heal or fly! That axe...it's cursed!");
     SetLocalInt(OBJECT_SELF,"SPEAKDONE",1);
    }

   else if (fHP < 0.50 && nDone==1)
    {
     SpeakString("Don't think this is good enough to beat me. I'm more powerful than tiny weaklings like you can imagine! Take this!");
     DragonBlast(OBJECT_SELF);
     SetLocalInt(OBJECT_SELF,"SPEAKDONE",2);
    }

   else if (fHP < 0.15 && nDone==2)
    {
     SpeakString("I'm not finished yet. We'll see if you can say the same after this!");
     DragonBlast(OBJECT_SELF);
     SetLocalInt(OBJECT_SELF,"SPEAKDONE",3);
    }
   }
}
