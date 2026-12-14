/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State147
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box147 : Fin 2 → JetChecker.Box := ![![⟨(-1592232429647 : ℚ) / 1152921504606846976, (1592232434955 : ℚ) / 1152921504606846976⟩, ⟨(-283162168113 : ℚ) / 1152921504606846976, (283162168203 : ℚ) / 1152921504606846976⟩, ⟨(-155682754435 : ℚ) / 1152921504606846976, (155682754431 : ℚ) / 1152921504606846976⟩], ![⟨(-4207901534305 : ℚ) / 288230376151711744, (1051975383777 : ℚ) / 72057594037927936⟩, ⟨(-1852592312643 : ℚ) / 1152921504606846976, (926296156349 : ℚ) / 576460752303423488⟩, ⟨(-487289342501 : ℚ) / 576460752303423488, (974578685001 : ℚ) / 1152921504606846976⟩]]

def state147 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state147, box147⟩

end ABCFlow.Leg6Tangent.Q2
