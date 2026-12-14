/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-195600837693 : ℚ) / 288230376151711744, (97800418887 : ℚ) / 144115188075855872⟩, ⟨(-34786405995 : ℚ) / 288230376151711744, (69572811989 : ℚ) / 576460752303423488⟩, ⟨(-80720475247 : ℚ) / 1152921504606846976, (40360237625 : ℚ) / 576460752303423488⟩], ![⟨(-1446757940989 : ℚ) / 288230376151711744, (2893515883055 : ℚ) / 576460752303423488⟩, ⟨(-909956706211 : ℚ) / 1152921504606846976, (227489176549 : ℚ) / 288230376151711744⟩, ⟨(-125605420391 : ℚ) / 288230376151711744, (251210840785 : ℚ) / 576460752303423488⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state100, box100⟩

end ABCFlow.Leg8Tangent.Q1
