/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-24220729265 : ℚ) / 1152921504606846976, (6055182621 : ℚ) / 288230376151711744⟩, ⟨(-34415557791 : ℚ) / 1152921504606846976, (34415557809 : ℚ) / 1152921504606846976⟩, ⟨(-13405403571 : ℚ) / 576460752303423488, (26810807143 : ℚ) / 1152921504606846976⟩], ![⟨(-255149048677 : ℚ) / 1152921504606846976, (63787261781 : ℚ) / 288230376151711744⟩, ⟨(-141580529947 : ℚ) / 576460752303423488, (283161059883 : ℚ) / 1152921504606846976⟩, ⟨(-109587034819 : ℚ) / 576460752303423488, (109587034819 : ℚ) / 576460752303423488⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state74, box74⟩

end ABCFlow.Leg4Tangent.Q1
