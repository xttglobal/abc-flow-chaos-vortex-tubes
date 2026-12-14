/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-12203916181 : ℚ) / 576460752303423488, (24407831083 : ℚ) / 1152921504606846976⟩, ⟨(-17385262411 : ℚ) / 576460752303423488, (8692631201 : ℚ) / 288230376151711744⟩, ⟨(-3385889101 : ℚ) / 144115188075855872, (6771778201 : ℚ) / 288230376151711744⟩], ![⟨(-32195308173 : ℚ) / 144115188075855872, (257562466221 : ℚ) / 1152921504606846976⟩, ⟨(-143451287665 : ℚ) / 576460752303423488, (286902575333 : ℚ) / 1152921504606846976⟩, ⟨(-222076432847 : ℚ) / 1152921504606846976, (111038216423 : ℚ) / 576460752303423488⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state74, box74⟩

end ABCFlow.Leg4Tangent.Q3
