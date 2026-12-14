/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-828609 : ℚ) / 1152921504606846976, (828615 : ℚ) / 1152921504606846976⟩, ⟨(-667795 : ℚ) / 1152921504606846976, (333903 : ℚ) / 576460752303423488⟩, ⟨(-17475 : ℚ) / 144115188075855872, (139799 : ℚ) / 1152921504606846976⟩], ![⟨(-185531469 : ℚ) / 1152921504606846976, (185531475 : ℚ) / 1152921504606846976⟩, ⟨(-149636547 : ℚ) / 1152921504606846976, (149636555 : ℚ) / 1152921504606846976⟩, ⟨(-14978529 : ℚ) / 576460752303423488, (468079 : ℚ) / 18014398509481984⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state21, box21⟩

end ABCFlow.Leg7Tangent.Q2
