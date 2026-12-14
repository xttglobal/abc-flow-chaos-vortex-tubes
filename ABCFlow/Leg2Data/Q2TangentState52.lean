/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-654681389 : ℚ) / 1152921504606846976, (654682113 : ℚ) / 1152921504606846976⟩, ⟨(-85938789 : ℚ) / 576460752303423488, (171877583 : ℚ) / 1152921504606846976⟩, ⟨(-149587151 : ℚ) / 1152921504606846976, (149587151 : ℚ) / 1152921504606846976⟩], ![⟨(-6263245771 : ℚ) / 144115188075855872, (50105966133 : ℚ) / 1152921504606846976⟩, ⟨(-3001905513 : ℚ) / 1152921504606846976, (3001905511 : ℚ) / 1152921504606846976⟩, ⟨(-522376263 : ℚ) / 288230376151711744, (2089505051 : ℚ) / 1152921504606846976⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state52, box52⟩

end ABCFlow.Leg2Tangent.Q2
