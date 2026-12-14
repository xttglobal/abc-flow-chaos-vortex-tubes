/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-140289447951 : ℚ) / 1152921504606846976, (140289448925 : ℚ) / 1152921504606846976⟩, ⟨(-28257149841 : ℚ) / 576460752303423488, (7064287459 : ℚ) / 144115188075855872⟩, ⟨(-58412251519 : ℚ) / 1152921504606846976, (14603062883 : ℚ) / 288230376151711744⟩], ![⟨(-620301140857 : ℚ) / 576460752303423488, (19384410651 : ℚ) / 18014398509481984⟩, ⟨(-474713986101 : ℚ) / 1152921504606846976, (237356993055 : ℚ) / 576460752303423488⟩, ⟨(-30627548259 : ℚ) / 72057594037927936, (490040772133 : ℚ) / 1152921504606846976⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state83, box83⟩

end ABCFlow.Leg2Tangent.Q2
