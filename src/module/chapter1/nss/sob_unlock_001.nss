void main()
{
 object oPC=GetLastUnlocked();
 float fXP=IntToFloat(GetLockUnlockDC(OBJECT_SELF))/3;
 int nXP=FloatToInt(fXP);

 if (GetIsPC(oPC))
  {
   GiveXPToCreature(oPC,nXP);
  }
}
