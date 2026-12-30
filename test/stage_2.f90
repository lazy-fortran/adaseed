! Ad2, which GNAT builds first. Then it translates itself and has to write the same
program stage_2
  use fortseed_language, only: test_stage
  use fortseed_tools, only: next_processor
  implicit none

  do while (next_processor())
    call test_stage('', 'ad2', 'ad2.adb', 'adb', 'build/host')
  end do
end program stage_2
