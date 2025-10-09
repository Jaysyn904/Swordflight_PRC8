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
 if (nEvent ==X2_ITEM_EVENT_ONHITCAST)
  {
   oItem  =  GetSpellCastItem(); // The item casting triggering this spellscript
   object oSpellOrigin=OBJECT_SELF;
   oPC = OBJECT_SELF;
   object oTarget=GetSpellTargetObject();
   string sTag=GetTag(oTarget);
   effect eSleep=ExtraordinaryEffect(EffectSleep());
   effect eSnore=EffectVisualEffect(VFX_IMP_SLEEP);

   if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
    {
     oPC=GetMaster(oPC);
    }

   if (sTag=="diretiger101" || sTag=="NW_DIRETIGER")
    {
     AssignCommand(oPC,ClearAllActions());
     AssignCommand(oTarget,ClearAllActions());
     AssignCommand(oTarget,SpeakString("The Tiger collapses!"));
     DelayCommand(0.1,ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSleep,oTarget));
     DelayCommand(2.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,eSnore,oTarget));
     AddJournalQuestEntry("j_animalship",3,oPC);
    }

   else
    {
     FloatingTextStringOnCreature("This is not a suitable target for the dagger's power.",oPC);
    }
  }
}
