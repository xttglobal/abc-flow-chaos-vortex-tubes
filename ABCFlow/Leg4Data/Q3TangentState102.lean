/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-11485094151 : ℚ) / 18014398509481984, (91880752489 : ℚ) / 144115188075855872⟩, ⟨(-134900745801 : ℚ) / 1152921504606846976, (134900745807 : ℚ) / 1152921504606846976⟩, ⟨(-37444731057 : ℚ) / 576460752303423488, (2340295691 : ℚ) / 36028797018963968⟩], ![⟨(-3091821065053 : ℚ) / 576460752303423488, (3091821066899 : ℚ) / 576460752303423488⟩, ⟨(-992536184565 : ℚ) / 1152921504606846976, (992536184571 : ℚ) / 1152921504606846976⟩, ⟨(-261856267117 : ℚ) / 576460752303423488, (523712534233 : ℚ) / 1152921504606846976⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state102, box102⟩

end ABCFlow.Leg4Tangent.Q3
