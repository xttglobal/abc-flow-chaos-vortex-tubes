/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State187
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box187 : Fin 2 → JetChecker.Box := ![![⟨(-1240689137511 : ℚ) / 72057594037927936, (19851026204707 : ℚ) / 1152921504606846976⟩, ⟨(-2653210570025 : ℚ) / 1152921504606846976, (1326605285019 : ℚ) / 576460752303423488⟩, ⟨(-104559468043 : ℚ) / 72057594037927936, (418237872179 : ℚ) / 288230376151711744⟩], ![⟨(-108208478331861 : ℚ) / 1152921504606846976, (108208478331075 : ℚ) / 1152921504606846976⟩, ⟨(-1647995412621 : ℚ) / 144115188075855872, (13183963300967 : ℚ) / 1152921504606846976⟩, ⟨(-8183283986205 : ℚ) / 1152921504606846976, (4091641993101 : ℚ) / 576460752303423488⟩]]

def state187 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state187, box187⟩

end ABCFlow.Leg6Tangent.Q0
