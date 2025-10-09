void main()
{
 object oPC=GetLastUsedBy();
 object oArea=GetArea(OBJECT_SELF);
 string sDoor=GetLocalString(OBJECT_SELF,"MYDOOR");
 object oDoor=GetNearestObjectByTag(sDoor);
 //int nDist=GetLocalInt(OBJECT_SELF,"DISTANT");
 float fDist=GetDistanceBetween(OBJECT_SELF,oDoor);
 int nActive=GetLocalInt(OBJECT_SELF,"ACTIVE");
 effect eDamage=EffectDamage(d6(3)+12,DAMAGE_TYPE_MAGICAL);
 effect eHit=EffectVisualEffect(VFX_IMP_MAGBLUE);
 int nCount=GetLocalInt(oArea,"REWARDCOUNT")+1;
 int nXP=175-(25*nCount);

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (nActive==FALSE)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   PlayVoiceChat(VOICE_CHAT_PAIN2,oPC);
   SpeakString("This lever blasts you with magical force when you attempt to operate it.");
  }

 else if (GetLocked(oDoor)==TRUE)
  {
   SetLocked(oDoor,FALSE);
   AssignCommand(oDoor,ActionOpenDoor(oDoor));

   if (fDist > 15.0)
    SpeakString("As you operate the lever, you hear in the distance the sound of a door opening somewhere.");

   else
    SpeakString("The lever unlocks and opens the door before you.");

   if (nCount < 6)
    {
     GiveXPToCreature(oPC,nXP);
     SetLocalInt(oArea,"REWARDCOUNT",nCount);
    }
  }

 else
  {
   AssignCommand(oDoor,ActionCloseDoor(oDoor));
   SetLocked(oDoor,TRUE);

   if (fDist > 15.0)
    SpeakString("As you operate the lever, you hear in the distance the sound of a door closing somewhere.");

   else
    SpeakString("The lever closes and locks the door before you.");
  }

 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
