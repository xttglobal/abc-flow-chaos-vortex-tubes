/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-393945205293 : ℚ) / 576460752303423488, (787890409297 : ℚ) / 1152921504606846976⟩, ⟨(-911412807927 : ℚ) / 1152921504606846976, (911412807903 : ℚ) / 1152921504606846976⟩, ⟨(-641706680681 : ℚ) / 1152921504606846976, (160426670163 : ℚ) / 288230376151711744⟩], ![⟨(-5306608923831 : ℚ) / 1152921504606846976, (1326652230975 : ℚ) / 288230376151711744⟩, ⟨(-5758307948389 : ℚ) / 1152921504606846976, (2879153974201 : ℚ) / 576460752303423488⟩, ⟨(-990016780217 : ℚ) / 288230376151711744, (3960067120913 : ℚ) / 1152921504606846976⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state115, box115⟩

end ABCFlow.Leg7Tangent.Q0
