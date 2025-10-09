//Slightly modified version of Bioware's "x3_tr_dismounth"

#include "x3_inc_horse"

void main()
{
    string sHitch=GetLocalString(OBJECT_SELF,"MYPOST");
    object oCreature=GetEnteringObject();
    location lLoc=GetLocation(oCreature);
    //object oHitch=GetNearestObjectByTag("X3_HITCHING_POST",oCreature);
    object oHitch=GetObjectByTag(sHitch);
    int bAnim=!GetLocalInt(OBJECT_SELF,"bDismountFast"); // animated dismount on this trigger by default (ie. variable not set)
    float fX3_MOUNT_MULTIPLE=GetLocalFloat(GetArea(oCreature),"fX3_MOUNT_MULTIPLE");
    float fX3_DISMOUNT_MULTIPLE=GetLocalFloat(GetArea(oCreature),"fX3_DISMOUNT_MULTIPLE");
    if (GetLocalFloat(oCreature,"fX3_MOUNT_MULTIPLE")>fX3_MOUNT_MULTIPLE) fX3_MOUNT_MULTIPLE=GetLocalFloat(oCreature,"fX3_MOUNT_MULTIPLE");
    if (fX3_MOUNT_MULTIPLE<=0.0) fX3_MOUNT_MULTIPLE=1.0;
    if (GetLocalFloat(oCreature,"fX3_DISMOUNT_MULTIPLE")>0.0) fX3_DISMOUNT_MULTIPLE=GetLocalFloat(oCreature,"fX3_DISMOUNT_MULTIPLE");
    if (fX3_DISMOUNT_MULTIPLE>0.0) fX3_MOUNT_MULTIPLE=fX3_DISMOUNT_MULTIPLE; // use dismount multiple instead of mount multiple
    //replace 2. with 4. next too lines?
    float fDelay=4.0*fX3_MOUNT_MULTIPLE; // non-animated dismount lasts 1.0+1.0=2.0 by default, so wait at least that!
    if (bAnim) fDelay+=4.8*fX3_MOUNT_MULTIPLE; // animated dismount lasts (X3_ACTION_DELAY+HORSE_DISMOUNT_DURATION+1.0)*fX3_MOUNT_MULTIPLE=4.8 by default, so wait at least that!
    if (HorseGetIsMounted(oCreature)&&!HorseGetIsAMount(oCreature))
    { // is mounted
        AssignCommand(oCreature,ClearAllActions(TRUE));
        AssignCommand(oCreature,HORSE_SupportDismountWrapper(bAnim,TRUE));
        DelayCommand(fDelay,HorseHitchHorses(oHitch,oCreature,lLoc));
    } // is mounted
    else if (HorseGetIsAMount(oCreature))
    { // hitch
        DelayCommand(fDelay,HorseHitchHorses(oHitch,GetMaster(oCreature),lLoc));
    } // hitch
}
