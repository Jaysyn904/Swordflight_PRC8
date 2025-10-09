//Causes pile of bones to turn into a Skeletal Sentinel when event signaled.

void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
}

void main()
{
 int nUser=GetUserDefinedEventNumber();
 string sCritter;
 effect eSkel=EffectVisualEffect(VFX_FNF_SUMMON_UNDEAD);
 location lSelf=GetLocation(OBJECT_SELF);
 int nRnd=Random(3)+1;

 switch (nRnd)
  {
   case 1:
   sCritter="zombie001";
   break;

   case 2:
   sCritter="zombie002";
   break;

   case 3:
   sCritter="zombie003";
   break;
  }

 if (nUser==100)
  {
   DelayCommand(0.3,ActionCreate(sCritter,lSelf));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT, eSkel, lSelf);
   SetPlotFlag(OBJECT_SELF,FALSE);
   DestroyObject(OBJECT_SELF,0.5);
  }
}
