Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317415;
	b=P3FRTmfMqHQ8YHWxLWdFiGImw3zbLgZWCVmCAcOq2IwPZrcmScfraXk9kRz6dum9saGD
	 KEwyRPvjO/yT96lvIZxJW7vuZ0oAMLQV1cP0dN+ZsGagZIpwnh7u8v1fBtGlJsIU+pK6c
	 VcvD7LzNviSKn/Behs+MsEBKE0KaXjsNZGB54IhI6UpbxArQHlPVY1ZBBi4C4pCX9HisS
	 4ALvGdYDBog7iuOmqFGDCvXnEseCQ1khKxVHoYveYQo7vp9kZHq6tmneFbgYHn56WdGjM
	 d/ZZpyVKegEAeR2iX9XAtubQ5ANu3Jd4GdAQtfo21C8IkiBTQEvq1FfMl5tqRqWAKJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317415;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RSB9gmPtammRLjx04eydoVu6+9sBHxDOPmVFXmZ5U+I=;
	b=MiubOpHgpS21kY8Yg+4Ol98vNIAAfcj+V7IrzofAyAjhu2gjritsnYeeS+59aHflPriH
	 gALjRbVSV7iZi/MuohzThLIyyGmbW/qghbBwuM2q2MetN0shV1/tfmokZYdInZUMAPfq7
	 kPTeOaKXQO96KlQmPIgwnHqsdGUClbQ5RT+oRCMQyIKIJzsjD8OUWX58/Epu3XXOc+CvW
	 ZUpKLRCZ6ArCz1Pb2DvWbPn2xTzdvqR4+viB77phoKa6i8uaIEIqYVpaMJpgEsuBocFDU
	 1bl5tABABE5wzzDuftZ2Ck5+VyH9fzUXM8a/7oFEsQZVQPnQhIW2vxEJ7tEps3JkQig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BbCo/rpD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B144606A31D;
	Tue, 15 Dec 2026 06:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbCo/rpD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7B1D1F01564;
	Tue, 15 Dec 2026 06:50:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797317414;
	bh=RSB9gmPtammRLjx04eydoVu6+9sBHxDOPmVFXmZ5U+I=;
	h=From:To:Cc:Subject:Date;
	b=BbCo/rpDjXmvvMIYc6rYCZvDmW/IcWwMRCy/yJLPlQ0Z6gEmBflSWSmm9bFwIasBr
	 AKB7BcVmhQpXlZa8oeF+BvNdTSjQ+pCAi/02jrLPK8XW5h3gyzFVqwYZqD5cW5QKvi
	 KX96dyhD8LDpxKYzLSnAM0RBPOtWkuFHz/IngwqdyMIrk4lgjG1AjQVMbjZ3BDO+XG
	 akpPOS3rCuvq+cFi5Sw8Ca7jQI2KTKZM3zrE6mAf3/t5E6DgTzf+TSoY6aBOCv4h3X
	 mD8Yo/gEK7z1ftq+4fM3tBjgJrkVgzip8CAJapOOqFTJoWxjL01E2lRfviXkEB2QGi
	 en3Oij6PkppkQ==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	x86@kernel.org,
	Lukas Beckmann <lbckmnn@mailbox.org>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH] lib/crc: x86: Yield kernel-mode FPU section occasionally
Date: Mon, 14 Dec 2026 22:49:44 -0800
Message-ID: <20261215064944.567323-1-ebiggers@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since x86 kernel-mode FPU sections are non-preemptible (and also disable
softirqs), limit kernel-mode FPU sections in the CRC library to 32 KiB.

The choice of 32 KiB stays under 20 μs (the target requested at
https://lore.kernel.org/r/ax-nJgz1ks7sE82U@lukas-arch/) as long as
throughput is at least ~1.6 GB/s, which for CRCs is quite conservative.

Modern x86 CPUs achieve at least ~4 bytes per cycle, now reaching up to
~15 bytes per cycle with 512-bit VPCLMULQDQ.  Based on published
instruction timings, the worst cases are old CPUs such as Intel
Silvermont, Westmere, Sandy Bridge, and Ivy Bridge, and AMD Bulldozer,
Piledriver, and Steamroller, which are limited to roughly 0.8-1.1 bytes
per cycle for PCLMULQDQ-based CRCs.  Even on those CPUs at low clock
speeds, 32 KiB should stay near or only modestly above the 20 μs target.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 lib/crc/x86/crc-pclmul-template.h | 28 ++++++++++++++++++++++------
 lib/crc/x86/crc32.h               | 31 ++++++++++++++++++++++++-------
 2 files changed, 46 insertions(+), 13 deletions(-)

diff --git a/lib/crc/x86/crc-pclmul-template.h b/lib/crc/x86/crc-pclmul-template.h
index 124946f441a97..3f9964c66e8ba 100644
--- a/lib/crc/x86/crc-pclmul-template.h
+++ b/lib/crc/x86/crc-pclmul-template.h
@@ -12,6 +12,7 @@
 
 #include <asm/cpufeatures.h>
 #include <asm/simd.h>
+#include <linux/sizes.h>
 #include <linux/static_call.h>
 #include "crc-pclmul-consts.h"
 
@@ -50,18 +51,33 @@ static inline bool have_avx512(void)
  * to userspace, since the XSAVE and XRSTOR occur only once.  Considering that
  * and the fact that the [V]PCLMULQDQ code is lighter on the dcache than the
  * table-based code is, a 16-byte cutoff seems to work well.
+ *
+ * Limit each kernel-mode FPU section to 32 KiB.  However, don't split off a
+ * tail of 128 bytes or fewer, as that would be inefficient; this also keeps
+ * every chunk at least 16 bytes long, as the [V]PCLMULQDQ functions require.
  */
 #define CRC_PCLMUL(crc, p, len, prefix, consts, have_pclmulqdq)		\
 do {									\
 	if ((len) >= 16 && static_branch_likely(&(have_pclmulqdq)) &&	\
 	    likely(irq_fpu_usable())) {					\
-		const void *consts_ptr;					\
+		const void *_consts_ptr;				\
+		const u8 *_data = (p);					\
+		size_t _remaining = (len);				\
+									\
+		_consts_ptr = (consts).fold_across_128_bits_consts;	\
+		do {							\
+			size_t _chunk_len = _remaining;			\
+									\
+			if (_chunk_len > SZ_32K + 128)			\
+				_chunk_len = SZ_32K;			\
 									\
-		consts_ptr = (consts).fold_across_128_bits_consts;	\
-		kernel_fpu_begin_mask(0);				\
-		crc = static_call(prefix##_pclmul)((crc), (p), (len),	\
-						   consts_ptr);		\
-		kernel_fpu_end();					\
+			kernel_fpu_begin_mask(0);			\
+			crc = static_call(prefix##_pclmul)(		\
+				(crc), _data, _chunk_len, _consts_ptr);	\
+			kernel_fpu_end();				\
+			_data += _chunk_len;				\
+			_remaining -= _chunk_len;			\
+		} while (_remaining);					\
 		return crc;						\
 	}								\
 } while (0)
diff --git a/lib/crc/x86/crc32.h b/lib/crc/x86/crc32.h
index fb07ed449ae4e..52c6ad5edf2c6 100644
--- a/lib/crc/x86/crc32.h
+++ b/lib/crc/x86/crc32.h
@@ -67,13 +67,30 @@ static inline u32 crc32c_arch(u32 crc, const u8 *p, size_t len)
 		 * crc32c_x86_3way() and crc32_lsb_vpclmul_avx512().  The latter
 		 * is needed anyway for crc32_le(), so we just reuse it here.
 		 */
-		kernel_fpu_begin_mask(0);
-		if (static_branch_likely(&have_vpclmul_avx512))
-			crc = crc32_lsb_vpclmul_avx512(crc, p, len,
-				       crc32_lsb_0x82f63b78_consts.fold_across_128_bits_consts);
-		else
-			crc = crc32c_x86_3way(crc, p, len);
-		kernel_fpu_end();
+		do {
+			size_t chunk_len = len;
+
+			/*
+			 * Limit kernel-mode FPU to 32 KiB, but don't split off
+			 * a tail of CRC32C_PCLMUL_BREAKEVEN or shorter.
+			 */
+			if (chunk_len > SZ_32K + CRC32C_PCLMUL_BREAKEVEN)
+				chunk_len = SZ_32K;
+
+			kernel_fpu_begin_mask(0);
+			if (static_branch_likely(&have_vpclmul_avx512)) {
+				const void *consts_ptr =
+					crc32_lsb_0x82f63b78_consts.fold_across_128_bits_consts;
+
+				crc = crc32_lsb_vpclmul_avx512(
+					crc, p, chunk_len, consts_ptr);
+			} else {
+				crc = crc32c_x86_3way(crc, p, chunk_len);
+			}
+			kernel_fpu_end();
+			p += chunk_len;
+			len -= chunk_len;
+		} while (len);
 		return crc;
 	}
 

base-commit: 798bb7cc5b1fadd8fbc08e218a509c04ff53d952
-- 
2.56.1

