/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-416406966353 : ℚ) / 1152921504606846976, (416406965551 : ℚ) / 1152921504606846976⟩, ⟨(-34405675211 : ℚ) / 576460752303423488, (68811350409 : ℚ) / 1152921504606846976⟩, ⟨(-40248724961 : ℚ) / 1152921504606846976, (10062181241 : ℚ) / 288230376151711744⟩], ![⟨(-3640106649165 : ℚ) / 1152921504606846976, (455013331217 : ℚ) / 144115188075855872⟩, ⟨(-573325900955 : ℚ) / 1152921504606846976, (573325900935 : ℚ) / 1152921504606846976⟩, ⟨(-20866635327 : ℚ) / 72057594037927936, (333866165243 : ℚ) / 1152921504606846976⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state91, box91⟩

end ABCFlow.Leg2Tangent.Q0
