/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-2875304619 : ℚ) / 1152921504606846976, (1437652189 : ℚ) / 576460752303423488⟩, ⟨(-47989699 : ℚ) / 288230376151711744, (191958797 : ℚ) / 1152921504606846976⟩, ⟨(-172058221 : ℚ) / 1152921504606846976, (43014555 : ℚ) / 288230376151711744⟩], ![⟨(-42313744413 : ℚ) / 576460752303423488, (21156872223 : ℚ) / 288230376151711744⟩, ⟨(-3848905347 : ℚ) / 1152921504606846976, (1924452673 : ℚ) / 576460752303423488⟩, ⟨(-3468681255 : ℚ) / 1152921504606846976, (433585157 : ℚ) / 144115188075855872⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state64, box64⟩

end ABCFlow.Leg6Tangent.Q3
