/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-7333922125 : ℚ) / 1152921504606846976, (3666959593 : ℚ) / 576460752303423488⟩, ⟨(-3829142343 : ℚ) / 1152921504606846976, (3829142327 : ℚ) / 1152921504606846976⟩, ⟨(-495170661 : ℚ) / 144115188075855872, (495170661 : ℚ) / 144115188075855872⟩], ![⟨(-213207039277 : ℚ) / 1152921504606846976, (213207039395 : ℚ) / 1152921504606846976⟩, ⟨(-1113376533 : ℚ) / 36028797018963968, (35628049059 : ℚ) / 1152921504606846976⟩, ⟨(-36223776829 : ℚ) / 1152921504606846976, (565996513 : ℚ) / 18014398509481984⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state61, box61⟩

end ABCFlow.Leg7Tangent.Q0
