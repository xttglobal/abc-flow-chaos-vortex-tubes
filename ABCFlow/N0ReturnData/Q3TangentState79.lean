/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-80362466583 : ℚ) / 1152921504606846976, (80362466777 : ℚ) / 1152921504606846976⟩, ⟨(-19407288545 : ℚ) / 576460752303423488, (38814577099 : ℚ) / 1152921504606846976⟩, ⟨(-60025347223 : ℚ) / 1152921504606846976, (15006336805 : ℚ) / 288230376151711744⟩], ![⟨(-665593670877 : ℚ) / 1152921504606846976, (665593670269 : ℚ) / 1152921504606846976⟩, ⟨(-302287674993 : ℚ) / 1152921504606846976, (302287674981 : ℚ) / 1152921504606846976⟩, ⟨(-466068436915 : ℚ) / 1152921504606846976, (233034218459 : ℚ) / 576460752303423488⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state79, box79⟩

end ABCFlow.N0ReturnTangent.Q3
