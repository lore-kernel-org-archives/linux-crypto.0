Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009370;
	b=NMYPy0g2/BoMGULyVIwC3N+XsdtkFPTuPYYgpnKyjdDwLfYalOZb04nE3mRnl58w1dk4
	 DvKz7DI8AbysUq19lsyu8hKeHeVOFMlUG5/ewzu3w1mm/KeCZPfpJpGPh91mlSHWAi0or
	 8CZ4mUFPS8b6MU53Js078Ud+Pd9RQDl6NKhKwIgiCkxsAQDk+ds8bFcPq7UkjppbsUySq
	 yp2FCBtlKvmjVNfa4ZWlYij1lDiOuLvWwzaNmb1hz/XgwdyVqRayhPF/09zU3qHk0fQvh
	 3TUFKaAJ1adQ0VxRKeFu6p55Rg6N5wMD8yVtonTL/UzzlqcG6RdNod3F7aeqGxOe5WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009370;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YlgrAzwNs+SECUS8ZjVqyMwnXUvIpA02ooauPrjPjLM=;
	b=rVo4fJuFgseLhTRg8/K0hYA2LzcDeXtKCWnd5eLSbAcTqZmivfdqiV0Q8ElfR2lD9XxG
	 UyjODmPqfsvOqY9LfzymtaL//3Z17YcrdMF+gzo8Fm1Z8p7vr6fOtaDs+oJRhElaeU/xy
	 qili05FYwkph8/J6Nx8po+kX4ecXr9Ca0w0LFN3BUjUmdz4sDfLd1shdRROGRZil1ZZG4
	 f16OAb5x/t2KaEHTwPUV49DZko4MUJtf4LFh7ElsSkNqJ7u2+Uo3euTlOvEm6yU9B6BGN
	 Sp2tdx7k9332AApUwX5zy2pFstutPvgLci5Pjt4IXar4oygEOed++4jns+7+/ZSco5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLniduuO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFFA606A68F;
	Fri, 11 Dec 2026 17:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLniduuO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D6D71F01567;
	Fri, 11 Dec 2026 17:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009370;
	bh=YlgrAzwNs+SECUS8ZjVqyMwnXUvIpA02ooauPrjPjLM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iLniduuOL674SVnVsER4OFIt+uCo61I1ttKd2cLx+0rT28kjFG4Wg7HJQEuygGiEb
	 lX1WtdLptANccF3TAp2E9jS3FHk79b3erwQ9oxYEECMJ3r3KhRmT7q9i9QNMW9GHo8
	 pP+Hlr2z89M/VbJxIAE+AqCOhhr3Gw7kTBxKwgVzfDgJ/RZvKUBIMonJUR3rh0U9xM
	 aId3i0wQxvyoLyVxTLYjcdu7jZiYD8y/ZJDkEbRKLdcaZjKSaGM+O1BYIcon9aVHzK
	 3RLNY7cP4ty4N9aqNHP+6qWfHPcVmiHJXHAsDHlAhKiX45P6KnskC5N+TZBO2An0ub
	 A1D2kdT9bwD4Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Haren Myneni <haren@us.ibm.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Bulent Abali <abali@us.ibm.com>,
	Robert Jennings <rcj@linux.vnet.ibm.com>,
	Seth Jennings <sjenning@linux.vnet.ibm.com>,
	Dan Streetman <ddstreet@ieee.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-crypto@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 05/12] crypto: nx - Avoid 32-bit unsigned overflow in decompress() input check
Date: Fri, 11 Dec 2026 17:14:12 +0000
Message-ID: <20261211171522.144882-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211171522.144882-1-lee@kernel.org>
References: <20261211171522.144882-1-lee@kernel.org>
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

In decompress(), padding + slen is evaluated in 32-bit unsigned
arithmetic, so a large slen near UINT_MAX can wrap around and bypass
the p->iremain bounds check, causing out-of-bounds reads from p->in.

Check padding > p->iremain || slen > p->iremain - padding instead.

Fixes: ed70b479c2c0 ("crypto: nx - add hardware 842 crypto comp alg")
Closes: https://sashiko.dev/#/bug/linux-5aca89f4-0bff-4de2-a1c4-fd752c3496a9
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/crypto/nx/nx-842.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/nx/nx-842.c b/drivers/crypto/nx/nx-842.c
index a5c3f1d61d0f..2ab601536f61 100644
--- a/drivers/crypto/nx/nx-842.c
+++ b/drivers/crypto/nx/nx-842.c
@@ -355,7 +355,8 @@ static int decompress(struct nx842_crypto_ctx *ctx,
 	if (!slen || !required_len)
 		return -EINVAL;
 
-	if (p->iremain <= 0 || padding + slen > p->iremain)
+	if (p->iremain <= 0 || padding > p->iremain ||
+	    slen > p->iremain - padding)
 		return -EOVERFLOW;
 
 	if (p->oremain <= 0 || required_len - ignore > p->oremain)
-- 
2.56.1.987.g2ec0ab4260-goog

