/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-259126033283 : ℚ) / 576460752303423488, (518252066753 : ℚ) / 1152921504606846976⟩, ⟨(-82314945431 : ℚ) / 1152921504606846976, (41157472715 : ℚ) / 576460752303423488⟩, ⟨(-24602119679 : ℚ) / 576460752303423488, (48051015 : ℚ) / 1125899906842624⟩], ![⟨(-2214743118585 : ℚ) / 576460752303423488, (4429486237599 : ℚ) / 1152921504606846976⟩, ⟨(-167218138225 : ℚ) / 288230376151711744, (334436276455 : ℚ) / 576460752303423488⟩, ⟨(-49737886547 : ℚ) / 144115188075855872, (397903092369 : ℚ) / 1152921504606846976⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state93, box93⟩

end ABCFlow.Leg4Tangent.Q2
