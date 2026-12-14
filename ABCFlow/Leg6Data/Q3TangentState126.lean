/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-729971222337 : ℚ) / 1152921504606846976, (729971220467 : ℚ) / 1152921504606846976⟩, ⟨(-28270017547 : ℚ) / 576460752303423488, (56540035091 : ℚ) / 1152921504606846976⟩, ⟨(-37383258793 : ℚ) / 1152921504606846976, (4672907349 : ℚ) / 144115188075855872⟩], ![⟨(-5726259584421 : ℚ) / 576460752303423488, (2863129792087 : ℚ) / 288230376151711744⟩, ⟨(-505252845189 : ℚ) / 1152921504606846976, (505252845165 : ℚ) / 1152921504606846976⟩, ⟨(-239886708897 : ℚ) / 1152921504606846976, (7496459653 : ℚ) / 36028797018963968⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state126, box126⟩

end ABCFlow.Leg6Tangent.Q3
