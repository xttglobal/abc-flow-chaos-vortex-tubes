/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State139
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box139 : Fin 2 → JetChecker.Box := ![![⟨(-262387505389 : ℚ) / 576460752303423488, (16399219141 : ℚ) / 36028797018963968⟩, ⟨(-35990252371 : ℚ) / 288230376151711744, (143961009631 : ℚ) / 1152921504606846976⟩, ⟨(-23237874605 : ℚ) / 144115188075855872, (92951498425 : ℚ) / 576460752303423488⟩], ![⟨(-3034617351797 : ℚ) / 576460752303423488, (1517308675823 : ℚ) / 288230376151711744⟩, ⟨(-1040518523285 : ℚ) / 1152921504606846976, (1040518523281 : ℚ) / 1152921504606846976⟩, ⟨(-145797759433 : ℚ) / 144115188075855872, (583191037731 : ℚ) / 576460752303423488⟩]]

def state139 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state139, box139⟩

end ABCFlow.Leg6Tangent.Q0
