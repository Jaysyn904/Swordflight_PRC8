//Causes statue to transform into a gargoyle
void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
}

void main()
{
 int nUser=GetUserDefinedEventNumber();
 effect eVis = EffectVisualEffect(VFX_COM_CHUNK_STONE_SMALL);
 location lSelf=GetLocation(OBJECT_SELF);

 if (nUser==100)
  {
   DelayCommand(0.3,ActionCreate("gargoyle001",lSelf));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT, eVis, lSelf);
   SetPlotFlag(OBJECT_SELF,FALSE);
   DestroyObject(OBJECT_SELF,0.5);
  }
}
