/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-1411937749521 : ℚ) / 1152921504606846976, (352984437157 : ℚ) / 288230376151711744⟩, ⟨(-468813114373 : ℚ) / 576460752303423488, (234406557195 : ℚ) / 288230376151711744⟩, ⟨(-95225225529 : ℚ) / 288230376151711744, (190450451075 : ℚ) / 576460752303423488⟩], ![⟨(-4861164509223 : ℚ) / 576460752303423488, (2430582254515 : ℚ) / 288230376151711744⟩, ⟨(-3124724741493 : ℚ) / 576460752303423488, (97647648171 : ℚ) / 18014398509481984⟩, ⟨(-1246376932057 : ℚ) / 576460752303423488, (2492753864059 : ℚ) / 1152921504606846976⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state119, box119⟩

end ABCFlow.Leg4Tangent.Q0
