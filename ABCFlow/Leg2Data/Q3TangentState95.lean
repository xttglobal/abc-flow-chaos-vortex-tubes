/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-609028840511 : ℚ) / 1152921504606846976, (609028840535 : ℚ) / 1152921504606846976⟩, ⟨(-69934409203 : ℚ) / 1152921504606846976, (17483602301 : ℚ) / 288230376151711744⟩, ⟨(-25971952601 : ℚ) / 576460752303423488, (51943905205 : ℚ) / 1152921504606846976⟩], ![⟨(-5321614087289 : ℚ) / 1152921504606846976, (2660807042293 : ℚ) / 576460752303423488⟩, ⟨(-573887058651 : ℚ) / 1152921504606846976, (573887058659 : ℚ) / 1152921504606846976⟩, ⟨(-13133562589 : ℚ) / 36028797018963968, (210137001419 : ℚ) / 576460752303423488⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state95, box95⟩

end ABCFlow.Leg2Tangent.Q3
