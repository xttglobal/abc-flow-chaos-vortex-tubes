/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-19405 : ℚ) / 1152921504606846976, (9703 : ℚ) / 576460752303423488⟩, ⟨(-17559 : ℚ) / 1152921504606846976, (8779 : ℚ) / 576460752303423488⟩, ⟨(-15861 : ℚ) / 1152921504606846976, (15863 : ℚ) / 1152921504606846976⟩], ![⟨(-4991331 : ℚ) / 1152921504606846976, (2495665 : ℚ) / 576460752303423488⟩, ⟨(-283207 : ℚ) / 72057594037927936, (4531311 : ℚ) / 1152921504606846976⟩, ⟨(-1023597 : ℚ) / 288230376151711744, (2047195 : ℚ) / 576460752303423488⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state3, box3⟩

end ABCFlow.Leg3Tangent.Q0
