Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130171;
	b=pVEeSGbFDzjyMFfAy86y/HnI63WLa7r6P9cbiOqzotrXvIRTNgsx1h2VCaPqSdj8pzXS
	 yzDdnE5iACa0BNy68v5Dg3sM2UNqgooyl7XuLm4ApIWILRtVzcG4/Alvh1b4kxOd92LbW
	 wVFuEQIP98cI90FwBswDhmfGro2bn4y/XIVD2Mt1N3jFqIWleyUl1+qmeywBFwTXRdmrC
	 /TevBc/katQkbhrD9joLJZuQ0DI3+E/70p7DGsK4ZAwj8pLHpsMj88eZHuR3NKFB2pBYf
	 9lvrN1E15y74QxHw32gkIExsMWu2mIFNgtX9tx67P38RC/pd3rfl1+K6x5lkX3rBOPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=L1ykYPO8kl44gojR4u1kibFrnwNVnelF5kdizK593L0=;
	b=OeWBinyMh7Hdys9kPga+6PDKjcVxgbrhexSUOA7GIHqZCw3SlDIwAjlw0RKIxlzVhSYd
	 hiAfIgjBFzsnoPe4M2rAP1Krvsux6I8l9JWuDOeXaWa7C7Mg8LFMKGoeTW6yKXVl0a4Jy
	 M1IoUiDBHhWEAQg97A01AVLFj7FyEpdIVM9LhXbbjq6PIohVYhQWxqhyIa5TL6YJbcWtp
	 8xFLFALs6qtGTylifre2lJnJPezZFUrUyxz32QmnjbhJwO+e0HESO798movREpF2LrFWW
	 aEMYwq4COzDseWC0LaqEaQfjiUZgvLrW15R/D5R+56PyldrIzLPpbxGcc3Qrf7NzIaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=clHFwPE9;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA34606A325
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 13:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA34606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=clHFwPE9
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b5c3288e6cso4632416b3a.3
        for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 05:02:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796130170; x=1796734970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L1ykYPO8kl44gojR4u1kibFrnwNVnelF5kdizK593L0=;
        b=clHFwPE98iuIaw+GlSH9Lwjn1k1HOBmHEAunjSFpSl0xhpFejRjgvLpGhp+fk3pmf4
         U2AwDeaYigs44jLjmVeteXpB4w5SZVVJNJyrfP/HcX63GcWKAvfo3wKWBbs8W3D0xFC0
         MXIIqw83nPhHK3eidQEERWsnYGj4FanPbBNugw8VNgedqcZwlnlX0UeihRDpIk7VnVSy
         hwxhJmVuLajHprlOQ+O5jUMTOPtqBUcgzv8Zer2SCkUjgTx2UHAwaCbaNqfEr1UJU/yU
         jen+BhVb/TjZLxwABmGJL9fRD9L4C87WLEftn/+yGTPijiuAN4L17XK6LC1M50eoQemv
         0kLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130170; x=1796734970;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L1ykYPO8kl44gojR4u1kibFrnwNVnelF5kdizK593L0=;
        b=1Hr5Eko4Y4eHm7+1JVKKivl0IImDboEir/aDe8CvaJCvo+azc6yvgq1bD8bqMXtG88
         qd0nDnYJgfIQ7iX+wpSSlToC3xKk08pFQnnHTk2o6aVYsOcCU7Ddjrf/qMRFQh73kdsf
         RgLHuwCVQuHa6xziWot6DWI7KKYnBlBW35k7Ihtx5krgkXdV8X7aq6TiV8TKn6J1y3Hx
         B7I97/JtNI9LhXXA1nG0H/WQeAmgtANL59W/DNjXl15e2JaOnijvwLR9MuCOE0R+GOoT
         kodCJ6yGMd8YcaTE3NW+a1/qxkTnTZYxG8V+rqhy8Yms9KpblPVsUyAjpLDcDqcR7VB2
         Ku7A==
X-Gm-Message-State: APuU4Z/sbrHsgFt42aietC0UmbLvuJsYCo/69j4+24WrF37Rfzb1/DYT
	KukGaKlY7FSmX8BC+V/EwcRafX3of/qCNZZ/H5Nt1s9O4tM5Z3CnOSr8L5MHlqLw
X-Gm-Gg: AZFdTZd3iL3RH8qDAH9LdpyjUk1ksih0Va6SIhmrZwnkPt2WPFcc++8dHgeguhaStET
	MUZaB5Pm9G4LpyaYT8sVxwfjz6FDrlGGmkX9pnmaoFr2KmXQkswPCqXBp+K2gbkHwyyLxqPLAtu
	qSz2YW4q8RyaivqyVJNFruFTXcr1uPFMbYbKhK8VBP+69hrZ5YFGsLOA5N50z0lCjOP/ZVtNUKQ
	Zi6E0lNzKUoKunU4zxL3QDXuhe63FYB+8YwdinB1MYgrVNbqYjGysoqlulaz7O733hJtAXCBtub
	+iVy+ywpmTLOTe7nTIMm5h6RF5peApVEhce3sH1BUxDTQqUmwDgG3JwlmqgSTtW51QHYPA3Glr9
	yJ20c/mFf7XJGY34FHFGBxcUlFM8aNRccLdkBltDCS+/5lPUZihOBRZBcMPBTiQJWTDWIcGOpP9
	z0nnvG+97xBUfq+YKLCuQygTbY0RY+xKGT03Z/C6t9LvCoK0kYb8Kn8Y6mh0009KdMRpa1UdTBl
	AnFc/Xgw6fKTRDhB1t2TGpNNOTg611qpuDaQGD2YU9Qc6aZkLMpk+DuwwbfT9QFJwb0awhJjubb
	G+j6b5GoeTIRkG861rqUOFGazOWObe80TdyFktXKfFWU+VsIsGo=
X-Received: by 2002:a05:6a00:4149:b0:8a0:1e49:71bb with SMTP id d2e1a72fcca58-8c87dce2226mr36980146b3a.57.1796130169542;
        Tue, 01 Dec 2026 05:02:49 -0800 (PST)
Received: from gentoo ([49.204.145.8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c8706844a0sm20013368b3a.1.2026.12.01.05.02.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:02:48 -0800 (PST)
From: Shreesh Adiga <16567adigashreesh@gmail.com>
To: Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Demian Shulhan <demyansh@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v4] lib/crc: arm64: Add NEON PMULL+EOR3 crc64_nvme implementation
Date: Tue,  1 Dec 2026 18:32:36 +0530
Message-ID: <20261201130244.1490096-1-16567adigashreesh@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Add a crc64_nvme implementation which benefits ARMv8.2 and
later processors with the SHA3 extension.

Usage of EOR3 from SHA3 extension improves performance by 20% compared
to the regular PMULL without EOR3 on Cortex-X925 measured in userspace
benchmark for 512 byte input size.

Move the existing PMULL implementation into a __always_inline function
and instantiate it twice with a boolean parameter which controls when
EOR3 is used. This is only enabled for AArch64 since the SHA3 extension
is not available in AArch32.

Use static_branch mechanism for dispatch in arm64 and enable the EOR3
variant when the CPU is determined to be not slower due to EOR3 and
PMULL sharing pipeline stage. Currently Neoverse N2 is placed on the
list to disable EOR3 based on Software Optimization Guide mentioning the
pipeline V0 being used by both PMULL and EOR3 and V used by EOR.

Tested on KUnit for correctness on both AArch32 and AArch64.

Signed-off-by: Shreesh Adiga <16567adigashreesh@gmail.com>
---
Changes in v4:
 Fixed build failure with 2.40 and earlier binutils by specifying the
 ARM64_ASM_PREAMBLE and .arch_extension crypto for the EOR3 asm block.

Changes in v3:
 Avoid running EOR3 routine on Neoverse N2.
 Reuses code from PMULL implementation which was extended to support
 various optimizations like 4x unrolling and partial_block handling.
 Use inline assembly for EOR3 rather than veor3q_u64() intrinsic for GCC
 8.1 support.

Changes in v2:
 Added 2x reduction based on fold_consts_v2, use static key for PMULL
 and EOR3 instead of regular branch. 

Link to v1: https://lore.kernel.org/linux-crypto/20261114115749.1061233-1-16567adigashreesh@gmail.com/

Note:
 This patch depends on mainline 
 ff049836f05f5e46f702858a7cb949998e85a310 
 lib/crc: Don't include <linux/types.h> in NEON intrinsics code
 It also builds on top of crc-next submitted patch
 lib/crc: Add 4-way folding in NEON crc64_nvme implementation
 lib/crc/arm64/crc64-neon.h | 22 +++++++++++++
 lib/crc/arm64/crc64.h      | 28 ++++++++++++++--
 lib/crc/crc64-neon.c       | 66 ++++++++++++++++++++++++++++----------
 3 files changed, 96 insertions(+), 20 deletions(-)

diff --git a/lib/crc/arm64/crc64-neon.h b/lib/crc/arm64/crc64-neon.h
index d872f4d4e2e7..eeb96d47b488 100644
--- a/lib/crc/arm64/crc64-neon.h
+++ b/lib/crc/arm64/crc64-neon.h
@@ -32,3 +32,25 @@ static inline uint64x2_t pmull64_hi_lo(uint64x2_t a, uint64x2_t b)
 {
 	return pmull64(vextq_u64(a, a, 1), b);
 }
+
+/*
+ * Use inline asm instead of veor3q_u64() intrinsic: GCC 8.1 doesn't provide
+ * that, and the target("+sha3") attribute it needs prevents some GCC versions
+ * from inlining the PMULL helpers. This follows lib/raid/xor/arm64/xor-eor3.c.
+ *
+ * Use ARM64_ASM_PREAMBLE since binutils 2.40 and earlier accept EOR3 only
+ * with an Armv8.2-A or later base architecture.
+ * .arch directive resets the enabled extensions for the rest of the file
+ * with GNU as, so re-enable crypto for the PMULL instructions that follow.
+ */
+static inline uint64x2_t eor3(uint64x2_t p, uint64x2_t q, uint64x2_t r)
+{
+	uint64x2_t res;
+
+	asm(ARM64_ASM_PREAMBLE
+	    ".arch_extension crypto\n"
+	    ".arch_extension sha3\n"
+	    "eor3 %0.16b, %1.16b, %2.16b, %3.16b"
+	    : "=w"(res) : "w"(p), "w"(q), "w"(r));
+	return res;
+}
diff --git a/lib/crc/arm64/crc64.h b/lib/crc/arm64/crc64.h
index 06dd08a21dd6..0cf79b9da578 100644
--- a/lib/crc/arm64/crc64.h
+++ b/lib/crc/arm64/crc64.h
@@ -4,13 +4,16 @@
  */
 
 #include <linux/cpufeature.h>
+#include <asm/cputype.h>
 #include <asm/simd.h>
 #include <linux/minmax.h>
 #include <linux/sizes.h>
 
 u64 crc64_nvme_neon(u64 crc, const u8 *p, size_t len);
+u64 crc64_nvme_neon_pmull_eor3(u64 crc, const u8 *p, size_t len);
 
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_pmull);
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_eor3);
 
 #define crc64_be_arch crc64_be_generic
 
@@ -18,8 +21,12 @@ static inline u64 crc64_nvme_arch(u64 crc, const u8 *p, size_t len)
 {
 	if (static_branch_likely(&have_pmull) && len >= 128 &&
 	    likely(may_use_simd())) {
-		scoped_ksimd()
-			crc = crc64_nvme_neon(crc, p, len);
+		scoped_ksimd() {
+			if (static_branch_likely(&have_eor3))
+				crc = crc64_nvme_neon_pmull_eor3(crc, p, len);
+			else
+				crc = crc64_nvme_neon(crc, p, len);
+		}
 
 		return crc;
 	}
@@ -29,6 +36,21 @@ static inline u64 crc64_nvme_arch(u64 crc, const u8 *p, size_t len)
 #define crc64_mod_init_arch crc64_mod_init_arch
 static void crc64_mod_init_arch(void)
 {
-	if (cpu_have_named_feature(PMULL))
+	/*
+	 * On Neoverse N2, EOR3 can only issue on V0 pipeline, which PMULL
+	 * also uses, so the EOR3 variant has lower throughput than plain EOR
+	 * as per documentation in Arm Neoverse N2 Software Optimization Guide.
+	 */
+	static const struct midr_range eor3_slow_cpus[] = {
+		MIDR_ALL_VERSIONS(MIDR_NEOVERSE_N2),
+		{}
+	};
+
+	if (cpu_have_named_feature(PMULL)) {
 		static_branch_enable(&have_pmull);
+
+		if (cpu_have_named_feature(SHA3) &&
+		    !is_midr_in_range_list(eor3_slow_cpus))
+			static_branch_enable(&have_eor3);
+	}
 }
diff --git a/lib/crc/crc64-neon.c b/lib/crc/crc64-neon.c
index 18eb17d5462b..faa681bebfec 100644
--- a/lib/crc/crc64-neon.c
+++ b/lib/crc/crc64-neon.c
@@ -3,12 +3,16 @@
  * Accelerated CRC64 (NVMe) using ARM NEON C intrinsics
  */
 
+#include <stdbool.h>
 #include <stddef.h>
 #include <asm/neon-intrinsics.h>
 
 #include "crc64-neon.h"
 
 u64 crc64_nvme_neon(u64 crc, const u8 *p, size_t len);
+#ifdef CONFIG_ARM64
+u64 crc64_nvme_neon_pmull_eor3(u64 crc, const u8 *p, size_t len);
+#endif
 
 /* x^575 mod G, x^511 mod G */
 static const uint64_t fold_consts_4x_val[2] = { 0x0c32cdb31e18a84aULL,
@@ -23,14 +27,27 @@ static const uint64_t fold_consts_val[2] = { 0xeadc41fd2ba3d420ULL,
 static const uint64_t bconsts_val[2] = { 0x27ecfa329aef9f77ULL,
 					 0x34d926535897936aULL };
 
+static __always_inline uint64x2_t xor3(uint64x2_t t1,
+				       uint64x2_t t2,
+				       uint64x2_t t3,
+				       __maybe_unused bool use_eor3)
+{
+#ifdef CONFIG_ARM64
+	if (use_eor3)
+		return eor3(t1, t2, t3);
+#endif
+	return t1 ^ t2 ^ t3;
+}
+
 static __always_inline uint64x2_t fold_single_round(uint64x2_t fold,
 						    uint64x2_t temp,
-						    uint64x2_t consts)
+						    uint64x2_t consts,
+						    bool use_eor3)
 {
 	uint64x2_t temp1 = pmull64(consts, fold);
 	uint64x2_t temp2 = pmull64_high(consts, fold);
 
-	return temp ^ temp1 ^ temp2;
+	return xor3(temp, temp1, temp2, use_eor3);
 }
 
 /*
@@ -45,7 +62,8 @@ static __always_inline uint64x2_t fold_single_round(uint64x2_t fold,
 static __always_inline uint64x2_t fold_partial_block(uint64x2_t fold,
 						     uint64x2_t consts,
 						     const u8 *p,
-						     size_t len)
+						     size_t len,
+						     bool use_eor3)
 {
 	static const u8 crc_neon_shift_tab[32] = {
 		0xff, 0xfe, 0xfd, 0xfc, 0xfb, 0xfa, 0xf9, 0xf8,
@@ -68,10 +86,11 @@ static __always_inline uint64x2_t fold_partial_block(uint64x2_t fold,
 
 	return fold_single_round(vreinterpretq_u64_u8(a),
 				 vreinterpretq_u64_u8(b),
-				 consts);
+				 consts, use_eor3);
 }
 
-u64 crc64_nvme_neon(u64 crc, const u8 *p, size_t len)
+static __always_inline u64 crc64_nvme_neon_body(u64 crc, const u8 *p,
+						size_t len, bool use_eor3)
 {
 	/* Assumes len >= 128. */
 	uint64x2_t fold_consts = vld1q_u64(fold_consts_val);
@@ -94,39 +113,39 @@ u64 crc64_nvme_neon(u64 crc, const u8 *p, size_t len)
 		uint64x2_t t2 = vreinterpretq_u64_u8(vld1q_u8(p + 32));
 		uint64x2_t t3 = vreinterpretq_u64_u8(vld1q_u8(p + 48));
 
-		v0 = fold_single_round(v0, t0, fold_consts_4x);
-		v1 = fold_single_round(v1, t1, fold_consts_4x);
-		v2 = fold_single_round(v2, t2, fold_consts_4x);
-		v3 = fold_single_round(v3, t3, fold_consts_4x);
+		v0 = fold_single_round(v0, t0, fold_consts_4x, use_eor3);
+		v1 = fold_single_round(v1, t1, fold_consts_4x, use_eor3);
+		v2 = fold_single_round(v2, t2, fold_consts_4x, use_eor3);
+		v3 = fold_single_round(v3, t3, fold_consts_4x, use_eor3);
 		p += 64;
 		len -= 64;
 	} while (len >= 64);
 
-	v0 = fold_single_round(v0, v2, fold_consts_2x);
-	v1 = fold_single_round(v1, v3, fold_consts_2x);
+	v0 = fold_single_round(v0, v2, fold_consts_2x, use_eor3);
+	v1 = fold_single_round(v1, v3, fold_consts_2x, use_eor3);
 
 	if (len >= 32) {
 		uint64x2_t t0 = vreinterpretq_u64_u8(vld1q_u8(p +  0));
 		uint64x2_t t1 = vreinterpretq_u64_u8(vld1q_u8(p + 16));
 
-		v0 = fold_single_round(v0, t0, fold_consts_2x);
-		v1 = fold_single_round(v1, t1, fold_consts_2x);
+		v0 = fold_single_round(v0, t0, fold_consts_2x, use_eor3);
+		v1 = fold_single_round(v1, t1, fold_consts_2x, use_eor3);
 		p += 32;
 		len -= 32;
 	}
 
-	v0 = fold_single_round(v0, v1, fold_consts);
+	v0 = fold_single_round(v0, v1, fold_consts, use_eor3);
 
 	if (len >= 16) {
 		uint64x2_t t0 = vreinterpretq_u64_u8(vld1q_u8(p));
 
-		v0 = fold_single_round(v0, t0, fold_consts);
+		v0 = fold_single_round(v0, t0, fold_consts, use_eor3);
 		p += 16;
 		len -= 16;
 	}
 
 	if (len)
-		v0 = fold_partial_block(v0, fold_consts, p, len);
+		v0 = fold_partial_block(v0, fold_consts, p, len, use_eor3);
 
 	/* Multiply the 128-bit value by x^64 and reduce it back to 128 bits. */
 	v0 = vextq_u64(v0, zero, 1) ^ pmull64_hi_lo(fold_consts, v0);
@@ -135,7 +154,20 @@ u64 crc64_nvme_neon(u64 crc, const u8 *p, size_t len)
 	uint64x2_t bconsts = vld1q_u64(bconsts_val);
 	uint64x2_t final = pmull64(bconsts, v0);
 
-	v0 ^= vextq_u64(zero, final, 1) ^ pmull64_hi_lo(bconsts, final);
+	v0 = xor3(v0, vextq_u64(zero, final, 1),
+		  pmull64_hi_lo(bconsts, final), use_eor3);
 
 	return vgetq_lane_u64(v0, 1);
 }
+
+u64 crc64_nvme_neon(u64 crc, const u8 *p, size_t len)
+{
+	return crc64_nvme_neon_body(crc, p, len, false);
+}
+
+#ifdef CONFIG_ARM64
+u64 crc64_nvme_neon_pmull_eor3(u64 crc, const u8 *p, size_t len)
+{
+	return crc64_nvme_neon_body(crc, p, len, true);
+}
+#endif
-- 
2.56.1

