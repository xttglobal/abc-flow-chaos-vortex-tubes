/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-19337 : ℚ) / 288230376151711744, (77351 : ℚ) / 1152921504606846976⟩, ⟨(-17935 : ℚ) / 288230376151711744, (8967 : ℚ) / 144115188075855872⟩, ⟨(-52643 : ℚ) / 1152921504606846976, (52643 : ℚ) / 1152921504606846976⟩], ![⟨(-11039447 : ℚ) / 576460752303423488, (22078895 : ℚ) / 1152921504606846976⟩, ⟨(-10287841 : ℚ) / 576460752303423488, (10287841 : ℚ) / 576460752303423488⟩, ⟨(-15135005 : ℚ) / 1152921504606846976, (15135007 : ℚ) / 1152921504606846976⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state9, box9⟩

end ABCFlow.Leg4Tangent.Q3
