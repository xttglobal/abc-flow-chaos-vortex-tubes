/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-1794129 : ℚ) / 1152921504606846976, (897067 : ℚ) / 576460752303423488⟩, ⟨(-1388759 : ℚ) / 1152921504606846976, (1388749 : ℚ) / 1152921504606846976⟩, ⟨(-276825 : ℚ) / 1152921504606846976, (276825 : ℚ) / 1152921504606846976⟩], ![⟨(-453751459 : ℚ) / 1152921504606846976, (113437867 : ℚ) / 288230376151711744⟩, ⟨(-174075549 : ℚ) / 576460752303423488, (174075555 : ℚ) / 576460752303423488⟩, ⟨(-60059859 : ℚ) / 1152921504606846976, (60059859 : ℚ) / 1152921504606846976⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state26, box26⟩

end ABCFlow.Leg3Tangent.Q0
