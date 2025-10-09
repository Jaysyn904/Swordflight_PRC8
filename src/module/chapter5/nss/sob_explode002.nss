#include "nw_i0_spells"
#include "prc_inc_spells"
#include "NW_O2_CONINCLUDE"

void main()
{
 object oTarget=GetLastOpener();
 location lSelf=GetLocation(OBJECT_SELF);
 effect eCold=EffectAreaOfEffect(AOE_PER_FOGMIND,"ss_coldfog001","ss_coldfog002","****");
 effect eBoom=EffectVisualEffect(VFX_IMP_FROST_L);
 effect eIce=EffectVisualEffect(VFX_FNF_GAS_EXPLOSION_MIND);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nDamage=d6(6);
 int nDC=40;
 effect eDamageA=EffectDamage(nDamage,DAMAGE_TYPE_COLD);
 effect eDamageB=EffectDamage(nDamage,DAMAGE_TYPE_BLUDGEONING);
 effect eDamageC=EffectDamage(nDamage/2,DAMAGE_TYPE_COLD);
 effect eDamageD=EffectDamage(nDamage/2,DAMAGE_TYPE_BLUDGEONING);
 int nXP=18+d6();

 if (nDone==TRUE)
  return;

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eBoom,OBJECT_SELF);
 ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCold,lSelf,45.0);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eIce,lSelf,45.0);
 SpeakString("The chest explodes in a mass of ice shards, releasing a freezing mist!");

 if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oTarget,nDC,SAVING_THROW_TYPE_COLD))
        {
          if (GetHasFeat(FEAT_IMPROVED_EVASION,oTarget))
           {
            ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageC,oTarget);
            ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageD,oTarget);
           }

          else
           {
            ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageA,oTarget);
            ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageB,oTarget);
           }

          if (GetIsPC(oTarget))
           SendMessageToPC(oTarget,"You are struck by ice shards!");
        }

       else if (GetHasFeat(FEAT_IMPROVED_EVASION,oTarget) || GetHasFeat(FEAT_EVASION,oTarget))
        {
         if (GetIsPC(oTarget))
          {
           GiveXPToCreature(oTarget,nXP+12);
           SendMessageToPC(oTarget,"Ice shards burst from the chest, but you dodge and avoid taking damage.");
          }
        }

       else
        {
         ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageC,oTarget);
         ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageD,oTarget);

         if (GetIsPC(oTarget))
          {
           GiveXPToCreature(oTarget,nXP);
           SendMessageToPC(oTarget,"You are struck by ice shards, though you dodge and avoid taking the worst of it.");
          }
        }

 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_scorch001",lSelf);
 DelayCommand(0.1,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(TRUE),OBJECT_SELF));
}
