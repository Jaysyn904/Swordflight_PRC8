void main()
{
 object oPC=GetLastUsedBy();
 object oSelf=OBJECT_SELF;
 object oArea=GetArea(oSelf);
 effect eDamage=EffectDamage(d6(),DAMAGE_TYPE_MAGICAL);
 effect eHit=EffectVisualEffect(VFX_IMP_MAGBLUE);
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 int nRed=GetLocalInt(oArea,"RED");
 int nYellow=GetLocalInt(oArea,"YELLOW");
 int nBlue=GetLocalInt(oArea,"BLUE");
 object oDoorA=GetObjectByTag("dr_orcmtn036"); //Green
 object oDoorB=GetObjectByTag("dr_orcmtn037"); //Orange
 object oDoorC=GetObjectByTag("dr_orcmtn038"); //Purple
 int nRewardA=GetLocalInt(oSelf,"GREENREWARD");
 int nRewardB=GetLocalInt(oSelf,"ORANGEREWARD");
 int nRewardC=GetLocalInt(oSelf,"PURPLEREWARD");
 int nXP=100;

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (nBlue==2 && nYellow==2)
  {
   if (GetLocked(oDoorA))
    {
     SetLocked(oDoorA,FALSE);
     DelayCommand(0.5,PlaySound("gui_picklockopen"));
     DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoorA));
     SpeakString("You have unlocked one of the door to the south!");

     if (nRewardA==FALSE)
      {
       GiveXPToCreature(oPC,nXP);
       SetLocalInt(oSelf,"GREENREWARD",TRUE);
      }
    }

    else
    {
     SpeakString("The door associated with this color combination is already unlocked. You will need to set up another combination for this to do something.");
    }

   if (GetIsOpen(oDoorB))
    {
     AssignCommand(oDoorB,ActionCloseDoor(oDoorB));
    }

   if (GetIsOpen(oDoorC))
    {
     AssignCommand(oDoorC,ActionCloseDoor(oDoorC));
    }

   SetLocked(oDoorB,TRUE);
   SetLocked(oDoorC,TRUE);
  }

 else if (nRed==2 && nYellow==2)
  {
   if (GetLocked(oDoorB))
    {
     SetLocked(oDoorB,FALSE);
     DelayCommand(0.5,PlaySound("gui_picklockopen"));
     DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoorB));
     SpeakString("You have unlocked one of the door to the north!");

     if (nRewardB==FALSE)
      {
       GiveXPToCreature(oPC,nXP);
       SetLocalInt(oSelf,"ORANGEREWARD",TRUE);
      }
    }

   else
    {
     SpeakString("The door associated with this color combination is already unlocked. You will need to set up another combination for this to do something.");
    }

   if (GetIsOpen(oDoorA))
    {
     AssignCommand(oDoorA,ActionCloseDoor(oDoorA));
    }

   if (GetIsOpen(oDoorC))
    {
     AssignCommand(oDoorC,ActionCloseDoor(oDoorC));
    }

   SetLocked(oDoorA,TRUE);
   SetLocked(oDoorC,TRUE);
  }

 else if (nRed==2 && nBlue==2)
  {
   if (GetLocked(oDoorC))
    {
     SetLocked(oDoorC,FALSE);
     DelayCommand(0.5,PlaySound("gui_picklockopen"));
     DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoorC));
     SpeakString("You have unlocked one of the door to the west!");

     if (nRewardC==FALSE)
      {
       GiveXPToCreature(oPC,nXP);
       SetLocalInt(oSelf,"PURPLEREWARD",TRUE);
      }
    }

   else
    {
     SpeakString("The door associated with this color combination is already unlocked. You will need to set up another combination for this to do something.");
    }

   if (GetIsOpen(oDoorA))
    {
     AssignCommand(oDoorA,ActionCloseDoor(oDoorA));
    }

   if (GetIsOpen(oDoorB))
    {
     AssignCommand(oDoorB,ActionCloseDoor(oDoorB));
    }

   SetLocked(oDoorA,TRUE);
   SetLocked(oDoorB,TRUE);
  }

 else
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   PlayVoiceChat(VOICE_CHAT_PAIN3,oPC);
   SpeakString("A bolt of magic strikes you when you use the lever. Clearly it is not currently set to do anything useful.");
  }

  ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
