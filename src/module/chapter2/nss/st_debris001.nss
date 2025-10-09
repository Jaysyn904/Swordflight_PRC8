#include "x3_inc_horse"

void main()
{
 object oPC=GetEnteringObject();
 location lPC=GetLocation(oPC);
 effect eRock=EffectVisualEffect(VFX_COM_CHUNK_STONE_SMALL);
 effect eDamage=EffectDamage(d6(2),DAMAGE_TYPE_BLUDGEONING);
 object oHench=GetHenchman(oPC,1);
 int nDC=20;

 if (GetLocalInt(OBJECT_SELF,"ONCEDONE")==TRUE)
  return;

 if (GetIsPC(oPC))
  {
   //Give Dwarves a bonus for their familiarity w/underground tunnels
   if (GetHasFeat(FEAT_STONECUNNING,oPC))
    {
     nDC=nDC-5;
    }

   if (GetIsObjectValid(oHench) && !HorseGetIsAMount(oHench))
    AssignCommand(oHench,SpeakString("Watch Out!"));

   int nReflex=ReflexSave(oPC,nDC);

   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,lPC);
   AssignCommand(oPC,PlaySound("as_na_rockfalsm1"));  //as_na_rockfalgl1

   if (nReflex==0)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
     SendMessageToPC(oPC,"You are struck by falling debris.");
    }

   else
    {
     if (GetHasFeat(FEAT_STONECUNNING,oPC))
      {
       SendMessageToPC(oPC,"Your dwarven stone sense aids you in dodging falling debris.");
      }

     else
      {
       SendMessageToPC(oPC,"You dodge falling debris.");
      }

     GiveXPToCreature(oPC,20);
    }

   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
