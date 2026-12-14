/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-96739 : ℚ) / 1152921504606846976, (96741 : ℚ) / 1152921504606846976⟩, ⟨(-89847 : ℚ) / 1152921504606846976, (44923 : ℚ) / 576460752303423488⟩, ⟨(-8315 : ℚ) / 144115188075855872, (66519 : ℚ) / 1152921504606846976⟩], ![⟨(-21902179 : ℚ) / 1152921504606846976, (21902181 : ℚ) / 1152921504606846976⟩, ⟨(-20421301 : ℚ) / 1152921504606846976, (20421303 : ℚ) / 1152921504606846976⟩, ⟨(-15148901 : ℚ) / 1152921504606846976, (7574451 : ℚ) / 576460752303423488⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state9, box9⟩

end ABCFlow.Leg7Tangent.Q3
