Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797140370;
	b=PZlc3Q6Csn5IBShK4N+HEvq8zL04BPrarE6Mt9iyMxL1hHx7pMTVyqN55qm8sxZlXNNK
	 qgiXQVPdE3SxB9ILdUcMR+wVR2Ulf3XpKnI3D67ek3of6lyfD9uDu1nakz3MdeR4ybkZ1
	 k+xVrJq8Gg+ER0q+kxd3KHOY3lw6b6nvk0IWuIrKY+NYbzI1sgwySsEE+EYkKQHhmPxx0
	 WT2YzHdqDsrbmRVjn5PcRKWfo66y7JDEaEcFSvFVQLfomje1o7Rf3R9/yciMvkAWTpMDn
	 VrUF/l9as5hvffHSip3qCzLlbH750eaVW51G03XQtSopsnyFjrM6OpaKjQChg8ycfYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MmsN44VkGsK//jKUr9uDsg37mrVVLgYy+Pct2lQfjbg=;
	b=oFHiURoRZWOXPJmCAfcvp0m7te0A4cnJDkwIaGgDxSsIZiZKUxqbXX/o2pU9oAVE8GpC
	 qyS0G0Kv7YV27P3oLaqxJf+3mH1WJz592ynTazkNDGn48KzGgso48JA4qbaaRCRPxln9R
	 gEVPp3vIu1Ok7plWRdetNQXO5eFpR9uKRNIcVm63loid4glTbjenYXiVDhdSFyEKmWFln
	 bled5r/0SMYxVzZIflRtBZI71yLOmCb8zZQH9M18nCVTNsVXn13NHU0K7tx5WvvMUTdmP
	 RUonQKT0VFIn1SP/k6ZWL1dKF3UH40SERAp8bLLiEAK1uFeGKos21uyKQASTN+QfRxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6QYp2bx;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60453606A31D
	for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 05:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60453606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6QYp2bx
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a3c08d6928so2838658c88.0
        for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 21:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797140369; x=1797745169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MmsN44VkGsK//jKUr9uDsg37mrVVLgYy+Pct2lQfjbg=;
        b=b6QYp2bxLV1oHgupM0FHwOYjMCKLbtENWXj7uboYstS8oF7FfOxffAV3D3dVHHsvdJ
         PipDJmPWbgN37FIOxJDgoTXJ/3P9iI2oOK+yZ3DqvNiaG1e7EijshM+UsYbWNDTll1x8
         u81S2Vxj+6ZMw+dYgrxojCf8LJvjcg6WUWxEgA/9TAWMKj+HYrX9eIN3ivLVdhH5iBGv
         CDcyf+2LNbl2MKLiuUv2eE06GYc38E3yhNcYe3j+ACC2dedSoLPUTDdzdkR+qXYeznuo
         0JyP/k/kXpNk/Twz/GgH19cM2i+1CmwyFe/0ed+FedGForEuqH4y/A2kv/0oWU2kV9F2
         Xh3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797140369; x=1797745169;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MmsN44VkGsK//jKUr9uDsg37mrVVLgYy+Pct2lQfjbg=;
        b=c5VmRAl7oKIBlk2H5t0XzSWJza0vBJmjvMA+1MvpQNQ4ZsyXMICgUQU2OBE5Smj3p+
         R/rXF8RFvyZ13Fbr++zhNOME8WiuMV+MUQK+XmwuuKtuN4RTPYLoEr/KRQQnr1YCbQ3v
         WsjurP9q8/MVYO2Vs5lX00TOhivBeBzDIGIXW0jVVCkt5SsFENDzwggEf2EbgoLTyjNh
         K4wvaN6ssVizKK1Bsj3l4miqv99jcChsYAoilanjQII73exdvHUJCrnZjyeJSndeebjQ
         8Anp36XftEur+0pJji0cZavte4Wy6GNAHxY058Gfrt7U/1KsNYih4zoCHXEUlx0XDMzB
         Fo9Q==
X-Forwarded-Encrypted: i=1; AL+hErGzNOmmayINLMhqgRexkVTeQj9JpQZxytAthjq1+3ZU1BAWJuf5SVpRHmo1vF3t58lIFoT2+eBTRLzEa7U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mgj06mXs6Xtr7nEn1x4qqKTwSQsKwcJYFDrJfJ/WTPKRefPEI
	aej0T1461fHe4cJsyQVkfPGC7kq47G9afKWh9Tb4TQPy+reTEp555+zM554P4A==
X-Gm-Gg: AZFdTZfjOKirK4yT6XCUbiJBRm2MjaedkPmm5T6mvt1vFoT7WPGwcYdWJeG483hoDSl
	NwbgrsTi7Vm22JcdbebayTaOhd2yiQmZpkL8LpLNLFJIkJiq7Km2IRAtF3OYtfJrBVOY/MQDhU8
	LgGzpwvQIo1zSqUO3zNoUHgzT7PryoJ3RysqKfwKZqN77ToLrso1g1a4qWkJ+x+soB0dFkjZ6YB
	9p8c0L+bVZUvQKE5RgdwyoEKiI7yOnw46dXGd/wF4XzRmw4L2lbacJuUk4ReijO3FJlYYoaHFUy
	mL41wAEvt8enbW7bpmit8TiceG1DtVA6PnKBAFjtqJEGlegIQjZRU/jqOE6ARTd/5pQSGmmHEu8
	PIXEJZIwtbwWaRiP3kxgTl5wpUstIqrz8rFXBd8PiaSoYdRxdekXQv6fvPs/WXSQLoBJoxwMJyD
	0OBw6abtlMC9SM7EQuEnI7dJ5Z8YNEphoG0FFUqzIVJolTsUMHgSPAPWK093p2WtrY89xxKrPXR
	4NJiQ3BxjvypwZbZHcujxPP4gZeulNxUQc0HHSPuFqVCjl3tQeUNevMJdolqf6eiK4O/jjfJlU0
	tb1t2Nh6HNz7WSr73rcWOJ1xRatRYXWK0GIKp/DBWU8s1hqS1VJoSA==
X-Received: by 2002:a05:7300:3b08:b0:386:de41:be4e with SMTP id 5a478bee46e88-389f63fdf08mr4389667eec.27.1797140369151;
        Sat, 12 Dec 2026 21:39:29 -0800 (PST)
Received: from gentoo ([49.204.145.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm25574501eec.14.2026.12.12.21.39.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:39:28 -0800 (PST)
From: Shreesh Adiga <16567adigashreesh@gmail.com>
To: Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-crypto@vger.kernel.org
Subject: [PATCH v2] lib/crc: Improve Barrett reduction for arm and arm64 CRC-T10DIF
Date: Sun, 13 Dec 2026 11:09:23 +0530
Message-ID: <20261213053924.408770-1-16567adigashreesh@gmail.com>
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
x^128 mod G(x) can't be taken from the 16-byte fold constants, and is
kept as a separate final fold constant instead.

Also change the Byteshift table to be similar to the crc64_nvme one
and replace EOR with 0x80 by bitwise-not MVN which saves one
instruction.

Tested for correctness using KUnit for AArch32 and AArch64 using QEMU
for both p64 and p8 code paths.

Signed-off-by: Shreesh Adiga <16567adigashreesh@gmail.com>
---
Changes in v2:
 Incorporated the code comment changes suggested by Eric.

 lib/crc/arm/crc-t10dif-core.S   | 46 +++++++++++++--------------------
 lib/crc/arm64/crc-t10dif-core.S | 46 ++++++++++++++-------------------
 2 files changed, 37 insertions(+), 55 deletions(-)

diff --git a/lib/crc/arm/crc-t10dif-core.S b/lib/crc/arm/crc-t10dif-core.S
index 2bbf2df9c1e2..4e826774413a 100644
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
+	vmull.p64	q1, q1h, FOLD_CONST_H	// high 64 bits * (G(x) - x^16) * x^48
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
index 71388466825b..53c5b1a05443 100644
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
@@ -403,7 +402,7 @@ SYM_FUNC_START(crc_t10dif_pmull_p64)
 
 	movi		v2.16b, #0		// init zero register
 
-	// Load 'x^48 * (x^48 mod G(x))' and 'x^48 * (x^80 mod G(x))'.
+	// Load 'x^48 * (x^80 mod G(x))' into the high lane.
 	ld1		{fold_consts.2d}, [fold_consts_ptr], #16
 
 	// Fold the high 64 bits into the low 64 bits, while also multiplying by
@@ -413,25 +412,18 @@ SYM_FUNC_START(crc_t10dif_pmull_p64)
 	pmull2		v7.1q, v7.2d, fold_consts.2d	// high bits * x^48 * (x^80 mod G(x))
 	eor		v0.16b, v0.16b, v7.16b		// + low bits * x^64
 
-	// Fold the high 32 bits into the low 96 bits.  This produces a 96-bit
-	// value congruent to x^64 * M(x) and whose low 48 bits are 0.
-	ext		v1.16b, v0.16b, v2.16b, #12	// extract high 32 bits
-	mov		v0.s[3], v2.s[0]		// zero high 32 bits
-	pmull		v1.1q, v1.1d, fold_consts.1d	// high 32 bits * x^48 * (x^48 mod G(x))
-	eor		v0.16b, v0.16b, v1.16b		// + low bits
-
-	// Load G(x) and floor(x^48 / G(x)).
+	// Load '(floor(x^80 / G(x)) - x^64)' and '(G(x) - x^16) * x^48'.
 	ld1		{fold_consts.2d}, [fold_consts_ptr]
 
 	// Use Barrett reduction to compute the final CRC value.
-	pmull2		v1.1q, v0.2d, fold_consts.2d	// high 32 bits * floor(x^48 / G(x))
-	ushr		v1.2d, v1.2d, #32		// /= x^32
-	pmull		v1.1q, v1.1d, fold_consts.1d	// *= G(x)
-	ushr		v0.2d, v0.2d, #48
-	eor		v0.16b, v0.16b, v1.16b		// + low 16 nonzero bits
-	// Final CRC value (x^16 * M(x)) mod G(x) is in low 16 bits of v0.
-
-	umov		w0, v0.h[0]
+	ext		v1.16b, v0.16b, v0.16b, #8	// high 64-bits to lower lane
+	pmull		v1.1q, v1.1d, fold_consts.1d	// *= (floor(x^80 / G(x)) - x^64)
+	eor		v1.16b, v0.16b, v1.16b		// + high 64-bits * x^64
+	pmull2		v1.1q, v1.2d, fold_consts.2d	// high 64 bits * (G(x) - x^16) * x^48
+	eor		v0.16b, v0.16b, v1.16b		// + low 64-bits
+	// Final CRC value (x^16 * M(x)) mod G(x) is in upper 16 bits of v0.d[0].
+
+	umov		w0, v0.h[3]
 	ret
 SYM_FUNC_END(crc_t10dif_pmull_p64)
 
@@ -453,17 +445,17 @@ SYM_FUNC_END(crc_t10dif_pmull_p64)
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

