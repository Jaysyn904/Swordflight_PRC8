//Script for unique power on Quord's Axe

#include "x2_inc_switches"

void main()
{
    int nEvent =GetUserDefinedItemEventNumber();
    object oPC;
    object oItem;

   //SendMessageToPC(GetFirstPC(),IntToString(nEvent));

    // * This code runs when the item has the OnHitCastSpell: Unique power property
    // * and it hits a target(weapon) or is being hit (armor)
    // * Note that this event fires for non PC creatures as well.
    if (nEvent == X2_ITEM_EVENT_ONHITCAST)
    {
        oItem  =  GetSpellCastItem();                  // The item casting triggering this spellscript
        object oSpellOrigin = OBJECT_SELF ;
        object oSpellTarget = GetSpellTargetObject();
        int nCount=GetLocalInt(oSpellTarget,"QUORDHIT")+1;
        string sCount=IntToString(nCount);
        string sID=GetTag(oSpellTarget);
        oPC = GetFirstPC();
        effect eVis=EffectVisualEffect(VFX_IMP_REDUCE_ABILITY_SCORE);

        if (nCount < 11)
         {
          SetLocalInt(oSpellTarget,"QUORDHIT",nCount);

          if (nCount==1 && sID=="krakach001")
           {
            ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
            FloatingTextStringOnCreature("Quord has scored a hit on the dragon with his axe!",oSpellOrigin);
           }

          else if (sID=="krakach001")
           {
            ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
            FloatingTextStringOnCreature("Quord has scored "+sCount+" hits with his axe!",oSpellOrigin);
           }
         }
    }

}
