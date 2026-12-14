/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-401891689633 : ℚ) / 144115188075855872, (3215133518039 : ℚ) / 1152921504606846976⟩, ⟨(-86158990523 : ℚ) / 144115188075855872, (689271924211 : ℚ) / 1152921504606846976⟩, ⟨(-216555744685 : ℚ) / 1152921504606846976, (216555744695 : ℚ) / 1152921504606846976⟩], ![⟨(-24121030569689 : ℚ) / 1152921504606846976, (24121030570809 : ℚ) / 1152921504606846976⟩, ⟨(-5068567974489 : ℚ) / 1152921504606846976, (2534283987247 : ℚ) / 576460752303423488⟩, ⟨(-391781983443 : ℚ) / 288230376151711744, (783563966889 : ℚ) / 576460752303423488⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state124, box124⟩

end ABCFlow.Leg3Tangent.Q1
