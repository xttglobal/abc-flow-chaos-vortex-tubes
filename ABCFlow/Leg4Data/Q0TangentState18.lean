/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-209507 : ℚ) / 576460752303423488, (419019 : ℚ) / 1152921504606846976⟩, ⟨(-328433 : ℚ) / 1152921504606846976, (164213 : ℚ) / 576460752303423488⟩, ⟨(-43803 : ℚ) / 576460752303423488, (87603 : ℚ) / 1152921504606846976⟩], ![⟨(-14977613 : ℚ) / 144115188075855872, (119820905 : ℚ) / 1152921504606846976⟩, ⟨(-93952349 : ℚ) / 1152921504606846976, (46976173 : ℚ) / 576460752303423488⟩, ⟨(-6149227 : ℚ) / 288230376151711744, (12298453 : ℚ) / 576460752303423488⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state18, box18⟩

end ABCFlow.Leg4Tangent.Q0
