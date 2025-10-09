void main()
{
 object oPC=GetPCSpeaker();
 int nDone=GetLocalInt(OBJECT_SELF,"DONEA");

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,40);
   SetLocalInt(OBJECT_SELF,"DONEA",TRUE);
  }
}
