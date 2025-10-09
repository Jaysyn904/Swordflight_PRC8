void main()
{
 object oPC=GetLastDisarmed();
 float fXP=IntToFloat(GetTrapDisarmDC(OBJECT_SELF))/3;
 int nXP=FloatToInt(fXP);

 if (GetIsPC(oPC))
  {
   GiveXPToCreature(oPC,nXP);
   AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
   FloatingTextStringOnCreature("You have removed a trap protecting an innocent person's goods.",oPC);
  }


}
