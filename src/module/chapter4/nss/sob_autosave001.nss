void main()
{
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (fQuest==2.1 && nDone==FALSE)
  {
   DoSinglePlayerAutoSave();
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
