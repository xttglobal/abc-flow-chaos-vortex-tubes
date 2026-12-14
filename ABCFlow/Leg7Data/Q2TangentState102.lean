/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-460237581791 : ℚ) / 576460752303423488, (230118792175 : ℚ) / 288230376151711744⟩, ⟨(-216965427115 : ℚ) / 1152921504606846976, (108482713557 : ℚ) / 576460752303423488⟩, ⟨(-105916484227 : ℚ) / 1152921504606846976, (26479121057 : ℚ) / 288230376151711744⟩], ![⟨(-3577545548673 : ℚ) / 576460752303423488, (3577545551389 : ℚ) / 576460752303423488⟩, ⟨(-740996674437 : ℚ) / 576460752303423488, (370498337213 : ℚ) / 288230376151711744⟩, ⟨(-684475888251 : ℚ) / 1152921504606846976, (342237944131 : ℚ) / 576460752303423488⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state102, box102⟩

end ABCFlow.Leg7Tangent.Q2
