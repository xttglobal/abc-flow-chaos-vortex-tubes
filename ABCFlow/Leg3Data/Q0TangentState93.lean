/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-116420800527 : ℚ) / 288230376151711744, (232841600637 : ℚ) / 576460752303423488⟩, ⟨(-15859195025 : ℚ) / 288230376151711744, (31718390041 : ℚ) / 576460752303423488⟩, ⟨(-40100596831 : ℚ) / 1152921504606846976, (10025149211 : ℚ) / 288230376151711744⟩], ![⟨(-4344078161155 : ℚ) / 1152921504606846976, (2172039082085 : ℚ) / 576460752303423488⟩, ⟨(-560959459189 : ℚ) / 1152921504606846976, (70119932399 : ℚ) / 144115188075855872⟩, ⟨(-175902067197 : ℚ) / 576460752303423488, (43975516799 : ℚ) / 144115188075855872⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state93, box93⟩

end ABCFlow.Leg3Tangent.Q0
