/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-82157248981 : ℚ) / 1152921504606846976, (41078624391 : ℚ) / 576460752303423488⟩, ⟨(-13480867601 : ℚ) / 288230376151711744, (53923470407 : ℚ) / 1152921504606846976⟩, ⟨(-68383735973 : ℚ) / 1152921504606846976, (68383735969 : ℚ) / 1152921504606846976⟩], ![⟨(-339947704491 : ℚ) / 576460752303423488, (679895409701 : ℚ) / 1152921504606846976⟩, ⟨(-414497546201 : ℚ) / 1152921504606846976, (12953048319 : ℚ) / 36028797018963968⟩, ⟨(-523331386155 : ℚ) / 1152921504606846976, (65416423271 : ℚ) / 144115188075855872⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state78, box78⟩

end ABCFlow.Leg7Tangent.Q3
