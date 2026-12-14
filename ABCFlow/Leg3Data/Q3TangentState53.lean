/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-769936575 : ℚ) / 1152921504606846976, (192484239 : ℚ) / 288230376151711744⟩, ⟨(-216668801 : ℚ) / 1152921504606846976, (108334403 : ℚ) / 576460752303423488⟩, ⟨(-186649743 : ℚ) / 1152921504606846976, (46662435 : ℚ) / 288230376151711744⟩], ![⟨(-14763661983 : ℚ) / 288230376151711744, (29527323511 : ℚ) / 576460752303423488⟩, ⟨(-451147677 : ℚ) / 144115188075855872, (3609181399 : ℚ) / 1152921504606846976⟩, ⟨(-1298483923 : ℚ) / 576460752303423488, (1298483923 : ℚ) / 576460752303423488⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state53, box53⟩

end ABCFlow.Leg3Tangent.Q3
