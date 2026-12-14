/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-4674598489985 : ℚ) / 1152921504606846976, (4674598491779 : ℚ) / 1152921504606846976⟩, ⟨(-42402185003 : ℚ) / 72057594037927936, (678434960061 : ℚ) / 1152921504606846976⟩, ⟨(-95876141545 : ℚ) / 576460752303423488, (191752283099 : ℚ) / 1152921504606846976⟩], ![⟨(-32899134467553 : ℚ) / 1152921504606846976, (4112391808421 : ℚ) / 144115188075855872⟩, ⟨(-4680474620597 : ℚ) / 1152921504606846976, (1170118655153 : ℚ) / 288230376151711744⟩, ⟨(-162709335541 : ℚ) / 144115188075855872, (650837342165 : ℚ) / 576460752303423488⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state126, box126⟩

end ABCFlow.Leg2Tangent.Q2
