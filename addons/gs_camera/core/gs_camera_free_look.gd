class_name GSCameraFreeLook
extends GSSimCameraFreeLook

## The controls of a roaming camera: yaw, pitch and a position, moved by a game's own input (spectator roam, flythrough, debug camera).
## It reads no input and touches no camera: the game feeds it numbers via `seed_from()`, `look()` and `step()`. What is shared is the arithmetic that is easy to get wrong: pitch clamped short of straight up, movement along the way the camera faces, and speed scaling.

## Short of 90 degrees: at straight up the forward and up vectors are parallel and the basis is garbage.
const MAX_PITCH := deg_to_rad(89.0)

var position := Vector3.ZERO
## Radians.
var yaw: float = 0.0
var pitch: float = 0.0
