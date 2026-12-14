/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-30104110981 : ℚ) / 1152921504606846976, (7526027451 : ℚ) / 288230376151711744⟩, ⟨(-18387786271 : ℚ) / 576460752303423488, (36775572525 : ℚ) / 1152921504606846976⟩, ⟨(-30245666239 : ℚ) / 1152921504606846976, (15122833117 : ℚ) / 576460752303423488⟩], ![⟨(-74927795703 : ℚ) / 288230376151711744, (149855591791 : ℚ) / 576460752303423488⟩, ⟨(-303218171141 : ℚ) / 1152921504606846976, (303218171143 : ℚ) / 1152921504606846976⟩, ⟨(-123917096111 : ℚ) / 576460752303423488, (247834192221 : ℚ) / 1152921504606846976⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state75, box75⟩

end ABCFlow.Leg4Tangent.Q3
