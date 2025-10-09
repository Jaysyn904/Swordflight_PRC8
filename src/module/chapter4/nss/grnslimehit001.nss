//grnslimehit001: handles special Green Slime attack
#include "x2_inc_switches"

void main()
{
 int nEvent =GetUserDefinedItemEventNumber();
 object oPC;
 object oItem;

 if (nEvent ==X2_ITEM_EVENT_ONHITCAST)
    {
     oPC=GetFirstPC();
     oItem=GetSpellCastItem();
     object oOrigin=OBJECT_SELF ;
     object oTarget=GetSpellTargetObject();

     effect eDeath=SupernaturalEffect(EffectDeath());
     int nLevel=GetHitDice(oOrigin);
     int nCha=GetAbilityModifier(ABILITY_CHARISMA,oOrigin);
     int nDC=nLevel+nCha;
     int nSave=FortitudeSave(oTarget,nDC,SAVING_THROW_TYPE_POISON,oOrigin);
     string sName=GetName(oTarget);

     if (GetHasFeat(FEAT_VENOM_IMMUNITY,oTarget) || GetHasFeat(FEAT_DIAMOND_BODY,oTarget))
      {
       SendMessageToPC(oPC,sName+",having obtained a feat conferring immunity to such things, ignores the Green Slime's poison.");
      }

     else if (nSave < 1)
      {
       SendMessageToPC(oPC,sName+" is slain by the Green Slime's poison!");
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eDeath,oTarget);
      }

     else
      SendMessageToPC(oPC,sName+" resists the Green Slime's poison.");
    }
}
