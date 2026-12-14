/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-218012922127 : ℚ) / 576460752303423488, (436025844327 : ℚ) / 1152921504606846976⟩, ⟨(-534452961749 : ℚ) / 1152921504606846976, (534452961743 : ℚ) / 1152921504606846976⟩, ⟨(-420914322481 : ℚ) / 1152921504606846976, (210457161243 : ℚ) / 576460752303423488⟩], ![⟨(-3272658881427 : ℚ) / 1152921504606846976, (409082360199 : ℚ) / 144115188075855872⟩, ⟨(-906573088707 : ℚ) / 288230376151711744, (906573088709 : ℚ) / 288230376151711744⟩, ⟨(-692360410107 : ℚ) / 288230376151711744, (1384720820201 : ℚ) / 576460752303423488⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state114, box114⟩

end ABCFlow.Leg4Tangent.Q2
