/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-15004429 : ℚ) / 18014398509481984, (960281613 : ℚ) / 1152921504606846976⟩, ⟨(-64714733 : ℚ) / 288230376151711744, (258858911 : ℚ) / 1152921504606846976⟩, ⟨(-113301903 : ℚ) / 576460752303423488, (226603805 : ℚ) / 1152921504606846976⟩], ![⟨(-63421779175 : ℚ) / 1152921504606846976, (15855444841 : ℚ) / 288230376151711744⟩, ⟨(-4122033295 : ℚ) / 1152921504606846976, (4122033297 : ℚ) / 1152921504606846976⟩, ⟨(-733136545 : ℚ) / 288230376151711744, (2932546179 : ℚ) / 1152921504606846976⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state53, box53⟩

end ABCFlow.Leg7Tangent.Q1
