/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-169252781617 : ℚ) / 576460752303423488, (84626390487 : ℚ) / 288230376151711744⟩, ⟨(-347045096047 : ℚ) / 1152921504606846976, (43380637007 : ℚ) / 144115188075855872⟩, ⟨(-156835213771 : ℚ) / 576460752303423488, (156835213769 : ℚ) / 576460752303423488⟩], ![⟨(-2513153475175 : ℚ) / 1152921504606846976, (2513153475657 : ℚ) / 1152921504606846976⟩, ⟨(-571099548609 : ℚ) / 288230376151711744, (2284398194433 : ℚ) / 1152921504606846976⟩, ⟨(-1974526862273 : ℚ) / 1152921504606846976, (493631715567 : ℚ) / 288230376151711744⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state110, box110⟩

end ABCFlow.N0ReturnTangent.Q2
