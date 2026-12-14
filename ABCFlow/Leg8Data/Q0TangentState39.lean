/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-20664847 : ℚ) / 576460752303423488, (41329663 : ℚ) / 1152921504606846976⟩, ⟨(-12357693 : ℚ) / 1152921504606846976, (12357687 : ℚ) / 1152921504606846976⟩, ⟨(-6240713 : ℚ) / 1152921504606846976, (3120357 : ℚ) / 576460752303423488⟩], ![⟨(-5494681849 : ℚ) / 1152921504606846976, (1373670507 : ℚ) / 288230376151711744⟩, ⟨(-143245461 : ℚ) / 144115188075855872, (1145963711 : ℚ) / 1152921504606846976⟩, ⟨(-347310931 : ℚ) / 1152921504606846976, (347310931 : ℚ) / 1152921504606846976⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state39, box39⟩

end ABCFlow.Leg8Tangent.Q0
