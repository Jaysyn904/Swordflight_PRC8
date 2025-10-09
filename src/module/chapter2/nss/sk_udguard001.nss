const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();

 if(nUser == EVENT_HEARTBEAT ) //HEARTBEAT
  {
   if (GetLocalInt(GetModule(),"MAINQUEST")==5)
    ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),OBJECT_SELF);
  }

}
