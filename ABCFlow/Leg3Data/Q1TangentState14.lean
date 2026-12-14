/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-264743 : ℚ) / 1152921504606846976, (132375 : ℚ) / 576460752303423488⟩, ⟨(-184567 : ℚ) / 1152921504606846976, (184565 : ℚ) / 1152921504606846976⟩, ⟨(-93361 : ℚ) / 1152921504606846976, (93365 : ℚ) / 1152921504606846976⟩], ![⟨(-71814499 : ℚ) / 1152921504606846976, (71814503 : ℚ) / 1152921504606846976⟩, ⟨(-25098093 : ℚ) / 576460752303423488, (12549047 : ℚ) / 288230376151711744⟩, ⟨(-6361175 : ℚ) / 288230376151711744, (25444701 : ℚ) / 1152921504606846976⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state14, box14⟩

end ABCFlow.Leg3Tangent.Q1
