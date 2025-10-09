void main()
{
 object oTrans=GetLocalObject(GetModule(),"BACKTRANS");

 SetLocalInt(oTrans,"BACKCHECK",FALSE);
 DeleteLocalObject(GetModule(),"BACKTRANS");
}
