void main()
{
 object oEnter=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nID=StringToInt(GetStringRight(GetTag(OBJECT_SELF),1));

 if (GetTag(oEnter) != "zarala001")
  return;

 if (nDone==TRUE)
  return;

 AssignCommand(oEnter,SpeakString("Odd, we passed near this cave entrance before, when we were going in the other direction, but I do not remember noticing it at the time.  Were these minotuars concealing it, or is it possible they have carved out some of this since then?"));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

 if (nID==1)
  SetLocalInt(GetObjectByTag("tg_zarmaze002"),"ONCEDONE",TRUE);

 else if (nID==2)
  SetLocalInt(GetObjectByTag("tg_zarmaze001"),"ONCEDONE",TRUE);
}
