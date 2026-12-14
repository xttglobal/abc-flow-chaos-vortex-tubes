/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-4455914495601 : ℚ) / 1152921504606846976, (4455914498159 : ℚ) / 1152921504606846976⟩, ⟨(-861521930457 : ℚ) / 1152921504606846976, (430760965239 : ℚ) / 576460752303423488⟩, ⟨(-272000762923 : ℚ) / 1152921504606846976, (136000381465 : ℚ) / 576460752303423488⟩], ![⟨(-15153369440921 : ℚ) / 576460752303423488, (30306738878517 : ℚ) / 1152921504606846976⟩, ⟨(-5732663654893 : ℚ) / 1152921504606846976, (5732663654893 : ℚ) / 1152921504606846976⟩, ⟨(-222427320961 : ℚ) / 144115188075855872, (444854641923 : ℚ) / 288230376151711744⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state126, box126⟩

end ABCFlow.Leg4Tangent.Q1
