/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-457342334565 : ℚ) / 1152921504606846976, (457342331821 : ℚ) / 1152921504606846976⟩, ⟨(-110341180703 : ℚ) / 1152921504606846976, (55170590351 : ℚ) / 576460752303423488⟩, ⟨(-67412383953 : ℚ) / 1152921504606846976, (33706191975 : ℚ) / 576460752303423488⟩], ![⟨(-3625260274701 : ℚ) / 1152921504606846976, (3625260274867 : ℚ) / 1152921504606846976⟩, ⟨(-839540809657 : ℚ) / 1152921504606846976, (839540809641 : ℚ) / 1152921504606846976⟩, ⟨(-32013413095 : ℚ) / 72057594037927936, (128053652383 : ℚ) / 288230376151711744⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state89, box89⟩

end ABCFlow.Leg7Tangent.Q0
