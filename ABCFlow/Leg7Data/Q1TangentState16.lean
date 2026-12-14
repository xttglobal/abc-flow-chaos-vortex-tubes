/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-414637 : ℚ) / 1152921504606846976, (414633 : ℚ) / 1152921504606846976⟩, ⟨(-293923 : ℚ) / 1152921504606846976, (293913 : ℚ) / 1152921504606846976⟩, ⟨(-106169 : ℚ) / 1152921504606846976, (106165 : ℚ) / 1152921504606846976⟩], ![⟨(-47245253 : ℚ) / 576460752303423488, (94490509 : ℚ) / 1152921504606846976⟩, ⟨(-33532127 : ℚ) / 576460752303423488, (16766063 : ℚ) / 288230376151711744⟩, ⟨(-24170755 : ℚ) / 1152921504606846976, (24170753 : ℚ) / 1152921504606846976⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state16, box16⟩

end ABCFlow.Leg7Tangent.Q1
