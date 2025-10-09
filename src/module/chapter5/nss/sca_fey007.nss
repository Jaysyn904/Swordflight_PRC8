void main()
{
 object oBush=GetObjectByTag("pl_sdruid001");
 int nTalk=GetLocalInt(oBush,"PCTALK");

 if (nTalk < 1)
  SetLocalInt(oBush,"PCTALK",1);
}
