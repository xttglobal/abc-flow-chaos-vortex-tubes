/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-128703 : ℚ) / 288230376151711744, (514809 : ℚ) / 1152921504606846976⟩, ⟨(-3225 : ℚ) / 9007199254740992, (412793 : ℚ) / 1152921504606846976⟩, ⟨(-3 : ℚ) / 35184372088832, (98303 : ℚ) / 1152921504606846976⟩], ![⟨(-69018629 : ℚ) / 576460752303423488, (69018633 : ℚ) / 576460752303423488⟩, ⟨(-110732281 : ℚ) / 1152921504606846976, (110732279 : ℚ) / 1152921504606846976⟩, ⟨(-25612617 : ℚ) / 1152921504606846976, (12806309 : ℚ) / 576460752303423488⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state19, box19⟩

end ABCFlow.Leg3Tangent.Q2
