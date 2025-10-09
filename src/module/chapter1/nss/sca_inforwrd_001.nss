void main()
{
 object oPC=GetPCSpeaker();

 if (GetLocalInt(GetArea(OBJECT_SELF),"BATINFO")==FALSE)
  {
   GiveXPToCreature(oPC,25);
   SendMessageToPC(oPC,"You have learned something useful.");
   SetLocalInt(GetArea(OBJECT_SELF),"BATINFO",TRUE);
  }
}
