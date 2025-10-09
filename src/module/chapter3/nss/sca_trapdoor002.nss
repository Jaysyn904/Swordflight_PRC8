void main()
{
 object oPC=GetPCSpeaker();
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 25;
 int nXP=175-nPenalty;
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);

 if (nXP < 25)
  {
   nXP=25;
  }

 SetLocked(OBJECT_SELF,FALSE);
 GiveXPToCreature(oPC,nXP);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eUnlock,GetLocation(OBJECT_SELF));
}
