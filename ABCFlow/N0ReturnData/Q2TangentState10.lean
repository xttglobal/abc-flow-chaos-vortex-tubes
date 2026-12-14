/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-63065 : ℚ) / 576460752303423488, (63065 : ℚ) / 576460752303423488⟩, ⟨(-13477 : ℚ) / 144115188075855872, (53907 : ℚ) / 576460752303423488⟩, ⟨(-20099 : ℚ) / 288230376151711744, (40197 : ℚ) / 576460752303423488⟩], ![⟨(-14725801 : ℚ) / 576460752303423488, (14725801 : ℚ) / 576460752303423488⟩, ⟨(-25285699 : ℚ) / 1152921504606846976, (25285701 : ℚ) / 1152921504606846976⟩, ⟨(-18908231 : ℚ) / 1152921504606846976, (9454115 : ℚ) / 576460752303423488⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state10, box10⟩

end ABCFlow.N0ReturnTangent.Q2
