/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-374419710371 : ℚ) / 1152921504606846976, (187209856647 : ℚ) / 576460752303423488⟩, ⟨(-12252445099 : ℚ) / 576460752303423488, (12252445215 : ℚ) / 576460752303423488⟩, ⟨(-1991413465 : ℚ) / 1152921504606846976, (248926683 : ℚ) / 144115188075855872⟩], ![⟨(-3033892173595 : ℚ) / 576460752303423488, (3033892173371 : ℚ) / 576460752303423488⟩, ⟨(-185918800299 : ℚ) / 576460752303423488, (185918800297 : ℚ) / 576460752303423488⟩, ⟨(-14980702769 : ℚ) / 1152921504606846976, (7490351385 : ℚ) / 576460752303423488⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state115, box115⟩

end ABCFlow.Leg6Tangent.Q0
