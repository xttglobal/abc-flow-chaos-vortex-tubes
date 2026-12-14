/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-2076309 : ℚ) / 1152921504606846976, (2076297 : ℚ) / 1152921504606846976⟩, ⟨(-200953 : ℚ) / 144115188075855872, (803805 : ℚ) / 576460752303423488⟩, ⟨(-320543 : ℚ) / 1152921504606846976, (160271 : ℚ) / 576460752303423488⟩], ![⟨(-227397003 : ℚ) / 576460752303423488, (454794011 : ℚ) / 1152921504606846976⟩, ⟨(-349064127 : ℚ) / 1152921504606846976, (5454127 : ℚ) / 18014398509481984⟩, ⟨(-30118863 : ℚ) / 576460752303423488, (1882429 : ℚ) / 36028797018963968⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state26, box26⟩

end ABCFlow.N0ReturnTangent.Q2
