void main()
{
 object oPC=GetPCSpeaker();
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 10;
 int nXP=110-nPenalty;
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);

 if (nXP < 10)
  {
   nXP=10;
  }


 SetLocked(OBJECT_SELF,FALSE);
 PlaySound("gui_picklockopen");
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
 GiveXPToCreature(oPC,nXP);
}
