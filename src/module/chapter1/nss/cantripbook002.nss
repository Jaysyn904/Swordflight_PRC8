//cantripbook002
//explodes in flames when acquired by evil PC
//based on x2_it_example

#include "x2_inc_switches"

void main()
{
    int nEvent =GetUserDefinedItemEventNumber();
    object oPC;
    object oItem;

    if (nEvent == X2_ITEM_EVENT_ACQUIRE)
    {
     oPC = GetModuleItemAcquiredBy();
     oItem  = GetModuleItemAcquired();
     int nAsc=GetAssociateType(oPC);
     int nRnd=Random(3);

     if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

     if (GetIsPC(oPC) && GetAlignmentGoodEvil(oPC)==ALIGNMENT_EVIL)
     {
      FloatingTextStringOnCreature("This book bursts into flames at the touch of your evil. You hastily drop what remains of it.",oPC,TRUE);
      DestroyObject(oItem);
      GiveXPToCreature(oPC,25);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_COM_HIT_FIRE),oPC);

      if (GetCurrentHitPoints(oPC) > 1)  //Let's not kill the player with this effect
       {
        ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(1,DAMAGE_TYPE_FIRE),oPC);

        switch (nRnd)
         {
          case 0:
          AssignCommand(oPC,PlayVoiceChat(VOICE_CHAT_PAIN1,oPC));
          break;

          case 1:
          AssignCommand(oPC,PlayVoiceChat(VOICE_CHAT_PAIN2,oPC));
          break;

          case 2:
          AssignCommand(oPC,PlayVoiceChat(VOICE_CHAT_PAIN3,oPC));
          break;
         }
       }
     }

    }
}
