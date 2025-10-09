//UserDefined Event script to make caller drunk
//Based on x2_def_userdef
#include "s_library001"

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser=GetUserDefinedEventNumber();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oFrnd=GetNearestObjectByTag("beldrunk002");
 object oSword=GetItemPossessedBy(OBJECT_SELF,"NW_WSWSC001");
 int nFrnd;
 int nRnd=Random(5);

  if (GetIsObjectValid(oFrnd) && !GetIsDead(oFrnd)
      && GetDistanceBetween(OBJECT_SELF,oFrnd) <= 10.0
      && !IsInConversation(oFrnd))
    {
     nFrnd=TRUE;
    }

  if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
   {
    Intoxicate(OBJECT_SELF);
    //DelayCommand(1.0,SetPlotFlag(OBJECT_SELF,TRUE));
   }

  else if (nUser==EVENT_HEARTBEAT && nTalk < 1 && !IsInConversation(OBJECT_SELF)
           && !GetIsInCombat(OBJECT_SELF))
   {
    ClearAllActions();
    if (nFrnd==TRUE)
     {
      AssignCommand(oFrnd,ClearAllActions());
      AssignCommand(oFrnd,SetFacing(45.0));
     }

    if (GetIsObjectValid(GetItemInSlot(INVENTORY_SLOT_RIGHTHAND)))
     {
      ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_RIGHTHAND));
     }

    switch (nRnd)
     {
      case 0:
      ActionPlayAnimation(ANIMATION_FIREFORGET_VICTORY1,1.0,3.0);
      SpeakString("Thhrows me out, willsh they? Har dare theys!");
      ActionPlayAnimation(ANIMATION_LOOPING_TALK_FORCEFUL, 1.0, 3.0);
      DelayCommand(3.0,ActionPlayAnimation(ANIMATION_LOOPING_PAUSE_DRUNK, 1.0, 3.0));

      if (nFrnd==TRUE)
       {
        AssignCommand(oFrnd,ActionSpeakString("Please, calm down."));
        AssignCommand(oFrnd,ActionPlayAnimation(ANIMATION_LOOPING_TALK_PLEADING, 1.0, 6.0));
       }

      break;

      case 1:
      ActionPlayAnimation(ANIMATION_FIREFORGET_TAUNT,1.0,3.0);
      SpeakString("Don't...Don't theys know who're...who'sh I am?");
      ActionPlayAnimation(ANIMATION_LOOPING_TALK_FORCEFUL, 1.0, 3.0);
      DelayCommand(3.0,ActionPlayAnimation(ANIMATION_LOOPING_PAUSE_DRUNK, 1.0, 3.0));

      if (nFrnd==TRUE)
       {
        AssignCommand(oFrnd,ActionSpeakString("Shouting like this isn't helping anything."));
        AssignCommand(oFrnd,ActionPlayAnimation(ANIMATION_LOOPING_TALK_PLEADING, 1.0, 6.0));
       }

      break;

      case 2:
      ActionPlayAnimation(ANIMATION_FIREFORGET_VICTORY2,1.0,3.0);
      SpeakString("Ther nerve of Shalud, ordering thoeshe goonsh to kick me out! He actsh like he ownsh ther place!");
      ActionPlayAnimation(ANIMATION_LOOPING_TALK_FORCEFUL, 1.0, 3.0);
      DelayCommand(3.0,ActionPlayAnimation(ANIMATION_LOOPING_PAUSE_DRUNK, 1.0, 3.0));

      if (nFrnd==TRUE)
       {
        AssignCommand(oFrnd,ActionSpeakString("You're talking nonsense."));
        AssignCommand(oFrnd,ActionPlayAnimation(ANIMATION_LOOPING_TALK_PLEADING, 1.0, 6.0));
       }

      break;

      case 3:
      ActionPlayAnimation(ANIMATION_FIREFORGET_VICTORY3,1.0,3.0);
      SpeakString("Shtupid rules! Shtupid bouncers! Theys make me sho mad.");
      ActionPlayAnimation(ANIMATION_LOOPING_TALK_FORCEFUL, 1.0, 3.0);
      DelayCommand(3.0,ActionPlayAnimation(ANIMATION_LOOPING_PAUSE_DRUNK, 1.0, 3.0));

      if (nFrnd==TRUE)
       {
        AssignCommand(oFrnd,ActionSpeakString("Why don't we just leave?"));
        AssignCommand(oFrnd,ActionPlayAnimation(ANIMATION_LOOPING_TALK_PLEADING, 1.0, 6.0));
       }

      break;

      case 4:
      ActionEquipItem(oSword,INVENTORY_SLOT_RIGHTHAND);
      SpeakString("I'ves got a shord! Maybe I should go back in and ushe it on thoeshe accurshed bouncers!");
      ActionPlayAnimation(ANIMATION_LOOPING_TALK_FORCEFUL, 1.0, 6.0);

      if (nFrnd==TRUE)
       {
        AssignCommand(oFrnd,ActionSpeakString("Put that away! Someone could get hurt."));
        AssignCommand(oFrnd,ActionPlayAnimation(ANIMATION_LOOPING_TALK_PLEADING, 1.0, 6.0));
       }

      break;
     }
   }
}
