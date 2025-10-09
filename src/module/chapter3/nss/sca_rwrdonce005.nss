void main()
{
 object oPC=GetFirstPC();
 int nDone=GetLocalInt(OBJECT_SELF,"REWARDDONE");

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,d6());
   SetLocalInt(OBJECT_SELF,"REWARDDONE",TRUE);
  }
}
