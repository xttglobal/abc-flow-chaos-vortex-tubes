/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-39708022191 : ℚ) / 576460752303423488, (19854011085 : ℚ) / 288230376151711744⟩, ⟨(-38237727771 : ℚ) / 1152921504606846976, (19118863885 : ℚ) / 576460752303423488⟩, ⟨(-59211492995 : ℚ) / 1152921504606846976, (59211492989 : ℚ) / 1152921504606846976⟩], ![⟨(-655725462149 : ℚ) / 1152921504606846976, (655725462323 : ℚ) / 1152921504606846976⟩, ⟨(-74168535625 : ℚ) / 288230376151711744, (296674142501 : ℚ) / 1152921504606846976⟩, ⟨(-57251260727 : ℚ) / 144115188075855872, (229005042909 : ℚ) / 576460752303423488⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state79, box79⟩

end ABCFlow.N0ReturnTangent.Q0
