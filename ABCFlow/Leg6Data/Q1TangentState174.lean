/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State174
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box174 : Fin 2 → JetChecker.Box := ![![⟨(-1888162209651 : ℚ) / 1152921504606846976, (1888162211805 : ℚ) / 1152921504606846976⟩, ⟨(-412404780681 : ℚ) / 288230376151711744, (824809561399 : ℚ) / 576460752303423488⟩, ⟨(-1000350742731 : ℚ) / 576460752303423488, (500175371373 : ℚ) / 288230376151711744⟩], ![⟨(-3598487150047 : ℚ) / 288230376151711744, (7196974298983 : ℚ) / 576460752303423488⟩, ⟨(-8520452023087 : ℚ) / 1152921504606846976, (2130113005761 : ℚ) / 288230376151711744⟩, ⟨(-9836368272109 : ℚ) / 1152921504606846976, (614773017005 : ℚ) / 72057594037927936⟩]]

def state174 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state174, box174⟩

end ABCFlow.Leg6Tangent.Q1
