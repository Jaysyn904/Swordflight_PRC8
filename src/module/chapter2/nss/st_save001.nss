void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetIsPC(oPC) && nDone==FALSE)
  {
   DoSinglePlayerAutoSave();
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
