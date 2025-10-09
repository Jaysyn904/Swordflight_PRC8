void main()
{
 object oPC=GetLastDisarmed();
 float fXP=IntToFloat(GetTrapDisarmDC(OBJECT_SELF))/3;
 int nXP=FloatToInt(fXP);

 if (GetIsPC(oPC))
  {
   GiveXPToCreature(oPC,nXP);
  }
}
