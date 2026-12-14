/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-24781 : ℚ) / 576460752303423488, (6195 : ℚ) / 144115188075855872⟩, ⟨(-24001 : ℚ) / 576460752303423488, (48001 : ℚ) / 1152921504606846976⟩, ⟨(-30195 : ℚ) / 1152921504606846976, (7549 : ℚ) / 288230376151711744⟩], ![⟨(-230175 : ℚ) / 576460752303423488, (230177 : ℚ) / 576460752303423488⟩, ⟨(-223283 : ℚ) / 576460752303423488, (223283 : ℚ) / 576460752303423488⟩, ⟨(-285597 : ℚ) / 1152921504606846976, (71399 : ℚ) / 288230376151711744⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state6, box6⟩

end ABCFlow.Leg6Tangent.Q2
