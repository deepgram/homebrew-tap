# This formula is auto-generated from scripts/templates/deepgram.rb.template
# in https://github.com/deepgram/cli on every root `v*` release of deepctl.
# Manual edits to this file will be overwritten on the next release.
# To change the formula, edit the template in deepgram/cli — not this file.

class Deepgram < Formula
  include Language::Python::Virtualenv

  desc "Official Deepgram CLI for speech recognition and audio intelligence"
  homepage "https://github.com/deepgram/cli"
  url "https://files.pythonhosted.org/packages/78/07/6788d504215d9a00f27127ddedbff78563c86428e2419e0efd8653ec2eda/deepctl-0.5.1.tar.gz"
  sha256 "7c65b2ae5358da5f2f82b175f384ba9b8cd368782e255d82f9835072fa066d54"
  license "MIT"

  # Build-time deps for the `cryptography` and `pydantic_core` resources,
  # which compile Rust extensions via `maturin`. Language::Python::Virtualenv
  # defaults to --no-binary :all: so precompiled wheels are bypassed and the
  # Rust toolchain has to be available during install.
  depends_on "pkgconf" => :build
  depends_on "rust" => :build

  # Used by `dg debug probe`, `dg ffprobe`, and raw-audio streaming flows
  # (e.g. `ffmpeg ... | dg listen --encoding linear16`).
  depends_on "ffmpeg"
  # PortAudio backend used by `sounddevice` for `dg listen --mic`. Imported
  # lazily, but required at runtime when capturing from the microphone.
  depends_on "portaudio"
  depends_on "python@3.13"

  resource "annotated-types" do
    url "https://files.pythonhosted.org/packages/5f/56/a8120250d128bed162cd73c76d45f6ef9991f3e068f62a8ee060afa3104a/annotated_types-0.8.0.tar.gz"
    sha256 "13b2beaad985e05e2d6407ee4c4f35590b11f8d693a258a561055cac8f64cab7"
  end

  resource "anyio" do
    url "https://files.pythonhosted.org/packages/a1/98/7e457a3b014976887a050561955c0b76e1e7e2d6e27b78ecef2ef80518f2/anyio-4.16.0.tar.gz"
    sha256 "59bb03251907983d1603d27c3087ddb1e93299ea2163adcdba37899a4fb12ffb"
  end

  resource "attrs" do
    url "https://files.pythonhosted.org/packages/9a/8e/82a0fe20a541c03148528be8cac2408564a6c9a0cc7e9171802bc1d26985/attrs-26.1.0.tar.gz"
    sha256 "d03ceb89cb322a8fd706d4fb91940737b6642aa36998fe130a9bc96c985eff32"
  end

  resource "certifi" do
    url "https://files.pythonhosted.org/packages/51/33/4cd27639502f010084bcef7a2036391dd637439901341ce1a530f36f6e51/certifi-2026.11.20.tar.gz"
    sha256 "af1cb240a8133f105aa52684a3a3258339d7f2fd0bd4e2812698ff5cf5588c4e"
  end

  resource "cffi" do
    url "https://files.pythonhosted.org/packages/9e/ef/008a1939e372c06329a3fce4279c02f328488f3526744906eeec3da7ad5f/cffi-2.1.1.tar.gz"
    sha256 "dd31f52ea1086513bb9df30f8fcee9b8918323ae067a3d5b78bc826a000712be"
  end

  resource "charset-normalizer" do
    url "https://files.pythonhosted.org/packages/c2/c3/cae6d3bdefd96a941ffc247c714ac4babc488a69012e11c058f6c17c6c47/charset_normalizer-3.5.3.tar.gz"
    sha256 "a250888753faa289e2997962fbb17c4960cbdb58575533ca6fceee68c224bdff"
  end

  resource "click" do
    url "https://files.pythonhosted.org/packages/45/37/edbf1b0707709013c0cf2e8317e03d97ed29bf4cac709fe328904ae92a38/click-8.5.1.tar.gz"
    sha256 "9bbfada76703fd1d784b83eea012e3e8c6a001a876543ef104fa56aaaeb072b4"
  end

  resource "cryptography" do
    url "https://files.pythonhosted.org/packages/e5/a7/3c9b78fd33e9c264b88fb9233dba784eb3516c892386b404f93e4cb5c68b/cryptography-51.0.1.tar.gz"
    sha256 "1f763c5bcb70bd3edcf94ba085ea576de3e1f8ca77703b7c06838a67762d7483"
  end

  resource "deepctl-cmd-api" do
    url "https://files.pythonhosted.org/packages/7b/1c/b90ed7eea86e375396e854e0a20a0da831d4ca26e6154d8c32ec209f428c/deepctl_cmd_api-0.5.1.tar.gz"
    sha256 "1b08e90625f209fd066a13cf029f4858afad411ba1c9b77c8359dc9e0ff0b578"
  end

  resource "deepctl-cmd-billing" do
    url "https://files.pythonhosted.org/packages/bf/9e/5a2bfc8703e43260d0fcda3509a1d82c1bcd875be212933b9ea19f15d5b5/deepctl_cmd_billing-0.5.1.tar.gz"
    sha256 "cad7993db57feecbda3b5dbc01b1187bdb0bbdc5ce5419c60bcb510ca5a5b338"
  end

  resource "deepctl-cmd-completion" do
    url "https://files.pythonhosted.org/packages/a9/a3/b7f6a56fa07741b7681ba34b209a0bfdec274281030af9a1f8c65785f4e2/deepctl_cmd_completion-0.5.1.tar.gz"
    sha256 "f6e2a6c0b20b75d52181d5ea546faca5f5fa1710a5d97ec1b63ac0b2224eca9c"
  end

  resource "deepctl-cmd-debug" do
    url "https://files.pythonhosted.org/packages/e0/0c/f9234633874ed92b7d1f81d5cb17758ea061b257ee845b773d382f11fc54/deepctl_cmd_debug-0.5.1.tar.gz"
    sha256 "223dc57b039fabaafd79a45595bc081684148b6b8b98d6011fff23eba752a1ee"
  end

  resource "deepctl-cmd-debug-audio" do
    url "https://files.pythonhosted.org/packages/d7/1d/db1debe8bef1603804198118efa6b1c53e5fc1ffca44cdee177c541d8950/deepctl_cmd_debug_audio-0.5.1.tar.gz"
    sha256 "fcee4a58b2f8568b1873743ee397be059a7329bf6fd66a478585664105ba22f3"
  end

  resource "deepctl-cmd-debug-browser" do
    url "https://files.pythonhosted.org/packages/e7/da/53e456e06441666b5fd6ff5c157b68ebf703bd3c719d2c716ce0bd45478a/deepctl_cmd_debug_browser-0.5.1.tar.gz"
    sha256 "624dadfc70c2131c02ea1a18f21420fa26c439a15aab05e20c4a878ea541a0b9"
  end

  resource "deepctl-cmd-debug-network" do
    url "https://files.pythonhosted.org/packages/80/f6/bcf26e5eadf252049f051465304feb5fa8fc0f85c9b724066546c499d52f/deepctl_cmd_debug_network-0.5.1.tar.gz"
    sha256 "b4e90995cd58c7fc4bd1fd9a27ad7b5345e6f52a9b65a98714484699ed18c4ea"
  end

  resource "deepctl-cmd-debug-probe" do
    url "https://files.pythonhosted.org/packages/78/11/5840e79a8dc1fdc202983c38e14686375bae2dc8ae016ca87118f0ad2c13/deepctl_cmd_debug_probe-0.5.1.tar.gz"
    sha256 "fd7dac556e66ad7c3607cf66998e7ead47745b1941bc982d8eff10fed17b0e0b"
  end

  resource "deepctl-cmd-debug-toolkit" do
    url "https://files.pythonhosted.org/packages/84/7f/a2b266382adc55df92db1c3baa3413f094db3429a75ae02c341a8e0b66a8/deepctl_cmd_debug_toolkit-0.5.1.tar.gz"
    sha256 "e3e916ae1c81850882a2c94388027d2da4c8291d4c4917eeae83409113e78758"
  end

  resource "deepctl-cmd-ffprobe" do
    url "https://files.pythonhosted.org/packages/80/62/cefc444d55a2d618e8324b5b29f8f6d9aa86a8cf34038f8e7516427debc5/deepctl_cmd_ffprobe-0.5.1.tar.gz"
    sha256 "d91787b06d8e6c7c83ea186af4e230dbf9c55f9ccd34c936053c01f05b90ee2a"
  end

  resource "deepctl-cmd-init" do
    url "https://files.pythonhosted.org/packages/29/d5/e332e3395fa89ac34c99bcfa77e90247e56a6a1cb35393ce431c9d26c109/deepctl_cmd_init-0.5.1.tar.gz"
    sha256 "8ce6abc43fdd9672ffc6f36323e88087484cede32b0929977851a39d01e45edc"
  end

  resource "deepctl-cmd-keys" do
    url "https://files.pythonhosted.org/packages/62/77/40af4c39cf92c7780755e55a6a5d6abced192574b52f555a5e644bdfa983/deepctl_cmd_keys-0.5.1.tar.gz"
    sha256 "ceea38ba66dbbf8c699f3d4798823306347357460c24a53c778ab211ccd91806"
  end

  resource "deepctl-cmd-listen" do
    url "https://files.pythonhosted.org/packages/ce/f3/c415a8ed15962476f720c2d9f2f0290ecfa3dba5997913bcdb40f7fa62ef/deepctl_cmd_listen-0.5.1.tar.gz"
    sha256 "ca957c62e625b0274aaff4b24bd804fbd4bb3360eea035517b30fe1bd5ae5fc6"
  end

  resource "deepctl-cmd-login" do
    url "https://files.pythonhosted.org/packages/c3/08/1efac2971cad91cfef31887a8c0a3cf88a2e38e62b11a9c15132cb576e0a/deepctl_cmd_login-0.5.1.tar.gz"
    sha256 "3b64f2a09443f7a6f22563cd5047937a23a77729e76c10799e65e5bf8abb2b01"
  end

  resource "deepctl-cmd-mcp" do
    url "https://files.pythonhosted.org/packages/a4/3c/9eed22a720f3fec66ebb92d596ad73bfbe078ad4ddd482822aafe051c1b6/deepctl_cmd_mcp-0.5.1.tar.gz"
    sha256 "26fda50a81846a4d5d52c4bbf256be0840afe30b31bf53f18419302944f4c4d5"
  end

  resource "deepctl-cmd-members" do
    url "https://files.pythonhosted.org/packages/33/92/b6836e53bfd05c3d1533a645d902b50d12acbc0c6bbcbbcba76b06c3d4ee/deepctl_cmd_members-0.5.1.tar.gz"
    sha256 "921f7de33a27158bacbc8619d012927c9dd1162d816d0b35f8b2a8c80fdb95ee"
  end

  resource "deepctl-cmd-models" do
    url "https://files.pythonhosted.org/packages/eb/61/f228867c8037018ccde20f07f5aeab40057013c446f27f788066381b9c37/deepctl_cmd_models-0.5.1.tar.gz"
    sha256 "01d0b34c5cbaa867a708693a17ddce3636c367c56da671b247d414052d85c613"
  end

  resource "deepctl-cmd-plugin" do
    url "https://files.pythonhosted.org/packages/7d/de/62448a856b6f245eab72a4b45df5196f52fbfe10c393a3214c34fc07d785/deepctl_cmd_plugin-0.5.1.tar.gz"
    sha256 "63c82cb2f4d07623371f826a2c0c400cd69a88560406c9e47a18aed7cf09f4f7"
  end

  resource "deepctl-cmd-projects" do
    url "https://files.pythonhosted.org/packages/91/0c/4da87933b886fb9238f8c137b096e659f08050092dc8012b38f616e53088/deepctl_cmd_projects-0.5.1.tar.gz"
    sha256 "f0adc19f4c821c878cd856672dcf3a911b5e969c01b54fde8b9e96ab92a60457"
  end

  resource "deepctl-cmd-read" do
    url "https://files.pythonhosted.org/packages/12/16/ee9988984704932f7784ea083f62b85c96ac47e973ca973b559198bf15ba/deepctl_cmd_read-0.5.1.tar.gz"
    sha256 "08238d0c5b4b9e9d519b793f2d94aada30fb4572ff2390caf5b5c2c5c7493551"
  end

  resource "deepctl-cmd-requests" do
    url "https://files.pythonhosted.org/packages/fa/49/175f7a74b225108ee7de95b1c0de226efb913522afffa8160b78bf2775d6/deepctl_cmd_requests-0.5.1.tar.gz"
    sha256 "0c9d4e8ed0f12c90f7f40fd80a80f44885ec034730e9f17c071e2f7989c0ce5e"
  end

  resource "deepctl-cmd-skills" do
    url "https://files.pythonhosted.org/packages/1d/83/3a4f919dadf53f0d923aac4476a28fa5c4900e9022ed62adb8a47049d76d/deepctl_cmd_skills-0.5.1.tar.gz"
    sha256 "4c313766aac083ea682891386cc15e643e1f76ccebfdad7254cb3d3635b8a76f"
  end

  resource "deepctl-cmd-speak" do
    url "https://files.pythonhosted.org/packages/13/6f/64b3c7a255502369c8e35d48dc0edf3b5178886c97c77ec0000728ff7a39/deepctl_cmd_speak-0.5.1.tar.gz"
    sha256 "5e74f0a27a5cf67032a9e3f77bf484d180f4c510698aa7b71bd40309fd979769"
  end

  resource "deepctl-cmd-transcribe" do
    url "https://files.pythonhosted.org/packages/5e/0f/9aca88d2d58b2b552dc3a34a1d718f1e5b5cb4e18cd16902076cc04c7d31/deepctl_cmd_transcribe-0.5.1.tar.gz"
    sha256 "b70a9b609c2293f383104041c266f9c0059808d489e1f80c53d3a15942f76e07"
  end

  resource "deepctl-cmd-update" do
    url "https://files.pythonhosted.org/packages/46/6b/d18ffaa41febd26b110f16ed4a6a11a04e09f577babb0f57c03ec8c82103/deepctl_cmd_update-0.5.1.tar.gz"
    sha256 "4cf7d14c6a66412dfc81a1ef3c241d1d2bb732b0b39584e96baea82848955f6f"
  end

  resource "deepctl-cmd-usage" do
    url "https://files.pythonhosted.org/packages/1f/d9/27dcd702868b8120f948e75abe00a5dba3e95b04f85ed76406e440f18212/deepctl_cmd_usage-0.5.1.tar.gz"
    sha256 "e5fc212892842c39fc1ae1f2002260f76cc1abdb3f7ea70d50de12e552ddf96d"
  end

  resource "deepctl-core" do
    url "https://files.pythonhosted.org/packages/1f/19/80f3f2297bc62e42972593239334e6f7bad16116aa4caa6690f937cd0cbf/deepctl_core-0.5.1.tar.gz"
    sha256 "8d9a20020eceb0a14f62b7e2ad6fd663646801d806e5f4c1af8339589ec2a0c3"
  end

  resource "deepctl-shared-utils" do
    url "https://files.pythonhosted.org/packages/7a/95/d4dcc6cd8bf4004388720c30cdbec9dc537eb8189577e7854f3bda1e899c/deepctl_shared_utils-0.5.1.tar.gz"
    sha256 "842bbbec7a1c6f1c210d795430729449befdf1677836cd66c19caf811d5f4902"
  end

  resource "deepctl-telemetry" do
    url "https://files.pythonhosted.org/packages/d1/d9/7185c9c6592dc4665d5a1dcac77d3eef63557aad7f5290a8924c546850ce/deepctl_telemetry-0.5.1.tar.gz"
    sha256 "c259ccdeddef517ebca6c3bc30d370c233e1766bbf7de010b94968e98b71ee12"
  end

  resource "deepgram-captions" do
    url "https://files.pythonhosted.org/packages/ee/af/7e184a69de5a83e03a1b5d3d325d82bc19156618011ae366079fda556180/deepgram_captions-2.0.0.tar.gz"
    sha256 "0f0bde3391c3f40be9fdfc9e42a7cf89a82b8a460aa62d24ddd8e55a100a6dd3"
  end

  resource "deepgram-sdk" do
    url "https://files.pythonhosted.org/packages/c2/46/75f0cfde69df5993e5445404dd33d22296af0e89df945fd19acb21f595bc/deepgram_sdk-7.24.0.tar.gz"
    sha256 "5b8d9c418841e4794176bfca31638c25adef4494b1313cabba625557fb032be1"
  end

  resource "h11" do
    url "https://files.pythonhosted.org/packages/01/ee/02a2c011bdab74c6fb3c75474d40b3052059d95df7e73351460c8588d963/h11-0.16.0.tar.gz"
    sha256 "4e35b956cf45792e4caa5885e69fba00bdbc6ffafbfa020300e549b208ee5ff1"
  end

  resource "httpcore" do
    url "https://files.pythonhosted.org/packages/06/94/82699a10bca87a5556c9c59b5963f2d039dbd239f25bc2a63907a05a14cb/httpcore-1.0.9.tar.gz"
    sha256 "6e34463af53fd2ab5d807f399a9b45ea31c3dfa2276f15a2c3f00afff6e176e8"
  end

  resource "httpx" do
    url "https://files.pythonhosted.org/packages/9a/d5/b4d2c4d397b7c0222635cd069098f232fb5cba31f6749e77b339e263b52c/httpx-0.29.0.tar.gz"
    sha256 "700928ee6c1f4213795e67c47eba8f8553639069fea89199f71d654e38edc593"
  end

  resource "httpx-sse" do
    url "https://files.pythonhosted.org/packages/0f/4c/751061ffa58615a32c31b2d82e8482be8dd4a89154f003147acee90f2be9/httpx_sse-0.4.3.tar.gz"
    sha256 "9b1ed0127459a66014aec3c56bebd93da3c1bc8bb6618c8082039a44889a755d"
  end

  resource "idna" do
    url "https://files.pythonhosted.org/packages/f4/93/83426e4c44739bb1a111a50d9bbb4a6153da9626b0a662a5abf646d95a02/idna-3.22.tar.gz"
    sha256 "136575f565152762663bf6bd8c7f11b78fc2e31c9b7bc2305c5a7bc61b7788ed"
  end

  resource "jaraco.classes" do
    url "https://files.pythonhosted.org/packages/06/c0/ed4a27bc5571b99e3cff68f8a9fa5b56ff7df1c2251cc715a652ddd26402/jaraco.classes-3.4.0.tar.gz"
    sha256 "47a024b51d0239c0dd8c8540c6c7f484be3b8fcf0b2d85c13825780d3b3f3acd"
  end

  resource "jaraco.context" do
    url "https://files.pythonhosted.org/packages/c9/60/e83781b07f9a66d1d102a0459e5028f3a7816fdd0894cba90bee2bbbda14/jaraco.context-5.3.0.tar.gz"
    sha256 "c2f67165ce1f9be20f32f650f25d8edfc1646a8aeee48ae06fb35f90763576d2"
  end

  resource "jaraco.functools" do
    url "https://files.pythonhosted.org/packages/bc/66/746091bed45b3683d1026cb13b8b7719e11ccc9857b18d29177a18838dc9/jaraco_functools-4.0.1.tar.gz"
    sha256 "d33fa765374c0611b52f8b3a795f8900869aa88c84769d4d1746cd68fb28c3e8"
  end

  resource "jeepney" do
    url "https://files.pythonhosted.org/packages/7b/6f/357efd7602486741aa73ffc0617fb310a29b588ed0fd69c2399acbb85b0c/jeepney-0.9.0.tar.gz"
    sha256 "cf0e9e845622b81e4a28df94c40345400256ec608d0e55bb8a3feaa9163f5732"
  end

  resource "jsonschema" do
    url "https://files.pythonhosted.org/packages/b3/fc/e067678238fa451312d4c62bf6e6cf5ec56375422aee02f9cb5f909b3047/jsonschema-4.26.0.tar.gz"
    sha256 "0c26707e2efad8aa1bfc5b7ce170f3fccc2e4918ff85989ba9ffa9facb2be326"
  end

  resource "jsonschema-specifications" do
    url "https://files.pythonhosted.org/packages/19/74/a633ee74eb36c44aa6d1095e7cc5569bebf04342ee146178e2d36600708b/jsonschema_specifications-2025.9.1.tar.gz"
    sha256 "b540987f239e745613c7a9176f3edb72b832a4ac465cf02712288397832b5e8d"
  end

  resource "keyring" do
    url "https://files.pythonhosted.org/packages/43/4b/674af6ef2f97d56f0ab5153bf0bfa28ccb6c3ed4d1babf4305449668807b/keyring-25.7.0.tar.gz"
    sha256 "fe01bd85eb3f8fb3dd0405defdeac9a5b4f6f0439edbb3149577f244a2e8245b"
  end

  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/d6/42/7307c420a8571c10f5a10ecc9f5cccbb433093f4ba69e03f32efb09e05e6/markdown_it_py-4.4.0.tar.gz"
    sha256 "fd3818d620986c906b06e15cd8d2013a55fe58c948ce1fe6f2ebf926145a0503"
  end

  resource "mcp" do
    url "https://files.pythonhosted.org/packages/ba/93/0142dc84a666daf8ad51a34268f34c12fd6fda4f3810c4be2504eecc8212/mcp-1.30.0.tar.gz"
    sha256 "445414625fce5c295faa505bb11bacece661ab6f4028d57c935db57820b7a3e4"
  end

  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/d6/54/cfe61301667036ec958cb99bd3efefba235e65cdeb9c84d24a8293ba1d90/mdurl-0.1.2.tar.gz"
    sha256 "bb413d29f5eea38f31dd4754dd7377d4465116fb207585f97bf925588687c1ba"
  end

  resource "more-itertools" do
    url "https://files.pythonhosted.org/packages/52/b8/c63995bebbb9ac9c059350e0fb8c82c2420c85aeca7d34e40aecf3df9281/more_itertools-11.2.1.tar.gz"
    sha256 "cbf08fd0af284dc69718b9b76a8e6203df624d70209ea511e4219d350c856f63"
  end

  resource "packaging" do
    url "https://files.pythonhosted.org/packages/c3/75/ffb1dc0ed12352139fb4ca0e3fde4325a23e3d0f3f40efe89717bc4f557b/packaging-26.4.tar.gz"
    sha256 "c4b671c41ddb9bf26e543c37723610d28fb6bf7affc4da17cf048d419d2c062a"
  end

  resource "platformdirs" do
    url "https://files.pythonhosted.org/packages/b8/8d/c3b0840a40572d99481fdec63432d5c628be59b9757f1c94252c6196a8b6/platformdirs-4.16.0.tar.gz"
    sha256 "95b650a05a7ff99a7b1dc618e19ae3fd4711431d0bd42fef3ece7d4014b6a2ef"
  end

  resource "pycparser" do
    url "https://files.pythonhosted.org/packages/cb/27/eeb9f307bf07060f3d9f9aa0fb8c15b01bdfded0a941e4b2719c7f94cacd/pycparser-3.12.tar.gz"
    sha256 "f03387877eab82ce01bbdfd0ba7252ee55a90b1c708d5129e2ce915475cf1db6"
  end

  resource "pydantic" do
    url "https://files.pythonhosted.org/packages/8e/25/3ec212432a6031b65f043eaca9c820ddf87c0d0aa330023e64f79fcb5db6/pydantic-2.14.4.tar.gz"
    sha256 "7c19f1d46f8accf55a4617a6116e1ade64840870f397b846a2c53fb9019414ba"
  end

  resource "pydantic_core" do
    url "https://files.pythonhosted.org/packages/fb/63/0ceb815a7762576027ce388544c573d440574f95afb1302a2496b96db548/pydantic_core-2.50.5.tar.gz"
    sha256 "1e740886083ff95530d694e6a3f09ed914bcf92a496d16acd307c6c3484fc36d"
  end

  resource "pydantic-settings" do
    url "https://files.pythonhosted.org/packages/5b/4f/bc9ffaa137ad0f0b0391632531e089cb0a6cfc879d7ef3185cfc00af60ab/pydantic_settings-2.16.4.tar.gz"
    sha256 "673acf91cd87e608bdebb9fe45796ba643714357299f9484642d5601b145b508"
  end

  resource "Pygments" do
    url "https://files.pythonhosted.org/packages/49/2e/ced460408999b33da6b31b0021b0f37d329e202d4169aeb164493778f25b/pygments-2.21.0.tar.gz"
    sha256 "610ca751c9bc2492b38eb9a38a7fbc93edbbb2d7182edaf34e66ae493dee5c8c"
  end

  resource "PyJWT" do
    url "https://files.pythonhosted.org/packages/43/ea/5194e52748b0da83d71e082d75496eaec6e58f419f5e184786ded517e6a9/pyjwt-2.15.1.tar.gz"
    sha256 "4f259e80cdfb6b3fc18a7de51fd1ef9ec79652f25019bae68975ca2468a34df8"
  end

  resource "python-dotenv" do
    url "https://files.pythonhosted.org/packages/74/26/2fbeedb218a787a5eea551c7532cac4e009f83d689dd2faa0d0353473f86/python_dotenv-1.2.4.tar.gz"
    sha256 "f0d53e69935a851c0dcc78f3ab7aaccd8cabef0b92382b576b824212902873c0"
  end

  resource "python-multipart" do
    url "https://files.pythonhosted.org/packages/fa/17/7e96d50b03f937bdd5702269da3c680d4fcd483f29d7caa6a38696332743/python_multipart-0.0.37.tar.gz"
    sha256 "fb853e2f2e160cd6139a296c638bb656ab78c5fd37ae07b73e50801b7d936808"
  end

  resource "PyYAML" do
    url "https://files.pythonhosted.org/packages/e8/84/61687654a726c5a28b92f74c70745ee9bf769167e0222135399fe183abbe/pyyaml-6.0.5.tar.gz"
    sha256 "0a4ff1cc504d5eb9d6b29df2b701379809d9a98a6d30c09a0ae135feb9b3b5f4"
  end

  resource "referencing" do
    url "https://files.pythonhosted.org/packages/22/f5/df4e9027acead3ecc63e50fe1e36aca1523e1719559c499951bb4b53188f/referencing-0.37.0.tar.gz"
    sha256 "44aefc3142c5b842538163acb373e24cce6632bd54bdb01b21ad5863489f50d8"
  end

  resource "requests" do
    url "https://files.pythonhosted.org/packages/ac/c3/e2a2b89f2d3e2179abd6d00ebd70bff6273f37fb3e0cc209f48b39d00cbf/requests-2.34.2.tar.gz"
    sha256 "f288924cae4e29463698d6d60bc6a4da69c89185ad1e0bcc4104f584e960b9ed"
  end

  resource "rich" do
    url "https://files.pythonhosted.org/packages/c0/8f/0722ca900cc807c13a6a0c696dacf35430f72e0ec571c4275d2371fca3e9/rich-15.0.0.tar.gz"
    sha256 "edd07a4824c6b40189fb7ac9bc4c52536e9780fbbfbddf6f1e2502c31b068c36"
  end

  resource "rpds-py" do
    url "https://files.pythonhosted.org/packages/42/68/3bd46b8a5e01d3c2ebdf9c5e9497912e3fe0cde02bac21a7130ca866e403/rpds_py-2026.9.1.tar.gz"
    sha256 "4793ef7f78268b124b73fa933440f01d258bbae01de9fa53e9080c9ab0425a12"
  end

  resource "SecretStorage" do
    url "https://files.pythonhosted.org/packages/1c/03/e834bcd866f2f8a49a85eaff47340affa3bfa391ee9912a952a1faa68c7b/secretstorage-3.5.0.tar.gz"
    sha256 "f04b8e4689cbce351744d5537bf6b1329c6fc68f91fa666f60a380edddcd11be"
  end

  resource "sentry-sdk" do
    url "https://files.pythonhosted.org/packages/e7/e1/9c0a6e8450d3ecd14f20685d777bef7b6b4a749b0b5bdfaa2320b03fb16e/sentry_sdk-2.78.0.tar.gz"
    sha256 "225c677475350236a42a8ba4207b9635728ced91030fb3becfdc111dfbd1db97"
  end

  resource "sounddevice" do
    url "https://files.pythonhosted.org/packages/ec/db/0c890e2d9aab9ba284021efc02e1d3aebfecab1b611762d7434602209bcf/sounddevice-0.5.6.tar.gz"
    sha256 "8ec9fbfde2e32f020b167e348f3ab3bac6625a5f15af524d790108ac7147a410"
  end

  resource "sse-starlette" do
    url "https://files.pythonhosted.org/packages/e5/74/65d52700401033bd2a0f230f92d909c66e08057a8adbe910acf5ad77bce0/sse_starlette-4.0.1.tar.gz"
    sha256 "9c17694696fc98f91a5bf2b358c9e2d6c9269e44ad452f4f8feb5c124dcc9e38"
  end

  resource "starlette" do
    url "https://files.pythonhosted.org/packages/0d/e7/b4198ec92a1126496adac10adad7b7dbfdd89177adc8d836d0c920113676/starlette-1.11.0.tar.gz"
    sha256 "ca68fc7a0d5d20a43b12f006f184b6a4d92f4b02dbf0c5a473b17ab3535758fa"
  end

  resource "toml" do
    url "https://files.pythonhosted.org/packages/be/ba/1f744cdc819428fc6b5084ec34d9b30660f6f9daaf70eead706e3203ec3c/toml-0.10.2.tar.gz"
    sha256 "b3bda1d108d5dd99f4a20d24d9c348e91c4db7ab1b749200bded2f839ccbe68f"
  end

  resource "typing-extensions" do
    url "https://files.pythonhosted.org/packages/f6/cc/6253133b5bb138fc3306cebfbda2c520f545d36b5be2c7255cc528bb45d6/typing_extensions-4.16.0.tar.gz"
    sha256 "dc983d19a509c94dba722ee6abd33940f7c05a89e243c47e907eb4db6f1a43e5"
  end

  resource "typing-inspection" do
    url "https://files.pythonhosted.org/packages/ff/50/0195198eb1d75bab716bb0a813abea4cc394bfa17a92a189f021a34859af/typing_inspection-0.4.5.tar.gz"
    sha256 "7f16c411e7930dc79596d42ab44672a3fe5f60eb34b781a1647e7872363120c7"
  end

  resource "urllib3" do
    url "https://files.pythonhosted.org/packages/d4/a4/bbf89623456fed491a6620fb1983795ae40d3bdd29baa3816895f4047240/urllib3-2.8.1.tar.gz"
    sha256 "e7d3300530d62cdca7358781619e2d9ec169098e948ec0a2c5bef45b652f6b95"
  end

  resource "uvicorn" do
    url "https://files.pythonhosted.org/packages/2c/8f/89bff6f7703a2663a234374ee3ae9ec6b99815cb4cfbec2b9f78f781b749/uvicorn-0.58.0.tar.gz"
    sha256 "fa388b2da85283ab6fe2d656cff2c5e067c510b10db907ef71b5903deca4c62f"
  end

  resource "websockets" do
    url "https://files.pythonhosted.org/packages/75/79/590c5f0cc7d1661195aeefccb0e342b79f4c77d368d526d028821a390332/websockets-17.4.tar.gz"
    sha256 "09d3939b70df0c8ad2da145ebd50978bccaee1d565e838b0e7921a34d38571eb"
  end

  def install
    virtualenv_install_with_resources

    # Drive completion generation via the `dg` alias so Click derives the
    # _DG_COMPLETE env var; using `deepctl` here would yield _DEEPCTL_COMPLETE
    # and silently produce non-functional completions for users who type `dg`.
    generate_completions_from_executable(
      bin/"dg",
      shells:                 [:bash, :zsh, :fish],
      shell_parameter_format: :click,
    )
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/deepctl --version")
    assert_match version.to_s, shell_output("#{bin}/dg --version")
    assert_match version.to_s, shell_output("#{bin}/deepgram --version")

    assert_match "Usage:", shell_output("#{bin}/dg --help")

    # Regression test for the IsolatedVenvStrategy plugin-discovery path that
    # is unique to Homebrew installs (see deepctl-cmd-plugin/strategies.py).
    # `dg plugin list` must succeed in a fresh HOME with no plugin venv.
    ENV["HOME"] = testpath
    assert_match(/plugin/i, shell_output("#{bin}/dg plugin list 2>&1"))
  end
end
