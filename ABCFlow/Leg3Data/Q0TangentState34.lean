/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-10484155 : ℚ) / 1152921504606846976, (2621037 : ℚ) / 288230376151711744⟩, ⟨(-4976515 : ℚ) / 1152921504606846976, (4976503 : ℚ) / 1152921504606846976⟩, ⟨(-1674515 : ℚ) / 1152921504606846976, (837257 : ℚ) / 576460752303423488⟩], ![⟨(-1057618279 : ℚ) / 576460752303423488, (2115236597 : ℚ) / 1152921504606846976⟩, ⟨(-108533837 : ℚ) / 144115188075855872, (868270715 : ℚ) / 1152921504606846976⟩, ⟨(-194412335 : ℚ) / 1152921504606846976, (12150771 : ℚ) / 72057594037927936⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state34, box34⟩

end ABCFlow.Leg3Tangent.Q0
