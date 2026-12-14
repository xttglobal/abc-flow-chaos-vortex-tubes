/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-88685 : ℚ) / 1152921504606846976, (5543 : ℚ) / 72057594037927936⟩, ⟨(-41135 : ℚ) / 576460752303423488, (20567 : ℚ) / 288230376151711744⟩, ⟨(-60343 : ℚ) / 1152921504606846976, (30171 : ℚ) / 576460752303423488⟩], ![⟨(-11092697 : ℚ) / 576460752303423488, (5546349 : ℚ) / 288230376151711744⟩, ⟨(-20681695 : ℚ) / 1152921504606846976, (646303 : ℚ) / 36028797018963968⟩, ⟨(-3801481 : ℚ) / 288230376151711744, (3801481 : ℚ) / 288230376151711744⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state9, box9⟩

end ABCFlow.Leg2Tangent.Q0
