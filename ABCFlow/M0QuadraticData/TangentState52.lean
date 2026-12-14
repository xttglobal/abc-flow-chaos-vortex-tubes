/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State52
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-9048621579 : ℚ) / 1152921504606846976, (4524310557 : ℚ) / 576460752303423488⟩, ⟨(-516074585 : ℚ) / 288230376151711744, (1032149165 : ℚ) / 576460752303423488⟩, ⟨(-1870216381 : ℚ) / 1152921504606846976, (1870216381 : ℚ) / 1152921504606846976⟩], ![⟨(-792202451011 : ℚ) / 1152921504606846976, (792202450257 : ℚ) / 1152921504606846976⟩, ⟨(-21935898509 : ℚ) / 576460752303423488, (21935898507 : ℚ) / 576460752303423488⟩, ⟨(-31899045771 : ℚ) / 1152921504606846976, (31899045769 : ℚ) / 1152921504606846976⟩]]

def state52 : QuadraticTangentState := ⟨M0QuadraticTrace.state52, box52⟩

end ABCFlow.M0QuadraticTangentTrace
