/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-179645240213 : ℚ) / 1152921504606846976, (179645239433 : ℚ) / 1152921504606846976⟩, ⟨(-72914494359 : ℚ) / 1152921504606846976, (9114311795 : ℚ) / 144115188075855872⟩, ⟨(-19001350879 : ℚ) / 288230376151711744, (76005403507 : ℚ) / 1152921504606846976⟩], ![⟨(-170546540005 : ℚ) / 144115188075855872, (1364372319761 : ℚ) / 1152921504606846976⟩, ⟨(-65998351111 : ℚ) / 144115188075855872, (263993404447 : ℚ) / 576460752303423488⟩, ⟨(-549693193731 : ℚ) / 1152921504606846976, (549693193715 : ℚ) / 1152921504606846976⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state83, box83⟩

end ABCFlow.Leg8Tangent.Q2
