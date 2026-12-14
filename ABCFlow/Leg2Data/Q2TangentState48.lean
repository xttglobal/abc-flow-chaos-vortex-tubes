/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-64139941 : ℚ) / 288230376151711744, (256560149 : ℚ) / 1152921504606846976⟩, ⟨(-53740957 : ℚ) / 1152921504606846976, (53740965 : ℚ) / 1152921504606846976⟩, ⟨(-44951755 : ℚ) / 1152921504606846976, (44951757 : ℚ) / 1152921504606846976⟩], ![⟨(-25479207761 : ℚ) / 1152921504606846976, (25479207741 : ℚ) / 1152921504606846976⟩, ⟨(-1709158893 : ℚ) / 1152921504606846976, (854579445 : ℚ) / 576460752303423488⟩, ⟨(-468993767 : ℚ) / 576460752303423488, (937987533 : ℚ) / 1152921504606846976⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state48, box48⟩

end ABCFlow.Leg2Tangent.Q2
