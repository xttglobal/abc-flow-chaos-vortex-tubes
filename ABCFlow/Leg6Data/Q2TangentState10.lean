/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-62617 : ℚ) / 576460752303423488, (125233 : ℚ) / 1152921504606846976⟩, ⟨(-83375 : ℚ) / 576460752303423488, (166749 : ℚ) / 1152921504606846976⟩, ⟨(-61943 : ℚ) / 1152921504606846976, (61943 : ℚ) / 1152921504606846976⟩], ![⟨(-297979 : ℚ) / 288230376151711744, (74495 : ℚ) / 72057594037927936⟩, ⟨(-792987 : ℚ) / 576460752303423488, (396493 : ℚ) / 288230376151711744⟩, ⟨(-598547 : ℚ) / 1152921504606846976, (299273 : ℚ) / 576460752303423488⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state10, box10⟩

end ABCFlow.Leg6Tangent.Q2
