/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-2575077 : ℚ) / 1152921504606846976, (1287525 : ℚ) / 576460752303423488⟩, ⟨(-993019 : ℚ) / 576460752303423488, (1986009 : ℚ) / 1152921504606846976⟩, ⟨(-421709 : ℚ) / 1152921504606846976, (421709 : ℚ) / 1152921504606846976⟩], ![⟨(-545373745 : ℚ) / 1152921504606846976, (136343437 : ℚ) / 288230376151711744⟩, ⟨(-208019549 : ℚ) / 576460752303423488, (208019549 : ℚ) / 576460752303423488⟩, ⟨(-76506585 : ℚ) / 1152921504606846976, (76506583 : ℚ) / 1152921504606846976⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state27, box27⟩

end ABCFlow.Leg7Tangent.Q1
