Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009399;
	b=r2dAOIcdX/O9Qx/cQAIbCQ8gThBNGiO5buPd4SBrg2dWIuAXJI3BwqKQzVAdfTuzF4xc
	 4mMWjc7+3OXW4lG7LZXmhFh0BM+C3hokM847oH3/0Q/0jSs6VRWUyFdDdimBgQyYBsOby
	 2HHahE/WuCi9+V0MdDoT3EsS0c+F+aNKlRxwzluduQFZwO3HsEPyNmooOJaRl3LJRR0pZ
	 m+31nqYBnVGH3/6+qpQY4/lFjdJX/yi1aZhOA3ttGlCvemy473gBIL1jFEyOXxGXMe36x
	 b1fIMxRgW99f2g9v7bxz5T87JOQnOoVDq3CZM1bZfF0yxmslMnb58cLEuo2iZ1lLgFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=e/87GrPA8c4M/F46+oyO38vFp6sj2tDgkvdTVrhQ1cY=;
	b=LqQ0QLPIPcT+aavXTFi9Vr/kOcGJ25jqMYEgs52bZx+Cd73Qm++CZ94b9VTX8YLa7TC6
	 0nJ+MW8dtkZwSkl4hLvwS/IPWBCn204WyrwGgNDuuVsdG0zkb1Ew9lRscSjIFj4HYsocG
	 5oCr2iOEov43gsyLn1aRF1dGkBtyJ/bj6u9vPecnqeGH+UiA3x4FWo6Y/ciID440Kjbyl
	 DQzquf/yBFSdQnjWR9kFKrDVPc2+yTjHJ155gyrfSzn4mh1xNbE3LF5c0Ps7Kcq3DW2KN
	 3H/6/yptoH6xwTCZrDqgqSa+5hLVnM4em0UE6t8L61GeXMqn3WNrhxsolIhdxfAx+hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fh3YM8JZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77905606A325;
	Fri, 11 Dec 2026 17:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fh3YM8JZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A64FF1F01564;
	Fri, 11 Dec 2026 17:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009399;
	bh=e/87GrPA8c4M/F46+oyO38vFp6sj2tDgkvdTVrhQ1cY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fh3YM8JZL90K5UlVnkCvm7xm5m4HMToyXyPVshTWoJdh5oshmfXpno6L6nux0EVf3
	 lwYkCWXEGBSQsW7jCMNjgZ2nLXXhKU/IJ5rZZeUbiWHyeS0+xJm50ft/sUHMg0Lyq0
	 HDshKUmZlKSaWD96LHC+/4w5om6LF2QQVyuqFC9SCcU7g2sxvW36fbbLfc7jq2P9/R
	 5YHgsOmecht9ao39ciV/iu5swTAcrVB1/1IwWIDFUqYFJuB9HssriFSseR+LLuheCs
	 2q6LvxrY5ET0kk/A7Vi0L4jxGQv+3t5WiSO/ROef56QStvXTzTsgxmd3+kq+QI5RET
	 ZXTHZp3myyZmw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Paul Louvel <paul.louvel@bootlin.com>,
	Evgeniy Polyakov <johnpol@2ka.mipt.ru>,
	Kim Phillips <kim.phillips@freescale.com>,
	Christophe Leroy <chleroy@kernel.org>,
	linux-crypto@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 09/12] crypto: talitos - Check dma_mapping_error() in AEAD setkey handlers
Date: Fri, 11 Dec 2026 17:14:16 +0000
Message-ID: <20261211171522.144882-10-lee@kernel.org>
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

aead_setkey() and aead_des3_setkey() store the return value of
dma_map_single() in ctx->dma_key without calling dma_mapping_error().
If mapping fails, ctx->keylen remains non-zero while ctx->dma_key holds
DMA_MAPPING_ERROR, causing hardware DMA failures and invalid unmaps.

Check dma_mapping_error(), reset ctx->keylen to 0, and return -ENOMEM
on failure.

Fixes: 2e13ce0812c6 ("crypto: talitos - DMA map key in setkey()")
Closes: https://sashiko.dev/#/bug/linux-073ed984-987f-4960-b325-a787c4119f2a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/crypto/talitos.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/crypto/talitos.c b/drivers/crypto/talitos.c
index 8623628f8f0a..e68addffc269 100644
--- a/drivers/crypto/talitos.c
+++ b/drivers/crypto/talitos.c
@@ -987,6 +987,11 @@ static int aead_setkey(struct crypto_aead *authenc,
 	ctx->authkeylen = keys.authkeylen;
 	ctx->dma_key = dma_map_single(dev, ctx->key, ctx->keylen,
 				      DMA_TO_DEVICE);
+	if (dma_mapping_error(dev, ctx->dma_key)) {
+		ctx->keylen = 0;
+		memzero_explicit(&keys, sizeof(keys));
+		return -ENOMEM;
+	}
 
 	memzero_explicit(&keys, sizeof(keys));
 	return 0;
@@ -1027,6 +1032,10 @@ static int aead_des3_setkey(struct crypto_aead *authenc,
 	ctx->authkeylen = keys.authkeylen;
 	ctx->dma_key = dma_map_single(dev, ctx->key, ctx->keylen,
 				      DMA_TO_DEVICE);
+	if (dma_mapping_error(dev, ctx->dma_key)) {
+		ctx->keylen = 0;
+		err = -ENOMEM;
+	}
 
 out:
 	memzero_explicit(&keys, sizeof(keys));
-- 
2.56.1.987.g2ec0ab4260-goog

