/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-9598363557 : ℚ) / 1152921504606846976, (9598363545 : ℚ) / 1152921504606846976⟩, ⟨(-8029319825 : ℚ) / 1152921504606846976, (8029319825 : ℚ) / 1152921504606846976⟩, ⟨(-952014331 : ℚ) / 144115188075855872, (7616114649 : ℚ) / 1152921504606846976⟩], ![⟨(-101926997479 : ℚ) / 576460752303423488, (50963498369 : ℚ) / 288230376151711744⟩, ⟨(-71866381585 : ℚ) / 1152921504606846976, (35933190791 : ℚ) / 576460752303423488⟩, ⟨(-67751190987 : ℚ) / 1152921504606846976, (67751190985 : ℚ) / 1152921504606846976⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state64, box64⟩

end ABCFlow.Leg2Tangent.Q3
