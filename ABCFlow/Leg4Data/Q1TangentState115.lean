/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-258646409545 : ℚ) / 576460752303423488, (258646410281 : ℚ) / 576460752303423488⟩, ⟨(-310236862497 : ℚ) / 576460752303423488, (620473725005 : ℚ) / 1152921504606846976⟩, ⟨(-431013593829 : ℚ) / 1152921504606846976, (431013593839 : ℚ) / 1152921504606846976⟩], ![⟨(-1894042749323 : ℚ) / 576460752303423488, (236755343549 : ℚ) / 72057594037927936⟩, ⟨(-4180469800397 : ℚ) / 1152921504606846976, (522558725049 : ℚ) / 144115188075855872⟩, ⟨(-1414729661247 : ℚ) / 576460752303423488, (1414729661249 : ℚ) / 576460752303423488⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state115, box115⟩

end ABCFlow.Leg4Tangent.Q1
