void main()
{
 object oPC=GetLastOpenedBy();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nReward=GetLocalInt(OBJECT_SELF,"XPREWARD");

 if (GetIsPC(oPC) && nDone==FALSE)
  {
   GiveXPToCreature(oPC,nReward);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
