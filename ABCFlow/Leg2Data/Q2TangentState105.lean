/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-390832938927 : ℚ) / 1152921504606846976, (195416470439 : ℚ) / 576460752303423488⟩, ⟨(-111169654651 : ℚ) / 576460752303423488, (111169654643 : ℚ) / 576460752303423488⟩, ⟨(-53787571335 : ℚ) / 576460752303423488, (107575142675 : ℚ) / 1152921504606846976⟩], ![⟨(-1649967573987 : ℚ) / 576460752303423488, (3299935147867 : ℚ) / 1152921504606846976⟩, ⟨(-404148899621 : ℚ) / 288230376151711744, (1616595598493 : ℚ) / 1152921504606846976⟩, ⟨(-46151583959 : ℚ) / 72057594037927936, (46151583959 : ℚ) / 72057594037927936⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state105, box105⟩

end ABCFlow.Leg2Tangent.Q2
