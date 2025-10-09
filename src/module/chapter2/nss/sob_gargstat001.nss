//Slightly modified version of "nw_o2_gargoyle"

void main()
{
   object oCreature=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR, PLAYER_CHAR_IS_PC);
   object oSelf=OBJECT_SELF;
   location lSelf=GetLocation(oSelf);

   if (GetIsObjectValid(oCreature) == TRUE && GetDistanceToObject(oCreature) < 10.0)
   {
    effect eVis = EffectVisualEffect(VFX_COM_CHUNK_STONE_SMALL);
    CreateObject(OBJECT_TYPE_CREATURE,"gargoyle001",lSelf);
    ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
    SetPlotFlag(oSelf,FALSE);
    DestroyObject(oSelf,0.5);
   }
}
