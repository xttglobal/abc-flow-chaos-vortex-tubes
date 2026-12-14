/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-1406324269 : ℚ) / 576460752303423488, (1406324023 : ℚ) / 576460752303423488⟩, ⟨(-1225251405 : ℚ) / 1152921504606846976, (1225251403 : ℚ) / 1152921504606846976⟩, ⟨(-128320141 : ℚ) / 144115188075855872, (1026561127 : ℚ) / 1152921504606846976⟩], ![⟨(-28617338723 : ℚ) / 288230376151711744, (114469357703 : ℚ) / 1152921504606846976⟩, ⟨(-6041440597 : ℚ) / 576460752303423488, (6041440601 : ℚ) / 576460752303423488⟩, ⟨(-4831520793 : ℚ) / 576460752303423488, (9663041587 : ℚ) / 1152921504606846976⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state57, box57⟩

end ABCFlow.Leg8Tangent.Q0
