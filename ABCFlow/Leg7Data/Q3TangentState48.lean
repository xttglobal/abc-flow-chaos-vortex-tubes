/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-148351597 : ℚ) / 576460752303423488, (296703089 : ℚ) / 1152921504606846976⟩, ⟨(-15702563 : ℚ) / 288230376151711744, (62810247 : ℚ) / 1152921504606846976⟩, ⟨(-12866573 : ℚ) / 288230376151711744, (25733147 : ℚ) / 576460752303423488⟩], ![⟨(-27079285571 : ℚ) / 1152921504606846976, (13539642971 : ℚ) / 576460752303423488⟩, ⟨(-1045146767 : ℚ) / 576460752303423488, (2090293543 : ℚ) / 1152921504606846976⟩, ⟨(-556524735 : ℚ) / 576460752303423488, (556524735 : ℚ) / 576460752303423488⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state48, box48⟩

end ABCFlow.Leg7Tangent.Q3
