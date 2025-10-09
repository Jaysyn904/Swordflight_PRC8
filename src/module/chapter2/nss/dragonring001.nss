#include "x2_inc_switches"
#include "prc_inc_racial"

void main()
{
 int nEvent=GetUserDefinedItemEventNumber();
 object oPC;
 object oItem;

 if (nEvent == X2_ITEM_EVENT_ACTIVATE)
  {
   oPC=GetItemActivator();
   oItem=GetItemActivated();
   object oTarg=GetItemActivatedTarget();
   int nRace=MyPRCGetRacialType(oTarg);
   effect eHurtA=EffectDamage(12+d12(8));
   effect eHurtB=EffectAttackDecrease(4);
   effect eHurtC=EffectACDecrease(4);
   effect eHurtD=EffectSavingThrowDecrease(SAVING_THROW_ALL,d4());
   effect eHurtE=EffectSpellResistanceDecrease(4+d4(2));
   effect eVis=EffectVisualEffect(VFX_IMP_DOOM);

   if (nRace != RACIAL_TYPE_DRAGON)
    FloatingTextStringOnCreature("The special power of this item is only useful against dragons.",oPC);

   else
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHurtA,oTarg);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eHurtB,oTarg,720.0);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eHurtC,oTarg,720.0);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eHurtD,oTarg,720.0);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eHurtE,oTarg,720.0);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarg);
    }
  }
}
