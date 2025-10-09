void main()
{
 object oPC=GetEnteringObject();
 object oTeth=GetObjectByTag("tethtoril001");
 object oZar=GetObjectByTag("zarala001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 object oMoveA=GetObjectByTag("wp_zarala003");
 object oMoveB=GetObjectByTag("wp_tethtoril001");
 float fDistA=GetDistanceBetween(oZar,oMoveA);
 float fDistB=GetDistanceBetween(oTeth,oMoveB);

 if (!GetIsPC(oPC))
  return;

 if (nDone==FALSE)
  {
   SetCutsceneMode(oPC);
   DelayCommand(2.0,AssignCommand(oPC,ActionMoveToObject(oTeth,TRUE)));
   DelayCommand(2.0,AssignCommand(oPC,ActionStartConversation(oTeth)));
   DelayCommand(6.0,SetCutsceneMode(oPC,FALSE));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   //SetLocalFloat(GetModule(),"MAINQUEST",3.1);
  }

 if (fQuest==3.1)
  {
   if (fDistA > 1.0)
    AssignCommand(oZar,JumpToObject(oMoveA));

   if (fDistB > 1.0)
    AssignCommand(oTeth,JumpToObject(oMoveB));
  }
}
