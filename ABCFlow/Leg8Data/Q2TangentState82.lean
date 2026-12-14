/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-76581268629 : ℚ) / 576460752303423488, (19145317071 : ℚ) / 144115188075855872⟩, ⟨(-64723408793 : ℚ) / 1152921504606846976, (64723408791 : ℚ) / 1152921504606846976⟩, ⟨(-77359122859 : ℚ) / 1152921504606846976, (77359122849 : ℚ) / 1152921504606846976⟩], ![⟨(-291361524759 : ℚ) / 288230376151711744, (582723049395 : ℚ) / 576460752303423488⟩, ⟨(-468939768755 : ℚ) / 1152921504606846976, (468939768759 : ℚ) / 1152921504606846976⟩, ⟨(-2186126817 : ℚ) / 4503599627370496, (559648465137 : ℚ) / 1152921504606846976⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state82, box82⟩

end ABCFlow.Leg8Tangent.Q2
