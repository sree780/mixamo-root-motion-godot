# mixamo-root-motion-godot

The hip bone in mixamo root motion animations is used as the root bone, this caused some issues for me in godot, as the root motion is calculated by taking the positional and rotational track of the root bone and removing it from the animation, and making these root motion values accessible in script by some function calls in your character controller. This works for a root bone that exhibits only translation and no rotation, but the mixamo hip bone has rotation, i.e. in a strafing animation. this results in the final animation being oriented forwards since the root rotation is also canceled out along with translation.

## Fix Working

Creates a root bone, reparents hip bone to root bone, copies each key from positional track of hip bone, removes z component only, pastes this new track as the positional track of root bone, changes hip bone positional track to be hip_pos - root_pos, so that it is consistent with original animation but only hip bobbing motion stays on hip, and the root motion only gets the hip swaying, surging and of course regular motion.


## How to use

1) Make a .glb file with your Mixamo animations on a single Mixamo humanoid rig.
2) Import .glb into Godot.
3) Import this gdscript file into your project directory.
4) Import > Import Script > Path > (path to the previous step's file)
5) Reimport. Done
