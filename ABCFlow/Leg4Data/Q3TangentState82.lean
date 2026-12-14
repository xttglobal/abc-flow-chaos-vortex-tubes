/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-52617167189 : ℚ) / 576460752303423488, (52617166589 : ℚ) / 576460752303423488⟩, ⟨(-693642467 : ℚ) / 18014398509481984, (44393117883 : ℚ) / 1152921504606846976⟩, ⟨(-17342635313 : ℚ) / 288230376151711744, (34685270623 : ℚ) / 576460752303423488⟩], ![⟨(-916117329655 : ℚ) / 1152921504606846976, (229029332607 : ℚ) / 288230376151711744⟩, ⟨(-364033274737 : ℚ) / 1152921504606846976, (91008318685 : ℚ) / 288230376151711744⟩, ⟨(-567639702383 : ℚ) / 1152921504606846976, (567639702377 : ℚ) / 1152921504606846976⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state82, box82⟩

end ABCFlow.Leg4Tangent.Q3
