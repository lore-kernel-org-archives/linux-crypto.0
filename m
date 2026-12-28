Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468624;
	b=KQIPy9vQQtkRABrNS5TgZICW3TPqqGylP2ku9rbJNaOXiNlMJfys22LRKHmbKx9LBnzs
	 Qu7I7BnBZSPsLsKCCYlK63Zz6436aFzIQiQQ/7fXjnjLvQNnJjid+EE/KBZ5U//A6Ksah
	 6QvNn0ZHpIcueYqXly6VelD78quSCpMyKFYrb3HarKFeTbenBmeXxS/sQfH0mXXiuSKfO
	 FQsfoXSheCDa3MSXqgy+xAErtd4VNTU/ulD73rPxTSG8ue/6KkO+tBRQWwyPyZvoD0gq/
	 JdZo+aNoG6l2SXzdeztOyuABn61V3im2ULdHOW4Z0xuS91/UYSt81+6WKtvZZ4h/uDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fGBLj93pLBnq/Z2IiewQ7QPUfg+3Krwe6rxJvS40H9U=;
	b=l79J/tZ9CP/0MadaRCMi914VijPJcWtOOvSZmevXpqoh0fZcds2I2Z6dXjKaov8yf0tb
	 Lo4bTga46B3W09K0b8Blvaq0P/StiJ+K4nkc9c93OfGlBbeVsSPiHM8a1qltfy+5As10L
	 aKSosOYx+GabCsRKstqO2JUk+GwPRyQIu3CXQ2wqJn7B4HiQwUTm8rfyG+znn+8oMxR9s
	 8iE8HAv2J3FuuMnJJxxzyj2+SbRUX2PHWxWGUhCjE0jTA0A/k8GXyqdPwyOSR2Ruw1kmB
	 T+fbFedplmykVHxtj2JE5akXUw9dynYs7TkfnSLaNJSdrGw+p+4+LLncx+vcKXQOW0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="M/V7HRUd";
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D243606A31F
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 14:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D243606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M/V7HRUd
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c566b9e2899so861335966b.0
        for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 06:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798468622; x=1799073422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fGBLj93pLBnq/Z2IiewQ7QPUfg+3Krwe6rxJvS40H9U=;
        b=M/V7HRUdAnmRpyyiT2IZSm5oc8rLsstLeVGc3mke0RRDYUSWWWMYRhOnvK73vZHlWA
         4WPh4TJeoa1w1AudiNgc74LGM8McSMQI39PXtyA1MMvmBGwxg25Ls/jmH2NtVcLywjeL
         BRXx3Cu2gOLARbROGJv7UtA2KfwjnHsDYgKGMGXVepYCM/b5LBa59laOOy4A0W0Xb2Hm
         teU8P4A3H/v479YkM2rSsPuxdtphFFaVPTSkcBwojWbCYiJ18IOmHM+X8rQMLH9SvqlR
         4bbSUz93qvpaEkejY8HLw+DrlFeKKXnoT7eHbtPBoimgykG5w2qLcuQSVrepjcd9Xxr7
         fGkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468622; x=1799073422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGBLj93pLBnq/Z2IiewQ7QPUfg+3Krwe6rxJvS40H9U=;
        b=NHnUht/RF/x/F7/hIWvbl3opHTo7b2KSI/cPsaLrHFO7dgPX1Zvg1Si1xJbxkUUDr5
         Kq3gwcoLjeYPNQRI4PDFTwMZyQLQ9nN2VMl7wEYBeaqgDUTGWmN1sDfeEYT0zW9Bj7gK
         32DiT5YIercNCLcu42zINE4xbbg4aI8qquG/n9bsJ/T+oU5WCOr1VsN4i9nnpuVPUf0W
         SRRLWdfuRf96th/sOVEJ+65bn1fHFYi4aZzIP3i4BFNirEP78C+3xudjvXXkUN5zJSUK
         dyHqAFzG7CV0X37NKCZ7FdRtH5i6zncfLIDto/PcpjBMahgNxxk1PBPwOZ2kseRQxH6n
         LKPQ==
X-Gm-Message-State: AB4q+uERFnssnWzUcH4qJtLh73NxcDfG3QG4ZoY1+yS6Wv7X0sJD6Yum
	1dCOyg/Ql2M3nlgLC6jNqldW4tuzRpeusT4t0YFULIUryIUU0ZsQE1E3
X-Gm-Gg: AZFdTZdO+16zteHF3JWbQFxZ4Ir5n6Sp+/7mo7oP6RWW5RavPA2nrgvtoDJG0sD3WTy
	aMIfbwg5yhKVFvYNT+W9qivLj1GXeoFtoFdvqD1TqtZIYlHaoMP2ARYByYuCGZLUcfmgcjq1Sky
	XCOM77QOtiorh8DcOPl7X+w2LWkXgUNQquQBljotUK24b1newHJMB67d4iigboMMWannScVByYJ
	taCcTDlXVpGOA+d6q7Uxcn2MqCJhPW7TfFlHgiqmTYUgTMxNiInsAZKSBwAyCUGZ8yi722VfCJ4
	pdtpXijvS3IfyOcrLBXg+XsCNn0UU2onZg+eFWBrqm7tklpJ+8FI7e7DaB00eYbv2QB1UzImT1P
	i1Y1jYBuyob6IPGzSc0szzmZYwwVSFPMa4rm882y+9ciMhp2UnPDLIuhfwE5vCeu8OGi+1aDGrn
	rzZcsBwaH5VHN/ukMG0mchmZklGFVIiO9wt3hEkjytrTdGb5zbhz90tC+dk6AqPLlGhB1WMalN8
	NTUr2Pm1GeSt8CBZTQ9cP2c9MTyEPNOArs1WXW+rGjEbJluCH+HbYnmfvz0eouemHhFy/pY/CD5
	9W73MdVWE1vVHVpjWGgqQYBe2oGE4cly3OZR6ANrBhiRqYm40RgUcxeHgfd+lm5ES/qoNMc58Av
	lSlSJsQOtR3+Iy1BQQQWAHnf1
X-Received: by 2002:a17:907:3f0a:b0:c54:db09:c7c6 with SMTP id a640c23a62f3a-c59ea804358mr1166754266b.9.1798468621825;
        Mon, 28 Dec 2026 06:37:01 -0800 (PST)
Received: from DESKTOP-KDM0M95 ([2a02:8109:9e24:6300:208e:43:539d:4fcc])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440385sm785990566b.11.2026.12.28.06.37.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:37:01 -0800 (PST)
From: Arash Razban <arash.razban68@gmail.com>
To: ebiggers@kernel.org,
	Jason@zx2c4.com,
	ardb@kernel.org
Cc: linux-crypto@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Arash Razban <arash.razban68@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH RESEND] lib/crypto: curve25519: Hide the swap mask from compilers
Date: Mon, 28 Dec 2026 15:27:07 +0100
Message-ID: <20261228142707.1709-1-arash.razban68@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.2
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

When GCC 14 or later has no conditional move instruction to use, it
compiles the conditional swap in the generic X25519 code to branches
that depend on the private key, so the run time depends on the key too.
WireGuard uses this code on riscv64 when a private key is set and in
every handshake.

point_swap_conditional() in curve25519-hacl64.c and fe_cswap() in
curve25519-fiat32.c compute a mask from one bit of the scalar,
mask = 0 - bit, and swap with a ^= (a ^ b) & mask.  GCC 14 extended the
simplification "X & -Y -> X * Y", for Y in {0, 1}, to unsigned types
(GCC r14-1654-g7ceed7e3e29c).  An older rule then turns
A ^ ((A ^ B) * Y) into Y ? B : A.

On riscv64 (v7.4 defconfig with WireGuard), ladder_cmult() has 29
conditional branches with GCC 14.2.0 and 15.2.0, and 26 of them depend
on the scalar.  With GCC 13.4.0 it has 3, and none depends on the
scalar.  This was found by comparing builds with different compilers and
the number of instructions that they execute in QEMU for different
scalars.

The effect on time was measured on a 64-bit Rocket core in an FPGA,
without an operating system.  Built with GCC 15.2.0,
curve25519_generic() takes between 7394702 and 7396781 cycles, depending
on the scalar.  Built with GCC 13.4.0, it always takes 7494797 cycles.
No key recovery was attempted.

With GCC 14.2.0, fe_cswap() has the same problem on riscv32, 32-bit
powerpc and big-endian ppc64.  This was only checked in the machine
code.

Use OPTIMIZER_HIDE_VAR(), so that the compiler cannot see that the mask
is either 0 or all ones.  Commit d1c7fb53ac6d ("lib/crypto: poly1305:
Hide the mask value from compilers") did the same for Poly1305 as a
precaution.  With this change no conditional branch depends on the
scalar any more, and the measurement with GCC 15.2.0 gives 7362729
cycles for every scalar.  The curve25519 KUnit tests pass on riscv64 and
riscv32 in QEMU (GCC 14.2.0).

An AI assistant (Claude) helped to find and analyze this problem, and
with the test programs and this patch.

Fixes: 0ed42a6f431e ("crypto: curve25519 - generic C library implementations")
Cc: stable@vger.kernel.org
Signed-off-by: Arash Razban <arash.razban68@gmail.com>
---
 lib/crypto/curve25519-fiat32.c | 1 +
 lib/crypto/curve25519-hacl64.c | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/lib/crypto/curve25519-fiat32.c b/lib/crypto/curve25519-fiat32.c
index 2e0ba63..e503d8b 100644
--- a/lib/crypto/curve25519-fiat32.c
+++ b/lib/crypto/curve25519-fiat32.c
@@ -623,6 +623,7 @@ static noinline void fe_cswap(fe *f, fe *g, unsigned int b)
 {
 	unsigned i;
 	b = 0 - b;
+	OPTIMIZER_HIDE_VAR(b);
 	for (i = 0; i < 10; i++) {
 		u32 x = f->v[i] ^ g->v[i];
 		x &= b;
diff --git a/lib/crypto/curve25519-hacl64.c b/lib/crypto/curve25519-hacl64.c
index c420413..de820a5 100644
--- a/lib/crypto/curve25519-hacl64.c
+++ b/lib/crypto/curve25519-hacl64.c
@@ -464,6 +464,8 @@ static __always_inline void point_swap_conditional5(u64 *a, u64 *b, u64 swap1)
 static __always_inline void point_swap_conditional(u64 *a, u64 *b, u64 iswap)
 {
 	u64 swap1 = 0 - iswap;
+
+	OPTIMIZER_HIDE_VAR(swap1);
 	point_swap_conditional5(a, b, swap1);
 	point_swap_conditional5(a + 5, b + 5, swap1);
 }
-- 
2.43.0

