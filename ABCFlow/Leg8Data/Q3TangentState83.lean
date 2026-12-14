/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-180367598733 : ℚ) / 1152921504606846976, (180367598969 : ℚ) / 1152921504606846976⟩, ⟨(-73244504227 : ℚ) / 1152921504606846976, (73244504235 : ℚ) / 1152921504606846976⟩, ⟨(-76425297697 : ℚ) / 1152921504606846976, (38212648845 : ℚ) / 576460752303423488⟩], ![⟨(-342837746073 : ℚ) / 288230376151711744, (685675492335 : ℚ) / 576460752303423488⟩, ⟨(-531065495765 : ℚ) / 1152921504606846976, (531065495763 : ℚ) / 1152921504606846976⟩, ⟨(-553449787965 : ℚ) / 1152921504606846976, (553449787975 : ℚ) / 1152921504606846976⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state83, box83⟩

end ABCFlow.Leg8Tangent.Q3
