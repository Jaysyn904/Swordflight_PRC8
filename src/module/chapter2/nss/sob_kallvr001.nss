void main()
{
 object oPC=GetLastUsedBy();
 int nQuest=GetLocalInt(GetModule(),"MAINQUEST");
 object oArea=GetArea(OBJECT_SELF);
 int nState=GetLocalInt(oArea,"PUZZLESTATE");
 int nID=StringToInt(GetStringRight(GetTag(OBJECT_SELF),1));
 effect eDamage=EffectDamage(d6(4),DAMAGE_TYPE_MAGICAL);
 effect eHit=EffectVisualEffect(VFX_IMP_MAGBLUE);
 effect eDone=EffectVisualEffect(VFX_FNF_TIME_STOP);
 object oZar=GetObjectByTag("zarala001");

 if (nQuest < 4)
  {
   SpeakString("You decide that it is probably a bad idea to start pulling these levers at random with no idea of their purpose. It might be better to go back to the portal and see if there is a way out of this place.");
  }

 else
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

   if (nState==0 && nID==3)
    {
     SpeakString("Nothing obvious happens as a result of pulling the lever. You hope it is the correct one.");
     SetLocalInt(oArea,"PUZZLESTATE",nState+1);
    }

   else if (nState==1 && nID==1)
    {
     SpeakString("Nothing obvious happens as a result of pulling the lever. You hope it is the correct one.");
     SetLocalInt(oArea,"PUZZLESTATE",nState+1);
    }

   else if (nState==2 && nID==2)
    {
     SpeakString("Nothing obvious happens as a result of pulling the lever. You hope it is the correct one.");
     SetLocalInt(oArea,"PUZZLESTATE",nState+1);
    }

   else if (nState==3 && nID==3)
    {
     SpeakString("Nothing obvious happens as a result of pulling the lever. You hope it is the correct one.");
     SetLocalInt(oArea,"PUZZLESTATE",nState+1);
    }

   else if (nState==4 && nID==2)
    {
     SpeakString("Nothing obvious happens as a result of pulling the lever. You hope it is the correct one.");
     SetLocalInt(oArea,"PUZZLESTATE",nState+1);
    }

   else if (nState==5 && nID==3)
    {
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDone,GetLocation(OBJECT_SELF));
     SpeakString("Some sort of magic seems to be released when you pull this lever.");
     SetLocalInt(oArea,"PUZZLESTATE",nState+1);
     SetLocalInt(oArea,"READY",TRUE);

     if (!GetIsDead(oZar))
      AssignCommand(oZar,SpeakString("I think that's it. Now we just need to press down the two globes and the portal should reopen."));
    }

   else if (nState==6)
    {
     SpeakString("The levers have been pulled in the corret sequence and are now set. There is nothing more to be done with them.");
    }

   else
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
     PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
     SpeakString("That was not the correct lever for this point in the sequence. The sequence has been reset now, and must be started from the beginning.");
     SetLocalInt(oArea,"PUZZLESTATE",0);
    }

   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
  }
}
