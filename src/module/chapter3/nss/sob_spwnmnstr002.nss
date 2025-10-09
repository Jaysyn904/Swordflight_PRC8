//Causes placeable to transform into a monster whose resref is present on placeable as a local string when event signaled.

void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
}

void main()
{
 int nUser=GetUserDefinedEventNumber();
 //string sCritter=GetLocalString(OBJECT_SELF,"MYCRITTER");
 effect eVis=EffectVisualEffect(VFX_COM_CHUNK_GREEN_MEDIUM);
 location lSelf=GetLocation(OBJECT_SELF);

 if (nUser==100)
  {
   SpeakString("The slimy sludge about starts moving towards you on its own!");
   DelayCommand(0.3,ActionCreate("slime003",lSelf));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT, eVis, lSelf);
   SetPlotFlag(OBJECT_SELF,FALSE);
   DestroyObject(OBJECT_SELF,0.5);
  }
}
