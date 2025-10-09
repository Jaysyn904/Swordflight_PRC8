void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");

 SendMessageToPC(oPC,"You have let the people on this farm know they are safe from Sadarash.");

 if (GetLocalInt(OBJECT_SELF,"PCTALK") < 1)
  {
   GiveXPToCreature(oPC,nXP*2);
  }

 else
  {
   GiveXPToCreature(oPC,nXP);
  }

 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
