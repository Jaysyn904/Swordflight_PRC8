void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 location lSelf=GetLocation(oSelf);
 effect eVis = EffectVisualEffect(VFX_FNF_SMOKE_PUFF);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
 SetPlotFlag(oSelf,FALSE);
 DestroyObject(oSelf);
 CreateObject(OBJECT_TYPE_PLACEABLE,"ethchest001",lSelf);
 GiveXPToCreature(oPC,100);
}
