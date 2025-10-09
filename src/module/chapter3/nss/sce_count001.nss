void main()
{
 object oPC=GetPCSpeaker();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nTalk==1 && nDone==FALSE)
  {
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
