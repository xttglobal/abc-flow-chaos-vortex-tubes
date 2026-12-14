/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-120158356321 : ℚ) / 1152921504606846976, (60079178163 : ℚ) / 576460752303423488⟩, ⟨(-25253705639 : ℚ) / 576460752303423488, (12626852819 : ℚ) / 288230376151711744⟩, ⟨(-59888766537 : ℚ) / 1152921504606846976, (14972191635 : ℚ) / 288230376151711744⟩], ![⟨(-1065803069557 : ℚ) / 1152921504606846976, (1065803068881 : ℚ) / 1152921504606846976⟩, ⟨(-212514581489 : ℚ) / 576460752303423488, (425029162985 : ℚ) / 1152921504606846976⟩, ⟨(-503206801193 : ℚ) / 1152921504606846976, (15725212537 : ℚ) / 36028797018963968⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state82, box82⟩

end ABCFlow.Leg2Tangent.Q3
