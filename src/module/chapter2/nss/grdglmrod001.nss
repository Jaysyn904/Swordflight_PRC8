//Summons a Guard Golem
//8640.0=24 hrs.

#include "x2_inc_switches"

void SummonCritter(string sCritter, location lSpawn)
{
 effect eSummon=EffectSummonCreature(sCritter,VFX_FNF_SUMMON_MONSTER_1);

 ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eSummon,lSpawn,HoursToSeconds(8));
}

void main()
{
 int nEvent =GetUserDefinedItemEventNumber();
 object oPC;
 object oItem;

 // * This code runs when the Unique Power property of the item is used
 // * Note that this event fires PCs only
 if (nEvent ==  X2_ITEM_EVENT_ACTIVATE)
 {
  oPC=GetItemActivator();
  oItem=GetItemActivated();
  location lSummon=GetItemActivatedTargetLocation();
  string sArea=GetTag(GetArea(oPC));
  //effect eSummon=EffectSummonCreature("guardgolem001",VFX_FNF_SUMMON_MONSTER_1);

  if (sArea=="sewerhideout001" || sArea=="sewerhideout003")
   {
    //ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSummon,oPC,HoursToSeconds(8));
    SendMessageToPC(oPC,"A Guard Golem appears.");
    AssignCommand(oPC,SummonCritter("guardgolem001",lSummon));
   }

  else
   {
    FloatingTextStringOnCreature("This item should not have been used before you found your way into the Thieves' Guild. That is the only place in which it would function.",oPC);
   }
 }
}
