/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-75681559981 : ℚ) / 144115188075855872, (302726239935 : ℚ) / 576460752303423488⟩, ⟨(-108969028613 : ℚ) / 1152921504606846976, (108969028613 : ℚ) / 1152921504606846976⟩, ⟨(-61907594377 : ℚ) / 1152921504606846976, (15476898595 : ℚ) / 288230376151711744⟩], ![⟨(-2611380179441 : ℚ) / 576460752303423488, (5222760356313 : ℚ) / 1152921504606846976⟩, ⟨(-414436662903 : ℚ) / 576460752303423488, (414436662907 : ℚ) / 576460752303423488⟩, ⟨(-224038465245 : ℚ) / 576460752303423488, (448076930483 : ℚ) / 1152921504606846976⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state100, box100⟩

end ABCFlow.Leg2Tangent.Q3
