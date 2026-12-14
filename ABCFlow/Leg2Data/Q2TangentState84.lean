/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-40871311553 : ℚ) / 288230376151711744, (163485247309 : ℚ) / 1152921504606846976⟩, ⟨(-30791573705 : ℚ) / 576460752303423488, (30791573699 : ℚ) / 576460752303423488⟩, ⟨(-27962460157 : ℚ) / 576460752303423488, (27962460163 : ℚ) / 576460752303423488⟩], ![⟨(-721526809779 : ℚ) / 576460752303423488, (1443053619501 : ℚ) / 1152921504606846976⟩, ⟨(-517047542975 : ℚ) / 1152921504606846976, (64630942873 : ℚ) / 144115188075855872⟩, ⟨(-469020695797 : ℚ) / 1152921504606846976, (469020695787 : ℚ) / 1152921504606846976⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state84, box84⟩

end ABCFlow.Leg2Tangent.Q2
