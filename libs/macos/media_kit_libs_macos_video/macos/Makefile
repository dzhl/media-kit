SHELL := /usr/bin/env bash

MPV_XCFRAMEWORKS_VERSION := mpvkit-1.1.1-sub17

MPVKIT_ARTIFACTS := \
	Libmpv,https://github.com/dzhl/libmpv-darwin-build/releases/download/mpvkit-1.1.1-sub-17/Libmpv.xcframework.zip,2833e03f1234d08fad3f1d29708399e7135fca91a39e102b5b9b976a96b2974d \
	Libavcodec,https://github.com/dzhl/libmpv-darwin-build/releases/download/mpvkit-1.1.1-sub-17/Libavcodec.xcframework.zip,9b64f571856061917cd4162c689624f2b4bb0276a1e6f6fb81af354dd51a6dcf \
	Libavdevice,https://github.com/dzhl/libmpv-darwin-build/releases/download/mpvkit-1.1.1-sub-17/Libavdevice.xcframework.zip,4984813debb75796f65cd14bcf267740c59bb18f8b02b9386307328c5bc89b11 \
	Libavformat,https://github.com/dzhl/libmpv-darwin-build/releases/download/mpvkit-1.1.1-sub-17/Libavformat.xcframework.zip,0d1f40eee8bbdaea9c1b05dae86fba91925f27d36e3551f9d2c66acf840c2e0b \
	Libavfilter,https://github.com/dzhl/libmpv-darwin-build/releases/download/mpvkit-1.1.1-sub-17/Libavfilter.xcframework.zip,336e57fa005accdbe2e802ee7b77c3aeac6774c9f6525b5f98d36a52cd6b1314 \
	Libavutil,https://github.com/dzhl/libmpv-darwin-build/releases/download/mpvkit-1.1.1-sub-17/Libavutil.xcframework.zip,3d81a16b8c38fdaecdd02f196ff6dddde7a9cec0e61d3d6b6c7922c7c3edbf2f \
	Libswresample,https://github.com/dzhl/libmpv-darwin-build/releases/download/mpvkit-1.1.1-sub-17/Libswresample.xcframework.zip,83d39aeb00abac8295c24baf58c2afb7981069d6042afc4c6effc80cd33f9109 \
	Libswscale,https://github.com/dzhl/libmpv-darwin-build/releases/download/mpvkit-1.1.1-sub-17/Libswscale.xcframework.zip,19dc61dde0786c5f3db8ee9792f048f77f8b4e5a9aa5a3220df06ff88dcc896a \
	Libcrypto,https://github.com/mpvkit/openssl-build/releases/download/3.3.5/Libcrypto.xcframework.zip,593283be2a90f7fd66f6e6ed331b2f099cf403e0926fe3b4ac09a7062b793965 \
	Libssl,https://github.com/mpvkit/openssl-build/releases/download/3.3.5/Libssl.xcframework.zip,ff5ffd43d015d7285fd37e4a3145b25cbd8d2842740bd629a711c299a20e226a \
	gmp,https://github.com/mpvkit/gnutls-build/releases/download/3.8.11/gmp.xcframework.zip,ad33c7a08f4cdcb9924c8f0e6d9a054dad33d7794b97667bf8b6fb2b236ae585 \
	nettle,https://github.com/mpvkit/gnutls-build/releases/download/3.8.11/nettle.xcframework.zip,0fdf3ebf8bd7b8bc8eee837cf27261cb4c52ae520b6576a2f468656aa1691e02 \
	hogweed,https://github.com/mpvkit/gnutls-build/releases/download/3.8.11/hogweed.xcframework.zip,25727c9fa67287fa0a4f4722f88bb8be669b23cd7e837e2d00870eb8a25d3f27 \
	gnutls,https://github.com/mpvkit/gnutls-build/releases/download/3.8.11/gnutls.xcframework.zip,3dbec5809339189bf9679e218c6cff387ebf8fb72745927835afc2678f5c9f4d \
	Libunibreak,https://github.com/mpvkit/libass-build/releases/download/0.17.5/Libunibreak.xcframework.zip,940d9833cf4477d0a260d9f2b4066125bc0ff7bbc111ac3c90e774765b77a559 \
	Libfreetype,https://github.com/mpvkit/libass-build/releases/download/0.17.5/Libfreetype.xcframework.zip,496ca62488530e14b1e4624d20ee2b237c0bd675cd70c19da578a5768302d02d \
	Libfribidi,https://github.com/mpvkit/libass-build/releases/download/0.17.5/Libfribidi.xcframework.zip,bc15e097b892f2f90424e4a27ba287070cc2f98a74a4da10e6d2481d15cf5ff9 \
	Libharfbuzz,https://github.com/mpvkit/libass-build/releases/download/0.17.5/Libharfbuzz.xcframework.zip,aa8e0b9ca0387dac74e3e93c86e34d11982bb013b28022d0e6966a8427a35b2e \
	Libass,https://github.com/mpvkit/libass-build/releases/download/0.17.5/Libass.xcframework.zip,3f4c576d2818ceb4544aa2a20e1f55846511c5e706fd19adc3ea9fd842270498 \
	Libbluray,https://github.com/mpvkit/libbluray-build/releases/download/1.4.0/Libbluray.xcframework.zip,bc037d34e2b0b5ab7f202fb371f5fb298136cc66fdf406c2172185d06f53f18d \
	Libuavs3d,https://github.com/mpvkit/libuavs3d-build/releases/download/1.2.1-fix/Libuavs3d.xcframework.zip,bd5256081486d16c51c868d755bf70266c424b54c895269580de44ec6707f789 \
	Libdovi,https://github.com/mpvkit/libdovi-build/releases/download/3.3.2/Libdovi.xcframework.zip,e693e239808350868e79c5448ef9f02e2716bc822dd8632a41a368a1eae5ca7d \
	MoltenVK,https://github.com/mpvkit/moltenvk-build/releases/download/1.4.2/MoltenVK.xcframework.zip,aee189c54ad7c62bf734a3dc51eb4cfad5685d1d63b0ec519ecd1b437c332418 \
	Libshaderc_combined,https://github.com/mpvkit/libshaderc-build/releases/download/2025.5.0/Libshaderc_combined.xcframework.zip,758047b615708575b580eb960a2d083f760a29dc462d6eaa360416c946ce433b \
	lcms2,https://github.com/mpvkit/lcms2-build/releases/download/2.17.0/lcms2.xcframework.zip,dc0dce0606f6ab6841a8ec5a6bd4448e2f3ef00661a050460f806c9393dc6982 \
	Libplacebo,https://github.com/mpvkit/libplacebo-build/releases/download/7.387.0/Libplacebo.xcframework.zip,91ac15e77a4c26e69234c0f5e6c727a900c157fdcb62504eb8ec2f800dde627f \
	Libdav1d,https://github.com/mpvkit/libdav1d-build/releases/download/1.5.3/Libdav1d.xcframework.zip,d1a32ae6a1f0193e9f05c44c9176844af7f6d2a58cb33843f6f1b8dfd9224083 \
	Libuchardet,https://github.com/mpvkit/libuchardet-build/releases/download/0.0.8/Libuchardet.xcframework.zip,ea4f548a230a755e059144657cc9e2ff563c1cdeae03974c38f8b6e1a40303fb \
	Libluajit,https://github.com/mpvkit/libluajit-build/releases/download/2.1.0-fix/Libluajit.xcframework.zip,3a171ef1627fb88260893dc452f989bd93dd8510814771ba3aff7753470d3f3e

all: Frameworks/.stamp_${MPV_XCFRAMEWORKS_VERSION} Frameworks/.symlinks

SED=sed
SED_INPLACE_FLAG := $(shell ${SED} --version 2>&1 | grep -q 'GNU' && echo "" || echo "''")

Frameworks/.stamp_${MPV_XCFRAMEWORKS_VERSION}:
	set -euo pipefail; \
	mkdir -p .cache/xcframeworks/${MPV_XCFRAMEWORKS_VERSION} Frameworks; \
	rm -rf Frameworks/*.xcframework Frameworks/.stamp_*; \
	for entry in ${MPVKIT_ARTIFACTS}; do \
		IFS=',' read -r name url sha <<< "$$entry"; \
		zip_path=".cache/xcframeworks/${MPV_XCFRAMEWORKS_VERSION}/$${name}.xcframework.zip"; \
		if [ ! -f "$$zip_path" ]; then \
			echo "[MPVKit] Downloading $${name}.xcframework.zip..."; \
			curl -fsSL --retry 3 --retry-delay 2 "$$url" -o "$${zip_path}.tmp"; \
			shasum -a 256 "$${zip_path}.tmp" | grep -qi "$$sha" || { echo "[MPVKit] Checksum mismatch for $${name}"; rm -f "$${zip_path}.tmp"; exit 1; }; \
			mv "$${zip_path}.tmp" "$$zip_path"; \
		fi; \
		unzip -q -o "$$zip_path" -d Frameworks; \
	done; \
	rm -rf Frameworks/__MACOSX; \
	touch Frameworks/.stamp_${MPV_XCFRAMEWORKS_VERSION}

Frameworks/.symlinks: Frameworks/.stamp_${MPV_XCFRAMEWORKS_VERSION}
	rm -rf Frameworks/.symlinks
	mkdir -p Frameworks/.symlinks/mpv
	${SED} -i ${SED_INPLACE_FLAG} 's/\r$$//g' create_framework_symlinks.sh
	sh create_framework_symlinks.sh Frameworks/Libmpv.xcframework Frameworks/.symlinks/mpv

.PHONY: clean
clean:
	rm -rf .cache
	rm -f ./Headers/mpv/*.h
	rm -rf ./Frameworks/*.xcframework ./Frameworks/.stamp_* ./Frameworks/.symlinks
