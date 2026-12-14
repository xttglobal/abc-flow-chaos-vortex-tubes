/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-242930707 : ℚ) / 1152921504606846976, (60732671 : ℚ) / 288230376151711744⟩, ⟨(-52092191 : ℚ) / 1152921504606846976, (13023051 : ℚ) / 288230376151711744⟩, ⟨(-123652107 : ℚ) / 1152921504606846976, (123652097 : ℚ) / 1152921504606846976⟩], ![⟨(-7265142475 : ℚ) / 1152921504606846976, (454071405 : ℚ) / 72057594037927936⟩, ⟨(-391990807 : ℚ) / 288230376151711744, (1567963229 : ℚ) / 1152921504606846976⟩, ⟨(-959786489 : ℚ) / 288230376151711744, (3839145961 : ℚ) / 1152921504606846976⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state46, box46⟩

end ABCFlow.Leg6Tangent.Q3
