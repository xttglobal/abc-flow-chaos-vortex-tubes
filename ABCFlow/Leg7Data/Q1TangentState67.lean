/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-17732345387 : ℚ) / 1152921504606846976, (8866170553 : ℚ) / 576460752303423488⟩, ⟨(-1170569607 : ℚ) / 72057594037927936, (9364556849 : ℚ) / 576460752303423488⟩, ⟨(-1958252831 : ℚ) / 144115188075855872, (7833011323 : ℚ) / 576460752303423488⟩], ![⟨(-135496687515 : ℚ) / 576460752303423488, (270993375473 : ℚ) / 1152921504606846976⟩, ⟨(-147737799793 : ℚ) / 1152921504606846976, (73868899899 : ℚ) / 576460752303423488⟩, ⟨(-122964963501 : ℚ) / 1152921504606846976, (61482481753 : ℚ) / 576460752303423488⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state67, box67⟩

end ABCFlow.Leg7Tangent.Q1
