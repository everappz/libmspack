Pod::Spec.new do |s|
  s.name             = 'libmspack'
  s.version          = '0.12.0-alpha'
  s.summary          = 'Decompressors for Microsoft compression formats: CHM, CAB, SZDD, KWAJ.'
  s.description      = <<-DESC
    libmspack by Stuart Caie, packaged for the everappz apps. Only the decompressors are compiled
    (CHM, CAB, SZDD, KWAJ and the LZX / MSZIP / Quantum / LZSS codecs they use). The library source is
    unmodified upstream libmspack; only this podspec is added. Apps use the public mspack.h API only.
  DESC
  s.homepage         = 'https://www.cabextract.org.uk/libmspack/'
  s.license          = { :type => 'LGPL-2.1' }   # full text: libmspack/COPYING.LIB
  s.author           = { 'Stuart Caie' => 'kyzer@cabextract.org.uk' }
  s.source           = { :git => 'git@github.com:everappz/libmspack.git' }

  s.ios.deployment_target  = '15.5'
  s.osx.deployment_target  = '12.0'

  # Decompressors and the codecs they need. Compressors, HLP and LIT (stubs upstream) and OAB are not built.
  s.source_files = 'libmspack/mspack/{system,cabd,chmd,szddd,kwajd,lzxd,mszipd,qtmd,lzssd}.c',
                   'libmspack/mspack/{mspack,system,macros,cab,chm,szdd,kwaj,lzx,mszip,qtm,lzss,readbits,readhuff}.h'
  # License condition 2: apps may only use the public interface.
  s.public_header_files = 'libmspack/mspack/mspack.h'

  s.pod_target_xcconfig = {
    # The sources include their headers as <system.h>, <lzx.h>, ...
    'HEADER_SEARCH_PATHS' => '"$(PODS_TARGET_SRCROOT)/libmspack/mspack"',
    # config.h equivalents for Apple platforms (64-bit off_t, <inttypes.h> available).
    'GCC_PREPROCESSOR_DEFINITIONS' => '$(inherited) HAVE_INTTYPES_H=1 SIZEOF_OFF_T=8',
    'GCC_WARN_INHIBIT_ALL_WARNINGS' => 'YES'
  }
end
