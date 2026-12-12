Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089015;
	b=O2EyYP9j1cGn7Q4jWW6jrsIxeD6XX7H+ONr6oVa08pv5yWUxRgzE8h+shJclnSIRfyNN
	 fFUo9E/dcHAtecB0L+yw2jJVUK63N4bL+Jvz91hUvLwTcSGrM9d6Etx3GpUyBExE+JiAQ
	 qqiVWLaZDrVBf6zFmRzy4/XLMsR1R4+GANGWOLH1JgdS2/qGN99y5sLNb9Elt00AtMvRK
	 1U7gOSWuLKGdTH/uos4OwwwK6/oykkcFVUrEjUAEJcRO7eJNT1ttjPTI7ntEehd7wlv41
	 UsYrKlYGpOsCTgWEaUqkZ6LdG/0/y2e0UON5zgURTd04ttnSN9i3+8tinxyS04+Qz/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=E5D96+E8twfDaDo86IkyvRkmqttH6nUfLnb3icIRSio=;
	b=z0ic1yShgpDS1jgVhOpXq6WFGYrQ87UjVa8Aqo5bgzjKcqS8bcPpFxOHV8L+Ol1pAyCe
	 B2/tsf3iEkFRQgxCl5iwHuo0Fa+cd+zTkwEi+x9VZ910+7KkytTBS2OuCcR2zUlosL8HS
	 OY5+4hEh+SPQGeg+bQGCq3BRlvP4XElfJ2bCHbUCzSMUQjELNbBZYb+0vi0xW8bqW8c6x
	 MsrZJgkbS2LNtFOz2bnaxikCLr5olgkRllKpIYjRr9FUjACejFwTfOn3zvpZcJb5o9EAn
	 32OnMcob7o2DY+KH+1lFKnYSmvMIHxrpy7K+aJzQGGOxYBPyBycfXU9RWau/0WVewYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xn3GNsV/";
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274CC606A31A
	for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 15:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 274CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xn3GNsV/
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2374768c88.1
        for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 07:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089013; x=1797693813; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5D96+E8twfDaDo86IkyvRkmqttH6nUfLnb3icIRSio=;
        b=xn3GNsV/kS97MwLzc5O2kgvBpNLOB1lrhVcgFlrb+L6jNK4lKbkrb35ebBOSF/lU03
         t8Ajcqlj7DVZwrZsC3kOZko7wOsHG5YCBiSCNYUws8fPQ4KnpYsaQTul6U9veP4YDFMy
         qZV4ls+sh08WK3gEN8pQ81/AZLB9rSKCsYmJPhzL4IyjMrjPseM79HjV3j4Y53XV6FfO
         TQYJcj5vC8VNWitjHVpnoOySD4eNgO4IVQDD4eTtLEwJyBuQnBYZ7MFdF1fc1aw0pMK6
         W7Av7cvIehGfb+wJvUvLhmIyhd9vW5L2t1zWmjO70uGAKQKQyfsomPfUA2XqN5X9f2dl
         d+nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089013; x=1797693813;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5D96+E8twfDaDo86IkyvRkmqttH6nUfLnb3icIRSio=;
        b=o6f35uGcinKDbklEdwiEZzW3yFBLoM7is+t/AqM5H4ZUcEE/gIcMkuDkb+NdxKzlXQ
         pR5/c/q3kM0qLEMsm5XtCqeGkJdLy1zg2KIl7Tuh9HL7hmcJg7N5oi87XQDGLKaI9GSD
         xiBpG8YSqw9FPfw0wQuYB+yh0NriLBmgr3yprTDtBYDDjBbo1iFukhywpD7A1STtlAXB
         IvlzaB7kVMj39SCHpINDoDKb8A9M7l9R5lN78s1ViTrKhOsm3qPFRQW1o5BaJXRDCPoD
         1otVBFvziXdbQoYvqhkkQZ3ufx9YmLs/Wg/vjsLSlnOvgsm494TyKJfRBwRAqmuE3r/m
         EWIA==
X-Gm-Message-State: APuU4Z/hfPeohgL4Q7owqEOnNi/6PDYL3mbBCdQNSYnYFYCKvmhckx26
	UfgGXbEFJjofcDA07BoSBi2EggWkV5CCRuoNQM5kbb39Lnztsf1W7mR/
X-Gm-Gg: AZFdTZemKuvno7aknCjsMzRuofJEhsECNa8cRmBmNfYyilz8J76Ue+IwitLafkgBdMM
	P3DVpbBRgDnhSvOB8Kn4OujTeOZvOtEdG8Tm5jUAoekqyXd/WL21VasVVh7d5Tjt4qAhd5rEhSD
	OnnAkitqHiP+ceO5hvf5DLN+yPEsaNB9yFooj/9u7eo3fOqWadKuD6oDiDzoONAxv4iCVp+6gMV
	EonkcBKNhtwyCVawWxO19guhnN3hYBZo7q6jt54dF6IIBeizQQT1h1g+vybmIwKo69R0UJUDcYl
	Lv/2ugwG5q1Y46SSwqmKvgHW0mfLcX2pHowufRm0kECY37NRPVXQpYx4sPA3Oy+TS0C10tQLszP
	layMUZEEAYw+5wy5lh0Rhh4WZW0xIAH6T09INYJKuVl3PFdjFqGUSPwMmORPqnfTBTprBZB5hwJ
	BIEH5FMEvkST51feWQoHS1SCnPTxqdP4qVPiqeU5nSfhckoo/TNMwlcNkEXQJZERCkd6dHVQEOb
	gGFaeeQzS/B3tZ7la9B/6jK8jSA3xUOSjF0OWcYRStcuGMyU4aSO2mgoOw9DCjZpKxbKGIfQ+4U
	QJq9UYzwvjNdnhk4FrpbkQRE3fVLNCw84XpU28goq7OUCAaIu259lA==
X-Received: by 2002:a05:701a:cbe2:20b0:1b5:f642:c9a8 with SMTP id a92af1059eb24-1b621bacb86mr1339082c88.24.1797089013062;
        Sat, 12 Dec 2026 07:23:33 -0800 (PST)
Received: from gentoo ([49.204.145.167])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62215cbbbsm6558415c88.12.2026.12.12.07.23.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:23:32 -0800 (PST)
From: Shreesh Adiga <16567adigashreesh@gmail.com>
To: Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH] lib/crc: Improve Barrett reduction for arm and arm64 CRC-T10DIF
Date: Sat, 12 Dec 2026 20:53:27 +0530
Message-ID: <20261212152328.1326895-1-16567adigashreesh@gmail.com>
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
for both PMULL and fallback cases.

Signed-off-by: Shreesh Adiga <16567adigashreesh@gmail.com>
---
 lib/crc/arm/crc-t10dif-core.S   | 72 ++++++++++++++-------------------
 lib/crc/arm64/crc-t10dif-core.S | 72 +++++++++++++++------------------
 2 files changed, 63 insertions(+), 81 deletions(-)

diff --git a/lib/crc/arm/crc-t10dif-core.S b/lib/crc/arm/crc-t10dif-core.S
index 2bbf2df9c1e2..f23e9e8c8f90 100644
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
 
@@ -387,35 +386,25 @@ ENTRY(crc_t10dif_pmull64)
 
 	// Reduce the 128-bit value M(x), stored in q7, to the final 16-bit CRC.
 
-	// Load 'x^48 * (x^48 mod G(x))' and 'x^48 * (x^80 mod G(x))'.
+	// Load x^128 mod G(x) into the high lane.
 	vld1.64		{FOLD_CONSTS}, [fold_consts_ptr, :128]!
 
 	// Fold the high 64 bits into the low 64 bits, while also multiplying by
-	// x^64.  This produces a 128-bit value congruent to x^64 * M(x) and
-	// whose low 48 bits are 0.
-	vmull.p64	q0, q7h, FOLD_CONST_H	// high bits * x^48 * (x^80 mod G(x))
+	// x^64.  This produces a 128-bit value congruent to x^64 * M(x).
+	vmull.p64	q0, q7h, FOLD_CONST_H	// high bits * (x^128 mod G(x))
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
+	// Load (floor(x^128 / G(x)) - x^64) and (G(x) - x^64).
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
+	vmull.p64	q1, q0h, FOLD_CONST_L	// high 64 bits * floor(x^128 / G(x)) - x^64
+	veor.8		q1h, q1h, q0h		// + high 64-bits
+	vmull.p64	q1, q1h, FOLD_CONST_H	// *= G(x) - x^64
+	veor.8		q0l, q0l, q1l		// + low 64-bits
+	// Final CRC value (x^16 * M(x)) mod P(x) is in upper 16 bits of q0l.
+
+	vmov.u16	r0, q0l[3]
 	bx		lr
 ENDPROC(crc_t10dif_pmull64)
 
@@ -435,34 +424,35 @@ ENDPROC(crc_t10dif_pmull8)
 	.align		4
 
 // Fold constants precomputed from the polynomial 0x18bb7
-// G(x) = x^16 + x^15 + x^11 + x^9 + x^8 + x^7 + x^5 + x^4 + x^2 + x^1 + x^0
+// P(x) = x^16 + x^15 + x^11 + x^9 + x^8 + x^7 + x^5 + x^4 + x^2 + x^1 + x^0
+// G(x) = x^48 * P(x), used for the final reduction
 .Lfold_across_128_bytes_consts:
-	.quad		0x0000000000006123	// x^(8*128)	mod G(x)
-	.quad		0x0000000000002295	// x^(8*128+64)	mod G(x)
+	.quad		0x0000000000006123	// x^(8*128)	mod P(x)
+	.quad		0x0000000000002295	// x^(8*128+64)	mod P(x)
 // .Lfold_across_64_bytes_consts:
-	.quad		0x0000000000001069	// x^(4*128)	mod G(x)
-	.quad		0x000000000000dd31	// x^(4*128+64)	mod G(x)
+	.quad		0x0000000000001069	// x^(4*128)	mod P(x)
+	.quad		0x000000000000dd31	// x^(4*128+64)	mod P(x)
 // .Lfold_across_32_bytes_consts:
-	.quad		0x000000000000857d	// x^(2*128)	mod G(x)
-	.quad		0x0000000000007acc	// x^(2*128+64)	mod G(x)
+	.quad		0x000000000000857d	// x^(2*128)	mod P(x)
+	.quad		0x0000000000007acc	// x^(2*128+64)	mod P(x)
 .Lfold_across_16_bytes_consts:
-	.quad		0x000000000000a010	// x^(1*128)	mod G(x)
-	.quad		0x0000000000001faa	// x^(1*128+64)	mod G(x)
+	.quad		0x000000000000a010	// x^(1*128)	mod P(x)
+	.quad		0x0000000000001faa	// x^(1*128+64)	mod P(x)
 // .Lfinal_fold_consts:
-	.quad		0x1368000000000000	// x^48 * (x^48 mod G(x))
-	.quad		0x2d56000000000000	// x^48 * (x^80 mod G(x))
+	.quad		0x0000000000000000	// unused
+	.quad		0x2d56000000000000	// x^128 mod G(x)
 // .Lbarrett_reduction_consts:
-	.quad		0x0000000000018bb7	// G(x)
-	.quad		0x00000001f65a57f8	// floor(x^48 / G(x))
+	.quad		0xf65a57f81d33a48a	// floor(x^128 / G(x)) - x^64
+	.quad		0x8bb7000000000000	// G(x) - x^64
 
 // For 1 <= len <= 15, the 16-byte vector beginning at &byteshift_table[16 -
-// len] is the index vector to shift left by 'len' bytes, and is also {0x80,
-// ..., 0x80} XOR the index vector to shift right by '16 - len' bytes.
+// len] is the index vector to shift left by 'len' bytes, and is also {0xff,
+// ..., 0xff} XOR the index vector to shift right by '16 - len' bytes.
 .Lbyteshift_table:
-	.byte		 0x0, 0x81, 0x82, 0x83, 0x84, 0x85, 0x86, 0x87
-	.byte		0x88, 0x89, 0x8a, 0x8b, 0x8c, 0x8d, 0x8e, 0x8f
+	.byte		0xff, 0xfe, 0xfd, 0xfc, 0xfb, 0xfa, 0xf9, 0xf8
+	.byte		0xf7, 0xf6, 0xf5, 0xf4, 0xf3, 0xf2, 0xf1, 0xf0
 	.byte		 0x0,  0x1,  0x2,  0x3,  0x4,  0x5,  0x6,  0x7
-	.byte		 0x8,  0x9,  0xa,  0xb,  0xc,  0xd,  0xe , 0x0
+	.byte		 0x8,  0x9,  0xa,  0xb,  0xc,  0xd,  0xe , 0xf
 
 .L16x64perm:
 	.quad		0x808080800000000, 0x909090901010101
diff --git a/lib/crc/arm64/crc-t10dif-core.S b/lib/crc/arm64/crc-t10dif-core.S
index 71388466825b..e24d3566491f 100644
--- a/lib/crc/arm64/crc-t10dif-core.S
+++ b/lib/crc/arm64/crc-t10dif-core.S
@@ -320,8 +320,7 @@ SYM_FUNC_END(__pmull_p8_16x64)
 	tbl		v1.16b, {v7.16b}, v2.16b
 
 	// v3 = first chunk: v7 right-shifted by '16-len' bytes.
-	movi		v3.16b, #0x80
-	eor		v2.16b, v2.16b, v3.16b
+	mvn		v2.16b, v2.16b	// v2 = v2 ^ [0xff, 0xff, ... 0xff]
 	tbl		v3.16b, {v7.16b}, v2.16b
 
 	// Convert to 8-bit masks: 'len' 0x00 bytes, then '16-len' 0xff bytes.
@@ -403,35 +402,27 @@ SYM_FUNC_START(crc_t10dif_pmull_p64)
 
 	movi		v2.16b, #0		// init zero register
 
-	// Load 'x^48 * (x^48 mod G(x))' and 'x^48 * (x^80 mod G(x))'.
+	// Load x^128 mod G(x) into the high lane.
 	ld1		{fold_consts.2d}, [fold_consts_ptr], #16
 
 	// Fold the high 64 bits into the low 64 bits, while also multiplying by
-	// x^64.  This produces a 128-bit value congruent to x^64 * M(x) and
-	// whose low 48 bits are 0.
+	// x^64.  This produces a 128-bit value congruent to x^64 * M(x).
 	ext		v0.16b, v2.16b, v7.16b, #8
-	pmull2		v7.1q, v7.2d, fold_consts.2d	// high bits * x^48 * (x^80 mod G(x))
+	pmull2		v7.1q, v7.2d, fold_consts.2d	// high bits * (x^128 mod G(x))
 	eor		v0.16b, v0.16b, v7.16b		// + low bits * x^64
 
-	// Fold the high 32 bits into the low 96 bits.  This produces a 96-bit
-	// value congruent to x^64 * M(x) and whose low 48 bits are 0.
-	ext		v1.16b, v0.16b, v2.16b, #12	// extract high 32 bits
-	mov		v0.s[3], v2.s[0]		// zero high 32 bits
-	pmull		v1.1q, v1.1d, fold_consts.1d	// high 32 bits * x^48 * (x^48 mod G(x))
-	eor		v0.16b, v0.16b, v1.16b		// + low bits
-
-	// Load G(x) and floor(x^48 / G(x)).
+	// Load (floor(x^128 / G(x)) - x^64) and (G(x) - x^64).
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
+	ext		v1.16b, v0.16b, v0.16b, #8      // high 64-bits to lower lane
+	pmull		v1.1q, v1.1d, fold_consts.1d	// *= floor(x^128 / G(x)) - x^64
+	eor		v1.16b, v0.16b, v1.16b		// + high 64-bits
+	pmull2		v1.1q, v1.2d, fold_consts.2d	// *= G(x) - x^64
+	eor		v0.16b, v0.16b, v1.16b		// + low 64-bits
+	// Final CRC value (x^16 * M(x)) mod P(x) is in upper 16 bits of v0.1d.
+
+	umov		w0, v0.h[3]
 	ret
 SYM_FUNC_END(crc_t10dif_pmull_p64)
 
@@ -439,31 +430,32 @@ SYM_FUNC_END(crc_t10dif_pmull_p64)
 	.align		4
 
 // Fold constants precomputed from the polynomial 0x18bb7
-// G(x) = x^16 + x^15 + x^11 + x^9 + x^8 + x^7 + x^5 + x^4 + x^2 + x^1 + x^0
+// P(x) = x^16 + x^15 + x^11 + x^9 + x^8 + x^7 + x^5 + x^4 + x^2 + x^1 + x^0
+// G(x) = x^48 * P(x), used for the final reduction
 .Lfold_across_128_bytes_consts:
-	.quad		0x0000000000006123	// x^(8*128)	mod G(x)
-	.quad		0x0000000000002295	// x^(8*128+64)	mod G(x)
+	.quad		0x0000000000006123	// x^(8*128)	mod P(x)
+	.quad		0x0000000000002295	// x^(8*128+64)	mod P(x)
 // .Lfold_across_64_bytes_consts:
-	.quad		0x0000000000001069	// x^(4*128)	mod G(x)
-	.quad		0x000000000000dd31	// x^(4*128+64)	mod G(x)
+	.quad		0x0000000000001069	// x^(4*128)	mod P(x)
+	.quad		0x000000000000dd31	// x^(4*128+64)	mod P(x)
 // .Lfold_across_32_bytes_consts:
-	.quad		0x000000000000857d	// x^(2*128)	mod G(x)
-	.quad		0x0000000000007acc	// x^(2*128+64)	mod G(x)
+	.quad		0x000000000000857d	// x^(2*128)	mod P(x)
+	.quad		0x0000000000007acc	// x^(2*128+64)	mod P(x)
 .Lfold_across_16_bytes_consts:
-	.quad		0x000000000000a010	// x^(1*128)	mod G(x)
-	.quad		0x0000000000001faa	// x^(1*128+64)	mod G(x)
+	.quad		0x000000000000a010	// x^(1*128)	mod P(x)
+	.quad		0x0000000000001faa	// x^(1*128+64)	mod P(x)
 // .Lfinal_fold_consts:
-	.quad		0x1368000000000000	// x^48 * (x^48 mod G(x))
-	.quad		0x2d56000000000000	// x^48 * (x^80 mod G(x))
+	.quad		0x0000000000000000	// unused
+	.quad		0x2d56000000000000	// x^128 mod G(x)
 // .Lbarrett_reduction_consts:
-	.quad		0x0000000000018bb7	// G(x)
-	.quad		0x00000001f65a57f8	// floor(x^48 / G(x))
+	.quad		0xf65a57f81d33a48a	// floor(x^128 / G(x)) - x^64
+	.quad		0x8bb7000000000000	// G(x) - x^64
 
 // For 1 <= len <= 15, the 16-byte vector beginning at &byteshift_table[16 -
-// len] is the index vector to shift left by 'len' bytes, and is also {0x80,
-// ..., 0x80} XOR the index vector to shift right by '16 - len' bytes.
+// len] is the index vector to shift left by 'len' bytes, and is also {0xff,
+// ..., 0xff} XOR the index vector to shift right by '16 - len' bytes.
 .Lbyteshift_table:
-	.byte		 0x0, 0x81, 0x82, 0x83, 0x84, 0x85, 0x86, 0x87
-	.byte		0x88, 0x89, 0x8a, 0x8b, 0x8c, 0x8d, 0x8e, 0x8f
+	.byte		0xff, 0xfe, 0xfd, 0xfc, 0xfb, 0xfa, 0xf9, 0xf8
+	.byte		0xf7, 0xf6, 0xf5, 0xf4, 0xf3, 0xf2, 0xf1, 0xf0
 	.byte		 0x0,  0x1,  0x2,  0x3,  0x4,  0x5,  0x6,  0x7
-	.byte		 0x8,  0x9,  0xa,  0xb,  0xc,  0xd,  0xe , 0x0
+	.byte		 0x8,  0x9,  0xa,  0xb,  0xc,  0xd,  0xe , 0xf
-- 
2.56.1

