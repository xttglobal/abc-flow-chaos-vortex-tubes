/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-100096727833 : ℚ) / 1152921504606846976, (25024181959 : ℚ) / 288230376151711744⟩, ⟨(-10906202195 : ℚ) / 288230376151711744, (10906202195 : ℚ) / 288230376151711744⟩, ⟨(-59311613587 : ℚ) / 1152921504606846976, (59311613591 : ℚ) / 1152921504606846976⟩], ![⟨(-890501022731 : ℚ) / 1152921504606846976, (445250511069 : ℚ) / 576460752303423488⟩, ⟨(-183670473719 : ℚ) / 576460752303423488, (91835236861 : ℚ) / 288230376151711744⟩, ⟨(-498470854029 : ℚ) / 1152921504606846976, (124617713505 : ℚ) / 288230376151711744⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state81, box81⟩

end ABCFlow.Leg2Tangent.Q3
