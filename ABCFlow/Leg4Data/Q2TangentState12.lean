/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-83623 : ℚ) / 576460752303423488, (167247 : ℚ) / 1152921504606846976⟩, ⟨(-124093 : ℚ) / 1152921504606846976, (124091 : ℚ) / 1152921504606846976⟩, ⟨(-82677 : ℚ) / 1152921504606846976, (20669 : ℚ) / 288230376151711744⟩], ![⟨(-48107817 : ℚ) / 1152921504606846976, (12026955 : ℚ) / 288230376151711744⟩, ⟨(-8954013 : ℚ) / 288230376151711744, (35816053 : ℚ) / 1152921504606846976⟩, ⟨(-11965525 : ℚ) / 576460752303423488, (5982763 : ℚ) / 288230376151711744⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state12, box12⟩

end ABCFlow.Leg4Tangent.Q2
