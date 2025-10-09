void main()
{
 object oPC=GetFirstPC();
 int nAlign=GetAlignmentGoodEvil(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nRnd=Random(2)+1;

 if (nDone==TRUE)
  return;

 if (nAlign==ALIGNMENT_GOOD)
  CreateItemOnObject("giantscythe001");

 else if (nAlign==ALIGNMENT_NEUTRAL)
  CreateItemOnObject("natscythe001");

 else if (nRnd==2)
  CreateItemOnObject("giantscythe001");

 else
  CreateItemOnObject("natscythe001");

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
