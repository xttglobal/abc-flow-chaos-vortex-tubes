/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-45782630777 : ℚ) / 1152921504606846976, (715353595 : ℚ) / 18014398509481984⟩, ⟨(-29953750869 : ℚ) / 1152921504606846976, (29953750853 : ℚ) / 1152921504606846976⟩, ⟨(-38396183181 : ℚ) / 1152921504606846976, (2399761449 : ℚ) / 72057594037927936⟩], ![⟨(-450133043865 : ℚ) / 1152921504606846976, (450133043939 : ℚ) / 1152921504606846976⟩, ⟨(-134847795973 : ℚ) / 576460752303423488, (269695591937 : ℚ) / 1152921504606846976⟩, ⟨(-344073216061 : ℚ) / 1152921504606846976, (344073216065 : ℚ) / 1152921504606846976⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state77, box77⟩

end ABCFlow.Leg3Tangent.Q2
