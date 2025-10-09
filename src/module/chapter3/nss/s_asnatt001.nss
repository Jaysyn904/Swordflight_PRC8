void main()
{
 object oAsn=GetObjectByTag("assassin201");
 object oMove=GetObjectByTag("wp_gateb002");
 object oTrig=GetObjectByTag("tg_asnspeak003");

 if (GetLocalInt(oAsn,"PCTALK") > 1)
  return;

 AssignCommand(oAsn,JumpToObject(oMove));
 SetLocalInt(oAsn,"PCTALK",2);
 SetLocalInt(oTrig,"ONCEDONE",TRUE);
}
