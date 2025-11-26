package ohos_app_cangjie_entry
import ohos.ability.AbilityStage
import ohos.base.AppLog


class MyAbilityStage <: AbilityStage {
    public override func onCreate(): Unit {
        AppLog.info("MyAbilityStage onCreated.")
    }
}
