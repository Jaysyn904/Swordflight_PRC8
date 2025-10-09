void main()
{
 object oPC=GetPCSpeaker();
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nAlign=GetGoodEvilValue(oPC);

 FloatingTextStringOnCreature("Alignment Shift: Good +1",oPC);

 if (nAlign==100)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly good alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_GOOD,1);

 SetLocalInt(OBJECT_SELF,"PCTALK",nCount+1);
 ActionMoveAwayFromObject(oPC,TRUE,15.0);
 DestroyObject(OBJECT_SELF,5.0);
}
