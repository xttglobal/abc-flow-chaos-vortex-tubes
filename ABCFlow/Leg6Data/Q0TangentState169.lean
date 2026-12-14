/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State169
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box169 : Fin 2 → JetChecker.Box := ![![⟨(-1823406993105 : ℚ) / 1152921504606846976, (911703498437 : ℚ) / 576460752303423488⟩, ⟨(-289433803449 : ℚ) / 288230376151711744, (578867606947 : ℚ) / 576460752303423488⟩, ⟨(-758264497653 : ℚ) / 1152921504606846976, (758264497663 : ℚ) / 1152921504606846976⟩], ![⟨(-17057500288771 : ℚ) / 1152921504606846976, (8528750144055 : ℚ) / 576460752303423488⟩, ⟨(-6141317160663 : ℚ) / 1152921504606846976, (6141317160655 : ℚ) / 1152921504606846976⟩, ⟨(-932241070731 : ℚ) / 288230376151711744, (932241070731 : ℚ) / 288230376151711744⟩]]

def state169 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state169, box169⟩

end ABCFlow.Leg6Tangent.Q0
