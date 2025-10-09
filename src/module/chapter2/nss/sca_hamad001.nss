void main()
{
 object oPC=GetPCSpeaker();
 int nDone=GetLocalInt(OBJECT_SELF,"ITEMDONE");

 if (nDone==FALSE)
  {
   CreateItemOnObject("palrune001",oPC);
   SetLocalInt(OBJECT_SELF,"ITEMDONE",TRUE);
  }

 else
  {
   FloatingTextStringOnCreature("Hamad has already given you the rune.",oPC);
  }
}
