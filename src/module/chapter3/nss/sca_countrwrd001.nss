void main()
{
 object oPC=GetPCSpeaker();
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");
 int nXPa=GetLocalInt(OBJECT_SELF,"MYXP");
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 25;
 int nXPb=nXPa-nPenalty;
 int nTalk=GetLocalInt(OBJECT_SELF,"TALKCOUNT");

 if (nXPb < 1)
  {
   nXPb=1;
  }

 CreateItemOnObject(sItem,oPC);
 GiveXPToCreature(oPC,nXPb);
 SetLocalInt(OBJECT_SELF,"PCTALK",nTalk);
}
