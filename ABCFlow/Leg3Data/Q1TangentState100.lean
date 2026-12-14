/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-138694519979 : ℚ) / 288230376151711744, (138694520601 : ℚ) / 288230376151711744⟩, ⟨(-94969527763 : ℚ) / 1152921504606846976, (47484763881 : ℚ) / 576460752303423488⟩, ⟨(-55568745747 : ℚ) / 1152921504606846976, (55568745751 : ℚ) / 1152921504606846976⟩], ![⟨(-5105277548477 : ℚ) / 1152921504606846976, (638159693881 : ℚ) / 144115188075855872⟩, ⟨(-770054012395 : ℚ) / 1152921504606846976, (385027006197 : ℚ) / 576460752303423488⟩, ⟨(-429072497391 : ℚ) / 1152921504606846976, (429072497391 : ℚ) / 1152921504606846976⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state100, box100⟩

end ABCFlow.Leg3Tangent.Q1
