/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-700933 : ℚ) / 576460752303423488, (1401871 : ℚ) / 1152921504606846976⟩, ⟨(-561381 : ℚ) / 576460752303423488, (561385 : ℚ) / 576460752303423488⟩, ⟨(-13359 : ℚ) / 72057594037927936, (213743 : ℚ) / 1152921504606846976⟩], ![⟨(-315107047 : ℚ) / 1152921504606846976, (315107049 : ℚ) / 1152921504606846976⟩, ⟨(-31506175 : ℚ) / 144115188075855872, (123071 : ℚ) / 562949953421312⟩, ⟨(-21872757 : ℚ) / 576460752303423488, (43745515 : ℚ) / 1152921504606846976⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state24, box24⟩

end ABCFlow.N0ReturnTangent.Q1
