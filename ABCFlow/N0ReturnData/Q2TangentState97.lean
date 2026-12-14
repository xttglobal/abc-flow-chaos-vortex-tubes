/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-183716793329 : ℚ) / 288230376151711744, (734867169067 : ℚ) / 1152921504606846976⟩, ⟨(-44929696301 : ℚ) / 576460752303423488, (22464848151 : ℚ) / 288230376151711744⟩, ⟨(-65058158845 : ℚ) / 1152921504606846976, (65058158845 : ℚ) / 1152921504606846976⟩], ![⟨(-2946028799925 : ℚ) / 576460752303423488, (2946028800721 : ℚ) / 576460752303423488⟩, ⟨(-330553868363 : ℚ) / 576460752303423488, (165276934181 : ℚ) / 288230376151711744⟩, ⟨(-233517663957 : ℚ) / 576460752303423488, (233517663957 : ℚ) / 576460752303423488⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state97, box97⟩

end ABCFlow.N0ReturnTangent.Q2
