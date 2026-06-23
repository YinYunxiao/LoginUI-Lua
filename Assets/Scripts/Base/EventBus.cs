using System;
using XLua;

[LuaCallCSharp]
public class EventBus : SingleBaseMono<EventBus>
{
    private event Action StartAction;
    private event Action FixedUpdateAction;
    private event Action UpdateAction;
    private event Action LateUpdateAction;

    // 注册方法
    public void RegisterStart(Action action) { StartAction += action; }
    public void UnregisterStart(Action action) { StartAction -= action; }

    public void RegisterFixedUpdate(Action action) { FixedUpdateAction += action; }
    public void UnregisterFixedUpdate(Action action) { FixedUpdateAction -= action; }

    public void RegisterUpdate(Action action) { UpdateAction += action; }
    public void UnregisterUpdate(Action action) { UpdateAction -= action; }

    public void RegisterLateUpdate(Action action) { LateUpdateAction += action; }
    public void UnregisterLateUpdate(Action action) { LateUpdateAction -= action; }

    private void Start()
    {
        StartAction?.Invoke();
    }

    private void FixedUpdate()
    {
        FixedUpdateAction?.Invoke();
    }

    private void Update()
    {
        UpdateAction?.Invoke();
    }

    private void LateUpdate()
    {
        LateUpdateAction?.Invoke();
    }
}
