void main()
{
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR,PLAYER_CHAR_IS_PC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nXP=d6();

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
