/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-33037 : ℚ) / 1152921504606846976, (33035 : ℚ) / 1152921504606846976⟩, ⟨(-13741 : ℚ) / 576460752303423488, (27481 : ℚ) / 1152921504606846976⟩, ⟨(-13233 : ℚ) / 576460752303423488, (13233 : ℚ) / 576460752303423488⟩], ![⟨(-7438959 : ℚ) / 1152921504606846976, (3719479 : ℚ) / 576460752303423488⟩, ⟨(-777171 : ℚ) / 144115188075855872, (6217367 : ℚ) / 1152921504606846976⟩, ⟨(-2995495 : ℚ) / 576460752303423488, (5990989 : ℚ) / 1152921504606846976⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state4, box4⟩

end ABCFlow.N0ReturnTangent.Q0
