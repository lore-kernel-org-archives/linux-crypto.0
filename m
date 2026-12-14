Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267025;
	b=S3TkYJTgbluGP6G4wX9HG22KUbShGl53cUThPVv/tOfzj5piDGH0RVeFb4tQdhfyvhhK
	 qVlb0XPtfFhv/r9HxyN82Jf2CKJoLWrsg7Pp8XqZ+30CK+rHm/24KfCwQxu8YXUkFo8Iw
	 aIQpbaviCk21r+QZFAwjBT7VF4BH7956/moyT4SaWzOLBftMwGrmsQYvhv7D1v07zg1Ya
	 iLEnd+L0i0kW6VLFOLKDZigAUs5uxbhpVXUVm7IUJHq6RcgzuY81r14tF2qoczlpDOqlN
	 pynYNiZJ2EdElYvgKGk3Uoary9ZJQFPvM1p7ecDIB5HTRKT+KzB2SORZtGe9A35QREw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1k+zdTCjVDMBhEXfuSYyEsmmMtk0Qw3covydM9jUwgw=;
	b=wg4F+TWyPIwgiFt2gXpsT6/Dg3G1dELdhFw+Xp4G2BTnzBp0rhnh3dBTdmOYHdUtQUHE
	 66REfM15hG52KSn1KaqZZffWe0TY4ugv+aXgD/psIZKAdrP5xOESgX5A0QjOwZ/gLuPi+
	 QS0jYViFBZRtcZQZwBkO4d9YW6HNeVccULAT1UXv9jOMo5WmA95kNFq1F1H1Nthuu9yEQ
	 16ba+XzDnkPqIBWO4ew31onLiUiSKOS9C/oJjAjPxM5EMYi0wYK4zrVhXvnYMvt9U963Y
	 Ll4UJZnLCaewFFMSyK99mJTs5Yubfuo9QFf2a8ts1n+IkT5eRmgd6TMFNbAnTwnd2yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+e7tT0y;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7BB606A68C
	for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 16:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7BB606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+e7tT0y
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f05bc71e01so20887105ad.0
        for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 08:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267024; x=1797871824; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1k+zdTCjVDMBhEXfuSYyEsmmMtk0Qw3covydM9jUwgw=;
        b=r+e7tT0y1vjJ8gEyLkcmD7xgRq9MsiKACnki2BccfnKfWITbmWWcXA4BPLc/VK15Tw
         tvo7LqYcr1pQPVQgjcCGjQsjpQMPLYKQhliFX2V1PEKYGuxkUP8kpRcukptdIVbV+TO1
         oz6R1gE0Oog7Qh+zToROHXyXQ2cubs+fv33sB+MAU1CjUyDiPkRHzh7I6RAii5n1QiRj
         mh0VraHWNVI8arXHmQbOtJxi19nKtIx8lvW0Zc98lcRdcyom2t7hzKerXFYw0glyEsca
         Xk0NR1j7QI0uX3nNtVu814l5p1kxyePSJolyW2kDFoadOkZ5ZxxqcrBSBmxWt3f1xGip
         63rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267024; x=1797871824;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1k+zdTCjVDMBhEXfuSYyEsmmMtk0Qw3covydM9jUwgw=;
        b=HBEXTQG1oZ2VSaPilExu5RRP8tEL30UOMRWNBgaOlVZ+cs6baRer9cqZ8t+U31b1F3
         875sSFmgSirA31dABSsvERfLL9bjyHWEeOJ58yXlDgAe22Mc3be4ysSCOgAIR8JNLa9I
         17WCB0zDWPOpIUDS+732XAil7NNYhSpzmrfemMcVVU0UJf+nN30vxAmavuUXZzaScvpO
         54URumezVOFIwBJ9KvXXvsnK8esW5WI2RaczkbrHsiCZUT0rvocIeosaVABVvsf2QIm6
         dbJxS8Nxk7MmcBI+ubZiNBSWG//XGyFZFLZCR99Hka2fD4vg6DeFtcp5Y085egNaBy89
         a12A==
X-Forwarded-Encrypted: i=1; AL+hErGqrj7Hgc3jviBMRQJvsOrC4nAY4D+9Ej6sBVOhhgakjegCYb5RZPxXc7oL+yoq48L7w1SN7fgxxuDFVZY=@vger.kernel.org
X-Gm-Message-State: AB4q+uExGLkd0EkMOysz3HuMmyGzlymOGWZGmFOmKZaRNegFbfX/9FJ4
	fb/Fvk2NrR2xXOudWcFOgelJdxU+bjZ5ZwYWT3uNeOyvQMncsQjK++Xx
X-Gm-Gg: AZFdTZcmMh9Ihc4oZrKe32z+dSzhwuCQ6V9A32IRoim/q/hJhNXeDm4GOg9OmTBiuUf
	HiIDGejPOcpdVSbIBmOSReNyDLk540ZV4qJ1B/ZSHED7kx4iRDb+OArEu6cwheH5OsmSbg3WnOg
	oQ8/aYylU3vEl2dPGAEVhWh4AJSORkF1u7E0ddggNsP8NlzLKgaZuLnzakaf2zRlrzFZN/8/AjG
	PngDFn46A16FvzksR6txLEcfdBRLwBAi7i0Vp86X7OgBhJEzxyWMbj3F98P510pJlWZOFZwi8uw
	wBbNQ9itqkfhiB/S1SZ2nDbwk5xU5/9gP49wnGgGciEywK3xMQocarmzdAJe9lwcljYHcemBRwO
	bRx83SHn01muRAPd+ffOSilLFhg1SdRue9SzOLZRZqLgF/SKRhD5MQuQFowHeE9mUAiHUWQUbFJ
	7aFgg2x1zmskF2dlvbwK6brDyfKM1zbLCsrWtyc3kUKoisQKr4sDsRoPSX9LLH45MQ+3Wh2wKOG
	XsYQBp/HVG+wPiomDcPfAzJOryQvVjFONAeGhOy6xjkpTLGXTCjkJj7f+vXtdkLbBoLa4RehfZn
	KU7LsbBDkyqxY6FuQ5ogCFCvbFRjcA+KQ+dVRUpwCAozO3Bf5Q+tfA==
X-Received: by 2002:a17:902:da86:b0:2f0:943:118c with SMTP id d9443c01a7336-2f4a92cb9a6mr57545955ad.25.1797267024347;
        Mon, 14 Dec 2026 08:50:24 -0800 (PST)
Received: from gentoo ([49.204.145.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9b3c2sm48163745ad.57.2026.12.14.08.50.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:50:23 -0800 (PST)
From: Shreesh Adiga <16567adigashreesh@gmail.com>
To: Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-crypto@vger.kernel.org
Subject: [PATCH v3] lib/crc: Improve Barrett reduction for arm and arm64 CRC-T10DIF
Date: Mon, 14 Dec 2026 22:20:18 +0530
Message-ID: <20261214165019.501112-1-16567adigashreesh@gmail.com>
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

Use 64-bit polynomial structure to implement the Barrett reduction
sequence with 3 PMULL rather than 4. This is based on x86's
implementation and is described in the Intel Whitepaper for 64-bit CRC
reduction.

The fold constants are kept as 16-bit values, as they are shared with
the non-PMULL (p8) code path. So unlike x86 crc-pclmul-template.S logic,
x^48 * (x^80 mod G(x)) can't be taken from the 16-byte fold constants,
and is kept as a separate final fold constant instead.

Also change the Byteshift table to be similar to the crc64_nvme one
and replace EOR with 0x80 by bitwise-not MVN which saves one
instruction.

Tested for correctness using KUnit for AArch32 and AArch64 using QEMU
for both p64 and p8 code paths.

Signed-off-by: Shreesh Adiga <16567adigashreesh@gmail.com>
---
Changes in v3:
 Used LDP to load the final reduction constants and used dup to move the
 lower lane to upper to avoid EXT on the fold vector, for aarch64 to
 avoid increasing the dependency chain.
 Updated the code comments.

Changes in v2:
 Incorporated the code comment changes suggested by Eric.

 lib/crc/arm/crc-t10dif-core.S   | 46 ++++++++++++-----------------
 lib/crc/arm64/crc-t10dif-core.S | 52 +++++++++++++--------------------
 2 files changed, 39 insertions(+), 59 deletions(-)

diff --git a/lib/crc/arm/crc-t10dif-core.S b/lib/crc/arm/crc-t10dif-core.S
index 2bbf2df9c1e2..08d655a47f0b 100644
--- a/lib/crc/arm/crc-t10dif-core.S
+++ b/lib/crc/arm/crc-t10dif-core.S
@@ -332,8 +332,7 @@ CPU_LE(	vrev64.8	q0, q0	)
 	vtbl.8		q1h, {q7l-q7h}, q2h
 
 	// q3 = first chunk: q7 right-shifted by '16-len' bytes.
-	vmov.i8		q3, #0x80
-	veor.8		q2, q2, q3
+	vmvn		q2, q2
 	vtbl.8		q3l, {q7l-q7h}, q2l
 	vtbl.8		q3h, {q7l-q7h}, q2h
 
@@ -387,7 +386,7 @@ ENTRY(crc_t10dif_pmull64)
 
 	// Reduce the 128-bit value M(x), stored in q7, to the final 16-bit CRC.
 
-	// Load 'x^48 * (x^48 mod G(x))' and 'x^48 * (x^80 mod G(x))'.
+	// Load 'x^48 * (x^80 mod G(x))' into the high lane.
 	vld1.64		{FOLD_CONSTS}, [fold_consts_ptr, :128]!
 
 	// Fold the high 64 bits into the low 64 bits, while also multiplying by
@@ -396,26 +395,17 @@ ENTRY(crc_t10dif_pmull64)
 	vmull.p64	q0, q7h, FOLD_CONST_H	// high bits * x^48 * (x^80 mod G(x))
 	veor.8		q0h, q0h, q7l		// + low bits * x^64
 
-	// Fold the high 32 bits into the low 96 bits.  This produces a 96-bit
-	// value congruent to x^64 * M(x) and whose low 48 bits are 0.
-	vmov.i8		q1, #0
-	vmov		s4, s3			// extract high 32 bits
-	vmov		s3, s5			// zero high 32 bits
-	vmull.p64	q1, q1l, FOLD_CONST_L	// high 32 bits * x^48 * (x^48 mod G(x))
-	veor.8		q0, q0, q1		// + low bits
-
-	// Load G(x) and floor(x^48 / G(x)).
+	// Load '(floor(x^80 / G(x)) - x^64)' and '(G(x) - x^16) * x^48'.
 	vld1.64		{FOLD_CONSTS}, [fold_consts_ptr, :128]
 
 	// Use Barrett reduction to compute the final CRC value.
-	vmull.p64	q1, q0h, FOLD_CONST_H	// high 32 bits * floor(x^48 / G(x))
-	vshr.u64	q1l, q1l, #32		// /= x^32
-	vmull.p64	q1, q1l, FOLD_CONST_L	// *= G(x)
-	vshr.u64	q0l, q0l, #48
-	veor.8		q0l, q0l, q1l		// + low 16 nonzero bits
-	// Final CRC value (x^16 * M(x)) mod G(x) is in low 16 bits of q0.
-
-	vmov.u16	r0, q0l[0]
+	vmull.p64	q1, q0h, FOLD_CONST_L	// high 64 bits * (floor(x^80 / G(x)) - x^64)
+	veor.8		q1h, q1h, q0h		// + high 64 bits * x^64
+	vmull.p64	q1, q1h, FOLD_CONST_H	// quotient * (G(x) - x^16) * x^48
+	veor.8		q0l, q0l, q1l		// + low 64 bits
+	// Final CRC value (x^16 * M(x)) mod G(x) is in upper 16 bits of q0l.
+
+	vmov.u16	r0, q0l[3]
 	bx		lr
 ENDPROC(crc_t10dif_pmull64)
 
@@ -449,20 +439,20 @@ ENDPROC(crc_t10dif_pmull8)
 	.quad		0x000000000000a010	// x^(1*128)	mod G(x)
 	.quad		0x0000000000001faa	// x^(1*128+64)	mod G(x)
 // .Lfinal_fold_consts:
-	.quad		0x1368000000000000	// x^48 * (x^48 mod G(x))
+	.quad		0x0000000000000000	// unused
 	.quad		0x2d56000000000000	// x^48 * (x^80 mod G(x))
 // .Lbarrett_reduction_consts:
-	.quad		0x0000000000018bb7	// G(x)
-	.quad		0x00000001f65a57f8	// floor(x^48 / G(x))
+	.quad		0xf65a57f81d33a48a	// floor(x^80 / G(x)) - x^64
+	.quad		0x8bb7000000000000	// (G(x) - x^16) * x^48
 
 // For 1 <= len <= 15, the 16-byte vector beginning at &byteshift_table[16 -
-// len] is the index vector to shift left by 'len' bytes, and is also {0x80,
-// ..., 0x80} XOR the index vector to shift right by '16 - len' bytes.
+// len] is the index vector to shift left by 'len' bytes, and its bitwise
+// NOT is the index vector to shift right by '16 - len' bytes.
 .Lbyteshift_table:
-	.byte		 0x0, 0x81, 0x82, 0x83, 0x84, 0x85, 0x86, 0x87
-	.byte		0x88, 0x89, 0x8a, 0x8b, 0x8c, 0x8d, 0x8e, 0x8f
+	.byte		0xff, 0xfe, 0xfd, 0xfc, 0xfb, 0xfa, 0xf9, 0xf8
+	.byte		0xf7, 0xf6, 0xf5, 0xf4, 0xf3, 0xf2, 0xf1, 0xf0
 	.byte		 0x0,  0x1,  0x2,  0x3,  0x4,  0x5,  0x6,  0x7
-	.byte		 0x8,  0x9,  0xa,  0xb,  0xc,  0xd,  0xe , 0x0
+	.byte		 0x8,  0x9,  0xa,  0xb,  0xc,  0xd,  0xe,  0xf
 
 .L16x64perm:
 	.quad		0x808080800000000, 0x909090901010101
diff --git a/lib/crc/arm64/crc-t10dif-core.S b/lib/crc/arm64/crc-t10dif-core.S
index 71388466825b..878c1c50d0c6 100644
--- a/lib/crc/arm64/crc-t10dif-core.S
+++ b/lib/crc/arm64/crc-t10dif-core.S
@@ -320,8 +320,7 @@ SYM_FUNC_END(__pmull_p8_16x64)
 	tbl		v1.16b, {v7.16b}, v2.16b
 
 	// v3 = first chunk: v7 right-shifted by '16-len' bytes.
-	movi		v3.16b, #0x80
-	eor		v2.16b, v2.16b, v3.16b
+	mvn		v2.16b, v2.16b
 	tbl		v3.16b, {v7.16b}, v2.16b
 
 	// Convert to 8-bit masks: 'len' 0x00 bytes, then '16-len' 0xff bytes.
@@ -403,35 +402,26 @@ SYM_FUNC_START(crc_t10dif_pmull_p64)
 
 	movi		v2.16b, #0		// init zero register
 
-	// Load 'x^48 * (x^48 mod G(x))' and 'x^48 * (x^80 mod G(x))'.
-	ld1		{fold_consts.2d}, [fold_consts_ptr], #16
+	// Load 'x^48 * (x^80 mod G(x))' into the high lane of q10.
+	// Load '(floor(x^80 / G(x)) - x^64)' and '(G(x) - x^16) * x^48' into q11.
+	ldp		q10, q11, [fold_consts_ptr]
 
 	// Fold the high 64 bits into the low 64 bits, while also multiplying by
 	// x^64.  This produces a 128-bit value congruent to x^64 * M(x) and
 	// whose low 48 bits are 0.
 	ext		v0.16b, v2.16b, v7.16b, #8
-	pmull2		v7.1q, v7.2d, fold_consts.2d	// high bits * x^48 * (x^80 mod G(x))
+	pmull2		v7.1q, v7.2d, v10.2d		// high bits * x^48 * (x^80 mod G(x))
+	dup		v10.2d, v11.d[0]		// (floor(x^80 / G(x)) - x^64) in high lane
 	eor		v0.16b, v0.16b, v7.16b		// + low bits * x^64
 
-	// Fold the high 32 bits into the low 96 bits.  This produces a 96-bit
-	// value congruent to x^64 * M(x) and whose low 48 bits are 0.
-	ext		v1.16b, v0.16b, v2.16b, #12	// extract high 32 bits
-	mov		v0.s[3], v2.s[0]		// zero high 32 bits
-	pmull		v1.1q, v1.1d, fold_consts.1d	// high 32 bits * x^48 * (x^48 mod G(x))
-	eor		v0.16b, v0.16b, v1.16b		// + low bits
-
-	// Load G(x) and floor(x^48 / G(x)).
-	ld1		{fold_consts.2d}, [fold_consts_ptr]
-
 	// Use Barrett reduction to compute the final CRC value.
-	pmull2		v1.1q, v0.2d, fold_consts.2d	// high 32 bits * floor(x^48 / G(x))
-	ushr		v1.2d, v1.2d, #32		// /= x^32
-	pmull		v1.1q, v1.1d, fold_consts.1d	// *= G(x)
-	ushr		v0.2d, v0.2d, #48
-	eor		v0.16b, v0.16b, v1.16b		// + low 16 nonzero bits
-	// Final CRC value (x^16 * M(x)) mod G(x) is in low 16 bits of v0.
-
-	umov		w0, v0.h[0]
+	pmull2		v1.1q, v0.2d, v10.2d		// high 64 bits * (floor(x^80/G(x)) - x^64)
+	eor		v1.16b, v0.16b, v1.16b		// + high 64 bits * x^64
+	pmull2		v1.1q, v1.2d, v11.2d		// quotient * (G(x) - x^16) * x^48
+	eor		v0.16b, v0.16b, v1.16b		// + low 64 bits
+	// Final CRC value (x^16 * M(x)) mod G(x) is in upper 16 bits of v0.d[0].
+
+	umov		w0, v0.h[3]
 	ret
 SYM_FUNC_END(crc_t10dif_pmull_p64)
 
@@ -453,17 +443,17 @@ SYM_FUNC_END(crc_t10dif_pmull_p64)
 	.quad		0x000000000000a010	// x^(1*128)	mod G(x)
 	.quad		0x0000000000001faa	// x^(1*128+64)	mod G(x)
 // .Lfinal_fold_consts:
-	.quad		0x1368000000000000	// x^48 * (x^48 mod G(x))
+	.quad		0x0000000000000000	// unused
 	.quad		0x2d56000000000000	// x^48 * (x^80 mod G(x))
 // .Lbarrett_reduction_consts:
-	.quad		0x0000000000018bb7	// G(x)
-	.quad		0x00000001f65a57f8	// floor(x^48 / G(x))
+	.quad		0xf65a57f81d33a48a	// floor(x^80 / G(x)) - x^64
+	.quad		0x8bb7000000000000	// (G(x) - x^16) * x^48
 
 // For 1 <= len <= 15, the 16-byte vector beginning at &byteshift_table[16 -
-// len] is the index vector to shift left by 'len' bytes, and is also {0x80,
-// ..., 0x80} XOR the index vector to shift right by '16 - len' bytes.
+// len] is the index vector to shift left by 'len' bytes, and its bitwise
+// NOT is the index vector to shift right by '16 - len' bytes.
 .Lbyteshift_table:
-	.byte		 0x0, 0x81, 0x82, 0x83, 0x84, 0x85, 0x86, 0x87
-	.byte		0x88, 0x89, 0x8a, 0x8b, 0x8c, 0x8d, 0x8e, 0x8f
+	.byte		0xff, 0xfe, 0xfd, 0xfc, 0xfb, 0xfa, 0xf9, 0xf8
+	.byte		0xf7, 0xf6, 0xf5, 0xf4, 0xf3, 0xf2, 0xf1, 0xf0
 	.byte		 0x0,  0x1,  0x2,  0x3,  0x4,  0x5,  0x6,  0x7
-	.byte		 0x8,  0x9,  0xa,  0xb,  0xc,  0xd,  0xe , 0x0
+	.byte		 0x8,  0x9,  0xa,  0xb,  0xc,  0xd,  0xe,  0xf
-- 
2.56.1

