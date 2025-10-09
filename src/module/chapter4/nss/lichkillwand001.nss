#include "x2_inc_switches"
//#include "nw_i0_spells"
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
   int nRnd=Random(26)+25;
   effect eHurtA=EffectDamage(nRnd+d10(15),DAMAGE_TYPE_POSITIVE);
   effect eHurtB=EffectSpellFailure(nRnd);
   effect eVis=EffectVisualEffect(VFX_IMP_HEAD_HOLY);

   if (nRace != RACIAL_TYPE_UNDEAD)
    FloatingTextStringOnCreature("The special power of this item is only useful against undead.",oPC);

   else
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHurtA,oTarg);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eHurtB,oTarg,300.0);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarg);
    }
  }
}
