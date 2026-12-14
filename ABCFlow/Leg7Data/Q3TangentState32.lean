/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-3647911 : ℚ) / 576460752303423488, (7295817 : ℚ) / 1152921504606846976⟩, ⟨(-2393687 : ℚ) / 576460752303423488, (598421 : ℚ) / 144115188075855872⟩, ⟨(-669813 : ℚ) / 576460752303423488, (1339625 : ℚ) / 1152921504606846976⟩], ![⟨(-170195375 : ℚ) / 144115188075855872, (1361563027 : ℚ) / 1152921504606846976⟩, ⟨(-103535875 : ℚ) / 144115188075855872, (414143507 : ℚ) / 576460752303423488⟩, ⟨(-21428969 : ℚ) / 144115188075855872, (171431753 : ℚ) / 1152921504606846976⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state32, box32⟩

end ABCFlow.Leg7Tangent.Q3
