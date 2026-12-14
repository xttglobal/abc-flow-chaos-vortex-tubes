/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State160
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box160 : Fin 2 → JetChecker.Box := ![![⟨(-4100249169757 : ℚ) / 1152921504606846976, (512531147453 : ℚ) / 144115188075855872⟩, ⟨(-431901324107 : ℚ) / 1152921504606846976, (53987665521 : ℚ) / 144115188075855872⟩, ⟨(-135515704147 : ℚ) / 576460752303423488, (135515704149 : ℚ) / 576460752303423488⟩], ![⟨(-41404917192943 : ℚ) / 1152921504606846976, (41404917191207 : ℚ) / 1152921504606846976⟩, ⟨(-617584512607 : ℚ) / 288230376151711744, (2470338050425 : ℚ) / 1152921504606846976⟩, ⟨(-178596253097 : ℚ) / 144115188075855872, (357192506193 : ℚ) / 288230376151711744⟩]]

def state160 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state160, box160⟩

end ABCFlow.Leg6Tangent.Q0
