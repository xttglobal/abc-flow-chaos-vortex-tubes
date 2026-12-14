/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-9750008673 : ℚ) / 1152921504606846976, (4875004339 : ℚ) / 576460752303423488⟩, ⟨(-12329052965 : ℚ) / 1152921504606846976, (6164526537 : ℚ) / 576460752303423488⟩, ⟨(-176774385 : ℚ) / 576460752303423488, (353548769 : ℚ) / 1152921504606846976⟩], ![⟨(-87573990085 : ℚ) / 576460752303423488, (175147980035 : ℚ) / 1152921504606846976⟩, ⟨(-98558165141 : ℚ) / 576460752303423488, (98558165105 : ℚ) / 576460752303423488⟩, ⟨(-708627445 : ℚ) / 144115188075855872, (2834509781 : ℚ) / 576460752303423488⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state94, box94⟩

end ABCFlow.Leg6Tangent.Q1
