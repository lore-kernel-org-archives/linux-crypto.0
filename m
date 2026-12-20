Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798479;
	b=yQOQwWXGplVU9q2clgbxNfsd2CsAL7PBkkVP2ka2cTp1CJEzvai2K4VYd3t8jNG5eGHu
	 TDNXKuXQzNdwTdx8GmLs42cw2nvY7Yc1qzVgUi21iVer1PapyHcPlAe4MRSxw7zoXk35k
	 vI8pEcpjI9q7RZAa4QNTx3QB+RHYFi47IL6vd8uPZkZ/RzVDx2LsKXLFXy6FT6fthuFz+
	 7vl2A5+scx0aIuvWcPL7BzF8GG+4itO1XiMhEmLeQnPe2T5irkBhQODiv7kvixQb7QLM+
	 t9Sbc1cFNt1YNO6zHpT4d+aEnCT+q2G67SSpw7Icg6GOtl9cER+kwzNguSI+///GFFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798479;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=TPig3EnFLfDOwSifvAOVlvgZkiWBHsK1JkbNjXDL9tQ=;
	b=i7gTuFl96CprRKu7vupvG1Jes5eQMq187CCCGjeFRuxFbnlo/gOtNwZybBWT1tgBQ1on
	 72SGNemnALbqZOwgaKat6uQEAHhFAPt03t27R2kiHiWuOiPTslQduVF9DnMcVF5uuKr+V
	 tHe8mgbLsrrPYCmjriRWmPxCNNUvGXdWh+ug/NP8aE1oH7mOSDHz80BFfiGzS6eAxolXQ
	 YA7eEtcNarOt7qcvUI/O5SbFz+9p+V+2pcxDIvMLFTipSxkNLhdIoWR13Ak++Ig6s9wEZ
	 hAiJg+7MPpYy+unPVh69KntsslNm2sRrItrRuSCDntl8JVVk9OtDJXJS2aNnnLncn+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJDjAC1H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0AA606A31A;
	Sun, 20 Dec 2026 20:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJDjAC1H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC30F1F000D9;
	Sun, 20 Dec 2026 20:27:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797798478;
	bh=TPig3EnFLfDOwSifvAOVlvgZkiWBHsK1JkbNjXDL9tQ=;
	h=Date:From:To:Cc:Subject;
	b=bJDjAC1HC+sTkFpHi0zgyq4l9W4wwv6TQqdgfDZFHkYnffBCBZJTIsckbyAKXeksZ
	 uoPjEoHFRKIXUvJz3zSQrg1mZCb68zyPpYRfwZqanMpb7HnExyhqklc5rCKBzAwZEk
	 BMrkj/nyqISrIfhyD8YrsDde2+feuGjLnBJCYVdNFyaw/Fd36GJgP8BoGLMQdVJOLc
	 WeHZX9q2UuivoGkawHVvaqm9VhMXh26X7WSBDIkAnw4Bop5pABjldnWD7RAF9RIow6
	 7Nc26xYtJBMvOV1CdC0+6cfKJeLRaW9zBU1awDtFYT+wSP/6ZYtiadkDWqM+s36JEV
	 mQujNDuX40oCQ==
Date: Sun, 20 Dec 2026 12:27:50 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Antonio Quartulli <antonio@mandelbit.com>,
	Etienne Cordonnier <ecordonnier@snap.com>,
	Imre Kaloz <kaloz@kernel.org>, Lukas Beckmann <lbckmnn@mailbox.org>,
	Martin Willi <martin@strongswan.org>,
	Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>,
	Thomas Huth <thuth@redhat.com>,
	Tzu-Ching Yang <shingekinocore@gmail.com>
Subject: [GIT PULL] Crypto library updates for 7.5
Message-ID: <20261220202750.GA9722@quark>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit bfe0952fd05673193cf5fafab8c2e2c5899b9d69:

  lib/crypto: gf128hash: Link libgf128hash before libaes (2026-12-07 21:38:10 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git tags/libcrypto-updates-for-linus

for you to fetch changes up to 124e3c7c4e4cc24c88eaa139f75024000c4cc910:

  lib/crypto: x86/sha512: Limit FPU sections to 4 KiB (2026-12-14 20:10:40 -0800)

----------------------------------------------------------------

Updates to the kernel's crypto library, excluding tests which are in a
separate pull request:

- Migrate the x86 optimized AES-GCM code into lib/crypto/.

    - This simplifies the code, optimizes the AES-GCM library on x86
      (including a one-shot fast path for short messages) while still
      supporting crypto_aead, and fixes the longstanding issue where
      these optimizations were disabled by default.

    - aesni-intel.ko is removed, since nothing was left in it. All its
      functionality was migrated to aes.ko (which calls the code in
      libaes.ko). CONFIG_CRYPTO_AES_NI_INTEL is left as a transitional
      symbol that causes CRYPTO_AES and CRYPTO_XTS to be selected.

    - Add new GF(2^128) hashing code that consistently optimizes both
      GHASH and POLYVAL with PCLMULQDQ and VPCLMULQDQ.

- Migrate the remaining SPARC-optimized AES code into lib/crypto/.

    - As a result: x86, riscv, and sparc now have their AES code fully
      in lib/crypto/; none is left in arch/$(SRCARCH)/crypto/. The
      remaining architectures are planned for the next release.

- Optimize ChaCha with AVX-512 instructions.

- Apply various other small optimizations to the ChaCha, BLAKE2s,
  SHA-512, SM3, and NH assembly code on x86.

- Drop the one-off implementations of SHA-256 and SHA-512 for Sandy
  Bridge and Ivy Bridge.

- Add some constant-time hardening.

- Make LRW no longer use a massive 64K table per key.

- Opt out of initializing MXCSR and 387 state on x86.

- Limit the length of some kernel-mode FPU sections on x86.

----------------------------------------------------------------
Eric Biggers (47):
      lib/crypto: poly1305: Hide the mask value from compilers
      lib/crypto: aes-cmac: Hide selection mask value from compilers
      lib/crypto: gf128hash: Hide selection mask values from compilers
      lib/crypto: gf128mul: Hide selection mask values from compilers
      lib/crypto: x86/chacha: Use bzhi to simplify mask generation
      lib/crypto: x86/chacha: Remove vzeroupper at beginning of functions
      lib/crypto: x86/chacha: Improve interleaving in chacha_8block_xor_avx512vl()
      lib/crypto: x86/chacha: Avoid overly-narrow keystream XORs
      lib/crypto: x86/chacha: Simplify chacha_dosimd()
      lib/crypto: x86/chacha: Eliminate more never-taken branches
      lib/crypto: x86: Opt out of initializing MXCSR and 387 state
      crypto: x86 - Opt out of initializing MXCSR and 387 state
      lib/crypto: x86/nh: Optimize nh_sse2()
      lib/crypto: x86/nh: Optimize nh_avx2()
      lib/crypto: x86/nh: Remove unnecessary check for SSE2 support on x86_64
      lib/crypto: x86/blake2s: Drop redundant checks for AVX and AVX512F
      lib/crypto: x86/chacha: Drop redundant check for AVX
      lib/crypto: x86/poly1305: Drop redundant checks for AVX and AVX2
      lib/crypto: x86/chacha: Drop redundant moves from AVX2 code
      lib/crypto: x86/chacha: Fix mistakes and inconsistencies in comments
      lib/crypto: x86/blake2s: Permute original message words in AVX-512 code
      lib/crypto: arm64/sha3: Use assembler for sha3 instructions
      lib/crypto: arm64/sm3: Use assembler for sm3 instructions
      lib/crypto: x86/sha2: Drop one-off implementations for Sandy/Ivy Bridge
      lib/crypto: sparc/aes: Add and use round key load helper
      lib/crypto: sparc/aes-ctr: Migrate optimized code into library
      lib/crypto: sparc/aes-ecb: Migrate optimized code into library
      lib/crypto: sparc/aes-cbc: Migrate optimized code into library
      lib/crypto: x86/sha512-avx2: Clean up loading and byte-swapping the data
      lib/crypto: x86/sha512-avx2: Optimize message schedule
      lib/crypto: x86/sha512-avx2: Factor out SHA512_Round
      lib/crypto: x86/sha512-avx2: Optimize SHA512_Round
      lib/crypto: x86/sm3: De-bloat sm3-avx-asm_64.S
      lib/crypto: sm3: De-bloat sm3_block_generic()
      lib/crypto: x86/sha512-ssse3: Roll up rounds and reduce stack usage
      lib/crypto: aes-gcm: Add one-shot AES-GCM arch hooks
      crypto: aes - Add linear fast path for AES-GCM
      lib/crypto: x86/gf128hash: Optimize GHASH and POLYVAL with PCLMULQDQ and AVX
      lib/crypto: x86/gf128hash: Optimize GHASH and POLYVAL with VPCLMULQDQ and AVX2
      lib/crypto: x86/gf128hash: Optimize GHASH and POLYVAL with VPCLMULQDQ and AVX512
      lib/crypto: x86/aes-gcm: Migrate AES-NI optimized code into library
      lib/crypto: x86/aes-gcm: Migrate VAES+AVX2 optimized code into library
      lib/crypto: x86/aes-gcm: Migrate VAES+AVX512 optimized code into library
      crypto: x86/aesni-intel - Remove empty module
      crypto: lrw - Implement field multiplication without gf128mul_64k
      lib/crypto: gf128mul: Remove unused 64k bbe table functions
      lib/crypto: arc4: Use a u8 array instead of u32 array

Etienne Cordonnier (1):
      lib/crypto: mpi: use a 128-bit multiply for umul_ppmm() when available

Imre Kaloz (1):
      lib/crypto: mips: Remove duplicate Octeon SHA macro definitions

Lukas Beckmann (2):
      lib/crypto: x86/sha256: Limit FPU sections to 4 KiB
      lib/crypto: x86/sha512: Limit FPU sections to 4 KiB

Martin Willi (3):
      lib/crypto: x86/chacha: Rename the AVX-512VL assembly file
      lib/crypto: x86/chacha: Wrap the 8-block AVX-512 code in a macro
      lib/crypto: x86/chacha: Add a 16-block AVX-512 function

Mohamad Raizudeen (1):
      lib/crypto: aes: use memzero_explicit() instead of memset()

Thomas Huth (1):
      lib/crypto: docs: Add a sentence about zeroizing raw key material

Tzu-Ching Yang (1):
      unroll: Drop the unused unrolled and unrolled_none macros

 Documentation/crypto/libcrypto-zeroization.rst     |   8 +-
 Documentation/filesystems/fscrypt.rst              |   2 -
 arch/mips/include/asm/octeon/crypto.h              |  74 --
 arch/sparc/crypto/Kconfig                          |  10 -
 arch/sparc/crypto/Makefile                         |   2 -
 arch/sparc/crypto/aes_glue.c                       | 344 --------
 arch/x86/crypto/Kconfig                            |  25 -
 arch/x86/crypto/Makefile                           |   6 -
 arch/x86/crypto/aegis128-aesni-glue.c              |   6 +-
 arch/x86/crypto/aesni-intel_glue.c                 | 888 ---------------------
 arch/x86/crypto/aria_aesni_avx2_glue.c             |   4 +-
 arch/x86/crypto/aria_aesni_avx_glue.c              |   2 +-
 arch/x86/crypto/aria_gfni_avx512_glue.c            |   6 +-
 arch/x86/crypto/ecb_cbc_helpers.h                  |   2 +-
 arch/x86/crypto/sm4_aesni_avx_glue.c               |   6 +-
 crypto/Kconfig                                     |  10 +-
 crypto/aes.c                                       | 210 ++++-
 crypto/lrw.c                                       |  90 +--
 include/crypto/aes.h                               |  39 -
 include/crypto/arc4.h                              |   2 +-
 include/crypto/gf128hash.h                         |  48 +-
 include/crypto/gf128mul.h                          |  42 +-
 include/linux/unroll.h                             |  13 +-
 lib/crypto/Kconfig                                 |   2 +-
 lib/crypto/Makefile                                |  14 +-
 lib/crypto/aes.c                                   | 109 ++-
 lib/crypto/arc4.c                                  |   2 +-
 lib/crypto/arm64/sha3-ce-core.S                    |  73 +-
 lib/crypto/arm64/sm3-ce-core.S                     |  41 +-
 lib/crypto/gf128hash.c                             |  17 +-
 lib/crypto/gf128mul.c                              |  90 ---
 lib/crypto/mpi/longlong.h                          |  11 +
 lib/crypto/poly1305-donna32.c                      |   1 +
 lib/crypto/poly1305-donna64.c                      |   1 +
 lib/crypto/sm3.c                                   | 143 ++--
 lib/crypto/sparc/aes.h                             | 348 +++++++-
 lib/crypto/sparc/aes_asm.S                         |  24 +-
 .../crypto/x86}/aes-gcm-aesni-x86_64.S             | 414 ++++------
 .../crypto => lib/crypto/x86}/aes-gcm-vaes-avx2.S  | 419 +++-------
 .../crypto/x86}/aes-gcm-vaes-avx512.S              | 374 ++-------
 lib/crypto/x86/aes.h                               | 377 ++++++++-
 lib/crypto/x86/blake2s-core.S                      |  18 +-
 lib/crypto/x86/blake2s.h                           |  14 +-
 lib/crypto/x86/chacha-avx2-x86_64.S                | 338 +++-----
 lib/crypto/x86/chacha-avx512-x86_64.S              | 863 ++++++++++++++++++++
 lib/crypto/x86/chacha-avx512vl-x86_64.S            | 836 -------------------
 lib/crypto/x86/chacha-ssse3-x86_64.S               |  87 +-
 lib/crypto/x86/chacha.h                            | 184 +++--
 lib/crypto/x86/gf128hash-cpu.h                     |  54 ++
 lib/crypto/x86/gf128hash-pclmul.S                  | 559 +++++++++++++
 lib/crypto/x86/gf128hash-vpclmul-avx2.S            | 537 +++++++++++++
 lib/crypto/x86/gf128hash-vpclmul-avx512.S          | 516 ++++++++++++
 lib/crypto/x86/gf128hash.h                         | 328 ++++++--
 lib/crypto/x86/ghash-pclmul.S                      | 127 ---
 lib/crypto/x86/nh-avx2.S                           | 116 ++-
 lib/crypto/x86/nh-sse2.S                           |  60 +-
 lib/crypto/x86/nh.h                                |  15 +-
 lib/crypto/x86/poly1305.h                          |  22 +-
 lib/crypto/x86/polyval-pclmul-avx.S                | 319 --------
 lib/crypto/x86/sha1.h                              |   4 +-
 lib/crypto/x86/sha256-avx-asm.S                    | 493 ------------
 lib/crypto/x86/sha256.h                            |  32 +-
 lib/crypto/x86/sha512-avx-asm.S                    | 421 ----------
 lib/crypto/x86/sha512-avx2-asm.S                   | 550 +++----------
 lib/crypto/x86/sha512-ssse3-asm.S                  | 155 ++--
 lib/crypto/x86/sha512.h                            |  32 +-
 lib/crypto/x86/sm3-avx-asm_64.S                    | 236 ++----
 lib/crypto/x86/sm3.h                               |   2 +-
 68 files changed, 4989 insertions(+), 6228 deletions(-)
 delete mode 100644 arch/sparc/crypto/aes_glue.c
 delete mode 100644 arch/x86/crypto/aesni-intel_glue.c
 rename {arch/x86/crypto => lib/crypto/x86}/aes-gcm-aesni-x86_64.S (75%)
 rename {arch/x86/crypto => lib/crypto/x86}/aes-gcm-vaes-avx2.S (69%)
 rename {arch/x86/crypto => lib/crypto/x86}/aes-gcm-vaes-avx512.S (74%)
 create mode 100644 lib/crypto/x86/chacha-avx512-x86_64.S
 delete mode 100644 lib/crypto/x86/chacha-avx512vl-x86_64.S
 create mode 100644 lib/crypto/x86/gf128hash-cpu.h
 create mode 100644 lib/crypto/x86/gf128hash-pclmul.S
 create mode 100644 lib/crypto/x86/gf128hash-vpclmul-avx2.S
 create mode 100644 lib/crypto/x86/gf128hash-vpclmul-avx512.S
 delete mode 100644 lib/crypto/x86/ghash-pclmul.S
 delete mode 100644 lib/crypto/x86/polyval-pclmul-avx.S
 delete mode 100644 lib/crypto/x86/sha256-avx-asm.S
 delete mode 100644 lib/crypto/x86/sha512-avx-asm.S
