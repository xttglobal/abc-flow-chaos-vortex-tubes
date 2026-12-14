/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-554154786781 : ℚ) / 144115188075855872, (2216619146251 : ℚ) / 576460752303423488⟩, ⟨(-855753106879 : ℚ) / 1152921504606846976, (855753106915 : ℚ) / 1152921504606846976⟩, ⟨(-269758707961 : ℚ) / 1152921504606846976, (134879353991 : ℚ) / 576460752303423488⟩], ![⟨(-30096591293707 : ℚ) / 1152921504606846976, (15048295646543 : ℚ) / 576460752303423488⟩, ⟨(-5683240715417 : ℚ) / 1152921504606846976, (2841620357683 : ℚ) / 576460752303423488⟩, ⟨(-880612687251 : ℚ) / 576460752303423488, (1761225374465 : ℚ) / 1152921504606846976⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state126, box126⟩

end ABCFlow.Leg4Tangent.Q0
