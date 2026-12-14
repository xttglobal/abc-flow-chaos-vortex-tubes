/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-521829879829 : ℚ) / 1152921504606846976, (521829879851 : ℚ) / 1152921504606846976⟩, ⟨(-70341366599 : ℚ) / 1152921504606846976, (70341366599 : ℚ) / 1152921504606846976⟩, ⟨(-22416529559 : ℚ) / 576460752303423488, (44833059121 : ℚ) / 1152921504606846976⟩], ![⟨(-4569596266661 : ℚ) / 1152921504606846976, (1142399066079 : ℚ) / 288230376151711744⟩, ⟨(-292505526957 : ℚ) / 576460752303423488, (146252763481 : ℚ) / 288230376151711744⟩, ⟨(-369863016141 : ℚ) / 1152921504606846976, (369863016133 : ℚ) / 1152921504606846976⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state93, box93⟩

end ABCFlow.Leg2Tangent.Q3
