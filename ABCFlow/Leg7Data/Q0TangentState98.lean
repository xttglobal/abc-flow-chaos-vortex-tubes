/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-1042777520209 : ℚ) / 1152921504606846976, (521388757229 : ℚ) / 576460752303423488⟩, ⟨(-128751083461 : ℚ) / 1152921504606846976, (32187770865 : ℚ) / 288230376151711744⟩, ⟨(-23035120773 : ℚ) / 288230376151711744, (92140483087 : ℚ) / 1152921504606846976⟩], ![⟨(-8187545619129 : ℚ) / 1152921504606846976, (8187545619483 : ℚ) / 1152921504606846976⟩, ⟨(-465933057451 : ℚ) / 576460752303423488, (116483264361 : ℚ) / 144115188075855872⟩, ⟨(-162591035337 : ℚ) / 288230376151711744, (650364141359 : ℚ) / 1152921504606846976⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state98, box98⟩

end ABCFlow.Leg7Tangent.Q0
