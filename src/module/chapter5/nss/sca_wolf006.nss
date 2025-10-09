void main ()
{
 object oPC=GetPCSpeaker();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk < 1)
  {
   SendMessageToPC(oPC,"Now freed from his cell, this man apparently intends to follow you rather than immediately escape to safety.");
   GiveXPToCreature(oPC,50);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   SetLocalInt(OBJECT_SELF,"FOLLOW",1);
   ActionForceFollowObject(oPC,4.0);
  }
}
