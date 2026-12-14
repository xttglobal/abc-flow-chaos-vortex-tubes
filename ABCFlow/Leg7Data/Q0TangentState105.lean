/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-695460440133 : ℚ) / 1152921504606846976, (347730218315 : ℚ) / 576460752303423488⟩, ⟨(-333649999303 : ℚ) / 1152921504606846976, (333649999303 : ℚ) / 1152921504606846976⟩, ⟨(-73269000317 : ℚ) / 576460752303423488, (36634500157 : ℚ) / 288230376151711744⟩], ![⟨(-1332040229909 : ℚ) / 288230376151711744, (5328160919851 : ℚ) / 1152921504606846976⟩, ⟨(-2211720860745 : ℚ) / 1152921504606846976, (2211720860723 : ℚ) / 1152921504606846976⟩, ⟨(-915565072949 : ℚ) / 1152921504606846976, (14305704265 : ℚ) / 18014398509481984⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state105, box105⟩

end ABCFlow.Leg7Tangent.Q0
