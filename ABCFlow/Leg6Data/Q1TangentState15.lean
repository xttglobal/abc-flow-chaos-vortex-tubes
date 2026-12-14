/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-405077 : ℚ) / 1152921504606846976, (101269 : ℚ) / 288230376151711744⟩, ⟨(-603793 : ℚ) / 1152921504606846976, (603789 : ℚ) / 1152921504606846976⟩, ⟨(-84775 : ℚ) / 576460752303423488, (84775 : ℚ) / 576460752303423488⟩], ![⟨(-2079943 : ℚ) / 576460752303423488, (4159879 : ℚ) / 1152921504606846976⟩, ⟨(-1534641 : ℚ) / 288230376151711744, (383661 : ℚ) / 72057594037927936⟩, ⟨(-1845117 : ℚ) / 1152921504606846976, (1845117 : ℚ) / 1152921504606846976⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state15, box15⟩

end ABCFlow.Leg6Tangent.Q1
