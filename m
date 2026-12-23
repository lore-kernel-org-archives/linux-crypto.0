Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004900;
	b=BEUj/W7MUJVK3LDwt29ClnWO2E8YGFNu50+LILcePe0CZQgkoZOx3NiZSu1Q+2amPl9R
	 /0SHFrGxlxuaXBq965g79QDIJ9uAtsTYESN6uDt9lMUyeI+aIORrCkQC9fhvqTQDanrAX
	 o3UM9Qy6Bi3dWxsNps4SvN68BH6A4bJyIMPe0nvcgLq71LCxGNAj1bicDOSGjis/KxYOX
	 +4LOtTeQkr3ZEdyl1i5Punr4LX+3K8+rDf0FG57I/h+nuE2SBFk4FMTo7gJgC0ek17ZnV
	 SPeFsJPnA1u2yNYNS1C+1wGZmT9dafPSEZmeRq0kjWR9wqeKCNoIEfCiOGcb/k/u/kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004900;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HtkuPQc8T2em1MGy9H+MDSVT8T4Hq8N09zOelDASWpM=;
	b=wtVp5eMSWO11VfTMRZA5eSTxe1v25XlZ7HDZ6ITQovfM2tKOTcpQ8Xf+jqrqY62O5bRu
	 Bcw8Ly7p66ua87NSeRtCf4XiCQoiyCnJC3/JJPXeM4TVCQBVAw4bgZRvovIgjfxXAyrHZ
	 erZppd6TrtLsK5+ql7C9kXwu+FjCNVS7E0ept17N/D8qwUv8XS/yoPrG3rZEcqvz1NcC2
	 cjB+FVADp0Kfy4DmnrFG2rt08QQ0vMjd0ScpWL3Kg3X44ewJAY4ZxqIPJNW/+4DDRmqxO
	 3I8hKveJluLqOm8GzvH6UJGiRN32tpTadfp2MUk2aisUlwOgo2x8HuDNToKHcAI/19w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MSETA/IQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA1D9606A334;
	Wed, 23 Dec 2026 05:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSETA/IQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CC8E1F000DA;
	Wed, 23 Dec 2026 05:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798004900;
	bh=HtkuPQc8T2em1MGy9H+MDSVT8T4Hq8N09zOelDASWpM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MSETA/IQm4jZwvjZ2AhiEyxpADh/1Rb092xT93qZwpS7kHwcwjobOmlDACVaeq4Mb
	 AdcGTKmnDF48UcQZ2ydi7SWD0+Yqz3kq6nf3p7qWw5sATkcJZ5LtQ5f2whssYTw2sm
	 0Zrh/D9ISLpoilPqgfwQRAlEuqfRSJIRg5W4w3KMcQYohCQK67iRlwVrbM370ifnOZ
	 QuWEtFLhyomHwLpo/T53T4d03BYVNJuEQwEpGl3ke0md5AWX1Gw9taQkPRXTJ9HLSf
	 NHImONVXAoRh9MpZpXJiCVHoMkHD63jBafKeO1hbmTg+HvEk/exwGDulW8aAS+JVkD
	 qtCHG/Bi+xgWA==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 1/3] crypto: hmac - Stop boosting priority of ahash instances
Date: Tue, 22 Dec 2026 21:47:09 -0800
Message-ID: <20261223054711.170101-2-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223054711.170101-1-ebiggers@kernel.org>
References: <20261223054711.170101-1-ebiggers@kernel.org>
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

The asynchronous hmac template sets its priority to 100 greater than the
underlying algorithm.  This differs from almost all other templates,
which do not boost the priority.  This makes it so that the priority of
e.g. "hmac-sha256-lib" would have to be over 100 greater than
"sha256-lib" to ensure that the template never overrides it.

Eliminate this unnecessary complication by removing the priority boost.

Fixes: c3103416d521 ("crypto: hmac - Add ahash support")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 crypto/hmac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/hmac.c b/crypto/hmac.c
index bfa5225a79990..68a80812fd537 100644
--- a/crypto/hmac.c
+++ b/crypto/hmac.c
@@ -454,7 +454,7 @@ static int hmac_create_ahash(struct crypto_template *tmpl, struct rtattr **tb,
 	inst->alg.halg.base.cra_flags = alg->cra_flags &
 					CRYPTO_ALG_INHERITED_FLAGS;
 	inst->alg.halg.base.cra_flags |= CRYPTO_ALG_REQ_VIRT;
-	inst->alg.halg.base.cra_priority = alg->cra_priority + 100;
+	inst->alg.halg.base.cra_priority = alg->cra_priority;
 	inst->alg.halg.base.cra_blocksize = alg->cra_blocksize;
 	inst->alg.halg.base.cra_ctxsize = sizeof(struct ahash_hmac_ctx) +
 					  (ss * 2);
-- 
2.56.1

