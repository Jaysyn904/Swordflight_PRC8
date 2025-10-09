//Causes pile of bones to turn into a Skeleton Archer when event signaled.

void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
}

void main()
{
 int nUser=GetUserDefinedEventNumber();
 string sCritter="skeleton002";
 effect eSkel=EffectVisualEffect(VFX_FNF_SUMMON_UNDEAD);
 location lSelf=GetLocation(OBJECT_SELF);

 if (nUser==100)
  {
   DelayCommand(0.3,ActionCreate(sCritter,lSelf));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT, eSkel, lSelf);
   SetPlotFlag(OBJECT_SELF,FALSE);
   DestroyObject(OBJECT_SELF,0.5);
  }
}
