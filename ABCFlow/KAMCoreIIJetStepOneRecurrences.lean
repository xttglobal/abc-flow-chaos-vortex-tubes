/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetStepOneData
import ABCFlow.ScaledThirdVariationalChecker
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536

namespace ABCFlow.KAMCoreIIJetStepOne
open ScaledJetChecker

theorem h00_valid : certificate.second00.Valid := by
  refine ⟨by decide,by intro j; fin_cases j <;> decide,?_,?_⟩
  · change SecondVariationalChecker.Valid 11 KAMCoreIIC0.Family.position1.sinTable
      KAMCoreIIC0.Family.position1.cosTable (basis.sinTable input.u) (basis.cosTable input.u)
      (basis.sinTable input.u) (basis.cosTable input.u) h00.sinTable h00.cosTable
    rw [baseS_lift,baseC_lift,uS_eq,uC_eq,h00S_lift,h00C_lift]
    exact (ScaledSecondVariationalChecker.valid_iff 11 (d:=D) (by decide) _ _ _ _ _ _ _ _).mpr
      (by decide +kernel)
  · intro i; fin_cases i <;> constructor <;> decide +kernel

theorem h01_valid : certificate.second01.Valid := by
  refine ⟨by decide,by intro j; fin_cases j <;> decide,?_,?_⟩
  · change SecondVariationalChecker.Valid 11 KAMCoreIIC0.Family.position1.sinTable
      KAMCoreIIC0.Family.position1.cosTable (basis.sinTable input.u) (basis.cosTable input.u)
      (basis.sinTable input.v) (basis.cosTable input.v) h01.sinTable h01.cosTable
    rw [baseS_lift,baseC_lift,uS_eq,uC_eq,vS_eq,vC_eq,h01S_lift,h01C_lift]
    exact (ScaledSecondVariationalChecker.valid_iff 11 (d:=D) (by decide) _ _ _ _ _ _ _ _).mpr
      (by decide +kernel)
  · intro i; fin_cases i <;> constructor <;> decide +kernel

theorem h11_valid : certificate.second11.Valid := by
  refine ⟨by decide,by intro j; fin_cases j <;> decide,?_,?_⟩
  · change SecondVariationalChecker.Valid 11 KAMCoreIIC0.Family.position1.sinTable
      KAMCoreIIC0.Family.position1.cosTable (basis.sinTable input.v) (basis.cosTable input.v)
      (basis.sinTable input.v) (basis.cosTable input.v) h11.sinTable h11.cosTable
    rw [baseS_lift,baseC_lift,vS_eq,vC_eq,h11S_lift,h11C_lift]
    exact (ScaledSecondVariationalChecker.valid_iff 11 (d:=D) (by decide) _ _ _ _ _ _ _ _).mpr
      (by decide +kernel)
  · intro i; fin_cases i <;> constructor <;> decide +kernel

theorem k000_valid : certificate.third000.Valid := by
  refine ⟨h00_valid,h00_valid,h00_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position1.sinTable, KAMCoreIIC0.Family.position1.cosTable, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.u, basis.cosTable input.u, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, k000.sinTable, k000.cosTable⟩
    simp only [baseS_lift,baseC_lift,uS_eq,uC_eq,h00S_transported,h00C_transported,k000S_lift,k000C_lift]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin1), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos1), firstS integer_u, firstC integer_u, firstS integer_u, firstC integer_u, firstS integer_u, firstC integer_u, transportedS (arrayTable h00S) integer_h00, transportedC (arrayTable h00C) integer_h00, transportedS (arrayTable h00S) integer_h00, transportedC (arrayTable h00C) integer_h00, transportedS (arrayTable h00S) integer_h00, transportedC (arrayTable h00C) integer_h00, ScaledFrameJetTables.lift q (arrayTable k000S), ScaledFrameJetTables.lift q (arrayTable k000C)⟩).mpr (by decide +kernel)
  · intro i; fin_cases i <;> constructor <;> decide +kernel

theorem k001_valid : certificate.third001.Valid := by
  refine ⟨h00_valid,h01_valid,h01_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position1.sinTable, KAMCoreIIC0.Family.position1.cosTable, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.v, basis.cosTable input.v, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, k001.sinTable, k001.cosTable⟩
    simp only [baseS_lift,baseC_lift,uS_eq,uC_eq,vS_eq,vC_eq,h00S_transported,h00C_transported,h01S_transported,h01C_transported,k001S_lift,k001C_lift]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin1), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos1), firstS integer_u, firstC integer_u, firstS integer_u, firstC integer_u, firstS integer_v, firstC integer_v, transportedS (arrayTable h00S) integer_h00, transportedC (arrayTable h00C) integer_h00, transportedS (arrayTable h01S) integer_h01, transportedC (arrayTable h01C) integer_h01, transportedS (arrayTable h01S) integer_h01, transportedC (arrayTable h01C) integer_h01, ScaledFrameJetTables.lift q (arrayTable k001S), ScaledFrameJetTables.lift q (arrayTable k001C)⟩).mpr (by decide +kernel)
  · intro i; fin_cases i <;> constructor <;> decide +kernel

theorem k011_valid : certificate.third011.Valid := by
  refine ⟨h01_valid,h01_valid,h11_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position1.sinTable, KAMCoreIIC0.Family.position1.cosTable, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.v, basis.cosTable input.v, basis.sinTable input.v, basis.cosTable input.v, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, k011.sinTable, k011.cosTable⟩
    simp only [baseS_lift,baseC_lift,uS_eq,uC_eq,vS_eq,vC_eq,h01S_transported,h01C_transported,h11S_transported,h11C_transported,k011S_lift,k011C_lift]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin1), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos1), firstS integer_u, firstC integer_u, firstS integer_v, firstC integer_v, firstS integer_v, firstC integer_v, transportedS (arrayTable h01S) integer_h01, transportedC (arrayTable h01C) integer_h01, transportedS (arrayTable h01S) integer_h01, transportedC (arrayTable h01C) integer_h01, transportedS (arrayTable h11S) integer_h11, transportedC (arrayTable h11C) integer_h11, ScaledFrameJetTables.lift q (arrayTable k011S), ScaledFrameJetTables.lift q (arrayTable k011C)⟩).mpr (by decide +kernel)
  · intro i; fin_cases i <;> constructor <;> decide +kernel

theorem k111_valid : certificate.third111.Valid := by
  refine ⟨h11_valid,h11_valid,h11_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position1.sinTable, KAMCoreIIC0.Family.position1.cosTable, basis.sinTable input.v, basis.cosTable input.v, basis.sinTable input.v, basis.cosTable input.v, basis.sinTable input.v, basis.cosTable input.v, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, k111.sinTable, k111.cosTable⟩
    simp only [baseS_lift,baseC_lift,vS_eq,vC_eq,h11S_transported,h11C_transported,k111S_lift,k111C_lift]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin1), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos1), firstS integer_v, firstC integer_v, firstS integer_v, firstC integer_v, firstS integer_v, firstC integer_v, transportedS (arrayTable h11S) integer_h11, transportedC (arrayTable h11C) integer_h11, transportedS (arrayTable h11S) integer_h11, transportedC (arrayTable h11C) integer_h11, transportedS (arrayTable h11S) integer_h11, transportedC (arrayTable h11C) integer_h11, ScaledFrameJetTables.lift q (arrayTable k111S), ScaledFrameJetTables.lift q (arrayTable k111C)⟩).mpr (by decide +kernel)
  · intro i; fin_cases i <;> constructor <;> decide +kernel
end ABCFlow.KAMCoreIIJetStepOne
