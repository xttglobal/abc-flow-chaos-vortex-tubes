/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-16880367 : ℚ) / 1152921504606846976, (8440177 : ℚ) / 576460752303423488⟩, ⟨(-6536761 : ℚ) / 1152921504606846976, (6536749 : ℚ) / 1152921504606846976⟩, ⟨(-2595967 : ℚ) / 1152921504606846976, (2595967 : ℚ) / 1152921504606846976⟩], ![⟨(-3140136843 : ℚ) / 1152921504606846976, (3140136899 : ℚ) / 1152921504606846976⟩, ⟨(-122405649 : ℚ) / 144115188075855872, (979245211 : ℚ) / 1152921504606846976⟩, ⟨(-245622803 : ℚ) / 1152921504606846976, (61405701 : ℚ) / 288230376151711744⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state36, box36⟩

end ABCFlow.Leg3Tangent.Q0
