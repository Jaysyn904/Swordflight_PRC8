void main()
{
 object oPC=GetPCSpeaker();
 int nDone=GetLocalInt(OBJECT_SELF,"DONEB");

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,40);
   SetLocalInt(OBJECT_SELF,"DONEB",TRUE);
  }
}
