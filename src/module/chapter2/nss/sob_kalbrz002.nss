//Make PC read the description on a placeable when he interacts with it
void main()
{
 object oPC=GetLastUsedBy();
 object oExamine=OBJECT_SELF;
 int nQuest=GetLocalInt(GetModule(),"MAINQUEST");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==TRUE)
  return;

 if (nQuest < 4)
  AssignCommand(oPC,ActionExamine(oExamine));

 else
  ActionStartConversation(oPC);
}
