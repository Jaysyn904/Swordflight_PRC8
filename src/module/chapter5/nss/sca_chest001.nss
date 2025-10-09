void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;

 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_KNOCK),oSelf);
 SetLocked(oSelf,FALSE);
 PlaySound("gui_picklockopen");
 GiveXPToCreature(oPC,10+d6());
}
