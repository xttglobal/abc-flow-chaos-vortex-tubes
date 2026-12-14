/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-9453539001 : ℚ) / 1152921504606846976, (4726769567 : ℚ) / 576460752303423488⟩, ⟨(-6700879459 : ℚ) / 1152921504606846976, (1675219865 : ℚ) / 288230376151711744⟩, ⟨(-1768358487 : ℚ) / 288230376151711744, (1768358487 : ℚ) / 288230376151711744⟩], ![⟨(-3688146759 : ℚ) / 18014398509481984, (236041392923 : ℚ) / 1152921504606846976⟩, ⟨(-15135774597 : ℚ) / 288230376151711744, (60543098387 : ℚ) / 1152921504606846976⟩, ⟨(-3957225451 : ℚ) / 72057594037927936, (3957225451 : ℚ) / 72057594037927936⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state64, box64⟩

end ABCFlow.Leg4Tangent.Q2
