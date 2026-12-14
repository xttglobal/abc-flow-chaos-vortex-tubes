/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetStepZeroData
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
set_option profiler true
set_option profiler.threshold 1000
namespace ABCFlow.KAMCoreIIJetStepZero
open KAMCoreIIPrecise
theorem h00_valid : certificate.second00.Valid := by
  refine ⟨by decide,by intro j; fin_cases j <;> decide,?_,?_⟩
  · change SecondVariationalChecker.Valid 11 KAMCoreIIC0.Family.position0.sinTable
      KAMCoreIIC0.Family.position0.cosTable (basis.sinTable tangent0_0.inputBox)
      (basis.cosTable tangent0_0.inputBox) (basis.sinTable tangent0_0.inputBox)
      (basis.cosTable tangent0_0.inputBox) h00.sinTable h00.cosTable
    rw [uS_eq,uC_eq]
    exact (ScaledSecondVariationalChecker.valid_iff 11 (d:=D) (by decide) _ _ _ _ _ _ _ _).mpr
      (by decide +kernel)
  · intro i; fin_cases i <;> constructor <;> decide +kernel
theorem h01_valid : certificate.second01.Valid := by
  refine ⟨by decide,by intro j; fin_cases j <;> decide,?_,?_⟩
  · change SecondVariationalChecker.Valid 11 KAMCoreIIC0.Family.position0.sinTable
      KAMCoreIIC0.Family.position0.cosTable (basis.sinTable tangent0_0.inputBox)
      (basis.cosTable tangent0_0.inputBox) (basis.sinTable tangent0_1.inputBox)
      (basis.cosTable tangent0_1.inputBox) h01.sinTable h01.cosTable
    rw [uS_eq,uC_eq,vS_eq,vC_eq]
    exact (ScaledSecondVariationalChecker.valid_iff 11 (d:=D) (by decide) _ _ _ _ _ _ _ _).mpr
      (by decide +kernel)
  · intro i; fin_cases i <;> constructor <;> decide +kernel
theorem h11_valid : certificate.second11.Valid := by
  refine ⟨by decide,by intro j; fin_cases j <;> decide,?_,?_⟩
  · change SecondVariationalChecker.Valid 11 KAMCoreIIC0.Family.position0.sinTable
      KAMCoreIIC0.Family.position0.cosTable (basis.sinTable tangent0_1.inputBox)
      (basis.cosTable tangent0_1.inputBox) (basis.sinTable tangent0_1.inputBox)
      (basis.cosTable tangent0_1.inputBox) h11.sinTable h11.cosTable
    rw [vS_eq,vC_eq]
    exact (ScaledSecondVariationalChecker.valid_iff 11 (d:=D) (by decide) _ _ _ _ _ _ _ _).mpr
      (by decide +kernel)
  · intro i; fin_cases i <;> constructor <;> decide +kernel

theorem k000_valid : certificate.third000.Valid := by
  refine ⟨h00_valid,h00_valid,h00_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position0.sinTable,KAMCoreIIC0.Family.position0.cosTable,
       basis.sinTable tangent0_0.inputBox,basis.cosTable tangent0_0.inputBox,
       basis.sinTable tangent0_0.inputBox,basis.cosTable tangent0_0.inputBox,
       basis.sinTable tangent0_0.inputBox,basis.cosTable tangent0_0.inputBox,
       (h00.on basis tangent0_0.inputBox tangent0_0.inputBox).transportedSin zeroBox,
       (h00.on basis tangent0_0.inputBox tangent0_0.inputBox).transportedCos zeroBox,
       (h00.on basis tangent0_0.inputBox tangent0_0.inputBox).transportedSin zeroBox,
       (h00.on basis tangent0_0.inputBox tangent0_0.inputBox).transportedCos zeroBox,
       (h00.on basis tangent0_0.inputBox tangent0_0.inputBox).transportedSin zeroBox,
       (h00.on basis tangent0_0.inputBox tangent0_0.inputBox).transportedCos zeroBox,
       k000.sinTable,k000.cosTable⟩
    simp only [pairS_zero,pairC_zero,uS_eq,uC_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledJetChecker.arrayTable KAMCoreIIC0.Family.pSin0,
       ScaledJetChecker.arrayTable KAMCoreIIC0.Family.pCos0,
       firstS integerU,firstC integerU,firstS integerU,firstC integerU,firstS integerU,firstC integerU,
       ScaledJetChecker.arrayTable h00S,ScaledJetChecker.arrayTable h00C,
       ScaledJetChecker.arrayTable h00S,ScaledJetChecker.arrayTable h00C,
       ScaledJetChecker.arrayTable h00S,ScaledJetChecker.arrayTable h00C,
       ScaledJetChecker.arrayTable k000S,ScaledJetChecker.arrayTable k000C⟩).mpr (by decide +kernel)
  · intro i; fin_cases i <;> constructor <;> decide +kernel

theorem k001_valid : certificate.third001.Valid := by
  refine ⟨h00_valid,h01_valid,h01_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position0.sinTable,KAMCoreIIC0.Family.position0.cosTable,
       basis.sinTable tangent0_0.inputBox,basis.cosTable tangent0_0.inputBox,
       basis.sinTable tangent0_0.inputBox,basis.cosTable tangent0_0.inputBox,
       basis.sinTable tangent0_1.inputBox,basis.cosTable tangent0_1.inputBox,
       (h00.on basis tangent0_0.inputBox tangent0_0.inputBox).transportedSin zeroBox,
       (h00.on basis tangent0_0.inputBox tangent0_0.inputBox).transportedCos zeroBox,
       (h01.on basis tangent0_0.inputBox tangent0_1.inputBox).transportedSin zeroBox,
       (h01.on basis tangent0_0.inputBox tangent0_1.inputBox).transportedCos zeroBox,
       (h01.on basis tangent0_0.inputBox tangent0_1.inputBox).transportedSin zeroBox,
       (h01.on basis tangent0_0.inputBox tangent0_1.inputBox).transportedCos zeroBox,
       k001.sinTable,k001.cosTable⟩
    simp only [pairS_zero,pairC_zero,uS_eq,uC_eq,vS_eq,vC_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledJetChecker.arrayTable KAMCoreIIC0.Family.pSin0,
       ScaledJetChecker.arrayTable KAMCoreIIC0.Family.pCos0,
       firstS integerU,firstC integerU,firstS integerU,firstC integerU,firstS integerV,firstC integerV,
       ScaledJetChecker.arrayTable h00S,ScaledJetChecker.arrayTable h00C,
       ScaledJetChecker.arrayTable h01S,ScaledJetChecker.arrayTable h01C,
       ScaledJetChecker.arrayTable h01S,ScaledJetChecker.arrayTable h01C,
       ScaledJetChecker.arrayTable k001S,ScaledJetChecker.arrayTable k001C⟩).mpr (by decide +kernel)
  · intro i; fin_cases i <;> constructor <;> decide +kernel

theorem k011_valid : certificate.third011.Valid := by
  refine ⟨h01_valid,h01_valid,h11_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position0.sinTable,KAMCoreIIC0.Family.position0.cosTable,
       basis.sinTable tangent0_0.inputBox,basis.cosTable tangent0_0.inputBox,
       basis.sinTable tangent0_1.inputBox,basis.cosTable tangent0_1.inputBox,
       basis.sinTable tangent0_1.inputBox,basis.cosTable tangent0_1.inputBox,
       (h01.on basis tangent0_0.inputBox tangent0_1.inputBox).transportedSin zeroBox,
       (h01.on basis tangent0_0.inputBox tangent0_1.inputBox).transportedCos zeroBox,
       (h01.on basis tangent0_0.inputBox tangent0_1.inputBox).transportedSin zeroBox,
       (h01.on basis tangent0_0.inputBox tangent0_1.inputBox).transportedCos zeroBox,
       (h11.on basis tangent0_1.inputBox tangent0_1.inputBox).transportedSin zeroBox,
       (h11.on basis tangent0_1.inputBox tangent0_1.inputBox).transportedCos zeroBox,
       k011.sinTable,k011.cosTable⟩
    simp only [pairS_zero,pairC_zero,uS_eq,uC_eq,vS_eq,vC_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledJetChecker.arrayTable KAMCoreIIC0.Family.pSin0,
       ScaledJetChecker.arrayTable KAMCoreIIC0.Family.pCos0,
       firstS integerU,firstC integerU,firstS integerV,firstC integerV,firstS integerV,firstC integerV,
       ScaledJetChecker.arrayTable h01S,ScaledJetChecker.arrayTable h01C,
       ScaledJetChecker.arrayTable h01S,ScaledJetChecker.arrayTable h01C,
       ScaledJetChecker.arrayTable h11S,ScaledJetChecker.arrayTable h11C,
       ScaledJetChecker.arrayTable k011S,ScaledJetChecker.arrayTable k011C⟩).mpr (by decide +kernel)
  · intro i; fin_cases i <;> constructor <;> decide +kernel

theorem k111_valid : certificate.third111.Valid := by
  refine ⟨h11_valid,h11_valid,h11_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position0.sinTable,KAMCoreIIC0.Family.position0.cosTable,
       basis.sinTable tangent0_1.inputBox,basis.cosTable tangent0_1.inputBox,
       basis.sinTable tangent0_1.inputBox,basis.cosTable tangent0_1.inputBox,
       basis.sinTable tangent0_1.inputBox,basis.cosTable tangent0_1.inputBox,
       (h11.on basis tangent0_1.inputBox tangent0_1.inputBox).transportedSin zeroBox,
       (h11.on basis tangent0_1.inputBox tangent0_1.inputBox).transportedCos zeroBox,
       (h11.on basis tangent0_1.inputBox tangent0_1.inputBox).transportedSin zeroBox,
       (h11.on basis tangent0_1.inputBox tangent0_1.inputBox).transportedCos zeroBox,
       (h11.on basis tangent0_1.inputBox tangent0_1.inputBox).transportedSin zeroBox,
       (h11.on basis tangent0_1.inputBox tangent0_1.inputBox).transportedCos zeroBox,
       k111.sinTable,k111.cosTable⟩
    simp only [pairS_zero,pairC_zero,vS_eq,vC_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledJetChecker.arrayTable KAMCoreIIC0.Family.pSin0,
       ScaledJetChecker.arrayTable KAMCoreIIC0.Family.pCos0,
       firstS integerV,firstC integerV,firstS integerV,firstC integerV,firstS integerV,firstC integerV,
       ScaledJetChecker.arrayTable h11S,ScaledJetChecker.arrayTable h11C,
       ScaledJetChecker.arrayTable h11S,ScaledJetChecker.arrayTable h11C,
       ScaledJetChecker.arrayTable h11S,ScaledJetChecker.arrayTable h11C,
       ScaledJetChecker.arrayTable k111S,ScaledJetChecker.arrayTable k111C⟩).mpr (by decide +kernel)
  · intro i; fin_cases i <;> constructor <;> decide +kernel

theorem certificate_valid : certificate.Valid := by
  refine ⟨tangent0_0_valid,tangent0_1_valid,h00_valid,h01_valid,h11_valid,
    k000_valid,k001_valid,k011_valid,k111_valid,?_⟩
  intro i
  fin_cases i <;> repeat' constructor <;> decide +kernel

end ABCFlow.KAMCoreIIJetStepZero
