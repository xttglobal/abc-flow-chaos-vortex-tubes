/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-507114479835 : ℚ) / 1152921504606846976, (126778619875 : ℚ) / 288230376151711744⟩, ⟨(-565848461901 : ℚ) / 1152921504606846976, (565848461913 : ℚ) / 1152921504606846976⟩, ⟨(-525656347237 : ℚ) / 1152921504606846976, (525656347241 : ℚ) / 1152921504606846976⟩], ![⟨(-912068922563 : ℚ) / 288230376151711744, (228017230715 : ℚ) / 72057594037927936⟩, ⟨(-3658842102751 : ℚ) / 1152921504606846976, (1829421051369 : ℚ) / 576460752303423488⟩, ⟨(-3265068668299 : ℚ) / 1152921504606846976, (3265068668347 : ℚ) / 1152921504606846976⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state112, box112⟩

end ABCFlow.Leg7Tangent.Q3
