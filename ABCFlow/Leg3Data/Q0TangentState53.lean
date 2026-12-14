/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-768857959 : ℚ) / 1152921504606846976, (768857719 : ℚ) / 1152921504606846976⟩, ⟨(-108288681 : ℚ) / 576460752303423488, (54144339 : ℚ) / 288230376151711744⟩, ⟨(-186447261 : ℚ) / 1152921504606846976, (186447261 : ℚ) / 1152921504606846976⟩], ![⟨(-460568905 : ℚ) / 9007199254740992, (29476410333 : ℚ) / 576460752303423488⟩, ⟨(-3595953431 : ℚ) / 1152921504606846976, (3595953443 : ℚ) / 1152921504606846976⟩, ⟨(-2586736341 : ℚ) / 1152921504606846976, (1293368171 : ℚ) / 576460752303423488⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state53, box53⟩

end ABCFlow.Leg3Tangent.Q0
