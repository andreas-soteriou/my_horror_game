class_name DoorClosing extends DoorState


func enter() -> void:
    door.close_door_animation()
    print("[DoorClosingState]: Entered")
func exit() -> void:
    print("[DoorClosingState]: Exited")   

func on_animation_finished(anim_name: String) -> void:
    if anim_name == "door_close":
        state_machine.transition("door_idle")

func get_state_name() -> String:
    return "door_closing"