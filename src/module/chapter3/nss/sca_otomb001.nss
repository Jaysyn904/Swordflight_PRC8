void main()
{
 object oPC=GetPCSpeaker();
 object oMove=GetObjectByTag("wp_otomb002");
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oTrig=GetNearestObjectByTag("tg_otomb001");

 if (nCount < 1)
  {
   SetPlotFlag(OBJECT_SELF,TRUE);
   GiveXPToCreature(oPC,25);
   DeleteLocalString(oTrig,"MYSPEAKER");
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }

 AssignCommand(OBJECT_SELF,ActionMoveToObject(oMove,TRUE));
 DestroyObject(OBJECT_SELF,5.0);

}
