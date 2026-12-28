Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447848;
	b=dD018Jcy553Ij919W1Dt85XnzAtR4Hh5PaBSQkhwC2SAEGj0+wmBZZnovOwBHXieaTEC
	 Z5BaqE+rgVwtJnXxnmuiEMMc3kEsy+Fy0u6EG0x5SSe26htSQMEBP0kwQykztVK2Skzhz
	 KOi/6zXtQnTdqpqg2zUaCgkZ2FR6lAaXL+CUVakKeuUG57IA/hZaKq+toDG0vCr+B0BZO
	 5JY6xRMpZIDOM0qxo7lPGyn6gTcWcTMQl5ni/t2u8y+Oqg0BDqTEsqrMWPenxvgAamL2u
	 DbVTV6S0sSLheHzSGgL7qw+NrkY0oZuVY/Mkd5AHQepBd3E0sLnfLXsnuKoOD2ov6tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gXJsIdAXGr2jsjhnDF8F7BaRdJ56/1NFP7o4hu0OvxE=;
	b=wPN6oWKmVi5o8hYdFZXrSmdkMkhExv/oKTPQIG2c7BPbnpKii7taV8sqwlwHyLztscRa
	 FlbbZWcDP8XEUT9abZarw1tHrtCSBYrUi74GMZA0DSqwUbCdf9kGhYQgEQqIvPSB8Aw2N
	 M0XXAU83JACy1tgJUXQCBNYwpPlfsl9b8GEgzvt/H7/CSN4oMuXUle6b6YCDtdVmY6cag
	 nfliSovAIQGM3JEsgPHtGC4IvEhHRhFeU3DnBzVfQCUjLaQVO3leQkaRnBnqlvdxAx50y
	 fFFtyKWjMCxkwcDWIxSbivZakzGdOsnU2saf35624ibW4IlIl5EY3y9qUtEBkeJ6umg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=BjK14zHS;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B57606A682
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 08:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B57606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=BjK14zHS
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso1503204a12.3
        for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 00:50:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798447848; x=1799052648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gXJsIdAXGr2jsjhnDF8F7BaRdJ56/1NFP7o4hu0OvxE=;
        b=BjK14zHSG7rhutGEudYFZhdr0gyzXEIEWOZ16LgJUSjo6UlCjC6VLV4ZM9RDDM5dcA
         GvrmQaifEaogTJWlPdE7Gis+jydoC56KEsE9lAd5DvHDgNjalwf9Tb/LnSRKTtTUjTPR
         UzmCL5p2aGWa6ov8ydpirDRicare2ckj8DNww8Yf1XYlvLHP+CSULzuMjpKlVako/YDy
         Q7PslU6GjiFijswU5GF2jIRH+gaz9ysJiHPJiipTaFwX4RzvvvoHDgp4k8hfR0G5RV7Q
         UMnZB4PrRr6pjp6yHDUAQ9SDMrQY6BiRLFidUYY7iONqdLnXWBskeyxVpDaSwJkaqySw
         VLLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447848; x=1799052648;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gXJsIdAXGr2jsjhnDF8F7BaRdJ56/1NFP7o4hu0OvxE=;
        b=EHL0eWL+5AHZKra4rd76sebNe4EqL0iiwBrbju/Cpyf4AR3SCGBQaH8bhwZnEWMPHL
         gcgEUVlnWVkhOBN18kpWqzFU/iRY4pS2/YoOdsknIQzH0lji1Z6s0GsoAQMiifuxjN9z
         XyKjFomHTTyyeesOVAKberV2ivhpzzFqzXt+IRjYqQqdU5cpQVKHgL/8EPNRjRR2QBId
         zQqSCXGieHIlW7NcBk3J/9tgZh2sOl1ynamw262aRnHU6kSlkVGAKRwrlXJMlR16C2KZ
         8uwbzj1NuWDYfV3JJjawsooY1vzTRDY0Gnbp6C+eLLFif2le5BDog1sw36YpgicILYM+
         UttQ==
X-Gm-Message-State: AB4q+uEXFLROEN6/+ZQbywkAwBMwEwHJbwsYoXrFzjqaG57kVgebBXOC
	GpQX/kN9Jv45S4aWebXfd2lDsZIaM1H8YT4QHRFvHvZNSk4TyIB7mnnM0fvDSHvvV5xJ8S0Xyyg
	oSOV8
X-Gm-Gg: AZFdTZe0KKcS3ajDxfNy09LVJihLL9tUse2UQX74JvPjEIVdLexjNmGfimXlG5D181K
	KOz+PL734/M6QqbJJ0AIi1hm9pAnfAQOGl7M/Xhye3r+E7OnLigagEkdi/YiT6WPl+xD/xXT7Gg
	xOlto27+N7hD0G/1kqtDljc5qW23ED3Q60Qiuy4bKdjuM/eeXfKJy2Ufdcz8oudpV3Cl/VDU2mE
	F7Cn8pdzBibYfKsWCsnVo3N54m62EKLeW/oavFHm+yK/RztwBrdoaDNEktFM8vo/7dz5rU3prwZ
	6ng24ya2QaoFgg9gpgvynn/+UqyD2B5ewKESCBl/cCe+Ebbpcx0rlqksLcpVqbEHjTwSCDWxW+X
	J/jImZpcWLom42+PZd0pAdM4X9jQo++AQu1fp0ljgQZn84/ttRHt83qR/qDC0mHUKdqXM/EuME+
	aaNFIJuKEuUQbaHjKBhEyl5/ewIphDTm+fsUv4z+yPjHKm9ShJOdbK9oc7w2HEtabzUIAH+4Z/G
	4ChRm2bhJh8Euc9uRUiDzoAmYSIVTZ8Ex3qi7U1cpxpFB1AlLYRlbeLSl0p9WKI3q1G0ZNyxzqz
	d9cbWzzZzmNkOp9MDuqLyfgduT/k0DQzNaDj/wrwJdxA5fZWRHjwxpmES8QfRfzra45tUADLX45
	csy3hPNntDjqWaoAndp1v5YZY
X-Received: by 2002:a05:6a21:328b:b0:424:9fc7:c5d6 with SMTP id adf61e73a8af0-430dd51e5e8mr17966288637.28.1798447847747;
        Mon, 28 Dec 2026 00:50:47 -0800 (PST)
Received: from FJ7FR2JRQ3.ramaxel.com ([63.216.146.178])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4533f8d57sm10190731a12.25.2026.12.28.00.50.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 00:50:47 -0800 (PST)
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
Subject: [RFC PATCH 3/5] lib/crypto: riscv/gf128hash: Use clmul for GHASH and POLYVAL
Date: Mon, 28 Dec 2026 16:50:20 +0800
Message-ID: <20261228085016.2822-10-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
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

RV64 CPUs can provide carry-less multiplication without vector
crypto.  Use clmul and clmulh for the 64-bit products in GHASH and
POLYVAL, keeping the existing field reduction shared.  This covers
the hashes used by AES-GCM and HCTR2.

CRYPTO_LIB_GF128HASH_ARCH used to imply that the Zvkg implementation
could be built on RISC-V.  Factor its vector crypto toolchain and
fast unaligned vector access requirements into the hidden symbol
CRYPTO_LIB_RISCV_VECTOR.  Use it to guard the assembly, the vector
dispatch and the extra raw GHASH key.  With RISCV_ISA_ZBC enabled,
RV64 builds can now include the scalar backend independently.

Reuse the same condition for AES, ChaCha, SHA-512 and SM3.  This
keeps their existing build requirements in one place without
changing which implementations they build.

Prefer Zvkg for GHASH when usable.  Select the scalar product on
CPUs with Zkt and either Zbc or Zbkc, both of which provide the two
instructions.  Keep the feature checks outside the block loops.

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 include/crypto/gf128hash.h   |  2 +-
 lib/crypto/Kconfig           | 19 +++++------
 lib/crypto/Makefile          |  2 +-
 lib/crypto/gf128hash.c       | 19 +++++++----
 lib/crypto/riscv/gf128hash.h | 65 ++++++++++++++++++++++++++++++++++--
 5 files changed, 86 insertions(+), 21 deletions(-)

diff --git a/include/crypto/gf128hash.h b/include/crypto/gf128hash.h
index 5c38fc38fd9c..ae148e0c767b 100644
--- a/include/crypto/gf128hash.h
+++ b/include/crypto/gf128hash.h
@@ -85,7 +85,7 @@ struct ghash_key {
 	/** @htable: GHASH key format used by the POWER8 assembly code */
 	u64 htable[4][2];
 #elif defined(CONFIG_CRYPTO_LIB_GF128HASH_ARCH) && \
-	(defined(CONFIG_RISCV) || defined(CONFIG_S390))
+	(defined(CONFIG_CRYPTO_LIB_RISCV_VECTOR) || defined(CONFIG_S390))
 	/** @h_raw: The hash key H, in GHASH format */
 	u8 h_raw[GHASH_BLOCK_SIZE];
 #endif
diff --git a/lib/crypto/Kconfig b/lib/crypto/Kconfig
index 99bddf3b2806..7822eab3d38c 100644
--- a/lib/crypto/Kconfig
+++ b/lib/crypto/Kconfig
@@ -10,6 +10,10 @@ config CRYPTO_LIB_UTILS
 config CRYPTO_LIB_RISCV_ZBB
 	def_bool RISCV && 64BIT && RISCV_ISA_ZBB && TOOLCHAIN_HAS_ZBB && !KMSAN
 
+config CRYPTO_LIB_RISCV_VECTOR
+	def_bool RISCV && 64BIT && TOOLCHAIN_HAS_VECTOR_CRYPTO && \
+		 RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS
+
 config CRYPTO_LIB_AES
 	tristate
 	# Select dependencies of modes that are part of libaes.
@@ -22,8 +26,7 @@ config CRYPTO_LIB_AES_ARCH
 	default y if ARM
 	default y if ARM64
 	default y if PPC && (SPE || (PPC64 && VSX))
-	default y if RISCV && 64BIT && TOOLCHAIN_HAS_VECTOR_CRYPTO && \
-		     RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS
+	default y if CRYPTO_LIB_RISCV_VECTOR
 	default y if S390
 	default y if SPARC64
 	default y if X86
@@ -119,8 +122,7 @@ config CRYPTO_LIB_CHACHA_ARCH
 	default y if ARM64
 	default y if MIPS && CPU_MIPS32_R2
 	default y if PPC64 && CPU_LITTLE_ENDIAN && VSX
-	default y if RISCV && 64BIT && TOOLCHAIN_HAS_VECTOR_CRYPTO && \
-		     RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS
+	default y if CRYPTO_LIB_RISCV_VECTOR
 	default y if S390
 	default y if X86_64
 
@@ -158,8 +160,7 @@ config CRYPTO_LIB_GF128HASH_ARCH
 	default y if ARM && KERNEL_MODE_NEON
 	default y if ARM64
 	default y if PPC64 && VSX
-	default y if RISCV && 64BIT && TOOLCHAIN_HAS_VECTOR_CRYPTO && \
-		     RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS
+	default y if CRYPTO_LIB_RISCV_VECTOR || (64BIT && RISCV_ISA_ZBC)
 	default y if S390
 	default y if X86_64
 
@@ -276,8 +277,7 @@ config CRYPTO_LIB_SHA512_ARCH
 	default y if ARM && !CPU_V7M
 	default y if ARM64
 	default y if MIPS && CPU_CAVIUM_OCTEON && CPU_BIG_ENDIAN
-	default y if RISCV && 64BIT && TOOLCHAIN_HAS_VECTOR_CRYPTO && \
-		     RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS
+	default y if CRYPTO_LIB_RISCV_VECTOR
 	default y if S390
 	default y if SPARC64
 	default y if X86_64
@@ -305,6 +305,5 @@ config CRYPTO_LIB_SM3_ARCH
 	bool
 	depends on CRYPTO_LIB_SM3 && !UML
 	default y if ARM64
-	default y if RISCV && 64BIT && TOOLCHAIN_HAS_VECTOR_CRYPTO && \
-		     RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS
+	default y if CRYPTO_LIB_RISCV_VECTOR
 	default y if X86_64
diff --git a/lib/crypto/Makefile b/lib/crypto/Makefile
index 1ef622fa85ee..bd6cb3da7240 100644
--- a/lib/crypto/Makefile
+++ b/lib/crypto/Makefile
@@ -41,7 +41,7 @@ targets += powerpc/ghashp8-ppc.S
 OBJECT_FILES_NON_STANDARD_powerpc/ghashp8-ppc.o := y
 endif
 
-libgf128hash-$(CONFIG_RISCV) += riscv/ghash-riscv64-zvkg.o
+libgf128hash-$(CONFIG_CRYPTO_LIB_RISCV_VECTOR) += riscv/ghash-riscv64-zvkg.o
 libgf128hash-$(CONFIG_X86_64) += x86/gf128hash-pclmul.o \
 				 x86/gf128hash-vpclmul-avx2.o \
 				 x86/gf128hash-vpclmul-avx512.o
diff --git a/lib/crypto/gf128hash.c b/lib/crypto/gf128hash.c
index 5b8ae98cafed..9668eda6c0e9 100644
--- a/lib/crypto/gf128hash.c
+++ b/lib/crypto/gf128hash.c
@@ -170,8 +170,9 @@ static void clmul64(u64 a, u64 b, u64 *out_lo, u64 *out_hi)
 #endif /* !CONFIG_ARCH_SUPPORTS_INT128 */
 
 /* Compute @a = @a * @b * x^-128 in the POLYVAL field. */
-static void __maybe_unused
-polyval_mul_generic(struct polyval_elem *a, const struct polyval_elem *b)
+static __always_inline void
+polyval_mul_core(struct polyval_elem *a, const struct polyval_elem *b,
+		 void (*mul)(u64, u64, u64 *, u64 *))
 {
 	u64 c0, c1, c2, c3, mi0, mi1;
 
@@ -179,10 +180,10 @@ polyval_mul_generic(struct polyval_elem *a, const struct polyval_elem *b)
 	 * Carryless-multiply @a by @b using Karatsuba multiplication.  Store
 	 * the 256-bit product in @c0 (low) through @c3 (high).
 	 */
-	clmul64(le64_to_cpu(a->lo), le64_to_cpu(b->lo), &c0, &c1);
-	clmul64(le64_to_cpu(a->hi), le64_to_cpu(b->hi), &c2, &c3);
-	clmul64(le64_to_cpu(a->lo ^ a->hi), le64_to_cpu(b->lo ^ b->hi),
-		&mi0, &mi1);
+	mul(le64_to_cpu(a->lo), le64_to_cpu(b->lo), &c0, &c1);
+	mul(le64_to_cpu(a->hi), le64_to_cpu(b->hi), &c2, &c3);
+	mul(le64_to_cpu(a->lo ^ a->hi), le64_to_cpu(b->lo ^ b->hi),
+	    &mi0, &mi1);
 	mi0 ^= c0 ^ c2;
 	mi1 ^= c1 ^ c3;
 	c1 ^= mi0;
@@ -220,6 +221,12 @@ polyval_mul_generic(struct polyval_elem *a, const struct polyval_elem *b)
 	a->hi = cpu_to_le64(c3);
 }
 
+static void __maybe_unused
+polyval_mul_generic(struct polyval_elem *a, const struct polyval_elem *b)
+{
+	polyval_mul_core(a, b, clmul64);
+}
+
 static void __maybe_unused ghash_blocks_generic(struct polyval_elem *acc,
 						const struct polyval_elem *key,
 						const u8 *data, size_t nblocks)
diff --git a/lib/crypto/riscv/gf128hash.h b/lib/crypto/riscv/gf128hash.h
index 4301a0384f60..6a03171df22b 100644
--- a/lib/crypto/riscv/gf128hash.h
+++ b/lib/crypto/riscv/gf128hash.h
@@ -1,12 +1,48 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 /*
- * GHASH, RISC-V optimized
+ * GHASH and POLYVAL, RISC-V optimized
  *
  * Copyright (C) 2023 VRULL GmbH
  * Copyright (C) 2023 SiFive, Inc.
  * Copyright 2026 Google LLC
  */
 
+#include <asm/cpufeature.h>
+
+#ifdef CONFIG_RISCV_ISA_ZBC
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_clmul);
+
+static __always_inline void riscv_clmul64(u64 a, u64 b, u64 *lo, u64 *hi)
+{
+	/* The first result must not clobber either input to clmulh. */
+	asm (".option push\n\t"
+	     ".option arch, +zbc\n\t"
+	     "clmul %0, %2, %3\n\t"
+	     "clmulh %1, %2, %3\n\t"
+	     ".option pop"
+	     : "=&r" (*lo), "=r" (*hi) : "r" (a), "r" (b));
+}
+
+#define polyval_blocks_arch polyval_blocks_arch
+static void polyval_blocks_arch(struct polyval_elem *acc,
+				const struct polyval_key *key,
+				const u8 *data, size_t nblocks)
+{
+	if (!static_branch_likely(&have_clmul)) {
+		polyval_blocks_generic(acc, &key->h, data, nblocks);
+		return;
+	}
+
+	do {
+		acc->lo ^= get_unaligned((__le64 *)data);
+		acc->hi ^= get_unaligned((__le64 *)(data + 8));
+		polyval_mul_core(acc, &key->h, riscv_clmul64);
+		data += POLYVAL_BLOCK_SIZE;
+	} while (--nblocks);
+}
+#endif
+
+#ifdef CONFIG_CRYPTO_LIB_RISCV_VECTOR
 #include <asm/simd.h>
 #include <asm/vector.h>
 
@@ -26,12 +62,14 @@ static void ghash_preparekey_arch(struct ghash_key *key,
 	/* Save key in GHASH format for zvkg */
 	memcpy(key->h_raw, raw_key, GHASH_BLOCK_SIZE);
 }
+#endif
 
 #define ghash_blocks_arch ghash_blocks_arch
 static void ghash_blocks_arch(struct polyval_elem *acc,
 			      const struct ghash_key *key,
 			      const u8 *data, size_t nblocks)
 {
+#ifdef CONFIG_CRYPTO_LIB_RISCV_VECTOR
 	if (static_branch_likely(&have_zvkg) && likely(may_use_simd())) {
 		u8 ghash_acc[GHASH_BLOCK_SIZE];
 
@@ -43,15 +81,36 @@ static void ghash_blocks_arch(struct polyval_elem *acc,
 
 		ghash_acc_to_polyval(ghash_acc, acc);
 		memzero_explicit(ghash_acc, sizeof(ghash_acc));
-	} else {
-		ghash_blocks_generic(acc, &key->h, data, nblocks);
+		return;
+	}
+#endif
+#ifdef CONFIG_RISCV_ISA_ZBC
+	if (static_branch_likely(&have_clmul)) {
+		do {
+			acc->lo ^= cpu_to_le64(get_unaligned_be64(data + 8));
+			acc->hi ^= cpu_to_le64(get_unaligned_be64(data));
+			polyval_mul_core(acc, &key->h, riscv_clmul64);
+			data += GHASH_BLOCK_SIZE;
+		} while (--nblocks);
+		return;
 	}
+#endif
+	ghash_blocks_generic(acc, &key->h, data, nblocks);
 }
 
 #define gf128hash_mod_init_arch gf128hash_mod_init_arch
 static void gf128hash_mod_init_arch(void)
 {
+#ifdef CONFIG_RISCV_ISA_ZBC
+	/* Zbkc provides both halves of the product too. */
+	if ((riscv_isa_extension_available(NULL, ZBC) ||
+	     riscv_isa_extension_available(NULL, ZBKC)) &&
+	    riscv_isa_extension_available(NULL, ZKT))
+		static_branch_enable(&have_clmul);
+#endif
+#ifdef CONFIG_CRYPTO_LIB_RISCV_VECTOR
 	if (riscv_isa_extension_available(NULL, ZVKG) &&
 	    riscv_vector_vlen() >= 128)
 		static_branch_enable(&have_zvkg);
+#endif
 }
