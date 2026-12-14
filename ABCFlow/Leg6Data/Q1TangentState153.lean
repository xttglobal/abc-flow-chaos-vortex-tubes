/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State153
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box153 : Fin 2 → JetChecker.Box := ![![⟨(-1629085903129 : ℚ) / 576460752303423488, (3258171813741 : ℚ) / 1152921504606846976⟩, ⟨(-150650520513 : ℚ) / 576460752303423488, (150650520545 : ℚ) / 576460752303423488⟩, ⟨(-150539715597 : ℚ) / 1152921504606846976, (150539715605 : ℚ) / 1152921504606846976⟩], ![⟨(-4202641645325 : ℚ) / 144115188075855872, (33621133154845 : ℚ) / 1152921504606846976⟩, ⟨(-119061764263 : ℚ) / 72057594037927936, (238123528521 : ℚ) / 144115188075855872⟩, ⟨(-902837744387 : ℚ) / 1152921504606846976, (902837744383 : ℚ) / 1152921504606846976⟩]]

def state153 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state153, box153⟩

end ABCFlow.Leg6Tangent.Q1
