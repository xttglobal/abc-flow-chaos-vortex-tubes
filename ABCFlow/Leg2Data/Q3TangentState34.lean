/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-5638709 : ℚ) / 576460752303423488, (1409677 : ℚ) / 144115188075855872⟩, ⟨(-5369591 : ℚ) / 1152921504606846976, (2684797 : ℚ) / 576460752303423488⟩, ⟨(-225761 : ℚ) / 144115188075855872, (1806087 : ℚ) / 1152921504606846976⟩], ![⟨(-2118419625 : ℚ) / 1152921504606846976, (1059209797 : ℚ) / 576460752303423488⟩, ⟨(-436325417 : ℚ) / 576460752303423488, (436325411 : ℚ) / 576460752303423488⟩, ⟨(-24442949 : ℚ) / 144115188075855872, (195543589 : ℚ) / 1152921504606846976⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state34, box34⟩

end ABCFlow.Leg2Tangent.Q3
