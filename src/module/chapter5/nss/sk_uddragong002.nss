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
  location lJump=GetLocation(GetNearestObjectByTag("wp_dracgrn001",OBJECT_SELF,nRndA));
  effect eFly=EffectDisappearAppear(lJump,1);
  effect ePlant=EffectAreaOfEffect(AOE_PER_ENTANGLE,"ss_plantfog001","ss_plantfog002","****");
  //int nRndB=Random(6)+1;
  //string sShad="shadow00"; //+IntToString(nRndB);
  effect eCure=EffectHeal(25+d10());

  AssignCommand(oCritter,ClearAllActions());

  ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eFly,oCritter,3.3);
  ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,ePlant,lSelf,45.0);
  AssignCommand(oCritter,JumpToLocation(lJump));
  DelayCommand(1.5,FloatingTextStringOnCreature("The dragon flies up and descends in a different part of the clearing, while the vegetation at the point of departure grows and attacks, attempting to entangle you.",oFoe));
  ApplyEffectToObject(DURATION_TYPE_INSTANT,eCure,oCritter);
  /*CreateObject(OBJECT_TYPE_CREATURE,sShad+IntToString(d6()),lSelf,TRUE);
  CreateObject(OBJECT_TYPE_CREATURE,sShad+IntToString(d6()),lSelf,TRUE);

  if (d2()==2)
   CreateObject(OBJECT_TYPE_CREATURE,sShad+IntToString(d6()),lSelf,TRUE)*/
 }

void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR, PLAYER_CHAR_IS_PC);
 float fHP=GetHPPercent(OBJECT_SELF);
 int nCount=GetLocalInt(OBJECT_SELF,"JUMPCOUNT")+1;

 if(nUser == EVENT_DAMAGED) // DAMAGED
  {
   if (PRCGetHasEffect(EFFECT_TYPE_TIMESTOP))
    return;

   else if (fHP < 0.9 && nCount==1)
    {
     DragonJump(OBJECT_SELF,oPC);
     SetLocalInt(OBJECT_SELF,"JUMPCOUNT",nCount);
    }

   else if (fHP < 0.75 && nCount==2)
    {
     DragonJump(OBJECT_SELF,oPC);
     SetLocalInt(OBJECT_SELF,"JUMPCOUNT",nCount);
    }

   else if (fHP < 0.62 && nCount==3)
    {
     DragonJump(OBJECT_SELF,oPC);
     SetLocalInt(OBJECT_SELF,"JUMPCOUNT",nCount);
    }

   else if (fHP < 0.5 && nCount==4)
    {
     DragonJump(OBJECT_SELF,oPC);
     SetLocalInt(OBJECT_SELF,"JUMPCOUNT",nCount);
    }

   else if (fHP < 0.36 && nCount==5)
    {
     DragonJump(OBJECT_SELF,oPC);
     SetLocalInt(OBJECT_SELF,"JUMPCOUNT",nCount);
    }

   else if (fHP < 0.25 && nCount==6)
    {
     DragonJump(OBJECT_SELF,oPC);
     SetLocalInt(OBJECT_SELF,"JUMPCOUNT",nCount);
    }

   else if (fHP < 0.1 && nCount==7)
    {
     DragonJump(OBJECT_SELF,oPC);
     SetLocalInt(OBJECT_SELF,"JUMPCOUNT",nCount);
    }
  }
}
