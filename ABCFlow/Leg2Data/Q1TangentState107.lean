/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-41100524979 : ℚ) / 144115188075855872, (41100524859 : ℚ) / 144115188075855872⟩, ⟨(-236726913229 : ℚ) / 1152921504606846976, (3698858019 : ℚ) / 18014398509481984⟩, ⟨(-78597862115 : ℚ) / 576460752303423488, (157195724239 : ℚ) / 1152921504606846976⟩], ![⟨(-1368320154551 : ℚ) / 576460752303423488, (2736640308433 : ℚ) / 1152921504606846976⟩, ⟨(-213710305419 : ℚ) / 144115188075855872, (854841221669 : ℚ) / 576460752303423488⟩, ⟨(-1072383042787 : ℚ) / 1152921504606846976, (536191521395 : ℚ) / 576460752303423488⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state107, box107⟩

end ABCFlow.Leg2Tangent.Q1
