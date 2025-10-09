void main()
{
 object oMod=GetModule();
 int nBanter=GetLocalInt(oMod,"HENCHBANTER")+1;

 SetLocalInt(oMod,"HENCHBANTER",nBanter);
}
