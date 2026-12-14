/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-179797339087 : ℚ) / 576460752303423488, (359594677613 : ℚ) / 1152921504606846976⟩, ⟨(-198287340777 : ℚ) / 1152921504606846976, (198287340749 : ℚ) / 1152921504606846976⟩, ⟨(-47315401609 : ℚ) / 576460752303423488, (23657700807 : ℚ) / 288230376151711744⟩], ![⟨(-405003916405 : ℚ) / 144115188075855872, (405003916659 : ℚ) / 144115188075855872⟩, ⟨(-1534379164865 : ℚ) / 1152921504606846976, (1534379164871 : ℚ) / 1152921504606846976⟩, ⟨(-43184774043 : ℚ) / 72057594037927936, (690956384683 : ℚ) / 1152921504606846976⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state105, box105⟩

end ABCFlow.Leg3Tangent.Q0
