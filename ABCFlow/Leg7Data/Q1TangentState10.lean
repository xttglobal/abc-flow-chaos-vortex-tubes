/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-16021 : ℚ) / 144115188075855872, (128165 : ℚ) / 1152921504606846976⟩, ⟨(-13657 : ℚ) / 144115188075855872, (109253 : ℚ) / 1152921504606846976⟩, ⟨(-82079 : ℚ) / 1152921504606846976, (41039 : ℚ) / 576460752303423488⟩], ![⟨(-3636799 : ℚ) / 144115188075855872, (29094391 : ℚ) / 1152921504606846976⟩, ⟨(-24886631 : ℚ) / 1152921504606846976, (24886629 : ℚ) / 1152921504606846976⟩, ⟨(-9368733 : ℚ) / 576460752303423488, (9368733 : ℚ) / 576460752303423488⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state10, box10⟩

end ABCFlow.Leg7Tangent.Q1
