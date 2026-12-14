/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-4129 : ℚ) / 144115188075855872, (4129 : ℚ) / 144115188075855872⟩, ⟨(-6871 : ℚ) / 288230376151711744, (6871 : ℚ) / 288230376151711744⟩, ⟨(-13231 : ℚ) / 576460752303423488, (13231 : ℚ) / 576460752303423488⟩], ![⟨(-7438457 : ℚ) / 1152921504606846976, (7438459 : ℚ) / 1152921504606846976⟩, ⟨(-6217343 : ℚ) / 1152921504606846976, (3108671 : ℚ) / 576460752303423488⟩, ⟨(-5990989 : ℚ) / 1152921504606846976, (2995495 : ℚ) / 576460752303423488⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state4, box4⟩

end ABCFlow.N0ReturnTangent.Q1
