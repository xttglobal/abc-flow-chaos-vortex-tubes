/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-21191605243 : ℚ) / 144115188075855872, (169532842859 : ℚ) / 1152921504606846976⟩, ⟨(-29494970453 : ℚ) / 576460752303423488, (7373742613 : ℚ) / 144115188075855872⟩, ⟨(-48544444815 : ℚ) / 1152921504606846976, (48544444819 : ℚ) / 1152921504606846976⟩], ![⟨(-398835677725 : ℚ) / 288230376151711744, (1595342711847 : ℚ) / 1152921504606846976⟩, ⟨(-263787855075 : ℚ) / 576460752303423488, (527575710151 : ℚ) / 1152921504606846976⟩, ⟨(-433693749927 : ℚ) / 1152921504606846976, (216846874963 : ℚ) / 576460752303423488⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state85, box85⟩

end ABCFlow.Leg3Tangent.Q1
