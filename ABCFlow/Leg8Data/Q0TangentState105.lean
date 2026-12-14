/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-253562310087 : ℚ) / 576460752303423488, (507124619469 : ℚ) / 1152921504606846976⟩, ⟨(-288844281851 : ℚ) / 1152921504606846976, (288844281861 : ℚ) / 1152921504606846976⟩, ⟨(-34809282293 : ℚ) / 288230376151711744, (8702320573 : ℚ) / 72057594037927936⟩], ![⟨(-3670470390553 : ℚ) / 1152921504606846976, (1835235197189 : ℚ) / 576460752303423488⟩, ⟨(-1803490800857 : ℚ) / 1152921504606846976, (1803490800857 : ℚ) / 1152921504606846976⟩, ⟨(-820747074899 : ℚ) / 1152921504606846976, (410373537451 : ℚ) / 576460752303423488⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state105, box105⟩

end ABCFlow.Leg8Tangent.Q0
