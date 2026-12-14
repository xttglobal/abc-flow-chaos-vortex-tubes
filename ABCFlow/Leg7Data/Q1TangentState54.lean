/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-154404979 : ℚ) / 144115188075855872, (308809421 : ℚ) / 288230376151711744⟩, ⟨(-363395631 : ℚ) / 1152921504606846976, (363395611 : ℚ) / 1152921504606846976⟩, ⟨(-314248051 : ℚ) / 1152921504606846976, (157124025 : ℚ) / 576460752303423488⟩], ![⟨(-18791236489 : ℚ) / 288230376151711744, (293613071 : ℚ) / 4503599627370496⟩, ⟨(-644087657 : ℚ) / 144115188075855872, (2576350629 : ℚ) / 576460752303423488⟩, ⟨(-1894904173 : ℚ) / 576460752303423488, (1894904173 : ℚ) / 576460752303423488⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state54, box54⟩

end ABCFlow.Leg7Tangent.Q1
