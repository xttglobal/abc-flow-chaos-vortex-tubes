/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-76838594539 : ℚ) / 288230376151711744, (19209648607 : ℚ) / 72057594037927936⟩, ⟨(-245573939119 : ℚ) / 1152921504606846976, (122786969553 : ℚ) / 576460752303423488⟩, ⟨(-190256724049 : ℚ) / 1152921504606846976, (190256724055 : ℚ) / 1152921504606846976⟩], ![⟨(-2532337836231 : ℚ) / 1152921504606846976, (316542229569 : ℚ) / 144115188075855872⟩, ⟨(-1765417716541 : ℚ) / 1152921504606846976, (1765417716501 : ℚ) / 1152921504606846976⟩, ⟨(-1294299239615 : ℚ) / 1152921504606846976, (1294299239633 : ℚ) / 1152921504606846976⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state108, box108⟩

end ABCFlow.Leg2Tangent.Q0
