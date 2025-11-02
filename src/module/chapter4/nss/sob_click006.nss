void main()
{
 object oPC=GetClickingObject();
 int nLevel=GetHitDice(oPC);
 int nXP=4000/nLevel;
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 location lExit=GetLocation(GetObjectByTag("wp_dr_mflayer003"));

 if (nDone==FALSE && GetIsPC(oPC))
  {
   CreateObject(OBJECT_TYPE_PLACEABLE,"dr_scrtmf001",lExit);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   SendMessageToPC(oPC,"You have escaped the pit.");
   GiveXPToCreature(oPC,nXP);
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);

}
