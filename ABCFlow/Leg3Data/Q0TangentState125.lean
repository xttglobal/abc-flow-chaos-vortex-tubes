/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-1825046838523 : ℚ) / 576460752303423488, (1825046838251 : ℚ) / 576460752303423488⟩, ⟨(-648227822603 : ℚ) / 1152921504606846976, (648227822623 : ℚ) / 1152921504606846976⟩, ⟨(-194292972191 : ℚ) / 1152921504606846976, (12143310763 : ℚ) / 72057594037927936⟩], ![⟨(-13666767861365 : ℚ) / 576460752303423488, (13666767862235 : ℚ) / 576460752303423488⟩, ⟨(-2378525408475 : ℚ) / 576460752303423488, (4757050816935 : ℚ) / 1152921504606846976⟩, ⟨(-350738278943 : ℚ) / 288230376151711744, (701476557881 : ℚ) / 576460752303423488⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state125, box125⟩

end ABCFlow.Leg3Tangent.Q0
