Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496553;
	b=W0Xl2J2aXSSdpNxfmfjc4uvQ9l7IVRp8QyIJbju5VwPHBHNpVvLYb5MqBRRuPS4bLR4S
	 GyZIu0y1wwXHiR3tONAVO7leMed1je5RLuQCaJSpp1NUTWQ0weUTf5NrKdqc2Y9EX4io+
	 aNNoWfmE5imsN8TeCEvnonBSdNqCfNKX5L4SEEGaaW/nxAEZSG7jKqBO6yASlIsifoJU4
	 aEBRRglAhktwlNtJmvQ3VpFmTKMtYWmqLzED5hRIt2mLpjtmk4pc34lS6/ZGCxcCklOdI
	 Myem06QMKE8xHbqzeCuRHrHf/O3w3UBATZVa6Oz1AjepxVAwy8PLoTXWzzgFi6t1Ufg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496553;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hpYotxyGcWkcJTTq8NTS1by3Ssp9V3g1aA4vMPNuL9A=;
	b=OE6pW6ooRrGcaYF9grtJHj8PVXPGqXyF7xkySkAIhvOatblzQVQ1gUmPL1tpOot6KxP8
	 9E4aibldJOeQOmJTm4+3SbibtGMSHzBG6+8GwvUid6GcbgpELINAjktnzo7ybyCBYxXrM
	 gztDxCTnsvqkjojILbydSp6uOjijNl7WSm/wADMxyP9n1EHYTomBf4FcDYnHGn1BqvJ7B
	 0zyYb0jcjmcH8XyMgnwMkp+F15/7KRAHogi2U/o5d0GsQZ/wkyZV/iB2e8dGpPBgKQ72s
	 n3u0PXFD2VmF8MI2lKEKeUzgO4qtiK88MCLjz638LI2JMnOqhnq/hE+gL440U8VwGvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KfNj3Ajl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF8A606A682;
	Mon, 28 Dec 2026 22:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KfNj3Ajl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 935B81F000E7;
	Mon, 28 Dec 2026 22:22:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496553;
	bh=hpYotxyGcWkcJTTq8NTS1by3Ssp9V3g1aA4vMPNuL9A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KfNj3AjlSr/aezc4IQUheBkPf3tXyZL4JbE7vZSJhcncAtkWHHg9lw0xg1beLgr1m
	 P12x6CJgOMsoZWYp1oSSNAZSWjiQCXH1+Fy68GkcMzH+UraU+S1wa9oLIcB3qEEtKk
	 omkmHQP7bd54/QEqDGaXomN6HGpVfCA9EHoX1NEAOL4eeZBTyydjd/z7dRZDJTVkxA
	 aHGRTaEhlSs9OSx4lVHOQTT3yRPli1DkHX9PmJx82MMsyh4C21zT0DdJKzSfo3FW7t
	 DIOI4mAXzEgKMM8fUuS335evvG7C+dtDn5Cx0U8KWA1r6ezJlWtZCtAH3pJdx02dnt
	 LKE8EFhMN0hcA==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-s390@vger.kernel.org,
	=?UTF-8?q?Breno=20Leit=C3=A3o?= <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 38/40] lib/crypto: powerpc/gf128hash: Limit VSX sections to 4 KiB
Date: Mon, 28 Dec 2026 14:21:41 -0800
Message-ID: <20261228222145.1157409-39-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228222145.1157409-1-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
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

In ghash_blocks_arch(), limit each preempt-disabled VSX section to 4 KiB
to bound preemption latency, matching the PowerPC AES mode functions.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 lib/crypto/powerpc/gf128hash.h | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/lib/crypto/powerpc/gf128hash.h b/lib/crypto/powerpc/gf128hash.h
index 22f5c86a6de3d..026c5145da90e 100644
--- a/lib/crypto/powerpc/gf128hash.h
+++ b/lib/crypto/powerpc/gf128hash.h
@@ -11,7 +11,9 @@
 #include <asm/switch_to.h>
 #include <linux/cpufeature.h>
 #include <linux/jump_label.h>
+#include <linux/minmax.h>
 #include <linux/preempt.h>
+#include <linux/sizes.h>
 #include <linux/uaccess.h>
 
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_vec_crypto);
@@ -111,12 +113,17 @@ static void ghash_blocks_arch(struct polyval_elem *acc,
 		u8 ghash_acc[GHASH_BLOCK_SIZE];
 
 		polyval_acc_to_ghash(acc, ghash_acc);
+		do {
+			size_t n = min(nblocks, SZ_4K / GHASH_BLOCK_SIZE);
 
-		vsx_begin();
-		gcm_ghash_p8(ghash_acc, key->htable, data,
-			     nblocks * GHASH_BLOCK_SIZE);
-		vsx_end();
+			vsx_begin();
+			gcm_ghash_p8(ghash_acc, key->htable, data,
+				     n * GHASH_BLOCK_SIZE);
+			vsx_end();
 
+			data += n * GHASH_BLOCK_SIZE;
+			nblocks -= n;
+		} while (nblocks);
 		ghash_acc_to_polyval(ghash_acc, acc);
 		memzero_explicit(ghash_acc, sizeof(ghash_acc));
 	} else {
-- 
2.98.0

