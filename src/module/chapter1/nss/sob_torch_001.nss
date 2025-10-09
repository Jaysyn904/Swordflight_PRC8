//If off, and if PC has a torch, turns the placeable object's animation on.
//Torch is removed in the process.
//If on, turns off and gives PC a torch.
//Place in OnUsed slot of a Torch Bracket or similar placeable.
//For reference: NW_IT_TORCH001 (torch)
//Unfortunately, as of now this will not work with custom torches.

void main()
{
 object oPC=GetLastUsedBy();
 int nTorch=GetLocalInt(OBJECT_SELF,"TORCH");
 object oTorch=GetItemPossessedBy(oPC,"NW_IT_TORCH001");

 if (nTorch==TRUE)
  {
   SetLocalInt(OBJECT_SELF,"TORCH",FALSE);
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   SetPlaceableIllumination(OBJECT_SELF, FALSE);
   CreateItemOnObject("nw_it_torch001",oPC);
   SpeakString("You remove the torch from the bracket.");
  }

 else if (nTorch==FALSE && GetIsObjectValid(oTorch))
  {
   SetLocalInt(OBJECT_SELF,"TORCH",TRUE);
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   SetPlaceableIllumination(OBJECT_SELF, TRUE);
   DestroyObject(oTorch);
   SpeakString("You place a torch in the bracket.");
   PlaySound("al_cv_firetorch1");
  }

 else
  {
   SpeakString("If you had a torch, you could place it in this bracket.");
  }

 RecomputeStaticLighting(GetArea(OBJECT_SELF));
}
