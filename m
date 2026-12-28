Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447831;
	b=SjvffOkthYZkKarHbdH7zTAwA2raGYdvocnpf46FdJnoWvHDfaJh44lpyVphLYRhjvke
	 NUQjTa75DSx3398EiKYKJbwJx4AMbbajZRZX+PDbEj0zusQLKHWnWpYSPpjE6zANsP5LO
	 tZThzRr9QzcU00UZ4bLLOfLasW3pENf720+Al6+hw3bulws7BjYvFF7xFqCVerMUQGXMf
	 NQbFyw3Y93CqLBOQ0lb6KdenjESYfw7ML619NMZW9ksabuckyq/X0hzvQ9kP5eJhARruS
	 P4L33ueyaVHx3qip0nkaHvStfKw3bL7J7QXnC/kqCV77h6JZmWCXdbOITyGRpwVv+bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Sjj/k0tNfJUUXRIFlvY41S9JUzV7owYbBsr9NdsGtws=;
	b=33hMkwNZHAmnyqcDvWW4KrWkchuf5J0HkhzEjm/KZqn37C92PnbnJAM0+sV7fQkp30Yb
	 1XAmw3pxQMEzB4ZRTwtYhtI4+dKuwXLlhCGlqpY0WtpdA+dF0I2WZ+N/xOAjdkN/zRZrB
	 eLuFORTryAEdNGZyEKgBYjomOBcJ1l+7oiPEIwxp0K9WWfYGO54WKCFRU7iS9OHAexVwr
	 QvXPdlO7F6eiy9s/QsHbPUIksD7+6MKDrsc7QKKA12Vs9zwjs19JKJIPqm80VZG4fY7uH
	 gLHJFhC/ag+0bo5kElBzgC0yyhRTlQZwZWQE1irD6kWxx7wG4oxkrrkGxGmJeFmYwXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=boXBWNH4;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 249A7606A682
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 08:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 249A7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=boXBWNH4
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so2679193a12.3
        for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 00:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798447830; x=1799052630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sjj/k0tNfJUUXRIFlvY41S9JUzV7owYbBsr9NdsGtws=;
        b=boXBWNH4L85UByQEzbI4Oi+Qpix7KPFDBZm4UOnHrZ4roHitgdXUvVwHoYVyzhFGgz
         je26fblxi/iWNojGmcfh3sjCMgYWjY+bo+DdfV4N+unG95XyWSRnI3izKMjJa1EBTTmv
         GHERM2F6qeoRP7icyI1RmKnI1ebiJf1OqWgA8AVP17OyeoYT06OvjcBkzd5OidVkrBi1
         cMoeOrmxQ+JdTkQPjZGxTm7+MI9TiBdIpo7Uc40Hr/8mf61y6pFqk92MxKwP/k4dOFbV
         zwnuRAYS3fTqtK0gWUBWXWuYLKuemQZ2ax6zCq2AJFQrOMfF1npGcijbncx3IKBhE319
         RPlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447830; x=1799052630;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sjj/k0tNfJUUXRIFlvY41S9JUzV7owYbBsr9NdsGtws=;
        b=JquuUyewvnbkRH4U7w/vKqauOPt40GuWo3VZ6t5zQcaOWWQsahPvCrUUe0no5vkEQJ
         uol6w2wHcwNCHzyACQK1IeOhCTtJlBWcowyo6rY6+bWkuqWWqS41oiFyLar+4qiZ76fm
         3FHmPbykHEhdQet2Q4JAFUnszGgzXvgRwDFi2UBZ2mHw5OXYt1dttYFVxossGIgMITA9
         dgTCCGj4IJZ39PhPdymWmijLfJfpKK/7mEDWX673O1IyLfK2w4u4BID7R7Po18cnJkT3
         ev17t/f3TcjLlvG8w73Xiynfy1sSGeJvVguq420iHeoxUys+m0upbgACCr0F0X4IFS9G
         qlOg==
X-Gm-Message-State: AB4q+uEM6a/GBINScnQfR7sADJxz3thnV26K19rwKH+riTEQtZrrlu78
	pxETporKgVVL5qHZ30qT57/tacTStCz5EDzBcLGCLShdjXo2dM3qXmbKocpQ7Neb2RNSGXusGmA
	S/96g
X-Gm-Gg: AZFdTZfRqkGPlC/NiBhYSbfQ9q62b4eq8Fd5A7SNKMApOu/dMEKNoC3kGTACxfUHzXb
	/OHzWwu3KAOipqYvZhYawIH8rV2TspWL4IAou+xICDF++ASPhRvU1/qk8LuT1nsk+V5/3daVhHt
	Vs+DmG+w2ugD0HKkJgDhOa2D/f58THwfR8T615cFW3a/DSBFcnqiR14JQE41HrpD2+xaR7hvEKF
	ohhoPI8+En9evSDD6FTwCbGTEA81ulJYfzRJVd+dTlTMaTyHbihUt7o2gZOz7wIrvmUJr0ARK1L
	48uSIsTm2UUDMMAhbH9f++stcYMomKgbUGk6u/5qQESMCzhbys48KvLmoHnxmk3f3+/CzpPj6Pg
	QVOzT7KWXqc2i0hDCEPK5jCJ+IZGrSccMlNBTcagS79VdCEloMwsNRy2lag7J43777Lg7AEJM0M
	8D0SP00P3Lf7PziUlbVmvp9c+Qye1+kEx4+pobTSCvYAiE0t+ocC37mW+P0pmXFUxjLbGWFZDLX
	B17/xddmSIcd9mZ2VoGPCRV7CBYsDlt+mWll3y+nt9978SjZOC3ezfnFN0Fl8ejDkzuFdtQjcRW
	VUbedmB8pnK2L9q/AA/2JdgN5jHsYivyp3hZ56T757zUy/tPzwzyGHITXkuIKlj/STLlAyZEl6n
	NDzh047JFVNuTyhPACfHiCXYjIQ==
X-Received: by 2002:a05:6300:210b:b0:42d:9fd6:6e84 with SMTP id adf61e73a8af0-430dd41b95cmr17248708637.50.1798447830290;
        Mon, 28 Dec 2026 00:50:30 -0800 (PST)
Received: from FJ7FR2JRQ3.ramaxel.com ([63.216.146.178])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4533f8d57sm10190731a12.25.2026.12.28.00.50.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 00:50:29 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: linux-crypto@vger.kernel.org,
	ebiggers@kernel.org,
	Jason@zx2c4.com,
	ardb@kernel.org
Cc: linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	tytso@mit.edu,
	herbert@gondor.apana.org.au,
	yuanzhu@bytedance.com,
	cuiyunhui@bytedance.com,
	davem@davemloft.net
Subject: [RFC PATCH 0/5] riscv: Use Zbb and carry-less multiply in scalar crypto paths
Date: Mon, 28 Dec 2026 16:50:17 +0800
Message-ID: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Motivation
----------

RV64 CPUs can support the vector extension without providing the
vector crypto instructions for GHASH or SHA-256. RVA23, for example,
requires V but leaves those instructions optional. Without them,
the kernel falls back to generic code even on CPUs that can perform
carry-less multiplication or word rotates in scalar registers.

The RV64 defconfig also uses these generic paths. Both vector
implementations require a build that assumes fast unaligned vector
accesses. The default configuration probes their speed at boot and
omits both implementations.

Scalar instructions can also help where the vector code never runs.
For example, the vDSO and the kernel RNG each use a ChaCha20 helper
that bypasses the stream cipher implementation.

Implementation
--------------

Patch 1 uses roriw in the vDSO getrandom() loop and can be taken
independently. Patch 2 uses Zbb in chacha20_block(), which the
kernel RNG calls even when the ChaCha stream cipher is disabled.

Patch 3 uses clmul and clmulh for the field products shared by GHASH
and POLYVAL in AES-GCM and HCTR2. Patches 4 and 5 use Zbb in Keccak-f
and SHA-256 compression. The Zbb variants reuse the existing C sources
and share the SHA round constant tables with the generic code.

The series adds two internal Kconfig symbols and no new menu options.

  CONFIG_CRYPTO_LIB_RISCV_ZBB (patch 2)
    Build the RNG block variant and, when the corresponding libraries
    are enabled, the Keccak-f and SHA-256 variants. This requires RV64,
    RISCV_ISA_ZBB, TOOLCHAIN_HAS_ZBB and !KMSAN. The vDSO uses the
    existing arch and toolchain checks independently.

  CONFIG_CRYPTO_LIB_RISCV_VECTOR (patch 3)
    Share the existing RV64 build requirements for vector crypto
    across AES, ChaCha, GF128HASH, SHA-256, SHA-512 and SM3. These
    require TOOLCHAIN_HAS_VECTOR_CRYPTO and
    RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS. Scalar builds can omit
    the vector objects and the extra raw GHASH key.

For each enabled library on RV64, the second column gives the new
scalar build condition for the existing architecture backend.

  CRYPTO_LIB_GF128HASH_ARCH    RISCV_ISA_ZBC
  CRYPTO_LIB_SHA3_ARCH         CRYPTO_LIB_RISCV_ZBB
  CRYPTO_LIB_SHA256_ARCH       CRYPTO_LIB_RISCV_ZBB

At runtime GHASH and SHA-256 still prefer the vector path when the
caller can use it. The new scalar paths require Zkt plus Zbb for
rotates or Zkt plus either Zbc or Zbkc for field products. All paths
retain their generic fallbacks. Zkt covers individual instructions.
It excludes loads, stores and conditional branches and does not
guarantee constant time for a whole function.

Evaluation
----------

On an RV64 board with Zbb, Zbc and Zkt, userspace prototypes achieved
2.45x the baseline throughput for GHASH and 2.79x for POLYVAL at
4 KiB. AES-256-GCM and AES-256-HCTR2 reached 1.19x and 1.34x,
respectively. Measurements of getrandom() and the kernel Crypto API
on hardware are still pending.

Each run used one thread pinned to one of two cores. Ratios compare
median baseline time with median optimized time across 20 trials
in total, or 40 for the vDSO helper.

  Operation                     Bytes    Baseline    Variant    Ratio
  ChaCha20 vDSO helper              64    136.5 ns    86.8 ns   1.57x
  ChaCha20 C block                  64    165.2 ns   119.1 ns   1.39x

  Throughput in MiB/s
  GHASH                           4096      313.7      768.0    2.45x
  POLYVAL                         4096      338.2      942.9    2.79x
  AES-256-GCM encryption          4096       82.5       97.8    1.19x
  AES-256-HCTR2                   4096       67.2       89.8    1.34x
  SHA3-256                        4096      240.6      366.3    1.52x
  SHA-256                         4096      192.2      253.4    1.32x

The vDSO test called the extracted block helper directly with the
alternative sites set before execution. The C tests used GCC 14.2
and extracted code or prototypes. The ChaCha20 C test compared ISA
flags on the generic block code. Both SHA3-256 builds inlined the
Keccak round. Both field multiply tests kept rev8 and the same
reduction code. The GCM test used empty associated data. The HCTR2
prototype used contiguous buffers in place of scatterlists.

The scalar vDSO grew by 512 bytes and still fits in two 4 KiB pages.
GCC 14.2 built both RV64 kernels. Clang 19 built the affected code.
All eight QEMU configurations passed 84 KUnit tests and three vDSO
selftests each. Hardware timing remains unverified.

I would appreciate feedback on the Zkt requirement and on building
the scalar variants from shared C sources with separate ISA flags.

Zhanpeng Zhang (5):
  riscv: vdso: Use Zbb rotates in the getrandom() ChaCha20 loop
  lib/crypto: riscv/chacha: Use Zbb for single-block ChaCha20
  lib/crypto: riscv/gf128hash: Use clmul for GHASH and POLYVAL
  lib/crypto: riscv/sha3: Use Zbb for the Keccak-f permutation
  lib/crypto: riscv/sha256: Use Zbb when vector SHA-2 is unavailable

 arch/riscv/kernel/vdso/vgetrandom-chacha.S | 47 ++++++++++++----
 include/crypto/chacha.h                    |  5 ++
 include/crypto/gf128hash.h                 |  2 +-
 lib/crypto/Kconfig                         | 27 +++++----
 lib/crypto/Makefile                        | 19 ++++++-
 lib/crypto/chacha-block-generic.c          | 51 +++++++++++++----
 lib/crypto/gf128hash.c                     | 19 +++++--
 lib/crypto/riscv/gf128hash.h               | 65 +++++++++++++++++++++-
 lib/crypto/riscv/sha256.h                  | 20 ++++++-
 lib/crypto/riscv/sha3.h                    | 25 +++++++++
 lib/crypto/riscv/zbb.h                     | 22 ++++++++
 lib/crypto/sha256.c                        | 29 ++++++++--
 lib/crypto/sha3.c                          | 29 ++++++++--
 lib/crypto/tests/chacha_kunit.c            | 19 +++++++
 14 files changed, 319 insertions(+), 60 deletions(-)
 create mode 100644 lib/crypto/riscv/sha3.h
 create mode 100644 lib/crypto/riscv/zbb.h


base-commit: 902b6b938e50b59e47d86d701f9ad36f24d57a48
