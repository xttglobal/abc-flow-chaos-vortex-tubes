/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State164
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box164 : Fin 2 → JetChecker.Box := ![![⟨(-744888178133 : ℚ) / 288230376151711744, (1489776360631 : ℚ) / 576460752303423488⟩, ⟨(-25814322423 : ℚ) / 36028797018963968, (826058317609 : ℚ) / 1152921504606846976⟩, ⟨(-84713628793 : ℚ) / 288230376151711744, (84713628791 : ℚ) / 288230376151711744⟩], ![⟨(-14780683512799 : ℚ) / 576460752303423488, (29561367030881 : ℚ) / 1152921504606846976⟩, ⟨(-2254628321109 : ℚ) / 576460752303423488, (4509256642267 : ℚ) / 1152921504606846976⟩, ⟨(-105993546579 : ℚ) / 72057594037927936, (1695896745263 : ℚ) / 1152921504606846976⟩]]

def state164 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state164, box164⟩

end ABCFlow.Leg6Tangent.Q2
