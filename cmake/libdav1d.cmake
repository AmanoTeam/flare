set(DAV1D_SOURCE_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/submodules/dav1d")

set(DAV1D_BUILD_DIRECTORY "${CMAKE_BINARY_DIR}/dav1d-build")
set(DAV1D_GENERATED_DIRECTORY "${DAV1D_BUILD_DIRECTORY}/include")

set(
	DAV1D_SOURCE_FILES
	"${DAV1D_SOURCE_DIRECTORY}/src/cdf.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/cpu.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/ctx.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/data.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/decode.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/dequant_tables.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/getbits.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/intra_edge.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/itx_1d.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/lf_mask.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/lib.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/log.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/mem.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/msac.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/obu.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/pal.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/picture.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/qm.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/ref.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/refmvs.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/scan.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/tables.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/thread_task.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/warpmv.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/wedge.c"
)

set(
	DAV1D_TEMPLATE_SOURCE_FILES
	"${DAV1D_SOURCE_DIRECTORY}/src/cdef_apply_tmpl.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/cdef_tmpl.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/fg_apply_tmpl.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/filmgrain_tmpl.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/ipred_prepare_tmpl.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/ipred_tmpl.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/itx_tmpl.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/lf_apply_tmpl.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/loopfilter_tmpl.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/looprestoration_tmpl.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/lr_apply_tmpl.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/mc_tmpl.c"
	"${DAV1D_SOURCE_DIRECTORY}/src/recon_tmpl.c"
)

execute_process(
	COMMAND git submodule update --init --depth=1 submodules/dav1d
	WORKING_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}"
	RESULT_VARIABLE DAV1D_SUBMODULE_RESULT
)

include(CheckCSourceCompiles)
include(CheckFunctionExists)
include(CheckIncludeFile)
include(TestBigEndian)

find_package(Threads REQUIRED)

set(CMAKE_REQUIRED_LIBRARIES Threads::Threads)

check_c_source_compiles("int main(void) { return _Generic(0, default: 0); }" DAV1D_HAVE_C11_GENERIC)
check_function_exists(aligned_alloc DAV1D_HAVE_ALIGNED_ALLOC)
check_function_exists(clock_gettime DAV1D_HAVE_CLOCK_GETTIME)
check_function_exists(dlsym DAV1D_HAVE_DLSYM)
check_function_exists(getauxval DAV1D_HAVE_GETAUXVAL)
check_function_exists(memalign DAV1D_HAVE_MEMALIGN)
check_function_exists(posix_memalign DAV1D_HAVE_POSIX_MEMALIGN)
check_function_exists(pthread_getaffinity_np DAV1D_HAVE_PTHREAD_GETAFFINITY_NP)
check_function_exists(pthread_setaffinity_np DAV1D_HAVE_PTHREAD_SETAFFINITY_NP)
check_function_exists(pthread_setname_np DAV1D_HAVE_PTHREAD_SETNAME_NP)
check_function_exists(pthread_set_name_np DAV1D_HAVE_PTHREAD_SET_NAME_NP)
check_function_exists(sigaction DAV1D_HAVE_SIGACTION)

unset(CMAKE_REQUIRED_LIBRARIES)

check_include_file(io.h DAV1D_HAVE_IO_H)
check_include_file(pthread_np.h DAV1D_HAVE_PTHREAD_NP_H)
check_include_file("sys/types.h" DAV1D_HAVE_SYS_TYPES_H)
check_include_file(unistd.h DAV1D_HAVE_UNISTD_H)

test_big_endian(DAV1D_BIG_ENDIAN)

set(ARCH_AARCH64 0)
set(ARCH_ARM 0)
set(ARCH_LOONGARCH 0)
set(ARCH_LOONGARCH32 0)
set(ARCH_LOONGARCH64 0)
set(ARCH_PPC64LE 0)
set(ARCH_RISCV 0)
set(ARCH_RV32 0)
set(ARCH_RV64 0)
set(ARCH_X86 0)
set(ARCH_X86_32 0)
set(ARCH_X86_64 0)

if ("${CMAKE_SYSTEM_PROCESSOR}" MATCHES "^(aarch64|arm64)")
	set(ARCH_AARCH64 1)
elseif ("${CMAKE_SYSTEM_PROCESSOR}" MATCHES "^arm")
	set(ARCH_ARM 1)
elseif ("${CMAKE_SYSTEM_PROCESSOR}" MATCHES "^(x86_64|amd64)")
	set(ARCH_X86 1)
	set(ARCH_X86_64 1)
elseif ("${CMAKE_SYSTEM_PROCESSOR}" MATCHES "^(i[3-6]86|x86)")
	set(ARCH_X86 1)
	set(ARCH_X86_32 1)
endif()

set(CONFIG_16BPC 1)
set(CONFIG_8BPC 1)
set(CONFIG_ASM_DEBUG 0)
set(CONFIG_LOG 0)
set(ENDIANNESS_BIG "${DAV1D_BIG_ENDIAN}")
set(HAVE_ALIGNED_ALLOC "${DAV1D_HAVE_ALIGNED_ALLOC}")
set(HAVE_ASM 0)
set(HAVE_AS_ARCH_DIRECTIVE 0)
set(HAVE_AS_ARCHEXT_DOTPROD_DIRECTIVE 0)
set(HAVE_AS_ARCHEXT_I8MM_DIRECTIVE 0)
set(HAVE_AS_ARCHEXT_SVE2_DIRECTIVE 0)
set(HAVE_AS_ARCHEXT_SVE_DIRECTIVE 0)
set(HAVE_AS_FUNC 0)
set(HAVE_C11_GENERIC "${DAV1D_HAVE_C11_GENERIC}")
set(HAVE_CLOCK_GETTIME "${DAV1D_HAVE_CLOCK_GETTIME}")
set(HAVE_DLSYM "${DAV1D_HAVE_DLSYM}")
set(HAVE_DOTPROD 0)
set(HAVE_ELF_AUX_INFO 0)
set(HAVE_GETAUXVAL "${DAV1D_HAVE_GETAUXVAL}")
set(HAVE_I8MM 0)
set(HAVE_IO_H "${DAV1D_HAVE_IO_H}")
set(HAVE_MEMALIGN "${DAV1D_HAVE_MEMALIGN}")
set(HAVE_POSIX_MEMALIGN "${DAV1D_HAVE_POSIX_MEMALIGN}")
set(HAVE_PTHREAD_GETAFFINITY_NP "${DAV1D_HAVE_PTHREAD_GETAFFINITY_NP}")
set(HAVE_PTHREAD_NP_H "${DAV1D_HAVE_PTHREAD_NP_H}")
set(HAVE_PTHREAD_SETAFFINITY_NP "${DAV1D_HAVE_PTHREAD_SETAFFINITY_NP}")
set(HAVE_PTHREAD_SETNAME_NP "${DAV1D_HAVE_PTHREAD_SETNAME_NP}")
set(HAVE_PTHREAD_SET_NAME_NP "${DAV1D_HAVE_PTHREAD_SET_NAME_NP}")
set(HAVE_SIGACTION "${DAV1D_HAVE_SIGACTION}")
set(HAVE_SVE 0)
set(HAVE_SVE2 0)
set(HAVE_SYS_TYPES_H "${DAV1D_HAVE_SYS_TYPES_H}")
set(HAVE_UNISTD_H "${DAV1D_HAVE_UNISTD_H}")
set(TRIM_DSP_FUNCTIONS 0)

file(MAKE_DIRECTORY "${DAV1D_GENERATED_DIRECTORY}")

configure_file(
	"${CMAKE_CURRENT_LIST_DIR}/dav1d-config.h.in"
	"${DAV1D_GENERATED_DIRECTORY}/config.h"
)

set(VCS_TAG "1.5.5")

configure_file(
	"${DAV1D_SOURCE_DIRECTORY}/include/vcs_version.h.in"
	"${DAV1D_GENERATED_DIRECTORY}/vcs_version.h"
	@ONLY
)

add_library(dav1d-bitdepth-8 OBJECT ${DAV1D_TEMPLATE_SOURCE_FILES})
add_library(dav1d-bitdepth-16 OBJECT ${DAV1D_TEMPLATE_SOURCE_FILES})

add_library(
	dav1d
	STATIC
	${DAV1D_SOURCE_FILES}
	$<TARGET_OBJECTS:dav1d-bitdepth-8>
	$<TARGET_OBJECTS:dav1d-bitdepth-16>
)

foreach (DAV1D_TARGET dav1d dav1d-bitdepth-8 dav1d-bitdepth-16)
	target_include_directories(
		${DAV1D_TARGET}
		PRIVATE
		"${DAV1D_SOURCE_DIRECTORY}"
		"${DAV1D_SOURCE_DIRECTORY}/include"
		"${DAV1D_SOURCE_DIRECTORY}/include/dav1d"
		"${DAV1D_GENERATED_DIRECTORY}"
	)

	target_compile_definitions(
		${DAV1D_TARGET}
		PRIVATE
		$<$<PLATFORM_ID:Linux>:_GNU_SOURCE>
	)

	set_target_properties(
		${DAV1D_TARGET}
		PROPERTIES
		C_STANDARD 11
		C_STANDARD_REQUIRED ON
		POSITION_INDEPENDENT_CODE ON
	)
endforeach()

target_compile_definitions(
	dav1d-bitdepth-8
	PRIVATE
	BITDEPTH=8
)

target_compile_definitions(
	dav1d-bitdepth-16
	PRIVATE
	BITDEPTH=16
)

target_link_libraries(
	dav1d
	PUBLIC
	Threads::Threads
)

set(FFMPEG_DAV1D_DECODERS ",libdav1d")
set(FFMPEG_DAV1D_FLAGS "--enable-libdav1d")
