/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-420298207427 : ℚ) / 576460752303423488, (840596413881 : ℚ) / 1152921504606846976⟩, ⟨(-28906999133 : ℚ) / 288230376151711744, (57813998269 : ℚ) / 576460752303423488⟩, ⟨(-70885512299 : ℚ) / 1152921504606846976, (35442756149 : ℚ) / 576460752303423488⟩], ![⟨(-6664096115915 : ℚ) / 1152921504606846976, (3332048059705 : ℚ) / 576460752303423488⟩, ⟨(-218909162953 : ℚ) / 288230376151711744, (875636651795 : ℚ) / 1152921504606846976⟩, ⟨(-532294317381 : ℚ) / 1152921504606846976, (532294317395 : ℚ) / 1152921504606846976⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state94, box94⟩

end ABCFlow.Leg7Tangent.Q3
