/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-2349098811 : ℚ) / 1152921504606846976, (2349098747 : ℚ) / 1152921504606846976⟩, ⟨(-927139847 : ℚ) / 1152921504606846976, (927139853 : ℚ) / 1152921504606846976⟩, ⟨(-861822985 : ℚ) / 1152921504606846976, (861822971 : ℚ) / 1152921504606846976⟩], ![⟨(-57357973651 : ℚ) / 1152921504606846976, (57357973577 : ℚ) / 1152921504606846976⟩, ⟨(-14797355441 : ℚ) / 1152921504606846976, (3699338859 : ℚ) / 288230376151711744⟩, ⟨(-3444533697 : ℚ) / 288230376151711744, (13778134787 : ℚ) / 1152921504606846976⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state75, box75⟩

end ABCFlow.Leg6Tangent.Q0
