/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-4401262201 : ℚ) / 36028797018963968, (70420195219 : ℚ) / 576460752303423488⟩, ⟨(-56772883913 : ℚ) / 1152921504606846976, (28386441955 : ℚ) / 576460752303423488⟩, ⟨(-58736826515 : ℚ) / 1152921504606846976, (29368413259 : ℚ) / 576460752303423488⟩], ![⟨(-77921265499 : ℚ) / 72057594037927936, (1246740247219 : ℚ) / 1152921504606846976⟩, ⟨(-477474922171 : ℚ) / 1152921504606846976, (477474922179 : ℚ) / 1152921504606846976⟩, ⟨(-493373689903 : ℚ) / 1152921504606846976, (246686844947 : ℚ) / 576460752303423488⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state83, box83⟩

end ABCFlow.Leg2Tangent.Q3
