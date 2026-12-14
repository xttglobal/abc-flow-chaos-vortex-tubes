/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-37009 : ℚ) / 1152921504606846976, (37007 : ℚ) / 1152921504606846976⟩, ⟨(-36197 : ℚ) / 1152921504606846976, (36195 : ℚ) / 1152921504606846976⟩, ⟨(-24555 : ℚ) / 1152921504606846976, (6139 : ℚ) / 288230376151711744⟩], ![⟨(-169793 : ℚ) / 576460752303423488, (339589 : ℚ) / 1152921504606846976⟩, ⟨(-166435 : ℚ) / 576460752303423488, (166435 : ℚ) / 576460752303423488⟩, ⟨(-114479 : ℚ) / 576460752303423488, (114479 : ℚ) / 576460752303423488⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state5, box5⟩

end ABCFlow.Leg6Tangent.Q2
