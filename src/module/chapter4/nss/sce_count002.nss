void main()
{
 object oPC=GetPCSpeaker();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk < 1)
  {
   SendMessageToPC(oPC,"You confronted an illusion.");
   GiveXPToCreature(oPC,5);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }
}
