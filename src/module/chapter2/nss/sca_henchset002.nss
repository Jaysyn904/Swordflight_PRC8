void main()
{
 object oMod=GetModule();
 int nHench=GetLocalInt(oMod,"HENCHBANTER");

 SetLocalInt(oMod,"HENCHBANTER",nHench+1);
}
